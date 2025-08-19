# lib/mix/tasks/seed/categories.ex

defmodule Mix.Tasks.Seed.Categories do
  use Mix.Task
  alias Bibleboxed.Books

  @shortdoc "Seeds the biblical book categories"

  def run(_) do
    Mix.Task.run("app.start")

    seed_categories()
    IO.puts("Categories seeded successfully!")
  end

  defp seed_categories do
    categories_data() |> Enum.each(&create_category/1)
  end

  defp categories_data do
    [
      # Old Testament Categories
      %{
        name: "Law",
        testament: false
      },
      %{
        name: "History",
        testament: false
      },
      %{
        name: "Poetical",
        testament: false
      },
      %{
        name: "Major Prophets",
        testament: false
      },
      %{
        name: "Minor Prophets",
        testament: false
      },

      # New Testament Categories
      %{
        name: "Gospels",
        testament: true
      },
      %{
        name: "History (Early Church)",
        testament: true
      },
      %{
        name: "Epistles",
        testament: true
      },
      %{
        name: "Apocalyptic",
        testament: true
      }
    ]
  end

  defp create_category(attrs) do
    # Simple approach: just create and handle errors
    case Books.create_category(attrs) do
      {:ok, category} ->
        IO.puts("Created category: #{category.name}")
      {:error, changeset} ->
        IO.puts("Failed to create category #{attrs.name}: #{inspect(changeset.errors)}")
    end
  end
end
