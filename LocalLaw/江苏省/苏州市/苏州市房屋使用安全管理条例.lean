import Std

/- 《苏州市房屋使用安全管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2018-08-06，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市房屋使用安全管理条例»

/- 原文
第十三条　建设单位应当按照有关法律、法规的规定以及合同的约定，承担保修期间房屋质量缺陷的保修和治理责任，但因使用不当、不可抗力、第三方侵权行为造成的损坏除外。
房屋的勘察、设计、施工、监理等单位应当按照有关法律、法规的规定以及与建设单位所签订合同的约定承担相应责任。
-/

/- 保修期间房屋质量缺陷的建设单位责任。保修期间的房屋质量缺陷原则上由建设单位依规定和约定保修、治理，使用不当、不可抗力或第三方侵权造成的损坏除外。 -/
def developerWarrantyRequired (inWarranty qualityDefect misuse forceMajeure thirdPartyTort : Bool) : Bool :=
  inWarranty && qualityDefect && !(misuse || forceMajeure || thirdPartyTort)

theorem warrantyExcludedWhenDamageHasExceptedCause (inWarranty qualityDefect misuse forceMajeure thirdPartyTort : Bool)
    (excepted : (misuse || forceMajeure || thirdPartyTort) = true) :
    developerWarrantyRequired inWarranty qualityDefect misuse forceMajeure thirdPartyTort = false := by
  simp [developerWarrantyRequired, excepted]

example : developerWarrantyRequired true true false false false = true := by decide
example : developerWarrantyRequired true true false false true = false := by decide
example : developerWarrantyRequired false true false false false = false := by decide

/- 原文
第十五条　不需要申领建筑工程施工许可证的房屋结构改造，禁止拆改房屋的基础、墙、柱、主梁及屋架等主要承重构件，或者超过房屋原设计承载力增加荷载。
-/

/- 无需施工许可证的房屋结构改造。无需申领施工许可证的房屋结构改造禁止拆改主要承重构件或超过原设计承载力增加荷载。 -/
def permitExemptAlterationProhibited (permitExempt changesPrimaryLoadBearingPart exceedsOriginalCapacity : Bool) : Bool :=
  permitExempt && (changesPrimaryLoadBearingPart || exceedsOriginalCapacity)

theorem unlicensedPermitExemptAlterationProhibitedForStructuralRisk (changesPrimaryLoadBearingPart exceedsOriginalCapacity : Bool)
    (risk : (changesPrimaryLoadBearingPart || exceedsOriginalCapacity) = true) :
    permitExemptAlterationProhibited true changesPrimaryLoadBearingPart exceedsOriginalCapacity = true := by
  simp [permitExemptAlterationProhibited, risk]

example : permitExemptAlterationProhibited true true false = true := by decide
example : permitExemptAlterationProhibited true false true = true := by decide
example : permitExemptAlterationProhibited true false false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市房屋使用安全管理条例»


/- 《苏州市房屋使用安全管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2018-08-06，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市房屋使用安全管理条例».Extra24

/- 原文
第二十四条　使用建筑幕墙或者外墙外保温系统的房屋，房屋使用安全责任人应当加强对建筑幕墙或者外墙外保温系统的安全检查和维修、养护，发现建筑幕墙或者外墙外保温系统存在破损、脱落等安全隐患的，应当采取相应防护措施。
-/

/- 全文。责任人检查维修养护幕墙外保温，发现隐患采取防护措施。 -/
def exteriorBuildingDuty24 (responsiblePerson curtainWall externalInsulation inspectsMaintains hazardsFound protectionTaken : Bool) : Bool := responsiblePerson && (curtainWall || externalInsulation) && (inspectsMaintains && (!hazardsFound || protectionTaken))
theorem exteriorBuildingDuty24Positive : exteriorBuildingDuty24 true false true true true true = true := rfl
example : exteriorBuildingDuty24 true false true true true true = true := rfl
example : exteriorBuildingDuty24 true false true true true false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市房屋使用安全管理条例».Extra24
