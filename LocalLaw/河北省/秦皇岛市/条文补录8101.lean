import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第三十七条（节选）　自建排水设施维护管理责任人应当对自建排水设施及污水预处理设施进行日常巡查、养护、维修，
对字限定与同案行为核对
-/
def check_fad214dbd945_37 : Rule :=
  ⟨"自建排水设施维护管理责任人", false, .regarding, "自建排水设施及污水预处理设施", "进行", "日常巡查、养护、维修"⟩
theorem rule_fad214dbd945_37 (e : Evidence) :
    review check_fad214dbd945_37 e = .matched ↔ confirmed check_fad214dbd945_37 e :=
  matched_iff check_fad214dbd945_37 e
example : tests check_fad214dbd945_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
