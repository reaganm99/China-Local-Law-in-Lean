import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第二十条（节选）　森林抚育和人工林等其他林木需要更新采伐，应当向区（县）级以上林业主管部门提出申请，
向字限定与同案行为核对
-/
def check_25ff0a544b86_20 : Rule :=
  ⟨"森林抚育和人工林等其他林木需要更新采伐，", false, .toward, "区（县）级以上林业主管部门", "提出", "申请"⟩
theorem rule_25ff0a544b86_20 (e : Evidence) :
    review check_25ff0a544b86_20 e = .matched ↔ confirmed check_25ff0a544b86_20 e :=
  matched_iff check_25ff0a544b86_20 e
example : tests check_25ff0a544b86_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
