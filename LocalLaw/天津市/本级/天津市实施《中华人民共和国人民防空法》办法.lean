import Std

/- 《天津市实施《中华人民共和国人民防空法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国人民防空法》办法»

/- 原文
第七条　市和区人民政府应当把人民防空经费列入本级财政预算，并根据人民防空建设需要和国民经济发展水平增长，进行相应调整。
依法承担人民防空任务的组织，应当按照国家和本市的有关规定负担相应的人民防空费用。
人民防空主管部门对人民防空经费，必须专款专用，并接受财政和审计部门的监督。
-/

/- 第七条第三款经费使用和监督。人民防空主管部门应将人民防空经费专款专用，并接受财政部门和审计部门监督。 -/
def meetsFundControls
    (dedicatedUse fiscalOversight auditOversight : Bool) : Bool :=
  dedicatedUse && fiscalOversight && auditOversight

theorem missingAuditOversightFails (dedicatedUse fiscalOversight : Bool) :
    meetsFundControls dedicatedUse fiscalOversight false = false := by
  simp [meetsFundControls]

example : meetsFundControls true true true = true := by decide
example : meetsFundControls true true false = false := by decide
example : meetsFundControls false true true = false := by decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国人民防空法》办法»


/- 《天津市实施《中华人民共和国人民防空法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国人民防空法》办法».Extra1

/- 原文
第一条　为了贯彻实施《中华人民共和国人民防空法》，结合本市实际情况，制定本办法。
-/

/- 制定目的与地方情况。贯彻人防法并结合天津实际 -/
def tianjinCivilDefenseLawImplementation (implementsNationalCivilDefenseLaw reflectsTianjinCircumstances : Bool) : Bool :=
  implementsNationalCivilDefenseLaw && reflectsTianjinCircumstances

theorem tianjinCivilDefenseLawImplementationBoundary :
    tianjinCivilDefenseLawImplementation true true = true ∧ tianjinCivilDefenseLawImplementation true false = false := by decide

example : tianjinCivilDefenseLawImplementation true true = true := by decide
example : tianjinCivilDefenseLawImplementation true false = false := by decide

/- 原文
第三条　市和区人民政府应当把人民防空建设纳入国民经济和社会发展计划，保证人民防空建设与经济建设协调发展，与城市建设相结合。
-/

/- 市区政府将人防建设纳入发展计划。纳入国民经济社会发展计划并同城市经济建设协同 -/
def civilDefenseEconomicDevelopmentPlanning (municipalOrDistrictGovernment includedInEconomicSocialPlan coordinatedCityAndEconomicDevelopment : Bool) : Bool :=
  municipalOrDistrictGovernment && includedInEconomicSocialPlan && coordinatedCityAndEconomicDevelopment

theorem civilDefenseEconomicDevelopmentPlanningBoundary :
    civilDefenseEconomicDevelopmentPlanning true true true = true ∧ civilDefenseEconomicDevelopmentPlanning true true false = false := by decide

example : civilDefenseEconomicDevelopmentPlanning true true true = true := by decide
example : civilDefenseEconomicDevelopmentPlanning true true false = false := by decide

/- 原文
第八条　鼓励、支持单位和个人投资建设人民防空工程。单位和个人投资建设人民防空工程的，享受国家和本市规定的税收优惠待遇。
人民防空设施的建设和使用，在用电、给排水、城市公共服务等收费方面，享受国家和本市规定的优惠待遇。
-/

/- 依法享受投资税收及设施收费优惠。投资人防工程的单位个人享税收优惠，设施建设使用享相关收费优惠 -/
def civilDefensePublicFeeBenefits (statutoryBenefitTerms unitOrIndividualInvestor taxPreference facilityConstructionOrUse publicServiceFeePreference : Bool) : Bool :=
  statutoryBenefitTerms && ((unitOrIndividualInvestor && taxPreference) || (facilityConstructionOrUse && publicServiceFeePreference))

theorem civilDefensePublicFeeBenefitsBoundary :
    civilDefensePublicFeeBenefits true true true true true = true ∧ civilDefensePublicFeeBenefits false true true true true = false := by decide

example : civilDefensePublicFeeBenefits true true true true true = true := by decide
example : civilDefensePublicFeeBenefits false true true true true = false := by decide

/- 原文
第十二条　城市地下铁路、隧道和供水、供电、供气、供热、排水、通讯等地下管网的建设，在满足平时生产、生活前提下，应当兼顾人民防空的需要。
城市广场、绿地、公园、文化、体育等公共场所，应当根据人民防空的需要，修建人民防空设施。
-/

