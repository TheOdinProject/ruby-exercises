require_relative "../exercises/contains_exercises"

describe "#contains?" do
  context "with a simple hash" do
    it "finds present number" do
      hash = { entry: 44 }
      expect(contains?(hash, 44)).to be true
    end

    xit "finds present string" do
      hash = { entry: "foo" }
      expect(contains?(hash, "foo")).to be true
    end

    xit "finds present nil" do
      hash = { entry: nil }
      expect(contains?(hash, nil)).to be true
    end

    xit "finds present value when not in the first entry" do
      hash = { entry1: "foo", entry2: "bar" }
      expect(contains?(hash, "bar")).to be true
    end

    xit "detects when provided value is not present" do
      hash = { entry: "foo" }
      expect(contains?(hash, "bar")).to be false
    end
  end

  context "with a nested hash" do
    xit "finds present number" do
      hash = {
        entry: {
          nested_entry: 44
        }
      }
      expect(contains?(hash, 44)).to be true
    end

    xit "finds present string" do
      hash = {
        entry: {
          nested_entry: "foo"
        }
      }
      expect(contains?(hash, "foo")).to be true
    end

    xit "finds present nil" do
      hash = {
        entry: {
          nested_entry: nil
        }
      }
      expect(contains?(hash, nil)).to be true
    end

    xit "finds present value when not in the first entry" do
      hash = {
        entry1: { nested_entry: "foo" },
        entry2: { nested_entry: "bar" }
      }
      expect(contains?(hash, "bar")).to be true
    end

    xit "detects when provided value is not present" do
      hash = {
        entry1: { nested_entry: "foo" },
        entry2: { nested_entry: "bar" }
      }
      expect(contains?(hash, "not here!")).to be false
    end

    xit "finds present value in very deeply nested hash" do
      hash = {
        entry: {
          nested_entry: {
            deeply_nested_entry: {
              very_deeply_nested_entry: "foo"
            }
          }
        }
      }
      expect(contains?(hash, "foo")).to be true
    end

    xit "finds present value in very complex hash" do
      hash = {
        entry1: {
          nested_entry: {
            deeply_nested_entry1: 42,
            deeply_nested_entry2: {
              very_deeply_nested_entry: "foo"
            },
            deeply_nested_entry3: "bar"
          }
        },
        entry2: {
          nested_entry1: "e",
          nested_entry2: {
            deeply_nested_entry1: 46,
            deeply_nested_entry2: {
              very_deeply_nested_entry: "find me!"
            },
            deeply_nested_entry3: nil
          }
        }
      }
      expect(contains?(hash, "find me!")).to be true
    end
  end
end
