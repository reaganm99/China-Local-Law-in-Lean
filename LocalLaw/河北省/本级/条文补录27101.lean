import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十五条（节选）　本省应当在网络安全等级保护制度的基础上，对关键信息基础设施实行重点保护。
整句前提与履行义务
-/
def check_c9b994ca9f88_45 : Rule :=
  ⟨"本省", "本省", "", "在网络安全等级保护制度的基础上，对关键信息基础设施实行重点保护", .duty⟩
theorem rule_c9b994ca9f88_45 (e : Evidence) :
    review check_c9b994ca9f88_45 e = outcome check_c9b994ca9f88_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9b994ca9f88_45.context = .yes ∧ e.party check_c9b994ca9f88_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9b994ca9f88_45.action = .yes ∧ qualification check_c9b994ca9f88_45 e = .yes :=
  review_iff check_c9b994ca9f88_45 e
example : tests check_c9b994ca9f88_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第十七条（节选）　广播、电视、报刊、网络等媒体应当制作、刊播弘扬家庭美德和反家庭暴力的作品及公益广告，开展反家庭暴力宣传。
整句前提与履行义务
-/
def check_5afa12e380ba_17 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "制作、刊播弘扬家庭美德和反家庭暴力的作品及公益广告，开展反家庭暴力宣传", .duty⟩
theorem rule_5afa12e380ba_17 (e : Evidence) :
    review check_5afa12e380ba_17 e = outcome check_5afa12e380ba_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5afa12e380ba_17.context = .yes ∧ e.party check_5afa12e380ba_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5afa12e380ba_17.action = .yes ∧ qualification check_5afa12e380ba_17 e = .yes :=
  review_iff check_5afa12e380ba_17 e
example : tests check_5afa12e380ba_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第二十三条（节选）　公安机关应当对家庭暴力警情单列统计，统一录入标准，规范录入工作。
整句前提与履行义务
-/
def check_5afa12e380ba_23 : Rule :=
  ⟨"公安机关", "公安机关", "", "对家庭暴力警情单列统计，统一录入标准，规范录入工作", .duty⟩
theorem rule_5afa12e380ba_23 (e : Evidence) :
    review check_5afa12e380ba_23 e = outcome check_5afa12e380ba_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5afa12e380ba_23.context = .yes ∧ e.party check_5afa12e380ba_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5afa12e380ba_23.action = .yes ∧ qualification check_5afa12e380ba_23 e = .yes :=
  review_iff check_5afa12e380ba_23 e
example : tests check_5afa12e380ba_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
