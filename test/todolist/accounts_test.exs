
defmodule Todolist.AccountsTest do
  use Todolist.DataCase, async: true

  alias Todolist.Accounts
  alias Todolist.Accounts.User

  @email "john@example.com"
  @password "password123"

  setup do
    attrs = %{
      first_name: "John",
      last_name: "Mwangi",
      username: "john123",
      email: @email,
      password: @password
    }

    {:ok, user} = Accounts.register_user(attrs)

    %{user: user}
  end

  describe "authenticate_user/2" do
    test "returns the user with correct credentials", %{user: user} do
      assert {:ok, authenticated_user} =
               Accounts.authenticate_user(@email, @password)

      assert authenticated_user.id == user.id
      assert authenticated_user.email == @email
    end

    test "rejects an incorrect password" do
      assert {:error, :invalid_credentials} =
               Accounts.authenticate_user(@email, "wrongpassword")
    end

    test "rejects an email that does not exist" do
      assert {:error, :invalid_credentials} =
               Accounts.authenticate_user("unknown@example.com", @password)
    end

    test "returns the same error for invalid credentials" do
      wrong_password =
        Accounts.authenticate_user(@email, "wrongpassword")

      unknown_email =
        Accounts.authenticate_user("unknown@example.com", @password)

      assert wrong_password == unknown_email
    end
  end
end
