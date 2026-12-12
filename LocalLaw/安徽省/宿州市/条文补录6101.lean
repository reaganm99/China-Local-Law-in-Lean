import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第三十三条（节选）　游人应当遵守以下规定：（一）不得随地吐痰、便溺，不得乱扔果皮、纸屑和烟头等废弃物；（二）不得采摘花草和植物果实、攀折花木，不得踩踏休养期的草坪；
列举前两项分别核对
-/
def check_ad63e44c3c02_33 : Rule :=
  ⟨"游人应当遵守以下规定", .must, "不得随地吐痰、便溺，不得乱扔果皮、纸屑和烟头等废弃物", "不得采摘花草和植物果实、攀折花木，不得踩踏休养期的草坪"⟩
theorem rule_ad63e44c3c02_33 (e : Evidence) (i : Position) :
    review check_ad63e44c3c02_33 e i = .fulfilled ↔
    e.applies check_ad63e44c3c02_33 i (words check_ad63e44c3c02_33 i) = .yes ∧
    e.fact check_ad63e44c3c02_33 i (words check_ad63e44c3c02_33 i) = .yes :=
  positive_iff check_ad63e44c3c02_33 e i
example : tests check_ad63e44c3c02_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第十五条（节选）　高标准农田建设工程管护经费主要来源包括：（一）县（区）人民政府财政部门预算安排的管护资金；（二）市级以上人民政府财政部门预算安排的管护补助资金；
列举前两项归类核对
-/
def check_0245da39adc3_15 : Rule :=
  ⟨"高标准农田建设工程管护经费主要来源包括", .member, "县（区）人民政府财政部门预算安排的管护资金", "市级以上人民政府财政部门预算安排的管护补助资金"⟩
theorem rule_0245da39adc3_15 (e : Evidence) (i : Position) :
    review check_0245da39adc3_15 e i = .listed ↔
    e.applies check_0245da39adc3_15 i (words check_0245da39adc3_15 i) = .yes ∧
    e.fact check_0245da39adc3_15 i (words check_0245da39adc3_15 i) = .yes :=
  positive_iff check_0245da39adc3_15 e i
example : tests check_0245da39adc3_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
