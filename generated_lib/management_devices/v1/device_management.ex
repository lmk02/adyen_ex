defmodule AdyenEx.ManagementDevices.V1.DeviceManagement do
  @moduledoc """
  Provides API endpoint related to device management
  """

  @default_client AdyenEx.Client

  @doc """
  Get a list of devices

  Returns a paginated list of the payment terminals and mobile devices associated with your company. The list includes Adyen payment terminals and mobile devices used in an Adyen Mobile (SoftPOS) solution. For example, Tap to Pay on iPhone or Tap to Pay on Android.

  Use the query parameters to filter the list by merchant account, store, or device type. The response is paginated: to retrieve the next page of results, follow the `href` of the `next` link in the `_links` object of the response.

  To make this request, your API credential must have the following [role](https://docs.adyen.com/development-resources/api-credentials#manage-api-permissions):
  - Management API - Terminals read

  ## Options

    * `merchantIds`: Returns only the devices that belong to the specified merchant accounts. Provide one or more merchant account IDs as a comma-separated list.
    * `storeIds`: Returns only the devices that are assigned to the specified stores. Provide one or more store IDs as a comma-separated list.
    * `type`: Returns only the devices of the specified type:
      - **terminal**: a physical Adyen payment terminal.
      - **softpos**: a mobile device used in an Adyen Mobile (SoftPOS) solution.
      
      If you omit this parameter, the response includes both types.
    * `cursor`: A pointer to the page of results to return. To get the next page, use the value from the `href` of the `next` link in the `_links` object of the previous response. If you omit this parameter, the response contains the first page.
    * `pageSize`: The number of devices to return per page. If not specified, the response contains up to 20 devices per page.

  """
  @spec get_devices(opts :: keyword) ::
          {:ok, AdyenEx.ManagementDevices.V1.ListDevicesResponse.t()}
          | {:error, AdyenEx.ManagementDevices.V1.DefaultErrorResponseEntity.t()}
  def get_devices(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:cursor, :merchantIds, :pageSize, :storeIds, :type])

    client.request(%{
      args: [],
      call: {AdyenEx.ManagementDevices.V1.DeviceManagement, :get_devices},
      url: "/devices",
      method: :get,
      query: query,
      response: [
        {200, {AdyenEx.ManagementDevices.V1.ListDevicesResponse, :t}},
        {400, {AdyenEx.ManagementDevices.V1.DefaultErrorResponseEntity, :t}},
        {401, {AdyenEx.ManagementDevices.V1.DefaultErrorResponseEntity, :t}},
        {404, {AdyenEx.ManagementDevices.V1.DefaultErrorResponseEntity, :t}},
        {500, {AdyenEx.ManagementDevices.V1.DefaultErrorResponseEntity, :t}}
      ],
      opts: opts
    })
  end
end
