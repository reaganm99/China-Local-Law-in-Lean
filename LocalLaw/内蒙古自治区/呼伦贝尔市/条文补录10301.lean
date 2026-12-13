import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第四十二条（节选）　任何单位和个人有权对文明行为促进工作提出意见或者建议，劝阻不文明行为；对发现的不文明行为，有权向有关部门投诉和举报。
权利和权利分句分别核对
-/
def check_f609c299a580_42 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对文明行为促进工作提出意见或者建议，劝阻不文明行为"⟩, ⟨"对发现的不文明行为，", .right, "向有关部门投诉和举报"⟩⟩
theorem rule_f609c299a580_42 (a b : Evidence) :
    verified check_f609c299a580_42.first a (review check_f609c299a580_42 a b).1 ∧
    verified check_f609c299a580_42.second b (review check_f609c299a580_42 a b).2 :=
  verified_pair check_f609c299a580_42 a b
example : tests check_f609c299a580_42 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
