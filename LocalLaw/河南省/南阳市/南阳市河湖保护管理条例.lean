import Std

/- 《南阳市河湖保护管理条例》
南阳市人民代表大会常务委员会 · 索引公布日 2024-09-03，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市河湖保护管理条例»

/- 原文
第六条　全面实行河（湖）长制，落实河湖保护与管理地方主体责任，建立健全河（湖）长制工作考核机制和部门联动机制，统筹推进水资源保护、水空间管控、水污染防治、水环境治理、水生态修复等工作，维护河湖健康和安全，提升河湖综合功能。
-/

/- 河湖长制。落实河湖长制和地方主体责任，建立考核与部门联动机制，统筹五项河湖保护治理工作 -/
def riverChiefGovernance (system localDuty assessment coordination : Bool) : Bool :=
  system && localDuty && assessment && coordination

def riverProtectionCoordination (protectWaterResources manageWaterSpace preventPollution
    governWaterEnvironment restoreWaterEcology : Bool) : Bool :=
  protectWaterResources && manageWaterSpace && preventPollution &&
    governWaterEnvironment && restoreWaterEcology

theorem riverChiefMechanismsRequired (system localDuty assessment coordination : Bool)
    (h : riverChiefGovernance system localDuty assessment coordination = true) :
    assessment = true ∧ coordination = true := by
  cases system <;> cases localDuty <;> cases assessment <;> cases coordination <;>
    simp_all [riverChiefGovernance]

example : riverChiefGovernance true true true true = true := by decide
example : riverChiefGovernance true true true false = false := by decide
example : riverProtectionCoordination true true true true true = true := by decide
example : riverProtectionCoordination true true false true true = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市河湖保护管理条例»