/- 地下工程和公共空间规划义务。城市地下工程平时功能前提下兼顾人防，条列公共空间根据法定需要设置设施 -/
def civilDefensePlanningConsiderations (listedUndergroundProject everydayNeedsMet considersCivilDefense listedPublicSpace statutoryNeed civilDefenseProvision : Bool) : Bool :=
  (listedUndergroundProject && everydayNeedsMet && considersCivilDefense) || (listedPublicSpace && statutoryNeed && civilDefenseProvision)

theorem civilDefensePlanningConsiderationsBoundary :
    civilDefensePlanningConsiderations true true true true true true = true ∧ civilDefensePlanningConsiderations true true false true true false = false := by decide

example : civilDefensePlanningConsiderations true true true true true true = true := by decide
example : civilDefensePlanningConsiderations true true false true true false = false := by decide

/- 原文
第十六条　在城区和建制镇、独立工业区以及重要经济目标区新建、翻建民用建筑的，应当按照下列规定修建防空地下室，并应当与批准建设的地面建筑同时竣工验收：
（一）十层以上或者基础挖掘深度超过三米的，必须修建与建筑物首层同等建筑面积和相应等级的防空地下室；
（二）九层以下的，按照一次性规划地上建筑物总面积的百分之四至百分之五，修建相应等级的防空地下室。
因地形、地质、施工条件等特殊情况，或者应当修建防空地下室的面积小于地面首层建筑面积不能修建防空地下室的，按照有关规定交纳易地建设费。
临时民用建筑或者一次性规划建筑面积在两千平方米以下的，免建防空地下室或者免交易地建设费。
-/

/- 民用建筑免建或免缴易地建设费的面积边界。临时民用建筑或一次性规划面积在两千平方米以下的，免建或免缴；本办法以下包括本数 -/
def civilDefenseBasementExemption
    (civilBuilding temporary : Bool) (oneTimePlannedAreaSqM : Nat) : Bool :=
  civilBuilding && (temporary || decide (oneTimePlannedAreaSqM ≤ 2000))

theorem civilDefenseFeeExemptionAreaBoundary :
    civilDefenseBasementExemption true false 2000 = true ∧
    civilDefenseBasementExemption true false 2001 = false := by decide

example : civilDefenseBasementExemption true true 2001 = true := by decide
example : civilDefenseBasementExemption false true 1000 = false := by decide

/- 原文
第三十六条　本办法所称人民防空设施，是指人民防空工程及其配套的孔口、口部伪装房和人民防空通信、警报等设施。
本办法所称以上、以下，均包含本数在内。
-/

/- 以上以下包含本数的解释。本办法中的以上以下均包含本数 -/
def civilDefenseNumericTermsInclusive (above : Bool) (value boundary : Nat) : Bool :=
  if above then decide (value ≥ boundary) else decide (value ≤ boundary)

theorem civilDefenseNumericTermsInclusiveBoundary (n : Nat) :
    civilDefenseNumericTermsInclusive true n n = true ∧ civilDefenseNumericTermsInclusive false n n = true := by
  simp [civilDefenseNumericTermsInclusive]

example : civilDefenseNumericTermsInclusive true 5 5 = true := by decide
example : civilDefenseNumericTermsInclusive true 4 5 = false := by decide
example : civilDefenseNumericTermsInclusive false 5 5 = true := by decide
example : civilDefenseNumericTermsInclusive false 6 5 = false := by decide

/- 原文
第三十七条　天津经济技术开发区、天津港保税区、天津新技术产业园区的管理机构，负责所辖区域的人民防空工作。
-/

/- 列明园区管理机构的属地职责。天津经开区港保税区新技术产业园区管理机关负责各自区域人防工作 -/
def developmentZoneCivilDefenseResponsibility (economicDevelopmentZoneAuthority portFreeTradeZoneAuthority newTechnologyZoneAuthority withinItsJurisdiction : Bool) : Bool :=
  (economicDevelopmentZoneAuthority || portFreeTradeZoneAuthority || newTechnologyZoneAuthority) && withinItsJurisdiction

theorem developmentZoneCivilDefenseResponsibilityBoundary :
    developmentZoneCivilDefenseResponsibility true true true true = true ∧ developmentZoneCivilDefenseResponsibility true true true false = false := by decide

example : developmentZoneCivilDefenseResponsibility true true true true = true := by decide
example : developmentZoneCivilDefenseResponsibility true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国人民防空法》办法».Extra1
