import Std

/- 《广西壮族自治区钟乳石资源保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-03-27，施行日 2020-03-27
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区钟乳石资源保护条例»

/- 原文
第八条　因科学研究确需采集钟乳石样品的，应当持科学技术行政部门下达的科研项目相关文件材料，报采集地设区的市自然资源主管部门批准。
依照前款规定采集的钟乳石样品，不得出售。
-/

/- 科研所需钟乳石样品采集。科研确需采样时须持科技行政部门下达的项目材料并取得采集地设区的市自然资源主管部门批准；依规定采集的样品不得出售。 -/
def researchSamplingMeetsRequirements (necessary projectFiles cityApproval sold : Bool) : Bool :=
  necessary && projectFiles && cityApproval && !sold

theorem approvedResearchSamplesCannotBeSold :
    researchSamplingMeetsRequirements true true true true = false := by decide

example : researchSamplingMeetsRequirements true true true false = true := by decide
example : researchSamplingMeetsRequirements true true false false = false := by decide

/- 原文
第十二条　开发钟乳石洞穴进行旅游活动，应当具备下列条件:
（一）符合保护区规划和旅游资源开发规划；
（二）具备与钟乳石洞穴开发规模相适应的建设资金和相应的专业技术人员；
（三）有保护钟乳石资源的具体措施；
（四）法律、法规规定的其他条件。
-/

/- 钟乳石洞穴旅游开发条件。开发须符合保护区和旅游资源开发两项规划，具备与开发规模相适应的资金和相应技术人员，有具体保护措施，并满足其他法定条件。 -/
def tourDevelopmentEligible
    (reservePlan tourismPlan funding staff measures otherConditions : Bool) : Bool :=
  reservePlan && tourismPlan && funding && staff && measures && otherConditions

theorem developmentRequiresSpecificProtectionMeasures (otherConditions : Bool) :
    tourDevelopmentEligible true true true true false otherConditions = false := by rfl

example : tourDevelopmentEligible true true true true true true = true := by decide
example : tourDevelopmentEligible true false true true true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区钟乳石资源保护条例»
