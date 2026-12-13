import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第九条（节选）　市、县级人民政府及其有关部门应当支持企业申报国家、自治区重点科技创新项目；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cca7a7a95ac1_9 : Rule :=
  ⟨"市、县级人民政府及其有关部门", "市、县级人民政府及其有关部门", "", "支持企业申报国家、自治区重点科技创新项目", .duty⟩
theorem rule_cca7a7a95ac1_9 (e : Evidence) :
    review check_cca7a7a95ac1_9 e = outcome check_cca7a7a95ac1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_cca7a7a95ac1_9.context = .yes ∧ e.party check_cca7a7a95ac1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cca7a7a95ac1_9.action = .yes ∧ qualification check_cca7a7a95ac1_9 e = .yes :=
  review_iff check_cca7a7a95ac1_9 e
example : tests check_cca7a7a95ac1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第二十一条（节选）　在穿越白头叶猴栖息地的公路上行驶的机动车辆，应当减速慢行，主动避让穿越公路的白头叶猴等野生动物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_719c4c6a3d9c_21 : Rule :=
  ⟨"在穿越白头叶猴栖息地的公路上行驶的机动车辆，", "本分句依上下文确定的适用主体", "", "减速慢行，主动避让穿越公路的白头叶猴等野生动物", .duty⟩
theorem rule_719c4c6a3d9c_21 (e : Evidence) :
    review check_719c4c6a3d9c_21 e = outcome check_719c4c6a3d9c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_719c4c6a3d9c_21.context = .yes ∧ e.party check_719c4c6a3d9c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_719c4c6a3d9c_21.action = .yes ∧ qualification check_719c4c6a3d9c_21 e = .yes :=
  review_iff check_719c4c6a3d9c_21 e
example : tests check_719c4c6a3d9c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
