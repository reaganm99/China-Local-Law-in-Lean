import Std

/- 《大连市消防条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-06-10，施行日 2021-06-10
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市消防条例»

/- 原文
第十四条　国务院住房和城乡建设主管部门规定的特殊建设工程，建设单位应当将消防设计文件报送住房和城乡建设主管部门审查，住房和城乡建设主管部门依法对审查的结果负责。
前款规定以外的其他建设工程，建设单位申请领取施工许可证或者申请批准开工报告时应当提供满足施工需要的消防设计图纸及技术资料。
-/

/- 建设工程消防设计报审与申请材料程序。特殊建设工程须报送消防设计文件审查，其他工程在申请施工许可证或者申请批准开工报告时须提供图纸及技术资料。 -/
inductive DesignFilingRequirement where
  | submitForReview | providePlansAndTechnicalMaterials | none
deriving DecidableEq

def designFilingRequirement (specialProject appliesForPermit appliesForStartReport : Bool) :
    DesignFilingRequirement :=
  if specialProject then .submitForReview
  else if appliesForPermit || appliesForStartReport then .providePlansAndTechnicalMaterials
  else .none

theorem otherProjectStartReportRequiresDocuments (appliesForPermit : Bool) :
    designFilingRequirement false appliesForPermit true = .providePlansAndTechnicalMaterials := by
  cases appliesForPermit <;> rfl

example : designFilingRequirement true false false = .submitForReview := by decide
example : designFilingRequirement false false false = .none := by decide

/- 原文
第三十七条　建筑物、场所符合建造或者改造当时的消防技术标准强制性要求，但不符合现行消防技术标准强制性要求，有下列情形之一的，消防救援机构可以责令限期改正：
属于人员密集场所且存在较高火灾风险的；
附设在其他建筑内，严重影响整个建筑消防安全的；
其他严重影响公共消防安全确需整改的。
-/

/- 消防救援机构责令限期改正的酌处条件。原符合建造或者改造时强制性要求而现不符合时，还须具有本条所列任一情形。 -/
def mayOrderCorrection (metHistoricalRequirements meetsCurrentRequirements crowdedVenue higherRisk
    withinAnotherBuilding seriousEffectOnBuilding otherSeriousPublicRiskNeedingCorrection : Bool) : Bool :=
  metHistoricalRequirements && !meetsCurrentRequirements &&
    ((crowdedVenue && higherRisk) || (withinAnotherBuilding && seriousEffectOnBuilding) ||
      otherSeriousPublicRiskNeedingCorrection)

theorem currentComplianceExcludesThisCorrectionGround
    (historical crowded risk attached affects other : Bool) :
    mayOrderCorrection historical true crowded risk attached affects other = false := by
  simp [mayOrderCorrection]

example : mayOrderCorrection true false true true false false false = true := by decide
example : mayOrderCorrection true false true false true false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市消防条例»


/- 《大连市消防条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-06-10，施行日 2021-06-10
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市消防条例».Extra36

/- 原文
第三十六条　禁止下列违反消防安全管理的行为：
公共娱乐场所、高层公共建筑使用瓶装液化气，地下建筑使用液化气作燃料；
公众聚集场所使用塑料容器贮存汽油、酒精或者使用可燃气体充填气球及其他漂浮物；
餐饮场所在餐厅内使用燃气钢瓶或者液体燃料。
-/

/- 消防安全场所禁止行为。条例在公共娱乐场所等及餐厅等场所禁止列明的危险燃料使用行为 -/
def dalianFireSafetyProhibitedConduct (publicEntertainment highRisePublicBuilding bottledLiquefiedGasUse undergroundBuilding liquefiedGasFuel diningRoom prohibitedFuelUse : Bool) : Bool :=
  ((publicEntertainment || highRisePublicBuilding) && bottledLiquefiedGasUse) || (undergroundBuilding && liquefiedGasFuel) || (diningRoom && prohibitedFuelUse)

theorem dalianFireSafetyProhibitedConductBoundary :
    dalianFireSafetyProhibitedConduct true true true true true true true = true ∧ dalianFireSafetyProhibitedConduct true true false true false true false = false := by decide

example : dalianFireSafetyProhibitedConduct true true true true true true true = true := by decide
example : dalianFireSafetyProhibitedConduct true true false true false true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市消防条例».Extra36
