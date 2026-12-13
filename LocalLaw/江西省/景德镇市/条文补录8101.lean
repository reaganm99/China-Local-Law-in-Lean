import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第十九条（节选）　对于需要挖掘城市道路可能损害既有地下管线的地下管线建设工程，地下管线工程建设单位应当与地下管线权属单位签订保护协议、制定保护措施。
与字限定与同案行为核对
-/
def check_cb9c55c4cc90_19 : Rule :=
  ⟨"对于需要挖掘城市道路可能损害既有地下管线的地下管线建设工程，地下管线工程建设单位", false, .withParty, "地下管线权属单位", "签订", "保护协议、制定保护措施"⟩
theorem rule_cb9c55c4cc90_19 (e : Evidence) :
    review check_cb9c55c4cc90_19 e = .matched ↔ confirmed check_cb9c55c4cc90_19 e :=
  matched_iff check_cb9c55c4cc90_19 e
example : tests check_cb9c55c4cc90_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
