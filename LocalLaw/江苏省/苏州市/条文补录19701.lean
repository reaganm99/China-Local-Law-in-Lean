import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第二十六条（节选）　操作非机动旅游船艇的船员应当经地方海事管理机构考核或者考试合格后方可上岗。
分句前提与独立义务核查
-/
def check_633b3e8c3d07_26 : Rule :=
  ⟨"操作非机动旅游船艇的船员", "本分句依上下文确定的适用主体", "", "经地方海事管理机构考核或者考试合格后方可上岗", .duty⟩
theorem rule_633b3e8c3d07_26 (e : Evidence) :
    review check_633b3e8c3d07_26 e = outcome check_633b3e8c3d07_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_633b3e8c3d07_26.context = .yes ∧ e.party check_633b3e8c3d07_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_633b3e8c3d07_26.action = .yes ∧ qualification check_633b3e8c3d07_26 e = .yes :=
  review_iff check_633b3e8c3d07_26 e
example : tests check_633b3e8c3d07_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十八条（节选）　主要街道两侧和重点地区的临街、临河建筑物的屋顶、阳台和窗外不得堆放、吊挂、晾晒有碍市容的物品，平台、阳台内堆放的物品不得超出护栏的高度。
分句前提与独立禁止事项核查
-/
def check_de15729894bf_18 : Rule :=
  ⟨"主要街道两侧和重点地区的临街、临河建筑物的屋顶、阳台和窗外", "本分句依上下文确定的适用主体", "", "堆放、吊挂、晾晒有碍市容的物品", .ban⟩
theorem rule_de15729894bf_18 (e : Evidence) :
    review check_de15729894bf_18 e = outcome check_de15729894bf_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_de15729894bf_18.context = .yes ∧ e.party check_de15729894bf_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de15729894bf_18.action = .yes ∧ qualification check_de15729894bf_18 e = .yes :=
  review_iff check_de15729894bf_18 e
example : tests check_de15729894bf_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
