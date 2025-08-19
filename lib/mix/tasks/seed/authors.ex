# lib/mix/tasks/seed/authors.ex

defmodule Mix.Tasks.Seed.Authors do
  use Mix.Task
  alias Bibleboxed.Books

  @shortdoc "Seeds the biblical book authors"

  def run(_) do
    Mix.Task.run("app.start")

    seed_authors()
    IO.puts("Authors seeded successfully!")
  end

  defp seed_authors do
    authors_data() |> Enum.each(&create_author/1)
  end

  defp authors_data do
    [
      # Old Testament Authors
      %{
        name: "Moses",
        bio: "Hebrew prophet and lawgiver who led the Israelites out of Egyptian slavery and received the Torah at Mount Sinai. Traditionally credited with writing the first five books of the Bible.",
        era: "c. 1393-1273 BC"
      },
      %{
        name: "Joshua",
        bio: "Moses' successor who led the Israelites in the conquest of Canaan. Military leader and one of the twelve spies sent to scout the Promised Land.",
        era: "c. 1355-1245 BC"
      },
      %{
        name: "Samuel",
        bio: "Prophet, priest, and judge who anointed both Saul and David as kings of Israel. Bridge figure between the period of judges and the monarchy.",
        era: "c. 1105-1012 BC"
      },
      %{
        name: "David",
        bio: "Second king of Israel, warrior, and poet traditionally credited with writing many of the Psalms. Established Jerusalem as Israel's capital.",
        era: "c. 1040-970 BC"
      },
      %{
        name: "Solomon",
        bio: "Third king of Israel, known for his wisdom and building the first Temple in Jerusalem. Traditionally associated with Proverbs, Ecclesiastes, and Song of Songs.",
        era: "c. 990-931 BC"
      },
      %{
        name: "Isaiah",
        bio: "Major prophet who ministered in Judah during the reigns of several kings. Known for messianic prophecies and visions of God's future kingdom.",
        era: "c. 740-681 BC"
      },
      %{
        name: "Jeremiah",
        bio: "Major prophet known as the 'weeping prophet' who warned of Jerusalem's destruction and the Babylonian exile. Also traditionally credited with Lamentations.",
        era: "c. 650-570 BC"
      },
      %{
        name: "Ezekiel",
        bio: "Major prophet who ministered to the Jewish exiles in Babylon. Known for symbolic visions and prophecies of restoration.",
        era: "c. 622-570 BC"
      },
      %{
        name: "Daniel",
        bio: "Jewish exile who served in the Babylonian and Persian courts. Known for interpreting dreams and receiving apocalyptic visions.",
        era: "c. 620-538 BC"
      },

      # New Testament Authors
      %{
        name: "Matthew",
        bio: "Former tax collector who became one of Jesus' twelve apostles. Traditionally credited with writing the first Gospel, emphasizing Jesus as the Jewish Messiah.",
        era: "1st century AD"
      },
      %{
        name: "Mark",
        bio: "Companion of Peter and Paul, traditionally identified as John Mark. His Gospel is believed to be the earliest written and based on Peter's teachings.",
        era: "1st century AD"
      },
      %{
        name: "Luke",
        bio: "Physician and companion of Paul who wrote both a Gospel and the book of Acts. Only Gentile author in the New Testament, emphasizing Jesus' universal salvation.",
        era: "1st century AD"
      },
      %{
        name: "John",
        bio: "Apostle known as the 'beloved disciple' who wrote a Gospel, three epistles, and Revelation. Emphasized Jesus' divine nature and the theme of love.",
        era: "1st century AD"
      },
      %{
        name: "Paul",
        bio: "Former Pharisee who became the apostle to the Gentiles after his conversion on the road to Damascus. Wrote numerous epistles explaining Christian doctrine.",
        era: "c. 5-67 AD"
      },
      %{
        name: "Peter",
        bio: "Fisherman who became the leader of the twelve apostles. Wrote two epistles emphasizing Christian suffering and the hope of Christ's return.",
        era: "1st century AD"
      },
      %{
        name: "James",
        bio: "Brother of Jesus who became a leader of the Jerusalem church. His epistle emphasizes practical Christian living and the relationship between faith and works.",
        era: "1st century AD"
      },
      %{
        name: "Jude",
        bio: "Brother of Jesus and James who wrote a brief epistle warning against false teachers and encouraging believers to contend for the faith.",
        era: "1st century AD"
      },

      # Authors with uncertain/disputed attribution - REMOVED
      # Using NULL in book_authors for unknown, listing all contributors for "Various"
    ]
  end

  defp create_author(attrs) do
    # Add photo_url: nil to all entries that don't have it
    attrs_with_photo = Map.put_new(attrs, :photo_url, nil)

    case Books.create_author(attrs_with_photo) do
      {:ok, author} ->
        IO.puts("Created author: #{author.name}")
      {:error, changeset} ->
        IO.puts("Failed to create author #{attrs.name}: #{inspect(changeset.errors)}")
    end
  end
end
