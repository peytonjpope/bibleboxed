defmodule BibleboxedWeb.ErrorJSONTest do
  use BibleboxedWeb.ConnCase, async: true

  test "renders 404" do
    assert BibleboxedWeb.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert BibleboxedWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
