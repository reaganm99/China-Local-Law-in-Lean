import Std

/- 《山西省创新驱动高质量发展条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
-/

namespace LocalLaw.«山西省».«本级».«山西省创新驱动高质量发展条例»

/- 原文
第九条　省人民政府应当在重点优势领域建设省实验室或者省重点实验室。
省实验室可以自主决策孵化企业投资，其自主设立的科技项目视同省科技计划项目，重点引进的人才团队纳入省重大人才工程。
符合事业单位法人条件的省实验室，可依法申请事业单位法人登记。
-/

/- 省实验室建设。重点优势领域由省人民政府建设省实验室或者省重点实验室 -/
def labConstructionSatisfied (priorityField provincialLab keyLab : Bool) : Bool :=
  !priorityField || provincialLab || keyLab

theorem priorityFieldLabRequirement (provincialLab keyLab : Bool) :
    labConstructionSatisfied true provincialLab keyLab = (provincialLab || keyLab) := rfl

example : labConstructionSatisfied true false true = true := rfl
example : labConstructionSatisfied true false false = false := rfl

/- 原文
第四十二条　省、设区的市人民政府可以依法发起设立或者参与设立创业投资引导基金，对投向种子期、初创期科技型企业的基金，可以分类设置不同比例的容错率，支持种子期、初创期科技型企业和具有良好市场前景的创新型项目。
建立健全政府性融资担保体系，支持设立融资担保基金，完善融资风险补偿机制。
-/

/- 创业投资引导基金。省或设区的市人民政府可依法发起设立或者参与设立引导基金，并对投向种子期或初创期科技型企业的基金分类设置容错率 -/
inductive FundGovernment where
  | province | cityWithDistricts | county

def mayEstablishGuidanceFund (government : FundGovernment) (lawful : Bool) : Bool :=
  match government with
  | .province | .cityWithDistricts => lawful
  | .county => false

theorem eligibleGovernmentMayEstablishFund (lawful : Bool) :
    mayEstablishGuidanceFund .province lawful = lawful ∧
    mayEstablishGuidanceFund .cityWithDistricts lawful = lawful := ⟨rfl, rfl⟩

example : mayEstablishGuidanceFund .cityWithDistricts true = true := rfl
example : mayEstablishGuidanceFund .province false = false := rfl
example : mayEstablishGuidanceFund .county true = false := rfl

end LocalLaw.«山西省».«本级».«山西省创新驱动高质量发展条例»
