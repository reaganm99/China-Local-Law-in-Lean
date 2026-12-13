import Std

/- 《辽宁省牛河梁遗址保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省牛河梁遗址保护条例»

/- 原文
第四条　省、朝阳市和牛河梁遗址所在地县级人民政府文物行政部门负责牛河梁遗址保护的监督管理工作。
发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、林业草原、文化和旅游等部门，在各自职责范围内做好牛河梁遗址保护工作。
-/

/- 遗址保护职责。省、朝阳市和遗址所在地县级政府的文物行政部门负责监督管理，其他参与部门在各自职责范围内做好保护。 -/
inductive RelicsAdministration where
  | provincial | chaoyangMunicipal | county
  deriving DecidableEq

def relicsSupervisionDuty (office : RelicsAdministration) (isSiteCounty : Bool) : Bool :=
  match office with
  | .provincial | .chaoyangMunicipal => true
  | .county => isSiteCounty

def otherProtectionDuty (participatingDepartment withinRemit : Bool) : Bool :=
  participatingDepartment && withinRemit

theorem otherProtectionDutyIff (participatingDepartment withinRemit : Bool) :
    otherProtectionDuty participatingDepartment withinRemit = true ↔
      participatingDepartment = true ∧ withinRemit = true := by
  simp [otherProtectionDuty, Bool.and_eq_true]

example : relicsSupervisionDuty .chaoyangMunicipal false = true := by decide
example : relicsSupervisionDuty .county false = false := by decide
example : otherProtectionDuty true true = true := by decide
example : otherProtectionDuty true false = false := by decide

/- 原文
第八条　牛河梁遗址保护范围内禁止下列行为：
（一）擅自新建、改建、扩建建筑物、构筑物；
（二）擅自进行爆破、钻探、挖掘等作业；
（三）刻划、涂污、损坏文物；
（四）损坏文物保护设施；
（五）挖砂、取土、采石、新建坟墓；
（六）倾倒或者存放易燃、易爆、剧毒、腐蚀性、放射性物品；
（七）放牧、焚烧、堆放垃圾；
（八）种植危害遗址安全的植物；
（九）在设有禁止拍摄标志的区域内拍摄；
（十）其他危害或者可能危害遗址安全的行为。
因特殊情况需要在牛河梁遗址保护范围内进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业的，应当经国务院文物行政部门同意后，报省人民政府批准，并采取相应措施，确保文物安全。
-/

/- 保护范围内特殊情形下的建设工程。仅抽取第二款对特殊情形下文物保护工程以外的其他建设工程规定的同意、批准和保护条件。 -/
def specialConstructionProcedureRequired (inProtectionArea otherConstruction specialNeed : Bool) : Bool :=
  inProtectionArea && otherConstruction && specialNeed

def specialConstructionProcedureMet (consentBeforeSubmission approval safetyMeasures : Bool) : Bool :=
  consentBeforeSubmission && approval && safetyMeasures

theorem constructionProcedureIff (consentBeforeSubmission approval safetyMeasures : Bool) :
    specialConstructionProcedureMet consentBeforeSubmission approval safetyMeasures = true ↔
      consentBeforeSubmission = true ∧ approval = true ∧ safetyMeasures = true := by
  simp [specialConstructionProcedureMet, Bool.and_eq_true, and_assoc]

example : specialConstructionProcedureRequired true true true = true := by decide
example : specialConstructionProcedureRequired true false true = false := by decide
example : specialConstructionProcedureMet true true true = true := by decide
example : specialConstructionProcedureMet false true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省牛河梁遗址保护条例»
