import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四条（节选）　立法应当遵循的原则：（一）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；（二）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，体现人民的意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
列举前两项分别核对
-/
def check_8a2adb595eb6_4 : Rule :=
  ⟨"立法应当遵循的原则", .must, "符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，体现人民的意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动"⟩
theorem rule_8a2adb595eb6_4 (e : Evidence) (i : Position) :
    review check_8a2adb595eb6_4 e i = .fulfilled ↔
    e.applies check_8a2adb595eb6_4 i (words check_8a2adb595eb6_4 i) = .yes ∧
    e.fact check_8a2adb595eb6_4 i (words check_8a2adb595eb6_4 i) = .yes :=
  positive_iff check_8a2adb595eb6_4 e i
example : tests check_8a2adb595eb6_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
