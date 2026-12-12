import Std

/- 《江苏省城乡规划条例》
江苏省人民代表大会常务委员会 · 索引公布日 2019-03-29，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省城乡规划条例»

/- 原文
第三十二条　 下列建设项目的选址意见书由省城乡规划主管部门核发：
（一）国务院及其有关部门批准或者核准的建设项目；
（二）省投资主管部门批准或者核准且位于省级以上风景名胜区内的建设项目；
（三）省投资主管部门批准或者核准且跨城市、县的建设项目。
其他建设项目的选址意见书，由城市、县城乡规划主管部门核发。
选址意见书的内容，应当包括建设项目的选址位置和下一阶段规划要求，附选址位置图。
-/

/- 建设项目选址意见书的核发层级。国务院及其有关部门批准或核准的项目由省主管部门核发，省投资主管部门批准或核准的项目在位于省级以上风景名胜区内或跨城市、县时也适用省级核发。 -/
def provincialSitingAuthority
    (stateCouncilApproved provincialInvestmentApproved scenicArea crossesCitiesOrCounties : Bool) :
    Bool :=
  stateCouncilApproved || (provincialInvestmentApproved && (scenicArea || crossesCitiesOrCounties))

theorem provincialSitingWithoutStateCouncilApproval
    (provincialInvestmentApproved scenicArea crossesCitiesOrCounties : Bool) :
    provincialSitingAuthority false provincialInvestmentApproved scenicArea crossesCitiesOrCounties =
      true ↔ provincialInvestmentApproved = true ∧
        (scenicArea = true ∨ crossesCitiesOrCounties = true) := by
  cases provincialInvestmentApproved <;> cases scenicArea <;> cases crossesCitiesOrCounties <;>
    decide

example : provincialSitingAuthority false true false true = true := by decide
example : provincialSitingAuthority false false true false = false := by decide

/- 原文
第五十四条　 除在农村集体土地上建设农村村民自建住房外，建设单位或者个人应当在施工现场醒目位置公示建设工程规划许可证样本以及经审定的建设工程设计方案总平面图、立面图，接受社会监督。法律、行政法规规定不得公开的除外。
-/

/- 施工现场公示的例外。建设单位或者个人原则上应公示建设工程规划许可证样本及经审定的总平面图、立面图。农村村民在农村集体土地上的自建住房与法律、行政法规规定不得公开的情形适用例外。 -/
def sitePostingRequired
    (ruralCollectiveLand villagersSelfBuiltHousing disclosureProhibited : Bool) : Bool :=
  !(ruralCollectiveLand && villagersSelfBuiltHousing) && !disclosureProhibited

theorem sitePostingRuralException (ruralCollectiveLand villagersSelfBuiltHousing : Bool) :
    sitePostingRequired ruralCollectiveLand villagersSelfBuiltHousing false = false ↔
      ruralCollectiveLand = true ∧ villagersSelfBuiltHousing = true := by
  cases ruralCollectiveLand <;> cases villagersSelfBuiltHousing <;> decide

example : sitePostingRequired true false false = true := by decide
example : sitePostingRequired true true false = false := by decide
example : sitePostingRequired false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省城乡规划条例»
