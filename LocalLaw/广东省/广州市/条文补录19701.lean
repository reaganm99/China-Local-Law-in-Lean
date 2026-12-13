import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第十条（节选）　设置吸烟室或者划定吸烟区的场所的经营者或者管理者应当加强禁止吸烟的宣传，采取有效措施，逐步取消吸烟室或者吸烟区。
分句前提与独立义务核查
-/
def check_6da637f67460_10 : Rule :=
  ⟨"设置吸烟室或者划定吸烟区的场所的经营者或者管理者", "本分句依上下文确定的适用主体", "", "加强禁止吸烟的宣传", .duty⟩
theorem rule_6da637f67460_10 (e : Evidence) :
    review check_6da637f67460_10 e = outcome check_6da637f67460_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6da637f67460_10.context = .yes ∧ e.party check_6da637f67460_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6da637f67460_10.action = .yes ∧ qualification check_6da637f67460_10 e = .yes :=
  review_iff check_6da637f67460_10 e
example : tests check_6da637f67460_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第九条（节选）　单位和个人依法有享受良好生态环境、获取生态环境信息、参与生态环境保护监督管理等权利，有权对破坏生态环境的行为进行举报，有保护和改善生态环境的义务。
分句前提与独立行权核查
-/
def check_369481497de3_9 : Rule :=
  ⟨"单位和个人依法有享受良好生态环境、获取生态环境信息、参与生态环境保护监督管理等权利，", "本分句依上下文确定的适用主体", "", "对破坏生态环境的行为进行举报", .right⟩
theorem rule_369481497de3_9 (e : Evidence) :
    review check_369481497de3_9 e = outcome check_369481497de3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_369481497de3_9.context = .yes ∧ e.party check_369481497de3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_369481497de3_9.action = .yes ∧ qualification check_369481497de3_9 e = .yes :=
  review_iff check_369481497de3_9 e
example : tests check_369481497de3_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第九条（节选）　任何单位和个人不得破坏或者随意改变风景名胜区内的景观和自然环境，不得违法占用、破坏白云山风景名胜区保护范围内的土地及其他自然资源、人文资源，禁止进行违法建设。
分句前提与独立禁止事项核查
-/
def check_3eb914793bf4_9 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "破坏或者随意改变风景名胜区内的景观和自然环境", .ban⟩
theorem rule_3eb914793bf4_9 (e : Evidence) :
    review check_3eb914793bf4_9 e = outcome check_3eb914793bf4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb914793bf4_9.context = .yes ∧ e.party check_3eb914793bf4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb914793bf4_9.action = .yes ∧ qualification check_3eb914793bf4_9 e = .yes :=
  review_iff check_3eb914793bf4_9 e
example : tests check_3eb914793bf4_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
