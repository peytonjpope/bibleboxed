# lib/mix/tasks/seed/books.ex

defmodule Mix.Tasks.Seed.Books do
  use Mix.Task
  alias Bibleboxed.Books

  @shortdoc "Seeds all 66 biblical books with academic descriptions"

  def run(_) do
    Mix.Task.run("app.start")

    seed_books()
    IO.puts("Books seeded successfully!")
  end

  defp seed_books do
    books_data()
    |> Enum.each(&create_book/1)
  end

  defp books_data() do
    [
      # LAW (5 books)
      %{
        title: "Genesis",
        description: "Start",
        written_date: "1400 BC",
        length: 50,
        category_id: 1  # Law
      },
      %{
        title: "Exodus",
        description: "Description",
        written_date: "1400 BC",
        length: 40,
        category_id: 1  # Law
      },
      %{
        title: "Leviticus",
        description: "Description",
        written_date: "1400 BC",
        length: 27,
        category_id: 1  # Law
      },
      %{
        title: "Numbers",
        description: "Description",
        written_date: "1400 BC",
        length: 36,
        category_id: 1  # Law
      },
      %{
        title: "Deuteronomy",
        description: "Description",
        written_date: "1400 BC",
        length: 34,
        category_id: 1  # Law
      },

      # HISTORY (12 books)
      %{
        title: "Joshua",
        description: "Description",
        written_date: "1200 BC",
        length: 24,
        category_id: 2  # History
      },
      %{
        title: "Judges",
        description: "Description",
        written_date: "1100 BC",
        length: 21,
        category_id: 2  # History
      },
      %{
        title: "Ruth",
        description: "Description",
        written_date: "1100 BC",
        length: 4,
        category_id: 2  # History
      },
      %{
        title: "I Samuel",
        description: "Description",
        written_date: "1000 BC",
        length: 31,
        category_id: 2  # History
      },
      %{
        title: "II Samuel",
        description: "Description",
        written_date: "1000 BC",
        length: 24,
        category_id: 2  # History
      },
      %{
        title: "I Kings",
        description: "Description",
        written_date: "900 BC",
        length: 22,
        category_id: 2  # History
      },
      %{
        title: "II Kings",
        description: "Description",
        written_date: "900 BC",
        length: 25,
        category_id: 2  # History
      },
      %{
        title: "I Chronicles",
        description: "Description",
        written_date: "450 BC",
        length: 29,
        category_id: 2  # History
      },
      %{
        title: "II Chronicles",
        description: "Description",
        written_date: "450 BC",
        length: 36,
        category_id: 2  # History
      },
      %{
        title: "Ezra",
        description: "Description",
        written_date: "450 BC",
        length: 10,
        category_id: 2  # History
      },
      %{
        title: "Nehemiah",
        description: "Description",
        written_date: "430 BC",
        length: 13,
        category_id: 2  # History
      },
      %{
        title: "Esther",
        description: "Description",
        written_date: "450 BC",
        length: 10,
        category_id: 2  # History
      },

      # POETICAL (5 books)
      %{
        title: "Job",
        description: "Description",
        written_date: "1500 BC",
        length: 42,
        category_id: 3  # Poetical
      },
      %{
        title: "Psalms",
        description: "Description",
        written_date: "1000-500 BC",
        length: 150,
        category_id: 3  # Poetical
      },
      %{
        title: "Proverbs",
        description: "Description",
        written_date: "950 BC",
        length: 31,
        category_id: 3  # Poetical
      },
      %{
        title: "Ecclesiastes",
        description: "Description",
        written_date: "950 BC",
        length: 12,
        category_id: 3  # Poetical
      },
      %{
        title: "Song of Songs",
        description: "Description",
        written_date: "950 BC",
        length: 8,
        category_id: 3  # Poetical
      },

      # MAJOR PROPHETS (5 books)
      %{
        title: "Isaiah",
        description: "Description",
        written_date: "700 BC",
        length: 66,
        category_id: 4  # Major Prophets
      },
      %{
        title: "Jeremiah",
        description: "Description",
        written_date: "600 BC",
        length: 52,
        category_id: 4  # Major Prophets
      },
      %{
        title: "Lamentations",
        description: "Description",
        written_date: "586 BC",
        length: 5,
        category_id: 4  # Major Prophets
      },
      %{
        title: "Ezekiel",
        description: "Description",
        written_date: "590 BC",
        length: 48,
        category_id: 4  # Major Prophets
      },
      %{
        title: "Daniel",
        description: "Description",
        written_date: "550 BC",
        length: 12,
        category_id: 4  # Major Prophets
      },

      # MINOR PROPHETS (12 books)
      %{
        title: "Hosea",
        description: "Description",
        written_date: "750 BC",
        length: 14,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Joel",
        description: "Description",
        written_date: "800 BC",
        length: 3,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Amos",
        description: "Description",
        written_date: "760 BC",
        length: 9,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Obadiah",
        description: "Description",
        written_date: "586 BC",
        length: 1,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Jonah",
        description: "Description",
        written_date: "780 BC",
        length: 4,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Micah",
        description: "Description",
        written_date: "735 BC",
        length: 7,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Nahum",
        description: "Description",
        written_date: "650 BC",
        length: 3,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Habakkuk",
        description: "Description",
        written_date: "612 BC",
        length: 3,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Zephaniah",
        description: "Description",
        written_date: "640 BC",
        length: 3,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Haggai",
        description: "Description",
        written_date: "520 BC",
        length: 2,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Zechariah",
        description: "Description",
        written_date: "520 BC",
        length: 14,
        category_id: 5  # Minor Prophets
      },
      %{
        title: "Malachi",
        description: "Description",
        written_date: "430 BC",
        length: 4,
        category_id: 5  # Minor Prophets
      },

      # GOSPELS (4 books)
      %{
        title: "Matthew",
        description: "Description",
        written_date: "60 AD",
        length: 28,
        category_id: 6  # Gospels
      },
      %{
        title: "Mark",
        description: "Description",
        written_date: "65 AD",
        length: 16,
        category_id: 6  # Gospels
      },
      %{
        title: "Luke",
        description: "Description",
        written_date: "70 AD",
        length: 24,
        category_id: 6  # Gospels
      },
      %{
        title: "John",
        description: "Description",
        written_date: "90 AD",
        length: 21,
        category_id: 6  # Gospels
      },

      # HISTORY (EARLY CHURCH) (1 book)
      %{
        title: "Acts",
        description: "Description",
        written_date: "70 AD",
        length: 28,
        category_id: 7  # History (Early Church)
      },

      # EPISTLES (21 books)
      %{
        title: "Romans",
        description: "Description",
        written_date: "57 AD",
        length: 16,
        category_id: 8  # Epistles
      },
      %{
        title: "I Corinthians",
        description: "Description",
        written_date: "55 AD",
        length: 16,
        category_id: 8  # Epistles
      },
      %{
        title: "II Corinthians",
        description: "Description",
        written_date: "56 AD",
        length: 13,
        category_id: 8  # Epistles
      },
      %{
        title: "Galatians",
        description: "Description",
        written_date: "49 AD",
        length: 6,
        category_id: 8  # Epistles
      },
      %{
        title: "Ephesians",
        description: "Description",
        written_date: "61 AD",
        length: 6,
        category_id: 8  # Epistles
      },
      %{
        title: "Philippians",
        description: "Description",
        written_date: "61 AD",
        length: 4,
        category_id: 8  # Epistles
      },
      %{
        title: "Colossians",
        description: "Description",
        written_date: "61 AD",
        length: 4,
        category_id: 8  # Epistles
      },
      %{
        title: "I Thessalonians",
        description: "Description",
        written_date: "51 AD",
        length: 5,
        category_id: 8  # Epistles
      },
      %{
        title: "II Thessalonians",
        description: "Description",
        written_date: "51 AD",
        length: 3,
        category_id: 8  # Epistles
      },
      %{
        title: "I Timothy",
        description: "Description",
        written_date: "63 AD",
        length: 6,
        category_id: 8  # Epistles
      },
      %{
        title: "II Timothy",
        description: "Description",
        written_date: "67 AD",
        length: 4,
        category_id: 8  # Epistles
      },
      %{
        title: "Titus",
        description: "Description",
        written_date: "63 AD",
        length: 3,
        category_id: 8  # Epistles
      },
      %{
        title: "Philemon",
        description: "Description",
        written_date: "61 AD",
        length: 1,
        category_id: 8  # Epistles
      },
      %{
        title: "Hebrews",
        description: "Description",
        written_date: "65 AD",
        length: 13,
        category_id: 8  # Epistles
      },
      %{
        title: "James",
        description: "Description",
        written_date: "49 AD",
        length: 5,
        category_id: 8  # Epistles
      },
      %{
        title: "I Peter",
        description: "Description",
        written_date: "63 AD",
        length: 5,
        category_id: 8  # Epistles
      },
      %{
        title: "II Peter",
        description: "Description",
        written_date: "66 AD",
        length: 3,
        category_id: 8  # Epistles
      },
      %{
        title: "I John",
        description: "Description",
        written_date: "90 AD",
        length: 5,
        category_id: 8  # Epistles
      },
      %{
        title: "II John",
        description: "Description",
        written_date: "90 AD",
        length: 1,
        category_id: 8  # Epistles
      },
      %{
        title: "III John",
        description: "Description",
        written_date: "90 AD",
        length: 1,
        category_id: 8  # Epistles
      },
      %{
        title: "Jude",
        description: "Description",
        written_date: "65 AD",
        length: 1,
        category_id: 8  # Epistles
      },

      # APOCALYPTIC (1 book)
      %{
        title: "Revelation",
        description: "Description",
        written_date: "95 AD",
        length: 22,
        category_id: 9  # Apocalyptic
      }
    ]
  end

  defp create_book(attrs) do
    case Books.create_book(attrs) do
      {:ok, book} ->
        IO.puts("Created book: #{book.title}")
      {:error, changeset} ->
        IO.puts("Failed to create book #{attrs.title}: #{inspect(changeset.errors)}")
    end
  end
end
