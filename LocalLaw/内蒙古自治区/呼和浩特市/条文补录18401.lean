import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第四十三条（节选）　住房和城乡建设行政主管部门应当建立投诉处理机制，
首项明确行为的履行义务
-/
def check_ec59706402f5_43 : Rule :=
  ⟨"本条适用范围与共同条件", "住房和城乡建设行政主管部门", "", "建立投诉处理机制", .duty⟩
theorem rule_ec59706402f5_43 (e : Evidence) :
    review check_ec59706402f5_43 e = outcome check_ec59706402f5_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec59706402f5_43.context = .yes ∧ e.party check_ec59706402f5_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec59706402f5_43.action = .yes ∧ qualification check_ec59706402f5_43 e = .yes :=
  review_iff check_ec59706402f5_43 e
example : tests check_ec59706402f5_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第二十五条（节选）　在村庄、集镇规划区内承接建筑工程的施工企业和个体建筑工程队，必须到工程所在旗县人民政府建设行政主管部门办理资质验证登记手续，
首项明确行为的履行义务
-/
def check_5da3b8f500b4_25 : Rule :=
  ⟨"在村庄、集镇规划区内承接建筑工程的施工企业和个体建筑工程队，", "本分句依上下文确定的适用主体", "", "到工程所在旗县人民政府建设行政主管部门办理资质验证登记手续", .duty⟩
theorem rule_5da3b8f500b4_25 (e : Evidence) :
    review check_5da3b8f500b4_25 e = outcome check_5da3b8f500b4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5da3b8f500b4_25.context = .yes ∧ e.party check_5da3b8f500b4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5da3b8f500b4_25.action = .yes ∧ qualification check_5da3b8f500b4_25 e = .yes :=
  review_iff check_5da3b8f500b4_25 e
example : tests check_5da3b8f500b4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
