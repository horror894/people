require 'test_helper'

class PeopleTest < Test::Unit::TestCase
  should "keep the Dutch 't particle with the surname" do
    parser = People::NameParser.new
    ["Gerard 't Hooft", "G. 't Hooft", "'t Hooft, Gerard", "'t Hooft"].each do |name|
      parts = parser.parse(name)
      assert_equal true, parts[:parsed], name
      assert_equal "", parts[:middle], name
      assert_equal "'t Hooft", parts[:last], name
    end
  end

  should "respect the requested case for names with a particle" do
    name = "Gerard 't Hooft"
    assert_equal "'T HOOFT", People::NameParser.new(:case_mode => 'upper').parse(name)[:last]
    assert_equal "'t Hooft", People::NameParser.new(:case_mode => 'leave').parse(name)[:last]
  end
end
