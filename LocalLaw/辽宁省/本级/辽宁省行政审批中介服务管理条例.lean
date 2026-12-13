import Std

/- 《辽宁省行政审批中介服务管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2023-11-17
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省行政审批中介服务管理条例»

/- 原文
第七条　除法律、法规、国务院决定规定的中介服务事项外，行政审批部门不得以任何形式要求申请人委托中介服务机构开展服务，提供相关中介服务材料。
除法律、法规、国务院决定明确规定的资质资格许可外，行政审批部门不得设定中介服务机构资质资格审批；不得设定区域性、行业性、部门间中介服务机构执业限制；不得通过限额管理控制中介服务机构数量、服务范围。
-/

/- 第一款。行政审批部门要求申请人委托中介服务和提供相关材料的，限于法律、法规或者国务院决定规定的事项。 -/
def barredIntermediaryRequirement (mandatory law regulation stateCouncilDecision : Prop) : Prop :=
  mandatory ∧ ¬ (law ∨ regulation ∨ stateCouncilDecision)

theorem noBasisBarsMandatoryIntermediation (mandatory law regulation decision : Prop)
    (request : mandatory) (noLaw : ¬ law) (noRegulation : ¬ regulation)
    (noDecision : ¬ decision) :
    barredIntermediaryRequirement mandatory law regulation decision :=
  ⟨request, fun basis => basis.elim noLaw (fun remaining => remaining.elim noRegulation noDecision)⟩

example : barredIntermediaryRequirement True False False False :=
  noBasisBarsMandatoryIntermediation _ _ _ _ trivial id id id

example : ¬ barredIntermediaryRequirement True False True False :=
  fun h => h.2 (Or.inr (Or.inl trivial))

/- 原文
第二十条　省、市、县人民政府应当在自贸区、开发区等各类产业聚集区推行由政府统一组织，对一定区域内土地勘测、矿产压覆、地质灾害、水土保持、能源评价、文物保护、洪水影响、地震安全性、气候可行性等事项实行区域评估。
-/

/- 全条。省、市、县人民政府在产业聚集区推行政府统一组织的区域评估。 -/
def regionalAssessmentProgram (atEligibleLevel inIndustrialCluster designatedMatter
    governmentOrganized : Prop) : Prop :=
  atEligibleLevel ∧ inIndustrialCluster ∧ designatedMatter ∧ governmentOrganized

theorem regionalAssessmentNeedsGovernmentOrganization
    (eligible cluster matter organized : Prop)
    (h : regionalAssessmentProgram eligible cluster matter organized) : organized :=
  h.2.2.2

example : regionalAssessmentProgram True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ regionalAssessmentProgram True True True False :=
  fun h => regionalAssessmentNeedsGovernmentOrganization _ _ _ _ h

end LocalLaw.«辽宁省».«本级».«辽宁省行政审批中介服务管理条例»
