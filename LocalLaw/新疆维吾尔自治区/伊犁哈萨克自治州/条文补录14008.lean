import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第十九条（节选）　州、地区、县（市）人民政府（行政公署）应当对本行政区域内年度造林绿化情况进行监督检查，
对字限定与同案行为核对
-/
def check_8b92641bdabe_19 : Rule :=
  ⟨"州、地区、县（市）人民政府（行政公署）", false, .regarding, "本行政区域内年度造林绿化情况", "进行", "监督检查"⟩
theorem rule_8b92641bdabe_19 (e : Evidence) :
    review check_8b92641bdabe_19 e = .matched ↔ confirmed check_8b92641bdabe_19 e :=
  matched_iff check_8b92641bdabe_19 e
example : tests check_8b92641bdabe_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
