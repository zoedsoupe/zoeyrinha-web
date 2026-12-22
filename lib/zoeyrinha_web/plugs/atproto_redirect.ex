defmodule ZoeyrinhaWeb.Plugs.AtprotoRedirect do
  @moduledoc false

  import Plug.Conn

  @did "did:plc:4rt5dyqvarrbolr7qmfcbcsm"
  @did_path [".well-known", "atproto-did"]

  def call(%Plug.Conn{path_info: @did_path} = conn, _) do
    conn
    |> put_resp_content_type("text/plain")
    |> send_resp(200, @did)
    |> halt()
  end

  def call(conn, _), do: conn
end
