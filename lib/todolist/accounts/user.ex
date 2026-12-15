
defmodule Todolist.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :first_name, :string
    field :last_name, :string
    field :username, :string
    field :email, :string
    field :password, :string, virtual: true
    field :password_confirmation, :string, virtual: true
    field :password_hash, :string

    timestamps()
  end

 def registration_changeset(user, attrs) do
  user
  |> cast(attrs, [
    :first_name,
    :last_name,
    :username,
    :email,
    :password,
    :password_confirmation
  ])
  |> validate_required([
    :first_name,
    :last_name,
    :username,
    :email,
    :password,
    :password_confirmation
  ])
  |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/)
  |> validate_length(:password, min: 8)
  |> validate_confirmation(:password, required: true)
  |> unique_constraint(:email)
  |> unique_constraint(:username)
  |> hash_password()
end

   def profile_changeset(user, attrs) do
    user
    |> cast(attrs, [:first_name, :last_name, :username, :email])
    |> validate_required([:first_name,:last_name, :username, :email])
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/)
    |> unique_constraint(:email)
    |> unique_constraint(:username)
  end

  defp hash_password(changeset) do
    case get_change(changeset, :password) do
      nil ->
        changeset

      password ->
        changeset
        |> put_change(:password_hash, Bcrypt.hash_pwd_salt(password))
        |> delete_change(:password)
    end
  end
end
