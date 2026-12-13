import Std

/- 《南宁市科技创新促进规定》
南宁市人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市科技创新促进规定»

/- 原文
第十二条　市、县（市、区）人民政府对下列科技创新平台的建设与发展按照有关规定给予资助：
（一）重点实验室、企业技术中心、工程（技术）研究中心、技术创新中心、临床医学研究中心、创新联合体等重大创新平台；
（二）科技企业孵化器、众创空间等创新创业服务平台；
（三）人才工作站、研发机构、飞地孵化器等人才飞地协同创新平台；
（四）与国内外高等院校共建的合作研究机构、产教融合基地等高层次创新平台；
（五）其他具有本市优势和特色的科技创新平台。
-/

/- 科技创新平台建设与发展的分类资助。市、县（市、区）人民政府按有关规定资助列举及符合本市优势和特色条件的平台类别 -/
inductive InnovationPlatform where
  | major | entrepreneurship | talentCollaboration | advanced
  | otherLocal (hasLocalAdvantageAndCharacteristics : Bool)

def inFundingScope (platform : InnovationPlatform) (applicableRequirementsMet : Bool) : Bool :=
  applicableRequirementsMet &&
    match platform with
    | .major | .entrepreneurship | .talentCollaboration | .advanced => true
    | .otherLocal qualifies => qualifies

theorem qualifyingLocalPlatformInFundingScope :
    inFundingScope (.otherLocal true) true = true := rfl

example : inFundingScope .entrepreneurship true = true := rfl
example : inFundingScope (.otherLocal false) true = false := rfl
example : inFundingScope .major false = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市科技创新促进规定»
