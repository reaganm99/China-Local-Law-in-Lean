import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十六条（节选）　轨道交通出入口、通风亭和冷却塔等设施应当与周边环境相协调；
与字限定与同案行为核对
-/
def check_2472ad7ec116_16 : Rule :=
  ⟨"轨道交通出入口、通风亭和冷却塔等设施", false, .withParty, "周边环境", "相协调", ""⟩
theorem rule_2472ad7ec116_16 (e : Evidence) :
    review check_2472ad7ec116_16 e = .matched ↔ confirmed check_2472ad7ec116_16 e :=
  matched_iff check_2472ad7ec116_16 e
example : tests check_2472ad7ec116_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
