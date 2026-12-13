import Std

/- 《东营市危险废物管理条例》
东营市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
-/

namespace LocalLaw.«山东省».«东营市».«东营市危险废物管理条例»

/- 原文
第一条　为了加强危险废物管理，防治环境污染，保障公众健康，维护生态安全，推进生态文明建设，服务和保障黄河流域生态保护和高质量发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的管理和环境保护。加强危险废物管理并防治环境污染属于立法目的 -/
def wasteGovernancePurpose (strengthensWasteManagement preventsPollution : Bool) : Bool :=
  strengthensWasteManagement && preventsPollution

theorem wasteGovernancePurposeExample : wasteGovernancePurpose true true = true := by decide

example : wasteGovernancePurpose true true ≠ false := by decide
example : wasteGovernancePurpose true false = false := by decide

/- 原文
第二条　本市行政区域内危险废物的监督管理和污染防治，适用本条例。法律、法规对危险废物的监督管理和污染防治另有规定的，从其规定。
本条例所称危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的固体废物，包括固态、半固态、液态和置于容器中的气态废物。
-/

/- 地域适用与另有规定。在本市的监督管理或污染防治事项适用本条例，但法律、法规另有规定的从其规定 -/
def localWasteRuleApplies (inCity oversight pollutionPrevention specialProvision : Bool) : Bool :=
  inCity && (oversight || pollutionPrevention) && !specialProvision

theorem localWasteRuleAppliesExample : localWasteRuleApplies true false true false = true := by decide

example : localWasteRuleApplies true false true false ≠ false := by decide
example : localWasteRuleApplies true false true true = false := by decide

/- 原文
第三条　危险废物的监督管理和污染防治应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责，遵循减量化、资源化、无害化的原则，加强产生、收集、贮存、运输、利用、处置等全过程管控。
-/

/- 全过程管控的首尾环节。全过程管控包括产生和处置 -/
def coversWasteControlEndpoints (generation disposal : Bool) : Bool :=
  generation && disposal

theorem coversWasteControlEndpointsExample : coversWasteControlEndpoints true true = true := by decide

example : coversWasteControlEndpoints true true ≠ false := by decide
example : coversWasteControlEndpoints true false = false := by decide

/- 原文
第六条　市、县（区）人民政府应当坚持绿色发展理念，合理调整产业结构、能源结构，全面推行清洁生产，发展循环经济，实施危险废物全过程管控，降低危险废物对生态环境的影响，推动“无废城市”建设。
-/

/- 市县政府全过程管控及无废城市建设。市、县区政府的工作包括全过程管控和推动无废城市建设 -/
def localWasteGovernanceMeasures (wholeProcessControl promotesWasteFreeCity : Bool) : Bool :=
  wholeProcessControl && promotesWasteFreeCity

theorem localWasteGovernanceMeasuresExample : localWasteGovernanceMeasures true true = true := by decide

example : localWasteGovernanceMeasures true true ≠ false := by decide
example : localWasteGovernanceMeasures false true = false := by decide

/- 原文
第十二条　市生态环境主管部门应当会同发展改革、工业和信息化、公安、住房和城乡建设管理、交通运输、农业农村、卫生健康、大数据等部门建立本市危险废物全过程管理系统，在重点环节和关键节点推行应用电子地磅、视频监控、电子标签等集成智能手段，实现危险废物产生、收集、贮存、转移、利用、处置的全过程监控和信息化追溯。
-/

/- 联合建立管理系统。市生态环境主管部门应会同有关部门建立本市危险废物全过程管理系统 -/
def jointSystemEstablishment (municipalEnvironmentLead coordinatesDepartments : Bool) : Bool :=
  municipalEnvironmentLead && coordinatesDepartments

theorem jointSystemEstablishmentExample : jointSystemEstablishment true true = true := by decide

example : jointSystemEstablishment true true ≠ false := by decide
example : jointSystemEstablishment true false = false := by decide

/- 原文
第十四条　建设对生态环境有影响的产生、贮存、利用、处置危险废物的项目，应当依法进行生态环境影响评价。
建设项目中的危险废物污染防治设施，应当与主体工程同时设计、同时施工、同时投产使用。危险废物污染防治设施应当符合经批准的生态环境影响报告书、生态环境影响报告表的要求，不得擅自拆除或者闲置。
-/

/- 污染防治设施三同时。设施和主体工程须同时设计、施工并投产使用 -/
def facilitiesSynchronised (design construction commissioning : Bool) : Bool :=
  design && construction && commissioning

theorem facilitiesSynchronisedExample : facilitiesSynchronised true true true = true := by decide

example : facilitiesSynchronised true true true ≠ false := by decide
example : facilitiesSynchronised true true false = false := by decide

/- 原文
第二十八条　道路危险化学品运输企业或者单位，应当选择符合条件的机构对常压罐体进行清洗（置换）作业。
常压罐体清洗场所的运营管理单位，应当选用先进的清洁生产和密闭化工艺，将污染物集中收集、规范处理，不得将不符合排放标准的清洗废水或者残液、残渣等污染物倾倒、排放。
-/

/- 清洗机构选择。道路危险化学品运输企业或单位须选择符合条件的常压罐体清洗机构 -/
def qualifiedCleaningProvider (roadHazardousGoodsOperator providerQualified : Bool) : Bool :=
  !roadHazardousGoodsOperator || providerQualified

theorem qualifiedCleaningProviderExample : qualifiedCleaningProvider true true = true := by decide

example : qualifiedCleaningProvider true true ≠ false := by decide
example : qualifiedCleaningProvider true false = false := by decide

