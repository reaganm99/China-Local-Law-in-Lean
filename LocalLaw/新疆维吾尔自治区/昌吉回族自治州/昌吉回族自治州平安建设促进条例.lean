import Std

/- 《昌吉回族自治州平安建设促进条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2024-08-29，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州平安建设促进条例»

/- 原文
第十六条　州、县（市）人民政府及相关部门应当完善社会矛盾纠纷多元预防调处化解机制，聚焦源头预防、排查梳理、前端调处、实质解纷、后期修复等重点环节，实施矛盾纠纷全周期管理。
司法行政部门应当推进公共法律服务、信访接待与矛盾纠纷调处机构职能整合，拓展律师、公证、司法鉴定、仲裁、人民调解、法律援助等法律服务资源融合，通过一站式公共法律服务推动矛盾纠纷源头化解，为平安建设提供法律服务保障。
-/

/- 第二款公共法律服务行政职责。司法行政部门应推进三类机构职能整合并拓展法律服务资源融合。 -/
def legalServiceMeasures (legalServices petitionReception disputeResolution resourceIntegration : Bool) : Bool :=
  legalServices && petitionReception && disputeResolution && resourceIntegration

theorem missingIntegrationPreventsCompliance (legalServices petitionReception disputeResolution resources : Bool)
    (h : legalServices = false ∨ petitionReception = false ∨ disputeResolution = false) :
    legalServiceMeasures legalServices petitionReception disputeResolution resources = false := by
  rcases h with h | h | h <;> simp [legalServiceMeasures, h]

example : legalServiceMeasures true true true true = true := by decide
example : legalServiceMeasures true false true true = false := by decide

/- 原文
第十八条　州、县（市）人民政府及相关部门应当加强信访问题源头治理，建立健全信访重大问题协调处理、信息预警、应急处置、研判分析、督查督办等工作制度，推进信访预防、受理、办理、监督追责、维护秩序法治化，依法维护人民群众合法权益。
信访部门应当畅通和规范公民诉求表达、权益保障渠道，引导公民依法采用信息网络、书信、电话、传真、走访等形式合理表达诉求。
-/

/- 第二款信访部门诉求表达与权益保障渠道。信访部门应畅通和规范公民诉求表达、权益保障渠道，并引导公民依法合理表达诉求。 -/
def petitionDepartmentMeasures (expressionOpen expressionRegulated rightsOpen rightsRegulated guidance : Bool) : Bool :=
  expressionOpen && expressionRegulated && rightsOpen && rightsRegulated && guidance

theorem guidanceCannotReplaceChannels (expressionOpen expressionRegulated rightsOpen rightsRegulated : Bool)
    (h : expressionOpen = false ∨ expressionRegulated = false ∨ rightsOpen = false ∨ rightsRegulated = false) :
    petitionDepartmentMeasures expressionOpen expressionRegulated rightsOpen rightsRegulated true = false := by
  rcases h with h | h | h | h <;> simp [petitionDepartmentMeasures, h]

example : petitionDepartmentMeasures true true true true true = true := by decide
example : petitionDepartmentMeasures true true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州平安建设促进条例»
