import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三十八条（节选）　成年公民有劝阻、制止未成年人不良行为的责任，发现离家出走或者夜不归宿的未成年人，应当在能力范围内采取必要的保护措施。
在字限定与同案行为核对
-/
def check_89d8fa268aac_38 : Rule :=
  ⟨"成年公民有劝阻、制止未成年人不良行为的责任，发现离家出走或者夜不归宿的未成年人，", false, .setting, "能力范围内", "采取", "必要的保护措施"⟩
theorem rule_89d8fa268aac_38 (e : Evidence) :
    review check_89d8fa268aac_38 e = .matched ↔ confirmed check_89d8fa268aac_38 e :=
  matched_iff check_89d8fa268aac_38 e
example : tests check_89d8fa268aac_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
