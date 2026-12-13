import Std

/- 《锦州市红色资源保护与传承条例》
锦州市人民代表大会常务委员会 · 索引公布日 2023-12-08，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市红色资源保护与传承条例»

/- 原文
第十七条　市、县（市、区）人民政府文化旅游主管部门和自然资源、住房和城乡建设、退役军人事务等部门按照各自职责，对红色旧址、纪念设施或者场所、红色遗址按照下列规定实施分类保护：
（一）属于不可移动文物、历史建筑、烈士纪念设施的，按照相关法律、法规规定，通过划定保护范围、建设控制范围等方式予以保护，并依法采取相应保护措施；
（二）不属于不可移动文物、历史建筑、烈士纪念设施的红色旧址，按照国家以及省、市的有关规定予以保护；
（三）不属于不可移动文物的红色遗址，通过设置纪念标识予以保护；
（四）不属于烈士纪念设施的其他纪念设施或者场所，按照公共文化设施等管理规定，实施保护管理。
红色资源名录中属于档案、可移动文物的，按照有关法律、法规的规定，实施保护管理；不属于档案、可移动文物的文献、手稿、声像资料和实物等，按照国家以及省、市的相关保护要求，实施保护管理。
-/

/- 第一款第三项纪念标识保护。不属于不可移动文物的红色遗址，通过设置纪念标识予以保护 -/
def markerProtectionRequired (redSite immovableRelic : Bool) : Bool :=
  redSite && !immovableRelic

theorem markerProtectionForRedSites (redSite immovableRelic : Bool) :
    markerProtectionRequired redSite immovableRelic = true ↔
      redSite = true ∧ immovableRelic = false := by
  cases redSite <;> cases immovableRelic <;> decide

example : markerProtectionRequired true false = true := by decide
example : markerProtectionRequired true true = false := by decide

/- 原文
第十八条　红色资源的所有权人或者使用人、实际管理人为红色资源保护责任人。保护责任人不明确的，由县（市、区）人民政府文化旅游主管部门组织确定。
红色资源保护责任人应当对红色资源进行日常保养和维护，采取防火、防盗、防自然损坏等措施，及时消除安全隐患。
文化旅游主管部门和公安、住房和城乡建设、消防救援等部门和单位应当对红色资源保护责任人开展日常保养和维护活动进行指导，并加强监督检查；公安、消防救援等部门和单位应当按照规定将符合条件的单位确定为治安保卫重点单位、消防安全重点单位。
-/

/- 第一款保护责任人不明确时的确定程序。红色资源保护责任人不明确的，由县级人民政府文化旅游主管部门组织确定 -/
def countyCultureTourismOrganizesDesignation
    (redResource responsiblePartyClear : Bool) : Bool :=
  redResource && !responsiblePartyClear

theorem organizeDesignationForUnclearResponsibility (redResource responsiblePartyClear : Bool) :
    countyCultureTourismOrganizesDesignation redResource responsiblePartyClear = true ↔
      redResource = true ∧ responsiblePartyClear = false := by
  cases redResource <;> cases responsiblePartyClear <;> decide

example : countyCultureTourismOrganizesDesignation true false = true := by decide
example : countyCultureTourismOrganizesDesignation true true = false := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市红色资源保护与传承条例»
