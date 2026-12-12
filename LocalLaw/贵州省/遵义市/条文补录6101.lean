import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第三条（节选）　主要包括：（一）重大事件发生地、重要人物活动地、精神资源形成地等旧址、遗址；（二）重要党史人物和英雄烈士的故居、旧居、墓地和殉难地；
列举前两项归类核对
-/
def check_450d4ff73c7e_3 : Rule :=
  ⟨"主要包括", .member, "重大事件发生地、重要人物活动地、精神资源形成地等旧址、遗址", "重要党史人物和英雄烈士的故居、旧居、墓地和殉难地"⟩
theorem rule_450d4ff73c7e_3 (e : Evidence) (i : Position) :
    review check_450d4ff73c7e_3 e i = .listed ↔
    e.applies check_450d4ff73c7e_3 i (words check_450d4ff73c7e_3 i) = .yes ∧
    e.fact check_450d4ff73c7e_3 i (words check_450d4ff73c7e_3 i) = .yes :=
  positive_iff check_450d4ff73c7e_3 e i
example : tests check_450d4ff73c7e_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
