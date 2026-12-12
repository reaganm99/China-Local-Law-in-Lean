import Std

/- 《宁波市院前医疗急救服务条例》
宁波市人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市院前医疗急救服务条例»

/- 原文
第五条　镇（乡）人民政府、街道办事处应当按照职责为辖区内急救点设置、相关急救设备配置等提供支持。
村（居）民委员会协助做好急救公益性宣传等相关工作。
-/

/- 基层行政机关与自治组织职责。乡镇政府和街道办对辖区且职责范围内的急救点设置及设备配置提供支持，村居委会协助公益宣传。 -/
inductive LocalActor where
  | township | subdistrict | villageCommittee | residentsCommittee

def mustSupportSetup (actor : LocalActor) (inDistrict withinDuties : Bool) : Bool :=
  match actor with
  | .township | .subdistrict => inDistrict && withinDuties
  | .villageCommittee | .residentsCommittee => false

def mustAssistPublicity (actor : LocalActor) : Bool :=
  match actor with
  | .villageCommittee | .residentsCommittee => true
  | .township | .subdistrict => false

theorem outsideDistrict (withinDuties : Bool) :
    mustSupportSetup .subdistrict false withinDuties = false := by
  rfl

example : mustSupportSetup .township true true = true := by decide
example : mustSupportSetup .township true false = false := by decide
example : mustAssistPublicity .villageCommittee = true := by decide
example : mustAssistPublicity .subdistrict = false := by decide

/- 原文
第十五条　任何单位和个人不得侵占、挪用院前医疗急救服务设施，不得擅自拆除院前医疗急救服务设施，不得擅自改变该设施的功能、用途或者妨碍其正常运行。
院前医疗急救服务设施确需拆除或者改变其功能、用途的，应当按照先建设后拆除的原则实施，且设施配置标准不得降低。
-/

/- 急救服务设施的保护与调整。确需拆除或改变功能用途时，检查先建设后拆除与配置标准不降低两项要求。另列禁止侵占、挪用、擅自拆除或改变以及妨碍运行。 -/
def compliesWithAdjustmentRequirements (genuineNeed buildBeforeRemoval standardsRetained : Bool) : Bool :=
  genuineNeed && buildBeforeRemoval && standardsRetained

def prohibitedFacilityConduct
    (occupation diversion unauthorizedRemoval unauthorizedChange obstruction : Bool) : Bool :=
  occupation || diversion || unauthorizedRemoval || unauthorizedChange || obstruction

theorem lowerStandardFails (genuineNeed buildBeforeRemoval : Bool) :
    compliesWithAdjustmentRequirements genuineNeed buildBeforeRemoval false = false := by
  simp [compliesWithAdjustmentRequirements]

example : compliesWithAdjustmentRequirements true true true = true := by decide
example : compliesWithAdjustmentRequirements true true false = false := by decide
example : prohibitedFacilityConduct false false false true false = true := by decide
example : prohibitedFacilityConduct false false false false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市院前医疗急救服务条例»
