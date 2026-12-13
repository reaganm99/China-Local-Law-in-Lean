import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第十八条（节选）　历史文化名城保护范围内的活动应当符合保护规划的要求，并遵守下列规定：（一）禁止采砂、开矿等破坏传统格局和历史风貌的活动;（二）禁止占用保护规划确定保留的园林绿地、河湖水系、道路等;
按引导语核对前两项的归属
-/
def check_58af7047817d_18 : Rule :=
  ⟨"历史文化名城保护范围内的活动应当符合保护规划的要求，并遵守下列规定", .member, "禁止采砂、开矿等破坏传统格局和历史风貌的活动", "禁止占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_58af7047817d_18 (e : Evidence) (i : Position) :
    review check_58af7047817d_18 e i = .listed ↔
    e.applies check_58af7047817d_18 i (words check_58af7047817d_18 i) = .yes ∧
    e.fact check_58af7047817d_18 i (words check_58af7047817d_18 i) = .yes :=
  positive_iff check_58af7047817d_18 e i
example : tests check_58af7047817d_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
