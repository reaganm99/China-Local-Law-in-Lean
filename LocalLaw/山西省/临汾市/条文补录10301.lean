import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当鼓励和引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动，村（居）民委员会应当在清明等传统节日开展绿色祭祀宣传活动。
义务和义务分句分别核对
-/
def check_d442be7e0010_54 : Rule :=
  ⟨⟨"市、县（市、区）人民政府", .duty, "鼓励和引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动"⟩, ⟨"村（居）民委员会", .duty, "在清明等传统节日开展绿色祭祀宣传活动"⟩⟩
theorem rule_d442be7e0010_54 (a b : Evidence) :
    verified check_d442be7e0010_54.first a (review check_d442be7e0010_54 a b).1 ∧
    verified check_d442be7e0010_54.second b (review check_d442be7e0010_54 a b).2 :=
  verified_pair check_d442be7e0010_54 a b
example : tests check_d442be7e0010_54 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十五条（节选）　任何单位和个人有权对旅游资源的保护和开发提出意见和建议，有权对破坏旅游资源的行为进行举报。
权利和权利分句分别核对
-/
def check_02a3183be6c9_25 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对旅游资源的保护和开发提出意见和建议"⟩, ⟨"", .right, "对破坏旅游资源的行为进行举报"⟩⟩
theorem rule_02a3183be6c9_25 (a b : Evidence) :
    verified check_02a3183be6c9_25.first a (review check_02a3183be6c9_25 a b).1 ∧
    verified check_02a3183be6c9_25.second b (review check_02a3183be6c9_25 a b).2 :=
  verified_pair check_02a3183be6c9_25 a b
example : tests check_02a3183be6c9_25 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
