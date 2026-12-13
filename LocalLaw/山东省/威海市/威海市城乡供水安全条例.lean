import Std

/- 《威海市城乡供水安全条例》
威海市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
-/

namespace LocalLaw.«山东省».«威海市».«威海市城乡供水安全条例»

/- 原文
第三条　城乡供水安全工作遵循政府主导、分级负责、公众参与、预防为主、防治结合的原则。
-/

/- 供水治理原则。安全工作实行政府主导、分级负责、公众参与、预防为主和防治结合。 -/
def coversWaterGovernancePrinciplesRule (government levels participation prevention combined : Bool) : Bool :=
  government && levels && participation && prevention && combined

theorem coversWaterGovernancePrinciples (government levels participation prevention combined : Bool) : coversWaterGovernancePrinciplesRule government levels participation prevention combined = (government && levels && participation && prevention && combined) := rfl

example : coversWaterGovernancePrinciplesRule true true true true true = true := by decide
example : coversWaterGovernancePrinciplesRule true true false true true = false := by decide

/- 原文
第十六条　城乡供水工程规划、现状图以及管线的综合图文资料等的管理和使用，应当符合保密规定，确保相关信息安全。
-/

/- 资料管理和使用的保密义务。城乡供水工程所列资料的管理和使用均应符合保密规定。 -/
def meetsWaterRecordsConfidentialityRule (management use : Bool) : Bool :=
  management && use

theorem meetsWaterRecordsConfidentiality (management use : Bool) : meetsWaterRecordsConfidentialityRule management use = (management && use) := rfl

example : meetsWaterRecordsConfidentialityRule true true = true := by decide
example : meetsWaterRecordsConfidentialityRule true false = false := by decide

/- 原文
第二十一条　在城乡供水设施安全保护范围内，禁止从事下列可能损毁、破坏供水设施或者危害供水安全的活动：
（一）采石、爆破、挖坑、取土、挖沙、打桩或者顶进作业；
（二）生产、加工、储存易燃、易爆、剧毒、放射性等危险物品；
（三）排放、倾倒有毒有害物质；
（四）修建建筑物、构筑物；
（五）其他可能损毁、破坏供水设施或者危害供水安全的活动。
-/

/- 第四项建设禁令。在城乡供水设施安全保护范围内禁止修建建筑物、构筑物。 -/
def prohibitsProtectedAreaConstructionRule (protectedArea building otherStructure : Bool) : Bool :=
  protectedArea && (building || otherStructure)

theorem prohibitsProtectedAreaConstruction (protectedArea building otherStructure : Bool) : prohibitsProtectedAreaConstructionRule protectedArea building otherStructure = (protectedArea && (building || otherStructure)) := rfl

example : prohibitsProtectedAreaConstructionRule true false true = true := by decide
example : prohibitsProtectedAreaConstructionRule false false true = false := by decide

/- 原文
第三十五条　城乡供水单位、二次供水设施管理单位应当健全设施维护、清洗消毒、水质检测、档案管理、应急安全等制度并组织实施，保证供水安全。
-/

/- 档案管理制度。城乡供水单位和二次供水设施管理单位应健全并组织实施档案管理制度。 -/
def implementsWaterRecordsPolicyRule (established implemented : Bool) : Bool :=
  established && implemented

theorem implementsWaterRecordsPolicy (established implemented : Bool) : implementsWaterRecordsPolicyRule established implemented = (established && implemented) := rfl

example : implementsWaterRecordsPolicyRule true true = true := by decide
example : implementsWaterRecordsPolicyRule true false = false := by decide

/- 原文
第四十三条　违反本条例规定，供水水质不符合国家规定标准的，由城乡供水、卫生健康等部门依照《中华人民共和国水污染防治法》《中华人民共和国传染病防治法》等有关法律、法规的规定予以处罚。
-/

/- 供水水质不符合标准的主管部门。供水水质不符合国家规定标准时，城乡供水、卫生健康等部门依法处罚。 -/
def routesWaterQualityViolationRule (noncompliant authorizedDepartment : Bool) : Bool :=
  noncompliant && authorizedDepartment

theorem routesWaterQualityViolation (noncompliant authorizedDepartment : Bool) : routesWaterQualityViolationRule noncompliant authorizedDepartment = (noncompliant && authorizedDepartment) := rfl

example : routesWaterQualityViolationRule true true = true := by decide
example : routesWaterQualityViolationRule false true = false := by decide

/- 原文
第四十四条　违反本条例规定，未按照规定对二次供水设施进行清洗消毒的，由卫生健康、城乡供水等部门依照《中华人民共和国传染病防治法》等有关法律、法规的规定予以处罚。
-/

/- 二次供水违规的主管部门。未按规定清洗消毒二次供水设施时，卫生健康、城乡供水等部门依法处罚。 -/
def routesSecondaryWaterMaintenanceViolationRule (violation authorizedDepartment : Bool) : Bool :=
  violation && authorizedDepartment

theorem routesSecondaryWaterMaintenanceViolation (violation authorizedDepartment : Bool) : routesSecondaryWaterMaintenanceViolationRule violation authorizedDepartment = (violation && authorizedDepartment) := rfl

example : routesSecondaryWaterMaintenanceViolationRule true true = true := by decide
example : routesSecondaryWaterMaintenanceViolationRule true false = false := by decide

end LocalLaw.«山东省».«威海市».«威海市城乡供水安全条例»
