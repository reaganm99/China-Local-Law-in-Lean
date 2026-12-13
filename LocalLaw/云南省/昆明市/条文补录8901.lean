import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第二十四条（节选）　违反本条例第十三条第三款规定的，由教育行政主管部门会同城乡规划、建设、国土资源等相关行政主管部门责令限期改正；
责令限期改正事项核对
-/
def check_2bcc2f292a39_24 : Rule :=
  ⟨"违反本条例第十三条第三款规定的", "教育行政主管部门会同城乡规划、建设、国土资源等相关行政主管部门", "改正", .deadline⟩
theorem rule_2bcc2f292a39_24 (e : Evidence) :
    review check_2bcc2f292a39_24 e = .matched ↔ confirmed check_2bcc2f292a39_24 e :=
  matched_iff check_2bcc2f292a39_24 e
example : tests check_2bcc2f292a39_24 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第四十九条（节选）　从事科学技术活动违反科学技术活动管理规范的，由有关主管部门责令限期改正，
责令限期改正事项核对
-/
def check_9a320f1e1525_49 : Rule :=
  ⟨"从事科学技术活动违反科学技术活动管理规范的", "有关主管部门", "改正", .deadline⟩
theorem rule_9a320f1e1525_49 (e : Evidence) :
    review check_9a320f1e1525_49 e = .matched ↔ confirmed check_9a320f1e1525_49 e :=
  matched_iff check_9a320f1e1525_49 e
example : tests check_9a320f1e1525_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
