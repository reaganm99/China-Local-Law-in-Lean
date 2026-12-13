import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第二十七条（节选）　国家机关和国有企业、事业单位等应当把收藏或者保管国有文物的名称、年代和质地等相关信息报送市、县（市、区）人民政府文物行政主管部门。
适用语境与履行义务
-/
def check_ccd1e62d2979_27 : Rule :=
  ⟨"国家机关和国有企业、事业单位等", "国家机关和国有企业、事业单位等", "", "把收藏或者保管国有文物的名称、年代和质地等相关信息报送市、县（市、区）人民政府文物行政主管部门", .duty⟩
theorem rule_ccd1e62d2979_27 (e : Evidence) :
    review check_ccd1e62d2979_27 e = outcome check_ccd1e62d2979_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccd1e62d2979_27.context = .yes ∧ e.party check_ccd1e62d2979_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccd1e62d2979_27.action = .yes ∧ qualification check_ccd1e62d2979_27 e = .yes :=
  review_iff check_ccd1e62d2979_27 e
example : tests check_ccd1e62d2979_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十六条（节选）　住宅物业交付使用十五日前，建设单位应当与物业服务人完成物业共有部分、共用设施设备的承接查验，并签订承接查验协议。
适用语境与履行义务
-/
def check_56d1cfab6dd6_36 : Rule :=
  ⟨"住宅物业交付使用十五日前", "建设单位", "", "与物业服务人完成物业共有部分、共用设施设备的承接查验，并签订承接查验协议", .duty⟩
theorem rule_56d1cfab6dd6_36 (e : Evidence) :
    review check_56d1cfab6dd6_36 e = outcome check_56d1cfab6dd6_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_56d1cfab6dd6_36.context = .yes ∧ e.party check_56d1cfab6dd6_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56d1cfab6dd6_36.action = .yes ∧ qualification check_56d1cfab6dd6_36 e = .yes :=
  review_iff check_56d1cfab6dd6_36 e
example : tests check_56d1cfab6dd6_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
