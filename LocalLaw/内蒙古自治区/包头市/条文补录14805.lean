import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十六条（节选）　对因水资源缺乏导致功能退化的湿地，南海子湿地保护区管理机构应当协调有关部门采取措施，通过恢复自然水系或者人工调水等措施及时补水，维护湿地生态功能。
适用语境与履行义务
-/
def check_f60b14a063bb_16 : Rule :=
  ⟨"对因水资源缺乏导致功能退化的湿地", "南海子湿地保护区管理机构", "", "协调有关部门采取措施，通过恢复自然水系或者人工调水等措施及时补水，维护湿地生态功能", .duty⟩
theorem rule_f60b14a063bb_16 (e : Evidence) :
    review check_f60b14a063bb_16 e = outcome check_f60b14a063bb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f60b14a063bb_16.context = .yes ∧ e.party check_f60b14a063bb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f60b14a063bb_16.action = .yes ∧ qualification check_f60b14a063bb_16 e = .yes :=
  review_iff check_f60b14a063bb_16 e
example : tests check_f60b14a063bb_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第二十五条（节选）　学校、幼儿园周边二百米范围内和居民住宅楼（院）内不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所。
适用语境与禁止行为
-/
def check_99d6c6655cee_25 : Rule :=
  ⟨"学校、幼儿园周边二百米范围内和居民住宅楼（院）内", "学校、幼儿园周边二百米范围内和居民住宅楼（院）内", "", "设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所", .ban⟩
theorem rule_99d6c6655cee_25 (e : Evidence) :
    review check_99d6c6655cee_25 e = outcome check_99d6c6655cee_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_99d6c6655cee_25.context = .yes ∧ e.party check_99d6c6655cee_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99d6c6655cee_25.action = .yes ∧ qualification check_99d6c6655cee_25 e = .yes :=
  review_iff check_99d6c6655cee_25 e
example : tests check_99d6c6655cee_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
