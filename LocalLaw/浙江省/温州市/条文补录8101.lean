import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十八条（节选）　非公有制经济组织应当为工会提供必要的活动条件。
为字限定与同案行为核对
-/
def check_9fe79acee7f5_38 : Rule :=
  ⟨"非公有制经济组织", false, .forParty, "工会", "提供", "必要的活动条件"⟩
theorem rule_9fe79acee7f5_38 (e : Evidence) :
    review check_9fe79acee7f5_38 e = .matched ↔ confirmed check_9fe79acee7f5_38 e :=
  matched_iff check_9fe79acee7f5_38 e
example : tests check_9fe79acee7f5_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第四条（节选）　市、县(市、区)人民政府应当将全民阅读促进工作纳入本级国民经济和社会发展规划,将全民阅读设施建设纳入国土空间规划,将全民阅读公共服务经费纳入本级财政预算,完善全民阅读服务保障体系。
将字限定与同案行为核对
-/
def check_880459fb8959_4 : Rule :=
  ⟨"市、县(市、区)人民政府", false, .object, "全民阅读促进工作", "纳入", "本级国民经济和社会发展规划,将全民阅读设施建设纳入国土空间规划,将全民阅读公共服务经费纳入本级财政预算,完善全民阅读服务保障体系"⟩
theorem rule_880459fb8959_4 (e : Evidence) :
    review check_880459fb8959_4 e = .matched ↔ confirmed check_880459fb8959_4 e :=
  matched_iff check_880459fb8959_4 e
example : tests check_880459fb8959_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
