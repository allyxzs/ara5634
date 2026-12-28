require "spec"
require "../src/ara5634"

describe Ara5634 do
  it "identifies itself in three languages" do
    Ara5634.summary("en").should contain("ARA 5634")
    Ara5634.summary("pt").should contain("ARA 5634")
    Ara5634.summary("es").should contain("ARA 5634")
  end

  it "has ideas in EN, PT and ES" do
    Ara5634::IDEAS.size.should eq(4)
    Ara5634::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5634.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5634::Task.new("a", true), Ara5634::Task.new("b")]
    Ara5634.tasks_done(tasks).should eq(1)
    guests = [Ara5634::Guest.new("Ana", 1, true), Ara5634::Guest.new("Bob", 2)]
    Ara5634.confirmed_count(guests).should eq(1)
    Ara5634.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5634.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5634::Moment.new("20:00", "toast"), Ara5634::Moment.new("19:00", "arrival")]
    Ara5634.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5634.search_ideas("", "en").size.should eq(4)
    Ara5634.privacy_note("en").should contain("device")
    Ara5634.privacy_note("pt").should contain("aparelho")
    Ara5634.privacy_note("es").should contain("dispositivo")
  end
end
