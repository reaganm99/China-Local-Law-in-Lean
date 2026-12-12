import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第四十条（节选）　民族团结进步宣传教育主要包括下列内容：（一）学习宣传贯彻落实习近平新时代中国特色社会主义思想、党和国家的民族政策；（二）学习宣传贯彻新时代党的治疆方略，以铸牢中华民族共同体意识为主线，引导各民族爱护、珍视民族团结；
列举前两项归类核对
-/
def check_4959a571f2ad_40 : Rule :=
  ⟨"民族团结进步宣传教育主要包括下列内容", .member, "学习宣传贯彻落实习近平新时代中国特色社会主义思想、党和国家的民族政策", "学习宣传贯彻新时代党的治疆方略，以铸牢中华民族共同体意识为主线，引导各民族爱护、珍视民族团结"⟩
theorem rule_4959a571f2ad_40 (e : Evidence) (i : Position) :
    review check_4959a571f2ad_40 e i = .listed ↔
    e.applies check_4959a571f2ad_40 i (words check_4959a571f2ad_40 i) = .yes ∧
    e.fact check_4959a571f2ad_40 i (words check_4959a571f2ad_40 i) = .yes :=
  positive_iff check_4959a571f2ad_40 e i
example : tests check_4959a571f2ad_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
