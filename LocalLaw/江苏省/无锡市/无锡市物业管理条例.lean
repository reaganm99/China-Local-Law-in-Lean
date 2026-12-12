import Std

/- 《无锡市物业管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市物业管理条例»

/- 原文
第二十四条　新建物业项目明显分割成多个独立区域，并且配套设施设备、物业服务用房等各自独立配置的，可以确定为多个独立的物业管理区域。
已经投入使用但尚未划分物业管理区域的，由物业所在地的县级市、区物业管理行政主管部门会同街道办事处（镇人民政府）征求业主意见后确定物业管理区域，并予以公告。
-/

/- 新建物业项目分区。新建项目明显分割成多个独立区域，且配套设施设备、物业服务用房等各自独立配置时，可以确定为多个独立的物业管理区域。 -/
def mayDesignateIndependentAreas (visiblySeparate facilitiesIndependent premisesIndependent : Bool) : Bool :=
  visiblySeparate && facilitiesIndependent && premisesIndependent

theorem servicePremisesRequiredForIndependentAreas (visiblySeparate facilitiesIndependent : Bool) :
    mayDesignateIndependentAreas visiblySeparate facilitiesIndependent false = false := by
  simp [mayDesignateIndependentAreas]

example : mayDesignateIndependentAreas true true true = true := by decide
example : mayDesignateIndependentAreas true true false = false := by decide

/- 原文
第三十六条　物业服务收费应当区分不同物业的性质和特点，遵循合理、公开、服务质量和价格相符原则。
未经业主大会同意，物业服务合同约定的服务标准和收费标准不得擅自调整。
-/

/- 合同约定标准的调整。未经业主大会同意，不得擅自调整物业服务合同约定的服务标准或收费标准。模型只识别本款所禁止的调整。 -/
def prohibitedContractAdjustment (serviceChanged feeChanged ownersAssemblyConsents : Bool) : Bool :=
  (serviceChanged || feeChanged) && !ownersAssemblyConsents

theorem feeAdjustmentAloneWithoutConsentForbidden :
    prohibitedContractAdjustment false true false = true := by decide

example : prohibitedContractAdjustment true false false = true := by decide
example : prohibitedContractAdjustment false true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市物业管理条例»
