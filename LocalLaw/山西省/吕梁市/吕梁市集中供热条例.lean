import Std

/- 《吕梁市集中供热条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2023-09-26，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市集中供热条例»

/- 原文
第二十二条　集中供热期内，在室外温度不低于供热系统最低设计温度且建筑围护结构符合当时供热设计规范标准和室内供热系统正常运行条件下，供热单位应当保证住宅热用户卧室、起居室的室温不低于18℃；其他部位的室温应当符合国家住宅设计规范的温度要求。供用热合同另有约定的，从其约定。
非住宅热用户的室内温度标准，由供用热双方通过合同约定。
-/

/- 住宅卧室和起居室的法定默认温度。供热期内满足室外、围护和运行条件，且合同无另约时，默认下限为18℃ -/
def defaultHeatingMinimumApplies (heatingSeason : Bool) (outside designMinimum : Int)
    (envelopeCompliant systemNormal differentContractTerm : Bool) : Prop :=
  heatingSeason = true ∧ designMinimum ≤ outside ∧ envelopeCompliant = true ∧
    systemNormal = true ∧ differentContractTerm = false

def missesDefaultHeatingMinimum (heatingSeason : Bool) (outside designMinimum : Int)
    (envelopeCompliant systemNormal differentContractTerm : Bool) (inside : Int) : Prop :=
  defaultHeatingMinimumApplies heatingSeason outside designMinimum envelopeCompliant
    systemNormal differentContractTerm ∧ inside < 18

theorem belowDefaultHeatingMinimum (season : Bool) (outside designMinimum inside : Int)
    (envelope normal contract : Bool)
    (conditions : defaultHeatingMinimumApplies season outside designMinimum envelope normal contract)
    (cold : inside < 18) :
    missesDefaultHeatingMinimum season outside designMinimum envelope normal contract inside :=
  ⟨conditions, cold⟩

example : missesDefaultHeatingMinimum true (-10) (-10) true true false 17 := by
  unfold missesDefaultHeatingMinimum defaultHeatingMinimumApplies
  decide

example : ¬ missesDefaultHeatingMinimum true (-10) (-10) true true false 18 := by
  unfold missesDefaultHeatingMinimum defaultHeatingMinimumApplies
  decide

example : ¬ missesDefaultHeatingMinimum true (-10) (-10) true true true 17 := by
  unfold missesDefaultHeatingMinimum defaultHeatingMinimumApplies
  decide

/- 原文
第三十九条　供热设施的维修、养护、更新、改造责任，按下列规定划分：
（一）热源厂区外至建筑区划外之间的集中供热设施，由供热单位负责；
（二）建筑区划内二次加压设施由供热单位负责，其他供热配套设施保修期内由建设单位负责，保修期外由全体业主负责。
（三）住宅热用户入户阀门以内的供热设施由热用户负责。
非住宅热用户供热设施的维护和管理由供用热双方通过合同约定。
-/

/- 按设施类别划分责任。区划内其他供热配套设施的责任在保修期结束后由建设单位转为全体业主 -/
inductive HeatingFacility where
  | exteriorNetwork | secondaryPressurization | otherShared (underWarranty : Bool)
  | residentialInsideValve | nonResidential
  deriving DecidableEq

inductive FacilityAssignee where
  | heatingSupplier | constructionEntity | allOwners | heatUser | byContract
  deriving DecidableEq

def facilityAssignee : HeatingFacility → FacilityAssignee
  | .exteriorNetwork | .secondaryPressurization => .heatingSupplier
  | .otherShared true => .constructionEntity
  | .otherShared false => .allOwners
  | .residentialInsideValve => .heatUser
  | .nonResidential => .byContract

theorem sharedFacilityWarrantyChangesAssignee :
    facilityAssignee (.otherShared true) ≠ facilityAssignee (.otherShared false) := by decide

example : facilityAssignee (.otherShared false) = .allOwners := rfl
example : facilityAssignee (.otherShared true) ≠ .allOwners := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市集中供热条例»
