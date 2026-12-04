require "test_helper"

class PercorsoIntegrato::SheetAgendaTest < ActiveSupport::TestCase
  setup { @agenda = PercorsoIntegrato::SheetAgenda.new(PercorsoIntegratoCatalog.example_sheet) }

  test "each counted program item has one slot per session, dated first and the rest to be fixed" do
    laura, paolo = @agenda.professionals
    physio = @agenda.plans_for(laura).find { |plan| plan.fetch("id") == "fisioterapia" }
    assert_equal %w[2026-11-10 2026-11-17 2026-11-24 2026-12-01], @agenda.slots_for(physio).pluck("data")
    lessons = @agenda.plans_for(paolo).find { |plan| plan.fetch("id") == "lezioni" }
    assert_equal ["2026-11-19", nil], @agenda.slots_for(lessons).map { |slot| slot&.fetch("data") }
    autonomy = @agenda.plans_for(laura).find { |plan| plan.fetch("id") == "autonomia" }
    assert_empty @agenda.slots_for(autonomy)
  end

  test "autonomy activities keep their weekly recurrence" do
    mobility = @agenda.activities.find { |activity| activity.fetch("id") == "mobilita" }
    assert_equal ["Lunedì", "Mercoledì", "Venerdì"], @agenda.weekdays_for(mobility)
    assert_equal 7, @agenda.week.size
    assert_equal 10, @agenda.week.sum { |day| day.fetch("attivita").size }
  end

  test "program lines group every activity once under its prescribing professional" do
    @agenda.professionals.each do |professional|
      plans = @agenda.plans_for(professional)
      assert_equal 3, plans.size
      expected = @agenda.activities_for(professional).pluck("id").sort
      assert_equal expected, plans.flat_map { |plan| plan.fetch("attivita").pluck("id") }.sort
    end
  end
end
