import Std

/- 《上海市药品和医疗器械管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
-/

namespace LocalLaw.«上海市».«本级».«上海市药品和医疗器械管理条例»

/- 原文
第五条　市、区人民政府设立的食品药品安全委员会具体承担研究部署、统筹指导药品和医疗器械安全工作，督促落实安全管理责任，协调指导重大药品和医疗器械安全事件、重大违法案件处置以及市、区人民政府授予的其他职责。
-/

/- 全文。市区食品药品安全委员会部署、指导、督促安全工作，协调重大事项并承担授予职责。 -/
def safetyCommitteeMandate5 (cityOrDistrictCommittee planning oversight majorCaseCoordination delegatedDuty : Bool) : Bool := cityOrDistrictCommittee && (planning || oversight || majorCaseCoordination || delegatedDuty)
theorem safetyCommitteeMandate5Positive : safetyCommitteeMandate5 true false true false false = true := rfl
example : safetyCommitteeMandate5 true false true false false = true := rfl
example : safetyCommitteeMandate5 false false true false false = false := rfl

/- 原文
第二十二条　市药品监管部门指导符合条件的药品注册申请人，完成支持药品上市注册的药学、药理毒理学等研究，确定质量标准，完成商业规模生产工艺验证，且确证性临床试验数据表明具备安全性、有效性的，提出核发药品生产许可的申请或者增加生产范围的申请。
-/

/- 许可程序。市药监部门指导法定条件具备的注册申请人申请生产许可或增加生产范围。 -/
def licensingGuidance22 (municipalRegulator eligibleApplicant statutoryPrerequisites initialPermit increaseScope : Bool) : Bool := municipalRegulator && eligibleApplicant && statutoryPrerequisites && (initialPermit || increaseScope)
theorem licensingGuidance22Positive : licensingGuidance22 true true true true false = true := rfl
example : licensingGuidance22 true true true true false = true := rfl
example : licensingGuidance22 true true false true false = false := rfl

/- 原文
第三十九条　本市支持医疗机构根据临床需要配制和使用中药制剂。医疗机构配制的中药制剂品种，应当依法取得制剂批准文号或者办理备案。
医疗机构应当收集医疗机构中药制剂人用经验资料并开展评估，每年度向市药品监管部门提交评估报告。
市科技、卫生健康、药品监管等部门支持疗效确切、特色优势明显、不良反应少的医疗机构中药制剂品种向新药转化。
-/

/- 批准及报告。医疗机构中药制剂须获批准文号或备案，并每年提交评估报告。 -/
def institutionalPreparationOversight39 (medicalInstitution institutionalPreparation approvedNumber filed annualEvaluationReport : Bool) : Bool := medicalInstitution && institutionalPreparation && (approvedNumber || filed) && annualEvaluationReport
theorem institutionalPreparationOversight39Positive : institutionalPreparationOversight39 true true false true true = true := rfl
example : institutionalPreparationOversight39 true true false true true = true := rfl
example : institutionalPreparationOversight39 true true false false true = false := rfl

/- 原文
第四十六条　本市依托政务服务“一网通办”、城市运行“一网统管”平台，建立药品和医疗器械数字化监管平台，加强监管信息的归集、共享、分析和利用，提升全过程监督管理、风险预警和信用管理信息化水平，实现药品和医疗器械智慧监管。
-/

/- 全文。建立市级药械数字化监管平台并归集、共享和应用信息。 -/
def digitalRegulatoryPlatform46 (municipality governmentPlatforms informationCollection sharing management : Bool) : Bool := municipality && governmentPlatforms && informationCollection && sharing && management
theorem digitalRegulatoryPlatform46Positive : digitalRegulatoryPlatform46 true true true true true = true := rfl
example : digitalRegulatoryPlatform46 true true true true true = true := rfl
example : digitalRegulatoryPlatform46 true true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市药品和医疗器械管理条例»
