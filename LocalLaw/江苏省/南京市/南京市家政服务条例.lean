import Std

/- 《南京市家政服务条例》
南京市人民代表大会常务委员会 · 索引公布日 2026-04-10，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
-/

namespace LocalLaw.«江苏省».«南京市».«南京市家政服务条例»

/- 原文
第十四条　家政服务人员的人格尊严受法律保护。
家政服务人员有休息和取得报酬的权利。家政服务人员的休息时间、休息补偿方式、报酬数额可以依法协商确定，并在家政服务合同、劳动合同或者服务协议中明确。
家政服务人员有权拒绝提供违反法律、法规，违背公序良俗或者可能危及人身安全、财产安全的家政服务。
-/

/- 拒绝提供家政服务的权利。违反法律法规、违背公序良俗或者可能危及人身或财产安全，任一情形都足以赋予家政服务人员拒绝权 -/
def mayRefuseDomesticService
    (unlawful contraryToPublicOrder personalRisk propertyRisk : Bool) : Prop :=
  unlawful = true ∨ contraryToPublicOrder = true ∨
    personalRisk = true ∨ propertyRisk = true

theorem property_risk_permits_refusal (unlawful morals personalRisk : Bool) :
    mayRefuseDomesticService unlawful morals personalRisk true :=
  Or.inr (Or.inr (Or.inr rfl))

example : mayRefuseDomesticService false true false false := by
  unfold mayRefuseDomesticService
  decide

example : ¬ mayRefuseDomesticService false false false false := by
  unfold mayRefuseDomesticService
  decide

/- 原文
第三十五条　家政服务机构在社区设置服务网点，其租赁场地不受用房性质限制，水电等费用按照居民价格计费。依托政府投资建设的社区综合服务设施或者场地设立家政服务网点，符合条件的，相关主体有权决定减免租赁费用。
在新建小区和老旧小区改造过程中，可以采取公建民营、委托运营等形式，通过给予运营补贴、减免房租等方式降低家政服务机构进入社区的成本。
-/

/- 政府投资设施中服务网点的租赁减免。网点依托政府投资建设的社区综合服务设施或者场地设立且符合条件时，相关主体有权决定减免租赁费用 -/
def mayDecideRentRelief
    (domesticServiceOutlet governmentFundedCommunitySite meetsConditions : Bool) : Prop :=
  domesticServiceOutlet = true ∧ governmentFundedCommunitySite = true ∧
    meetsConditions = true

theorem rent_relief_requires_government_site (outlet eligible : Bool) :
    ¬ mayDecideRentRelief outlet false eligible := by
  intro h
  cases h.2.1

example : mayDecideRentRelief true true true := by
  unfold mayDecideRentRelief
  decide

example : ¬ mayDecideRentRelief true true false := by
  unfold mayDecideRentRelief
  decide

end LocalLaw.«江苏省».«南京市».«南京市家政服务条例»
