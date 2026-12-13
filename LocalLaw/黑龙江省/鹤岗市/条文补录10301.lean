import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第七十五条（节选）　有关专门委员会、常务委员会法制工作机构可以对报送备案的规章及规范性文件进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_b2cfa1cf6481_75 : Rule :=
  ⟨⟨"有关专门委员会、常务委员会法制工作机构", .option, "对报送备案的规章及规范性文件进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_b2cfa1cf6481_75 (a b : Evidence) :
    verified check_b2cfa1cf6481_75.first a (review check_b2cfa1cf6481_75 a b).1 ∧
    verified check_b2cfa1cf6481_75.second b (review check_b2cfa1cf6481_75 a b).2 :=
  verified_pair check_b2cfa1cf6481_75 a b
example : tests check_b2cfa1cf6481_75 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第十五条（节选）　禁止将政府管理范围内的公园广场中的亭、台、楼、阁等园林建筑改建为商业设施或者以租赁、承包、转让、出借、抵押、买断等形式转交营利性组织或者个人经营，禁止将公园广场管理用房改作经营性用房。
禁令和禁令分句分别核对
-/
def check_2908e4d3bf54_15 : Rule :=
  ⟨⟨"", .ban, "将政府管理范围内的公园广场中的亭、台、楼、阁等园林建筑改建为商业设施或者以租赁、承包、转让、出借、抵押、买断等形式转交营利性组织或者个人经营"⟩, ⟨"", .ban, "将公园广场管理用房改作经营性用房"⟩⟩
theorem rule_2908e4d3bf54_15 (a b : Evidence) :
    verified check_2908e4d3bf54_15.first a (review check_2908e4d3bf54_15 a b).1 ∧
    verified check_2908e4d3bf54_15.second b (review check_2908e4d3bf54_15 a b).2 :=
  verified_pair check_2908e4d3bf54_15 a b
example : tests check_2908e4d3bf54_15 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
