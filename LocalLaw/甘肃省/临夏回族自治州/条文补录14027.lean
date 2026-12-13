import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第二十六条（节选）　养犬人应当依法规范、文明、科学养犬，训练犬只养成良好的行为习惯，不得损害社会公共利益和他人合法权益。
义务和禁令分句分别核对
-/
def check_3ff74e0b5e16_26 : Rule :=
  ⟨⟨"养犬人", .duty, "依法规范、文明、科学养犬，训练犬只养成良好的行为习惯"⟩, ⟨"", .ban, "损害社会公共利益和他人合法权益"⟩⟩
theorem rule_3ff74e0b5e16_26 (a b : Evidence) :
    verified check_3ff74e0b5e16_26.first a (review check_3ff74e0b5e16_26 a b).1 ∧
    verified check_3ff74e0b5e16_26.second b (review check_3ff74e0b5e16_26 a b).2 :=
  verified_pair check_3ff74e0b5e16_26 a b
example : tests check_3ff74e0b5e16_26 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第三十条（节选）　禁止携犬进入的区域，应当设置明显的禁入标牌。
禁令和义务分句分别核对
-/
def check_3ff74e0b5e16_30 : Rule :=
  ⟨⟨"", .ban, "携犬进入的区域"⟩, ⟨"", .duty, "设置明显的禁入标牌"⟩⟩
theorem rule_3ff74e0b5e16_30 (a b : Evidence) :
    verified check_3ff74e0b5e16_30.first a (review check_3ff74e0b5e16_30 a b).1 ∧
    verified check_3ff74e0b5e16_30.second b (review check_3ff74e0b5e16_30 a b).2 :=
  verified_pair check_3ff74e0b5e16_30 a b
example : tests check_3ff74e0b5e16_30 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