/- 原文
第三十条　船舶污染物接收单位接收船舶产生的危险废物，或者贮存过程中产生危险废物的，按照危险废物产生单位管理。
-/

/- 船舶污染物接收单位归类。接收船舶危险废物或在贮存中产生危险废物的接收单位按危险废物产生单位管理 -/
def receiverManagedAsGenerator (receivingUnit acceptsShipHazardousWaste generatesDuringStorage : Bool) : Bool :=
  receivingUnit && (acceptsShipHazardousWaste || generatesDuringStorage)

theorem receiverManagedAsGeneratorExample : receiverManagedAsGenerator true false true = true := by decide

example : receiverManagedAsGenerator true false true ≠ false := by decide
example : receiverManagedAsGenerator true false false = false := by decide

/- 原文
第三十二条　乡镇人民政府、街道办事处应当按照职责开展日常巡查，发现涉及危险废物问题的，及时向生态环境、公安等有关部门报告。
-/

/- 日常巡查中的及时报告。乡镇政府与街道办事处发现涉及危险废物的问题须及时向有关部门报告 -/
def inspectionReportingSatisfied (localInspectionBody discoveredIssue promptlyReportedToRelevantDepartment : Bool) : Bool :=
  !(localInspectionBody && discoveredIssue) || promptlyReportedToRelevantDepartment

theorem inspectionReportingSatisfiedExample : inspectionReportingSatisfied true true true = true := by decide

example : inspectionReportingSatisfied true true true ≠ false := by decide
example : inspectionReportingSatisfied true true false = false := by decide

/- 原文
第三十三条　涉及危险废物的非法填埋场地的治理，由市、县（区）人民政府负责组织实施。有明确责任人的，由相关责任人负责处置，并承担产生的费用；相关责任人拒不处置的，由市、县（区）人民政府负责组织处置，相应的处置费用依法向责任人追偿。无法确定责任人的，处置费用由市、县（区）人民政府承担。
-/

/- 非法填埋场地处置费用追偿。明确责任人拒不处置时，政府组织处置，处置费用依法向责任人追偿 -/
def remediationCostRecovery (responsiblePartyKnown refusedDisposal governmentOrganisesDisposal : Bool) : Bool :=
  responsiblePartyKnown && refusedDisposal && governmentOrganisesDisposal

theorem remediationCostRecoveryExample : remediationCostRecovery true true true = true := by decide

example : remediationCostRecovery true true true ≠ false := by decide
example : remediationCostRecovery false true true = false := by decide

/- 原文
第三十五条　违反本条例规定，生态环境主管部门和其他负有危险废物污染防治监督管理职责的部门，在危险废物污染防治工作中，滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级人民政府有关部门责令改正，对负有责任的领导人员和直接责任人员依法给予处分。
-/

/- 有关部门违法的责令改正。监管部门在污染防治工作中滥用职权、玩忽职守或者徇私舞弊的，应责令改正 -/
def correctiveOrderTriggered (oversightDepartment inPollutionPreventionWork abuse neglect favouritism : Bool) : Bool :=
  oversightDepartment && inPollutionPreventionWork && (abuse || neglect || favouritism)

theorem correctiveOrderTriggeredExample : correctiveOrderTriggered true true false true false = true := by decide

example : correctiveOrderTriggered true true false true false ≠ false := by decide
example : correctiveOrderTriggered true false true true true = false := by decide

/- 原文
第三十八条　本条例中高风险危险废物主要包括以下几类：
（一）常温常压下易燃易爆的危险废物；
（二）含有剧毒化学品的危险废物；
（三）含有砷、汞、铅、镉、铬以及铊、锑等重金属的危险废物，不包括含汞灯管、含汞开关、含汞温度计、未拆解的废铅蓄电池；
（四）腐蚀性危险废物；
（五）反应性危险废物；
（六）按照相关法律法规标准应当纳入高风险危险废物管理的其他废物。
前款所称含有剧毒化学品、重金属的危险废物，是指按照国家规定的鉴别方法和鉴别标准，相关物质为主要有害成分的危险废物。
-/

/- 依其他法律法规标准纳入高风险管理。依相关法律法规标准应纳入高风险危险废物管理的其他废物也在本条所列范围 -/
def otherHighRiskCategory (otherWaste classifiedByApplicableRules : Bool) : Bool :=
  otherWaste && classifiedByApplicableRules

theorem otherHighRiskCategoryExample : otherHighRiskCategory true true = true := by decide

example : otherHighRiskCategory true true ≠ false := by decide
example : otherHighRiskCategory true false = false := by decide

/- 原文
第三十九条　符合豁免要求的危险废物，按照国家相关规定实行豁免管理。
-/

/- 豁免管理的适用。符合豁免要求的危险废物按照国家相关规定实行豁免管理 -/
def nationalExemptionApplies (hazardousWaste meetsExemptionConditions : Bool) : Bool :=
  hazardousWaste && meetsExemptionConditions

theorem nationalExemptionAppliesExample : nationalExemptionApplies true true = true := by decide

example : nationalExemptionApplies true true ≠ false := by decide
example : nationalExemptionApplies true false = false := by decide

/- 原文
第四十条　本条例自2025年5月1日起施行。
-/

/- 施行日。按正文写明的2025年5月1日设日期下界，使用有效日期的年月日整数编码；索引日期另载。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterTextCommencement (yyyymmdd : Nat) : Bool :=
  decide (20250501 ≤ yyyymmdd)

theorem commencementDayIncluded : onOrAfterTextCommencement 20250501 = true := by decide

example : onOrAfterTextCommencement 20250430 = false := by decide
example : onOrAfterTextCommencement 20250502 = true := by decide

end LocalLaw.«山东省».«东营市».«东营市危险废物管理条例»
