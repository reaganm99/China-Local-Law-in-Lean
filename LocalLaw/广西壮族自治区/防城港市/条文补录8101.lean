import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第十七条（节选）　拒不接受处理的，城市管理主管部门应当将违法事实通知有关电信企业，
将字限定与同案行为核对
-/
def check_f2f61df2a5ee_17 : Rule :=
  ⟨"拒不接受处理的，城市管理主管部门", false, .object, "违法事实", "通知", "有关电信企业"⟩
theorem rule_f2f61df2a5ee_17 (e : Evidence) :
    review check_f2f61df2a5ee_17 e = .matched ↔ confirmed check_f2f61df2a5ee_17 e :=
  matched_iff check_f2f61df2a5ee_17 e
example : tests check_f2f61df2a5ee_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
