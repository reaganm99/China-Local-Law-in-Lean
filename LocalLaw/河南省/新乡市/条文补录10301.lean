import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第二十六条（节选）　政府投资举办的中小学校、幼儿园建设资金，应当单独核算，专款专用，任何单位和个人不得侵占、截留或者挪用。
义务和禁令分句分别核对
-/
def check_bc5d833a08e2_26 : Rule :=
  ⟨⟨"政府投资举办的中小学校、幼儿园建设资金，", .duty, "单独核算，专款专用"⟩, ⟨"任何单位和个人", .ban, "侵占、截留或者挪用"⟩⟩
theorem rule_bc5d833a08e2_26 (a b : Evidence) :
    verified check_bc5d833a08e2_26.first a (review check_bc5d833a08e2_26 a b).1 ∧
    verified check_bc5d833a08e2_26.second b (review check_bc5d833a08e2_26 a b).2 :=
  verified_pair check_bc5d833a08e2_26 a b
example : tests check_bc5d833a08e2_26 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十五条（节选）　传统建筑的维护和修缮应当按照传统村落保护发展规划的要求进行，市、县（市）、区人民政府可以给予适当资金补助。
义务和选项分句分别核对
-/
def check_1cb0576e86c9_15 : Rule :=
  ⟨⟨"传统建筑的维护和修缮", .duty, "按照传统村落保护发展规划的要求进行"⟩, ⟨"市、县（市）、区人民政府", .option, "给予适当资金补助"⟩⟩
theorem rule_1cb0576e86c9_15 (a b : Evidence) :
    verified check_1cb0576e86c9_15.first a (review check_1cb0576e86c9_15 a b).1 ∧
    verified check_1cb0576e86c9_15.second b (review check_1cb0576e86c9_15 a b).2 :=
  verified_pair check_1cb0576e86c9_15 a b
example : tests check_1cb0576e86c9_15 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
