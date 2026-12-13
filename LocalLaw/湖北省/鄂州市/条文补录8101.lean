import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第十六条（节选）　办理户外广告设置许可，应当向审批部门提出书面申请，
向字限定与同案行为核对
-/
def check_4cf09c1a358b_16 : Rule :=
  ⟨"办理户外广告设置许可，", false, .toward, "审批部门", "提出", "书面申请"⟩
theorem rule_4cf09c1a358b_16 (e : Evidence) :
    review check_4cf09c1a358b_16 e = .matched ↔ confirmed check_4cf09c1a358b_16 e :=
  matched_iff check_4cf09c1a358b_16 e
example : tests check_4cf09c1a358b_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
