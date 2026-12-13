import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十二条（节选）　市、库区周边县（市）住房和城乡建设行政主管部门应当在指导村镇建设中，督促严格落实国土空间规划及库区周边用途管制相关要求，配合相关部门促进库区周边与泾河流域生态环境共建共保、基础设施互联互通。
适用语境与履行义务
-/
def check_02bd70752234_12 : Rule :=
  ⟨"市、库区周边县（市）住房和城乡建设行政主管部门", "市、库区周边县（市）住房和城乡建设行政主管部门", "", "在指导村镇建设中，督促严格落实国土空间规划及库区周边用途管制相关要求，配合相关部门促进库区周边与泾河流域生态环境共建共保、基础设施互联互通", .duty⟩
theorem rule_02bd70752234_12 (e : Evidence) :
    review check_02bd70752234_12 e = outcome check_02bd70752234_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_02bd70752234_12.context = .yes ∧ e.party check_02bd70752234_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02bd70752234_12.action = .yes ∧ qualification check_02bd70752234_12 e = .yes :=
  review_iff check_02bd70752234_12 e
example : tests check_02bd70752234_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第二十一条（节选）　校园周边机关、企业事业单位、社会团体以及其他组织，应当对本单位的人员进行道路交通安全教育。
适用语境与履行义务
-/
def check_c9327c69fa52_21 : Rule :=
  ⟨"校园周边机关、企业事业单位、社会团体以及其他组织", "校园周边机关、企业事业单位、社会团体以及其他组织", "", "对本单位的人员进行道路交通安全教育", .duty⟩
theorem rule_c9327c69fa52_21 (e : Evidence) :
    review check_c9327c69fa52_21 e = outcome check_c9327c69fa52_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9327c69fa52_21.context = .yes ∧ e.party check_c9327c69fa52_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9327c69fa52_21.action = .yes ∧ qualification check_c9327c69fa52_21 e = .yes :=
  review_iff check_c9327c69fa52_21 e
example : tests check_c9327c69fa52_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第十七条（节选）　期满后继续饲养的，养犬人应当在登记证有效期届满前三十日内，办理养犬延续手续。
适用语境与履行义务
-/
def check_8c3326efec32_17 : Rule :=
  ⟨"期满后继续饲养的", "养犬人", "", "在登记证有效期届满前三十日内，办理养犬延续手续", .duty⟩
theorem rule_8c3326efec32_17 (e : Evidence) :
    review check_8c3326efec32_17 e = outcome check_8c3326efec32_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3326efec32_17.context = .yes ∧ e.party check_8c3326efec32_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3326efec32_17.action = .yes ∧ qualification check_8c3326efec32_17 e = .yes :=
  review_iff check_8c3326efec32_17 e
example : tests check_8c3326efec32_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
