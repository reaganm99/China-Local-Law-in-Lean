import Std

/- 《济宁市文物保护条例》
济宁市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市文物保护条例»

/- 原文
第七条　公民、法人和其他组织有依法保护文物的义务，有权检举、控告和制止盗掘、盗窃、走私、倒卖、破坏文物等违法行为。
-/

/- 保护文物义务主体。公民、法人和其他组织依法承担文物保护义务。 -/
def relicProtectionDuty (citizen legalPerson otherOrganization : Bool) : Bool :=
  citizen || legalPerson || otherOrganization

theorem relicProtectionDuty_condition (a b : Bool) : relicProtectionDuty a b true = true := by cases a <;> cases b <;> rfl

example : relicProtectionDuty false true false = true := by decide
example : relicProtectionDuty false false false = false := by decide

/- 原文
第九条　市、县（市、区）人民政府文物行政部门选择与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹和代表性建筑，报本级人民政府核定公布为相应级别的文物保护单位；选择其中具有重大价值的，积极申报省级文物保护单位和全国重点文物保护单位。
-/

/- 同级政府核定公布程序。市、县文物行政部门选定符合条件的史迹和建筑，报本级政府核定公布。 -/
def localDesignationProcedure (selectedByCulturalRelicsDepartment submittedToSameLevelGovernment : Bool) : Bool :=
  selectedByCulturalRelicsDepartment && submittedToSameLevelGovernment

theorem localDesignationProcedure_condition : localDesignationProcedure true false = false := rfl

example : localDesignationProcedure true true = true := by decide
example : localDesignationProcedure false true = false := by decide

/- 原文
第十二条　在文物保护单位的保护范围内，禁止从事下列行为：
（一）进行文物保护工程以外的其他建设工程；
（二）进行爆破、钻探、挖掘等作业；
（三）设置影响文物安全和历史风貌的设施、设备；
（四）倾倒或者存放易燃、易爆、有毒有害、腐蚀性、放射性等危害文物安全的物品；
（五）建设危害文物安全的农业设施，或者栽植危害文物安全的植物；
（六）进行建窑、取土、采石、挖砂、开矿、排污、深翻土地、建造坟墓等危害文物安全的活动；
（七）建设污染文物保护单位及其环境的设施；
（八）进行可能影响文物保护单位安全及其环境的其他活动。
因特殊情况需要在文物保护单位的保护范围内进行前款第一项、第二项规定的建设工程或者作业的，应当依法履行相关审批手续。
-/

/- 特殊情况的审批手续。保护范围内因特殊情况需要开展第一项或者第二项所指工程或者作业时，应依法履行审批手续。 -/
def approvalMissing (withinProtectedBoundary speciallyNeeded coveredWorks approved : Bool) : Bool :=
  withinProtectedBoundary && speciallyNeeded && coveredWorks && !approved

theorem approvalMissing_condition : approvalMissing true true true false = true := rfl

example : approvalMissing true true true false = true := by decide
example : approvalMissing true true true true = false := by decide

/- 原文
第十三条　不可移动文物的所有人或者使用人应当加强用火、用电、用气等的消防安全管理，根据不可移动文物的特点，采取有针对性的消防安全措施，提高火灾预防和应急处置能力。
-/

/- 消防安全管理义务主体。不可移动文物的所有人或者使用人承担消防安全管理义务。 -/
def fireManagementDuty (immovableRelic owner user : Bool) : Bool :=
  immovableRelic && (owner || user)

theorem fireManagementDuty_condition : fireManagementDuty true false true = true := rfl

example : fireManagementDuty true true false = true := by decide
example : fireManagementDuty false true true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市文物保护条例»
