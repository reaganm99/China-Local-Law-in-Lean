import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当采取有效措施，引导社会力量开展居家和社区养老服务：（一）鼓励单位和个人利用居住区附近闲置的场所和设施，开展嵌入式养老服务；（二）鼓励家政、物业等企业发挥自身优势，为老年人提供多样化养老服务；
按共同前提逐项核对前两项归属
-/
def check_63739f6a5d7f_21 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取有效措施，引导社会力量开展居家和社区养老服务", .member, "鼓励单位和个人利用居住区附近闲置的场所和设施，开展嵌入式养老服务", "鼓励家政、物业等企业发挥自身优势，为老年人提供多样化养老服务"⟩
theorem rule_63739f6a5d7f_21 (e : Evidence) (i : Position) :
    review check_63739f6a5d7f_21 e i = .listed ↔
    e.applies check_63739f6a5d7f_21 i (words check_63739f6a5d7f_21 i) = .yes ∧
    e.fact check_63739f6a5d7f_21 i (words check_63739f6a5d7f_21 i) = .yes :=
  positive_iff check_63739f6a5d7f_21 e i
example : tests check_63739f6a5d7f_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第六十一条（节选）　本条例中有关专业用语的含义：（一）物业服务人：包括物业服务企业和其他管理人；（二）物业使用人：是指除业主以外合法使用物业的单位和个人，包括但不限于物业承租人、借用人；
按共同前提逐项核对前两项归属
-/
def check_c1de956f4ed7_61 : Rule :=
  ⟨"本条例中有关专业用语的含义", .member, "物业服务人：包括物业服务企业和其他管理人", "物业使用人：是指除业主以外合法使用物业的单位和个人，包括但不限于物业承租人、借用人"⟩
theorem rule_c1de956f4ed7_61 (e : Evidence) (i : Position) :
    review check_c1de956f4ed7_61 e i = .listed ↔
    e.applies check_c1de956f4ed7_61 i (words check_c1de956f4ed7_61 i) = .yes ∧
    e.fact check_c1de956f4ed7_61 i (words check_c1de956f4ed7_61 i) = .yes :=
  positive_iff check_c1de956f4ed7_61 e i
example : tests check_c1de956f4ed7_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
