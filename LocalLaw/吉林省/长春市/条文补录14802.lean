import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十一条（节选）　轨道交通建设单位、运营单位应当对保护区进行日常管理，
对字限定与同案行为核对
-/
def check_2ed894ca30c5_41 : Rule :=
  ⟨"轨道交通建设单位、运营单位", false, .regarding, "保护区", "进行", "日常管理"⟩
theorem rule_2ed894ca30c5_41 (e : Evidence) :
    review check_2ed894ca30c5_41 e = .matched ↔ confirmed check_2ed894ca30c5_41 e :=
  matched_iff check_2ed894ca30c5_41 e
example : tests check_2ed894ca30c5_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
