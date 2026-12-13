import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第十九条（节选）　县人民政府应当建设名城保护数字化动态监测系统，
首项明确行为的履行义务
-/
def check_5fc6dee5a2ec_19 : Rule :=
  ⟨"本条适用范围与共同条件", "县人民政府", "", "建设名城保护数字化动态监测系统", .duty⟩
theorem rule_5fc6dee5a2ec_19 (e : Evidence) :
    review check_5fc6dee5a2ec_19 e = outcome check_5fc6dee5a2ec_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fc6dee5a2ec_19.context = .yes ∧ e.party check_5fc6dee5a2ec_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fc6dee5a2ec_19.action = .yes ∧ qualification check_5fc6dee5a2ec_19 e = .yes :=
  review_iff check_5fc6dee5a2ec_19 e
example : tests check_5fc6dee5a2ec_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十条（节选）　民宿应当安装公安部门认证的治安管理软件或者治安管理信息系统，
首项明确行为的履行义务
-/
def check_49f3d306932f_10 : Rule :=
  ⟨"民宿", "本分句依上下文确定的适用主体", "", "安装公安部门认证的治安管理软件或者治安管理信息系统", .duty⟩
theorem rule_49f3d306932f_10 (e : Evidence) :
    review check_49f3d306932f_10 e = outcome check_49f3d306932f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_49f3d306932f_10.context = .yes ∧ e.party check_49f3d306932f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49f3d306932f_10.action = .yes ∧ qualification check_49f3d306932f_10 e = .yes :=
  review_iff check_49f3d306932f_10 e
example : tests check_49f3d306932f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
