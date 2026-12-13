import Std

/- 《湛江市优化营商环境条例》
湛江市人民代表大会常务委员会 · 索引公布日 2022-04-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市优化营商环境条例»

/- 原文
第五条　加快融入粤港澳大湾区、深圳中国特色社会主义先行示范区和海南自由贸易港的建设，深入推进都市圈城市共赢发展，支持湛江综合保税区建设，推动建立统一的市场准入和监管规则，构建要素自由流动的统一开放市场，促进湛江全方位开放发展。
-/

/- 开放市场建设目标。推动统一的市场准入规则、监管规则和要素自由流动。 -/
def openMarket (unifiedAccess unifiedSupervision freeFactorMovement : Bool) : Bool :=
  unifiedAccess && unifiedSupervision && freeFactorMovement

theorem openMarket_requires_freeFactorMovement (unifiedAccess unifiedSupervision freeFactorMovement : Bool)
    (h : openMarket unifiedAccess unifiedSupervision freeFactorMovement = true) : freeFactorMovement = true := by
  cases freeFactorMovement <;> simp_all [openMarket]

example : openMarket true true true = true := by decide
example : openMarket true true false = false := by decide

/- 原文
第十八条　税务部门应当持续优化税务服务，推动相关税费合并申报及缴纳，精简办税资料和流程，压缩办税时限；拓宽办税渠道，推广使用电子发票，逐步实现全程网上办税；为纳税人、缴费人提供税费信息和政策网上查询、咨询服务，提高税务服务便利化。
-/

/- 税务服务优化。税务部门推进合并申报与缴纳、精简资料流程、缩时、网上办理及网上查询咨询。 -/
def taxService (combinedFiling combinedPayment simplerMaterials simplerWorkflow shorterTiming broaderChannels eInvoices onlineProcessingProgress onlineQueries onlineConsultations : Bool) : Bool :=
  combinedFiling && combinedPayment && simplerMaterials && simplerWorkflow && shorterTiming && broaderChannels && eInvoices && onlineProcessingProgress && onlineQueries && onlineConsultations

theorem taxService_requires_onlineConsultations (combinedFiling combinedPayment simplerMaterials simplerWorkflow shorterTiming broaderChannels eInvoices onlineProcessingProgress onlineQueries onlineConsultations : Bool)
    (h : taxService combinedFiling combinedPayment simplerMaterials simplerWorkflow shorterTiming broaderChannels eInvoices onlineProcessingProgress onlineQueries onlineConsultations = true) : onlineConsultations = true := by
  cases onlineConsultations <;> simp_all [taxService]

example : taxService true true true true true true true true true true = true := by decide
example : taxService true true true true true true true true true false = false := by decide

/- 原文
第三十四条　市、县（市、区）人民政府及其有关部门应当培育数字经济新产业、新业态和新模式，支持构建农业、工业、交通、教育、卫生、文化旅游、安防、基层社会治理、公共资源交易、城市管理等领域规范化数据开发利用场景，引导数字经济和实体经济深度融合，构建数字经济生态系统。
鼓励企业建设各类工业互联网平台和供应链数字化平台，加强与产业供应链上下游的协同合作。
推进新技术、新产品应用场景的开放与建设。全部或者部分使用财政性资金的建设项目，具备条件的，应当开放应用场景。
-/

/- 应用场景开放。全部或部分使用财政性资金的建设项目具备条件时，应当开放应用场景。 -/
def scenarioOpening (fullyPubliclyFunded partlyPubliclyFunded eligible : Bool) : Bool :=
  (fullyPubliclyFunded || partlyPubliclyFunded) && eligible

theorem scenarioOpening_requires_readiness (fullyPubliclyFunded partlyPubliclyFunded eligible : Bool)
    (h : scenarioOpening fullyPubliclyFunded partlyPubliclyFunded eligible = true) : eligible = true := by
  cases eligible <;> simp_all [scenarioOpening]

example : scenarioOpening false true true = true := by decide
example : scenarioOpening true false false = false := by decide

/- 原文
第五十一条　行政执法部门、人民法院、人民检察院、公安机关应当依法保障市场主体人身安全和财产安全，惩治侵害市场主体人身安全、财产安全的违法行为；办理涉及市场主体及其主管人员的案件时应当依法审慎适用查封、扣押、冻结以及限制人身自由等强制措施，尽可能减少对市场主体正常生产经营活动的影响。
-/

/- 办案措施适用。办理所涉案件时依法审慎适用强制措施，并尽可能减少对正常生产经营的影响。 -/
def caseHandling (lawfulMeasures cautiousMeasures minimizedDisruption : Bool) : Bool :=
  lawfulMeasures && cautiousMeasures && minimizedDisruption

theorem caseHandling_requires_minimizedDisruption (lawfulMeasures cautiousMeasures minimizedDisruption : Bool)
    (h : caseHandling lawfulMeasures cautiousMeasures minimizedDisruption = true) : minimizedDisruption = true := by
  cases minimizedDisruption <;> simp_all [caseHandling]

example : caseHandling true true true = true := by decide
example : caseHandling true true false = false := by decide

/- 原文
第五十八条　公用企事业单位和行业商会协会破坏营商环境的，除依照有关法律、法规规定承担相应责任外，有关主管部门应当依法将其违法情况纳入本市公共信用信息管理系统。
-/

/- 违法情况纳入公共信用系统。公用企事业单位或行业商会协会破坏营商环境时，有关主管部门应依法纳入信用系统。 -/
def creditEntry (utilityOrganization tradeAssociation businessEnvironmentViolation : Bool) : Bool :=
  (utilityOrganization || tradeAssociation) && businessEnvironmentViolation

theorem creditEntry_requires_violation (utilityOrganization tradeAssociation businessEnvironmentViolation : Bool)
    (h : creditEntry utilityOrganization tradeAssociation businessEnvironmentViolation = true) : businessEnvironmentViolation = true := by
  cases businessEnvironmentViolation <;> simp_all [creditEntry]

example : creditEntry false true true = true := by decide
example : creditEntry true false false = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市优化营商环境条例»
