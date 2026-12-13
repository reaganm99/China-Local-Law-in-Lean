import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第十八条（节选）　临时占用城市道路期满需继续占用的，应当在期满前办理延期审批手续，
在字限定与同案行为核对
-/
def check_4af20b95db40_18 : Rule :=
  ⟨"临时占用城市道路期满需继续占用的，", false, .setting, "期满前", "办理", "延期审批手续"⟩
theorem rule_4af20b95db40_18 (e : Evidence) :
    review check_4af20b95db40_18 e = .matched ↔ confirmed check_4af20b95db40_18 e :=
  matched_iff check_4af20b95db40_18 e
example : tests check_4af20b95db40_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
