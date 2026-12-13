import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第三条（节选）　主要包括：（一）重要机构、重要会议的旧址；（二）重要人物故居、旧居、活动地及其遗物；
按引导语核对前两项的归属
-/
def check_1ba834c66766_3 : Rule :=
  ⟨"主要包括", .member, "重要机构、重要会议的旧址", "重要人物故居、旧居、活动地及其遗物"⟩
theorem rule_1ba834c66766_3 (e : Evidence) (i : Position) :
    review check_1ba834c66766_3 e i = .listed ↔
    e.applies check_1ba834c66766_3 i (words check_1ba834c66766_3 i) = .yes ∧
    e.fact check_1ba834c66766_3 i (words check_1ba834c66766_3 i) = .yes :=
  positive_iff check_1ba834c66766_3 e i
example : tests check_1ba834c66766_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
