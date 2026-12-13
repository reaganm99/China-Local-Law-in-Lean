import Std

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2020-03-31，施行日 2020-03-31
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国野生动物保护法》办法»

/- 原文
第十五条　禁止在相关自然保护区域建设法律法规规定不得建设的项目。兴建工业、民用设施或采石、开矿的，环境影响评价文件的审批部门在审批时，涉及国家和省重点保护野生动物的，按《野生动物保护法》相关规定执行。
-/

/- 环境影响评价审批。工业、民用设施及采石、开矿项目在环评审批涉及国家或省重点保护野生动物时按上位法相关规定执行 -/
def appliesWildlifeReview (listedProject reviewing nationalProtected provincialProtected : Bool) : Bool :=
  listedProject && reviewing && (nationalProtected || provincialProtected)

theorem provincialProtectedReview :
    appliesWildlifeReview true true false true = true := rfl

example : appliesWildlifeReview true true true false = true := rfl
example : appliesWildlifeReview true false true true = false := rfl
example : appliesWildlifeReview false true true true = false := rfl

/- 原文
第三十六条　从省外引进的非国家重点保护的野生动物及其制品，应当经县级野生动物保护主管部门核准，其野生动物及其制品的保护和管理适用于本实施办法。
-/

/- 引进事项核准。从省外引进非国家重点保护野生动物或其制品须经县级野生动物保护主管部门核准 -/
def introductionApprovalMet
    (fromOutside coveredObject nationallyProtected countyApproved : Bool) : Bool :=
  !(fromOutside && coveredObject && !nationallyProtected) || countyApproved

theorem outsideIntroductionNeedsApproval :
    introductionApprovalMet true true false false = false := rfl

example : introductionApprovalMet true true false true = true := rfl
example : introductionApprovalMet false true false false = true := rfl
example : introductionApprovalMet true true true false = true := rfl

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国野生动物保护法》办法»
