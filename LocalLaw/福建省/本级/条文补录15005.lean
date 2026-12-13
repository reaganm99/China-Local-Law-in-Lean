import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第十八条（节选）　县级人民政府对造林成果的检查验收，除沙荒和风口造林外，成活率不足百分之八十五的，不得计入年度造林完成面积，并应当在当年或者次年补植。
禁令和义务分句分别核对
-/
def check_16e65e9f344c_18 : Rule :=
  ⟨⟨"县级人民政府对造林成果的检查验收，除沙荒和风口造林外，成活率不足百分之八十五的，", .ban, "计入年度造林完成面积"⟩, ⟨"并", .duty, "在当年或者次年补植"⟩⟩
theorem rule_16e65e9f344c_18 (a b : Evidence) :
    verified check_16e65e9f344c_18.first a (review check_16e65e9f344c_18 a b).1 ∧
    verified check_16e65e9f344c_18.second b (review check_16e65e9f344c_18 a b).2 :=
  verified_pair check_16e65e9f344c_18 a b
example : tests check_16e65e9f344c_18 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
