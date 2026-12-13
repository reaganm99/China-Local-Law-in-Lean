import Std

/- 《丹东市草莓产业发展促进条例》
丹东市人民代表大会常务委员会 · 索引公布日 2026-02-25，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市草莓产业发展促进条例»

/- 原文
第五条　市、县（市、区）农业农村主管部门负责统筹协调本行政区域内草莓产业发展相关工作，做好草莓生产等有关活动的标准建立、指导服务和监督管理，加强草莓质量安全监督管理能力建设。
市、县（市、区）市场监督管理部门负责丹东草莓品牌保护工作，对草莓进入批发、零售市场或者食品生产加工企业后的有关活动进行监督管理。
市、县（市、区）商务主管部门负责组织开展草莓及其产品宣传推介、产销对接等有关活动，促进草莓及其产品流通。
市、县（市、区）发展和改革、工业和信息化、财政、自然资源、生态环境、科学技术、文化旅游和广播电视、人力资源和社会保障、卫生健康、交通运输、公安、数据等有关部门按照各自职责，依法做好草莓产业发展相关工作。
供销合作社、海关、气象、邮政管理等有关单位按照各自职责，依法做好草莓产业发展相关工作。
-/

/- 第二款市场监督管理部门对流通及加工阶段的监管。草莓进入批发市场、零售市场或食品生产加工企业后，触发本款对相关活动的监管规则 -/
def marketStageSupervision (relatedActivity enteredWholesale enteredRetail enteredProcessor : Bool) :
    Bool :=
  relatedActivity && (enteredWholesale || enteredRetail || enteredProcessor)

theorem retailEntryEnoughForMarketSupervision (enteredWholesale enteredProcessor : Bool) :
    marketStageSupervision true enteredWholesale true enteredProcessor = true := by
  simp [marketStageSupervision]

example : marketStageSupervision true false false true = true := by decide
example : marketStageSupervision true false false false = false := by decide
example : marketStageSupervision false false true false = false := by decide

/- 原文
第二十九条　市、县（市、区）人民政府对本行政区域内草莓及其产品质量安全监督管理工作负责，统一领导、组织、协调本行政区域内草莓及其产品质量安全监督管理工作，建立健全草莓及其产品质量安全全程监督管理工作机制和信息共享机制。
-/

/- 市、县（市、区）人民政府在本行政区域内的质量安全监管机制。以辖区内草莓及其产品的质量安全监管为范围，同时检验全程监督管理机制和信息共享机制 -/
def meetsStrawberryMechanismDuties
    (fullProcessOversight informationSharing : Bool) : Bool :=
  fullProcessOversight && informationSharing

theorem missingInformationSharingLeavesMechanismsIncomplete (fullProcessOversight : Bool) :
    meetsStrawberryMechanismDuties fullProcessOversight false = false := by
  simp [meetsStrawberryMechanismDuties]

example : meetsStrawberryMechanismDuties true true = true := by decide
example : meetsStrawberryMechanismDuties true false = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市草莓产业发展促进条例»
