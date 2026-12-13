import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四十六条（节选）　列入常务委员会会议第二次、第三次审议的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见和各方面提出的意见，对地方性法规案进行统一审议，向常务委员会会议提出修改情况报告或者审议结果报告和法规草案修改稿，对法规草案主要内容作出修改和重要的不同意见应当在修改情况报告或者审议结果报告中予以说明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_91a94061c1d1_46 : Rule :=
  ⟨"列入常务委员会会议第二次、第三次审议的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见和各方面提出的意见，对地方性法规案进行统一审议，向常务委员会会议提出修改情况报告或者审议结果报告和法规草案修改稿", "对法规草案主要内容作出修改和重要的不同意见", "", "在修改情况报告或者审议结果报告中予以说明", .duty⟩
theorem rule_91a94061c1d1_46 (e : Evidence) :
    review check_91a94061c1d1_46 e = outcome check_91a94061c1d1_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_91a94061c1d1_46.context = .yes ∧ e.party check_91a94061c1d1_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91a94061c1d1_46.action = .yes ∧ qualification check_91a94061c1d1_46 e = .yes :=
  review_iff check_91a94061c1d1_46 e
example : tests check_91a94061c1d1_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第二十一条（节选）　建设、施工单位进行工程建设和作业时，应当保证不可移动红色资源的安全性和完整性，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dc5c40e35aa3_21 : Rule :=
  ⟨"建设、施工单位进行工程建设和作业时，", "本分句依上下文确定的适用主体", "", "保证不可移动红色资源的安全性和完整性", .duty⟩
theorem rule_dc5c40e35aa3_21 (e : Evidence) :
    review check_dc5c40e35aa3_21 e = outcome check_dc5c40e35aa3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5c40e35aa3_21.context = .yes ∧ e.party check_dc5c40e35aa3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5c40e35aa3_21.action = .yes ∧ qualification check_dc5c40e35aa3_21 e = .yes :=
  review_iff check_dc5c40e35aa3_21 e
example : tests check_dc5c40e35aa3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
