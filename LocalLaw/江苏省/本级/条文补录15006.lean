import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第十五条（节选）　公共交通经营者应当依法将公共交通工具和驾驶人员基本信息、公共交通工具历史轨迹等静态数据以及公共交通工具运营状态、实时定位、音视频等动态运营数据全面、准确地向公安机关、交通运输等部门开放，并配合开展相关工作。
明示主体的整句履行义务
-/
def check_fc8eb89f6135_15 : Rule :=
  ⟨"公共交通经营者", "公共交通经营者", "", "依法将公共交通工具和驾驶人员基本信息、公共交通工具历史轨迹等静态数据以及公共交通工具运营状态、实时定位、音视频等动态运营数据全面、准确地向公安机关、交通运输等部门开放，并配合开展相关工作", .duty⟩
theorem rule_fc8eb89f6135_15 (e : Evidence) :
    review check_fc8eb89f6135_15 e = outcome check_fc8eb89f6135_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_15.context = .yes ∧ e.party check_fc8eb89f6135_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_15.action = .yes ∧ qualification check_fc8eb89f6135_15 e = .yes :=
  review_iff check_fc8eb89f6135_15 e
example : tests check_fc8eb89f6135_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第三十六条（节选）　必要时也可以委托有关社会组织进行社会调查。
适用语境与选择办理
-/
def check_46d6ebc11c89_36 : Rule :=
  ⟨"必要时也", "必要时也", "", "委托有关社会组织进行社会调查", .choice⟩
theorem rule_46d6ebc11c89_36 (e : Evidence) :
    review check_46d6ebc11c89_36 e = outcome check_46d6ebc11c89_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d6ebc11c89_36.context = .yes ∧ e.party check_46d6ebc11c89_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d6ebc11c89_36.action = .yes ∧ qualification check_46d6ebc11c89_36 e = .yes :=
  review_iff check_46d6ebc11c89_36 e
example : tests check_46d6ebc11c89_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
