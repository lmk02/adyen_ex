defmodule AdyenEx.Generator do
  @moduledoc """
  Logic for generating Adyen API clients from OpenAPI specifications.
  """

  @doc """
  Generates code for the configured services.
  """
  def generate_all(services \\ nil, output_path \\ nil) do
    specs_dir = get_specs_dir()
    services = services || Application.get_env(:adyen_ex, :services, [])
    output_path = output_path || Application.get_env(:adyen_ex, :output_path, "generated_lib")

    with :ok <- validate_specs_dir(specs_dir),
         {:ok, false} <- check_services_empty(services) do
      {:ok, do_generate_all(services, specs_dir, output_path)}
    else
      {:ok, true} -> {:ok, []}
      error -> error
    end
  end

  defp do_generate_all(services, specs_dir, output_path) do
    services
    |> Task.async_stream(
      fn arg ->
        case String.split(arg, ":") do
          [service, version] -> process_service(service, version, specs_dir, output_path)
          _ -> {:error, "Invalid service format: #{arg}. Expected ServiceName:vXX"}
        end
      end,
      max_concurrency: System.schedulers_online(),
      timeout: :infinity
    )
    |> Enum.map(fn {:ok, result} -> result end)
  end

  defp validate_specs_dir(dir) do
    if File.dir?(dir), do: :ok, else: {:error, "Could not find Adyen specs directory at #{dir}"}
  end

  defp check_services_empty(services), do: {:ok, Enum.empty?(services)}

  def get_specs_dir do
    case :code.priv_dir(:adyen_ex) do
      {:error, :bad_name} ->
        # Fallback if the app isn't loaded (e.g., during development)
        "priv/specs/json"

      path ->
        Path.join([Path.expand(path), "specs", "json"])
    end
  end

  def get_all_services do
    specs_dir = get_specs_dir()

    if File.dir?(specs_dir) do
      specs_dir
      |> File.ls!()
      |> Enum.filter(&String.ends_with?(&1, ".json"))
      |> Enum.map(fn filename ->
        filename
        |> String.replace(".json", "")
        |> String.replace("-v", ":v")
      end)
      |> Enum.sort()
    else
      []
    end
  end

  @doc """
  Lists generated `<dir>/<version>` folders under `output_path` that no spec maps to.
  """
  @spec stale_locations(Path.t()) :: [Path.t()]
  def stale_locations(output_path) do
    wanted =
      MapSet.new(get_all_services(), fn service ->
        [name, version] = String.split(service, ":")
        location(output_path, name, version)
      end)

    [output_path, "*", "*"]
    |> Path.join()
    |> Path.wildcard()
    |> Enum.filter(&File.dir?/1)
    |> Enum.reject(&MapSet.member?(wanted, &1))
    |> Enum.sort()
  end

  defp location(output_path, service, version) do
    Path.join([output_path, Macro.underscore(String.replace(service, "Service", "")), version])
  end

  defp process_service(service, version, specs_dir, output_path) do
    filename = "#{service}-#{version}.json"
    spec_path = Path.join(specs_dir, filename)

    if File.exists?(spec_path) do
      generate_code(service, version, spec_path, output_path)
    else
      {:error, "Specification not found: #{filename}"}
    end
  end

  defp generate_code(service, version, spec_path, base_output_path) do
    clean_name = String.replace(service, "Service", "")
    base_module = Module.concat(["AdyenEx", clean_name, String.capitalize(version)])
    location = location(base_output_path, service, version)
    profile_name = String.to_atom("adyen_ex_#{Macro.underscore(service)}_#{version}")

    # Register the profile dynamically for oapi_generator
    Application.put_env(:oapi_generator, profile_name,
      output: [
        base_module: base_module,
        location: location,
        default_client: AdyenEx.Client
      ]
    )

    # Replace, not merge: stale modules from removed schemas must disappear so a
    # regeneration diff shows removals honestly.
    File.rm_rf!(location)
    OpenAPI.run(to_string(profile_name), [spec_path])
    {:ok, {service, version, location}}
  end
end
