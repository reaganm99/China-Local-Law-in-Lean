import Std

/- 《来宾市高层建筑消防安全管理条例》
来宾市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市高层建筑消防安全管理条例»

/- 原文
第三条　高层建筑消防安全管理贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、责任主体全面负责、社会共同参与的原则，实行科学管理，落实消防安全责任制。
-/

/- 管理原则及责任制。高层建筑消防安全管理应遵循政府领导、依法监管、主体负责和社会参与原则并落实责任制 -/
def meetsFireGovernanceRequirements (governmentLeadership lawfulOversight responsibleParties publicParticipation accountabilitySystem : Bool) : Bool :=
  governmentLeadership && lawfulOversight && responsibleParties && publicParticipation && accountabilitySystem
theorem accountabilitySystemRequired :
    meetsFireGovernanceRequirements true true true true false = false := by decide
example : meetsFireGovernanceRequirements true true true true true = true := by decide
example : meetsFireGovernanceRequirements true false true true true = false := by decide

/- 原文
第十八条　高层建筑消防安全责任人依照法律规定或者约定履行相关高层建筑共用消防设施维护保养职责，确保共用消防设施、器材完好有效。
高层建筑共用消防设施、器材维护保养记录和检测报告应当留档备查。
-/

/- 共用消防设施及器材档案。维修保养记录与检测报告均应留档备查 -/
def meetsSharedFireEquipmentArchiveDuty (maintenanceRecordsArchived inspectionReportsArchived : Bool) : Bool :=
  maintenanceRecordsArchived && inspectionReportsArchived
theorem inspectionReportsAlsoRequired :
    meetsSharedFireEquipmentArchiveDuty true false = false := by decide
example : meetsSharedFireEquipmentArchiveDuty true true = true := by decide
example : meetsSharedFireEquipmentArchiveDuty false true = false := by decide

/- 原文
第二十六条　禁止堵塞、封闭、占用高层建筑疏散通道、安全出口，禁止在高层建筑内部及地下部分公共楼梯间、公共通道停放任何车辆或者堆放杂物等妨碍安全疏散、逃生的行为。
-/

/- 疏散通道和安全出口的畅通义务。高层建筑内疏散通道和安全出口均不得堵塞、封闭或占用 -/
def violatesEvacuationAccessRule (isHighRise passageImpaired exitImpaired : Bool) : Bool :=
  isHighRise && (passageImpaired || exitImpaired)
theorem exitOccupationAloneProhibited :
    violatesEvacuationAccessRule true false true = true := by decide
example : violatesEvacuationAccessRule true true false = true := by decide
example : violatesEvacuationAccessRule true false false = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市高层建筑消防安全管理条例»
