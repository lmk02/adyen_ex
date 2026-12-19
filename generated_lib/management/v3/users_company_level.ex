defmodule AdyenEx.Management.V3.UsersCompanyLevel do
  @moduledoc """
  Provides API endpoints related to users company level
  """

  @default_client AdyenEx.Client

  @doc """
  Get a list of users

  Returns the list of users for the `companyId` identified in the path.

  To make this request, your API credential must have the following [role](https://docs.adyen.com/development-resources/api-credentials#api-permissions):
  * Management API—Users read and write

  ## Options

    * `pageNumber`: The number of the page to return.
    * `pageSize`: The number of items to have on a page. Maximum value is **100**. The default is **10** items on a page.
    * `username`: The partial or complete username to select all users that match.

  """
  @spec get_companies_company_id_users(companyId :: String.t(), opts :: keyword) ::
          {:ok, AdyenEx.Management.V3.ListCompanyUsersResponse.t()}
          | {:error, AdyenEx.Management.V3.RestServiceError.t()}
  def get_companies_company_id_users(companyId, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:pageNumber, :pageSize, :username])

    client.request(%{
      args: [companyId: companyId],
      call: {AdyenEx.Management.V3.UsersCompanyLevel, :get_companies_company_id_users},
      url: "/companies/#{companyId}/users",
      method: :get,
      query: query,
      response: [
        {200, {AdyenEx.Management.V3.ListCompanyUsersResponse, :t}},
        {400, {AdyenEx.Management.V3.RestServiceError, :t}},
        {401, {AdyenEx.Management.V3.RestServiceError, :t}},
        {403, {AdyenEx.Management.V3.RestServiceError, :t}},
        {422, {AdyenEx.Management.V3.RestServiceError, :t}},
        {500, {AdyenEx.Management.V3.RestServiceError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get user details

  Returns user details for the `userId` and the `companyId` identified in the path.

  To make this request, your API credential must have the following [role](https://docs.adyen.com/development-resources/api-credentials#api-permissions):
  * Management API—Users read and write

  """
  @spec get_companies_company_id_users_user_id(
          companyId :: String.t(),
          userId :: String.t(),
          opts :: keyword
        ) ::
          {:ok, AdyenEx.Management.V3.CompanyUser.t()}
          | {:error, AdyenEx.Management.V3.RestServiceError.t()}
  def get_companies_company_id_users_user_id(companyId, userId, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [companyId: companyId, userId: userId],
      call: {AdyenEx.Management.V3.UsersCompanyLevel, :get_companies_company_id_users_user_id},
      url: "/companies/#{companyId}/users/#{userId}",
      method: :get,
      response: [
        {200, {AdyenEx.Management.V3.CompanyUser, :t}},
        {400, {AdyenEx.Management.V3.RestServiceError, :t}},
        {401, {AdyenEx.Management.V3.RestServiceError, :t}},
        {403, {AdyenEx.Management.V3.RestServiceError, :t}},
        {422, {AdyenEx.Management.V3.RestServiceError, :t}},
        {500, {AdyenEx.Management.V3.RestServiceError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update user details

  Updates user details for the `userId` and the `companyId` identified in the path.

  To change the user's access, include `accountAccess` with all three fields. This replaces all of the user's company, merchant account, and account group access. An empty list removes all assignments of that type. If the request leaves the user with no access, it returns HTTP **422** and makes no changes. Requests with assignments that are invalid, or that your API credential cannot assign, also fail without changes.

  To remove company access:
  1. Get the user's current `accountAccess`.
  2. Set `company` to **false**.
  3. Send the complete object, including the merchant accounts and account groups that the user still needs.

  If two requests update the same user at the same time, the last one applies. `accountAccess` does not change the user's roles.

  If you already use `associatedMerchantAccounts` and `accountGroups`, you can keep using them, but do not combine them with `accountAccess`. If you leave out either list, those assignments do not change. An empty `associatedMerchantAccounts` list removes the merchant accounts assigned directly, but an empty `accountGroups` list keeps the user's account groups.

  To make this request, your API credential must have the following [role](https://docs.adyen.com/development-resources/api-credentials#api-permissions):
  * Management API—Users read and write

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec patch_companies_company_id_users_user_id(
          companyId :: String.t(),
          userId :: String.t(),
          body :: AdyenEx.Management.V3.UpdateCompanyUserRequest.t(),
          opts :: keyword
        ) ::
          {:ok, AdyenEx.Management.V3.CompanyUser.t()}
          | {:error, AdyenEx.Management.V3.RestServiceError.t()}
  def patch_companies_company_id_users_user_id(companyId, userId, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [companyId: companyId, userId: userId, body: body],
      call: {AdyenEx.Management.V3.UsersCompanyLevel, :patch_companies_company_id_users_user_id},
      url: "/companies/#{companyId}/users/#{userId}",
      body: body,
      method: :patch,
      request: [{"application/json", {AdyenEx.Management.V3.UpdateCompanyUserRequest, :t}}],
      response: [
        {200, {AdyenEx.Management.V3.CompanyUser, :t}},
        {400, {AdyenEx.Management.V3.RestServiceError, :t}},
        {401, {AdyenEx.Management.V3.RestServiceError, :t}},
        {403, {AdyenEx.Management.V3.RestServiceError, :t}},
        {409, {AdyenEx.Management.V3.RestServiceError, :t}},
        {422, {AdyenEx.Management.V3.RestServiceError, :t}},
        {500, {AdyenEx.Management.V3.RestServiceError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Create a new user

  Creates the user for the `companyId` identified in the path.

  To set the user's access, include `accountAccess` with all three fields. An empty list assigns nothing of that type. The user needs at least one of these: company access, a merchant account, or an account group. Otherwise, the request returns HTTP **422** and the user is not created. If you already use `associatedMerchantAccounts` and `accountGroups`, you can keep using them, but do not combine them with `accountAccess`.

  If you use `associatedMerchantAccounts` and `accountGroups`, and both are empty or not included, the user gets company access. Otherwise, the user gets access only to the merchant accounts and account groups in the request.

  To make this request, your API credential must have the following [role](https://docs.adyen.com/development-resources/api-credentials#api-permissions):
  * Management API—Users read and write

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec post_companies_company_id_users(
          companyId :: String.t(),
          body :: AdyenEx.Management.V3.CreateCompanyUserRequest.t(),
          opts :: keyword
        ) ::
          {:ok, AdyenEx.Management.V3.CreateCompanyUserResponse.t()}
          | {:error, AdyenEx.Management.V3.RestServiceError.t()}
  def post_companies_company_id_users(companyId, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [companyId: companyId, body: body],
      call: {AdyenEx.Management.V3.UsersCompanyLevel, :post_companies_company_id_users},
      url: "/companies/#{companyId}/users",
      body: body,
      method: :post,
      request: [{"application/json", {AdyenEx.Management.V3.CreateCompanyUserRequest, :t}}],
      response: [
        {200, {AdyenEx.Management.V3.CreateCompanyUserResponse, :t}},
        {400, {AdyenEx.Management.V3.RestServiceError, :t}},
        {401, {AdyenEx.Management.V3.RestServiceError, :t}},
        {403, {AdyenEx.Management.V3.RestServiceError, :t}},
        {422, {AdyenEx.Management.V3.RestServiceError, :t}},
        {500, {AdyenEx.Management.V3.RestServiceError, :t}}
      ],
      opts: opts
    })
  end
end
