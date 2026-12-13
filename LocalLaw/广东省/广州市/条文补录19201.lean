import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十四条（节选）　先行支付医疗费、丧葬费、因误工减少的收入、残废者生活补助费、死者生前抚养的人必要的生活费的单位，享有依法对加害人追偿的权利。
明文权利的行使记录
-/
def check_c3c0c3cf606d_14 : Rule :=
  ⟨"先行支付医疗费、丧葬费、因误工减少的收入、残废者生活补助费、死者生前抚养的人必要的生活费的单位，", "本分句依上下文确定的适用主体", "", "依法对加害人追偿", .right⟩
theorem rule_c3c0c3cf606d_14 (e : Evidence) :
    review check_c3c0c3cf606d_14 e = outcome check_c3c0c3cf606d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3c0c3cf606d_14.context = .yes ∧ e.party check_c3c0c3cf606d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3c0c3cf606d_14.action = .yes ∧ qualification check_c3c0c3cf606d_14 e = .yes :=
  review_iff check_c3c0c3cf606d_14 e
example : tests check_c3c0c3cf606d_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第九条（节选）　任何单位和个人都有享受良好市容和卫生环境的权利，
明文权利的行使记录
-/
def check_96bfb17d468d_9 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "享受良好市容和卫生环境", .right⟩
theorem rule_96bfb17d468d_9 (e : Evidence) :
    review check_96bfb17d468d_9 e = outcome check_96bfb17d468d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_96bfb17d468d_9.context = .yes ∧ e.party check_96bfb17d468d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96bfb17d468d_9.action = .yes ∧ qualification check_96bfb17d468d_9 e = .yes :=
  review_iff check_96bfb17d468d_9 e
example : tests check_96bfb17d468d_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
