# lib/mix/tasks/seed/book_authors.ex

defmodule Mix.Tasks.Seed.BookAuthors do
  use Mix.Task
  alias Bibleboxed.Books
  alias Bibleboxed.Repo

  @shortdoc "Seeds the book_authors join table relationships"

  def run(_) do
    Mix.Task.run("app.start")

    seed_book_authors()
    IO.puts("Book authors relationships seeded successfully!")
  end

  defp seed_book_authors do
    book_authors_data() |> Enum.each(&create_book_author/1)
  end

  defp book_authors_data do
    [
      # LAW - Moses
      {1, "Genesis", "Moses", nil},
      {2, "Exodus", "Moses", nil},
      {3, "Leviticus", "Moses", nil},
      {4, "Numbers", "Moses", nil},
      {5, "Deuteronomy", "Moses", nil},

      # HISTORY
      {6, "Joshua", "Joshua", "traditional attribution, likely compiled later"},
      {7, "Judges", nil, nil},  # Unknown
      {8, "Ruth", nil, nil},    # Unknown
      {9, "I Samuel", "Samuel", "traditional attribution, but Samuel dies in I Samuel"},
      {10, "II Samuel", "Samuel", "traditional attribution, but Samuel dies in I Samuel"},
      {11, "I Kings", nil, nil},  # Unknown
      {12, "II Kings", nil, nil},  # Unknown
      {13, "I Chronicles", "Ezra", "traditional attribution"},
      {14, "II Chronicles", "Ezra", "traditional attribution"},
      {15, "Ezra", "Ezra", nil},
      {16, "Nehemiah", "Nehemiah", nil},
      {17, "Esther", nil, nil},   # Unknown

      # POETICAL
      {18, "Job", nil, nil},      # Unknown

      # Psalms - Multiple contributors
      {19, "Psalms", "David", "primary contributor, approximately 73 psalms"},
      {19, "Psalms", "Solomon", "Psalms 72, 127"},
      {19, "Psalms", "Moses", "Psalm 90"},

      {20, "Proverbs", "Solomon", "primary contributor, chapters 1-29"},
      {21, "Ecclesiastes", "Solomon", "traditional attribution"},
      {22, "Song of Songs", "Solomon", nil},

      # MAJOR PROPHETS
      {23, "Isaiah", "Isaiah", nil},
      {24, "Jeremiah", "Jeremiah", nil},
      {25, "Lamentations", "Jeremiah", "traditional attribution, disputed"},
      {26, "Ezekiel", "Ezekiel", nil},
      {27, "Daniel", "Daniel", nil},

      # MINOR PROPHETS
      {28, "Hosea", "Hosea", nil},
      {29, "Joel", "Joel", nil},
      {30, "Amos", "Amos", nil},
      {31, "Obadiah", "Obadiah", nil},
      {32, "Jonah", "Jonah", nil},
      {33, "Micah", "Micah", nil},
      {34, "Nahum", "Nahum", nil},
      {35, "Habakkuk", "Habakkuk", nil},
      {36, "Zephaniah", "Zephaniah", nil},
      {37, "Haggai", "Haggai", nil},
      {38, "Zechariah", "Zechariah", nil},
      {39, "Malachi", "Malachi", nil},

      # GOSPELS
      {40, "Matthew", "Matthew", nil},
      {41, "Mark", "Mark", nil},
      {42, "Luke", "Luke", nil},
      {43, "John", "John", nil},

      # HISTORY (EARLY CHURCH)
      {44, "Acts", "Luke", nil},

      # EPISTLES - Paul's letters
      {45, "Romans", "Paul", nil},
      {46, "I Corinthians", "Paul", nil},
      {47, "II Corinthians", "Paul", nil},
      {48, "Galatians", "Paul", nil},
      {49, "Ephesians", "Paul", nil},
      {50, "Philippians", "Paul", nil},
      {51, "Colossians", "Paul", nil},
      {52, "I Thessalonians", "Paul", nil},
      {53, "II Thessalonians", "Paul", nil},
      {54, "I Timothy", "Paul", nil},
      {55, "II Timothy", "Paul", nil},
      {56, "Titus", "Paul", nil},
      {57, "Philemon", "Paul", nil},

      # Hebrews - Unknown but likely candidates
      {58, "Hebrews", nil, "likely Paul, Barnabas, Apollos, or Priscilla"},

      # General Epistles
      {59, "James", "James", nil},
      {60, "I Peter", "Peter", nil},
      {61, "II Peter", "Peter", nil},
      {62, "I John", "John", nil},
      {63, "II John", "John", nil},
      {64, "III John", "John", nil},
      {65, "Jude", "Jude", nil},

      # APOCALYPTIC
      {66, "Revelation", "John", nil}
    ]
  end

  defp create_book_author({_book_order, book_title, author_name, note}) do
    # Get book ID by title
    book = Repo.get_by(Books.Book, title: book_title)
    if !book do
      IO.puts("Book not found: #{book_title}")
      nil
    end

    # Get author ID by name (nil if unknown)
    author_id = if author_name do
      author = Repo.get_by(Books.Author, name: author_name)
      if author, do: author.id, else: nil
    else
      nil
    end

    attrs = %{
      book_id: book.id,
      author_id: author_id,
      authorship_note: note
    }

    case Books.create_book_author(attrs) do
      {:ok, _book_author} ->
        author_name_display = author_name || "Unknown"
        IO.puts("Created: #{book_title} -> #{author_name_display}")
      {:error, changeset} ->
        IO.puts("Failed to create book_author for #{book_title}: #{inspect(changeset.errors)}")
    end
  end
end
