import Std

/- 《河北省人民防空工程维护与使用管理条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f5d3053611
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
-/

namespace LocalLaw.«河北省».«本级».«河北省人民防空工程维护与使用管理条例»

/- 原文
第七条　人民防空工程的维护管理经费：
（一）公用的人民防空工程由人民防空主管部门从人民防空工程维护管理费中列支，其中，县级以上人民政府的人民防空指挥工程列入同级财政预算；
（二）公用以外的人民防空工程由其所属单位负担。
平时使用的人民防空工程由使用人负担。
-/

/- 维护管理经费负担。平时使用的工程由使用人负担，其他工程区分同级财政预算、主管部门维护管理费和所属单位 -/
inductive MaintenanceCategory where
  | publicCommandAtCountyLevelOrAbove
  | otherPublic
  | nonpublic

inductive MaintenanceCostSource where
  | sameLevelBudget
  | authorityMaintenanceFunds
  | owningUnit
  | user

def maintenanceCostSource (usedInPeacetime : Bool) (category : MaintenanceCategory) :
    MaintenanceCostSource :=
  if usedInPeacetime then .user
  else match category with
    | .publicCommandAtCountyLevelOrAbove => .sameLevelBudget
    | .otherPublic => .authorityMaintenanceFunds
    | .nonpublic => .owningUnit

theorem ordinaryUseAssignsCostToUser (category : MaintenanceCategory) :
    maintenanceCostSource true category = .user := rfl

example : maintenanceCostSource true .nonpublic = .user := rfl
example : maintenanceCostSource false .nonpublic = .owningUnit := rfl
example : maintenanceCostSource false .otherPublic = .authorityMaintenanceFunds := rfl
example : maintenanceCostSource false .publicCommandAtCountyLevelOrAbove = .sameLevelBudget := rfl

/- 原文
第二十二条　对平时使用人民防空工程的使用人提供便利，并依照下列规定予以优惠：
（一）对用于平时使用的人民防空工程的投资，免缴城市基础设施配套费、城市旧区改造费；
（二）已经建成的人民防空工程增设通风、出入等孔口及地面附属设施所需的用地，人民政府可以采用划拨的方式提供土地使用权；
（三）人民防空工程内的通风、照明、排水等战备设施用电，按民用电价收费。
-/

/- 第一项投资费用优惠。用于平时使用的工程投资免缴城市基础设施配套费和城市旧区改造费 -/
inductive InvestmentFee where
  | cityInfrastructure
  | oldDistrictRenewal
  | otherFee

def investmentFeeExempt (forPeacetimeUse : Bool) (fee : InvestmentFee) : Bool :=
  forPeacetimeUse && match fee with
    | .cityInfrastructure | .oldDistrictRenewal => true
    | .otherFee => false

theorem peacetimeInvestmentExemptFromBothFees :
    investmentFeeExempt true .cityInfrastructure = true ∧
    investmentFeeExempt true .oldDistrictRenewal = true := ⟨rfl, rfl⟩

example : investmentFeeExempt true .oldDistrictRenewal = true := rfl
example : investmentFeeExempt false .cityInfrastructure = false := rfl
example : investmentFeeExempt true .otherFee = false := rfl

end LocalLaw.«河北省».«本级».«河北省人民防空工程维护与使用管理条例»
