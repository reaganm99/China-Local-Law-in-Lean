import Std

/- 《南通市住宅物业管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
-/

namespace LocalLaw.«江苏省».«南通市».«南通市住宅物业管理条例»

/- 原文
第十七条　业主委员会有下列情形之一的，县级物业管理主管部门应当责令限期改正；拒不改正的，由县级物业管理主管部门、街道办事处（镇人民政府）指导、协助业主召开业主大会会议，调整或者重新选举业主委员会：
（一）不能正常开展工作的；
（二）成员人数不足总数二分之一的；
（三）不依法履行职责，严重影响住宅小区和谐稳定的。
实行差额选举的业主委员会成员出现缺员时，可以从候补成员中按照得票多少顺序依次递补。
-/

/- 限期改正和拒不改正后的会议协助。不能正常工作、成员不足总数一半、或不依法履职且严重影响小区和谐稳定时应责令限期改正，拒不改正还触发指导协助义务 -/
def a17CorrectionRequired (members seats : Nat)
    (cannotWork failsDuties seriouslyAffectsStability : Bool) : Bool :=
  cannotWork || decide (2 * members < seats) ||
    (failsDuties && seriouslyAffectsStability)

def a17MeetingAssistanceRequired (members seats : Nat)
    (cannotWork failsDuties seriouslyAffectsStability refusesCorrection : Bool) : Bool :=
  a17CorrectionRequired members seats cannotWork failsDuties seriouslyAffectsStability &&
    refusesCorrection

theorem assistAfterRefusingUnderstaffingCorrection (members seats : Nat)
    (underHalf : 2 * members < seats) :
    a17CorrectionRequired members seats false false false = true ∧
    a17MeetingAssistanceRequired members seats false false false true = true := by
  simp [a17MeetingAssistanceRequired, a17CorrectionRequired, underHalf]

example : a17MeetingAssistanceRequired 2 5 false false false true = true := by decide
example : a17MeetingAssistanceRequired 3 6 false true false true = false := by decide
example : a17MeetingAssistanceRequired 2 5 false false false false = false := by decide

/- 原文
第五十三条　无物业管理的老旧住宅小区可以依托居民委员会实行自治管理。
-/

/- 无物业管理的老旧住宅小区自治。无物业管理且属于老旧住宅小区时，可依托居民委员会实行自治管理 -/
def a53MayManageThroughResidentsCommittee
    (oldResidentialCommunity hasPropertyManagement : Bool) : Bool :=
  oldResidentialCommunity && !hasPropertyManagement

theorem residentsCommitteeRouteCharacterization
    (oldResidentialCommunity hasPropertyManagement : Bool) :
    a53MayManageThroughResidentsCommittee oldResidentialCommunity hasPropertyManagement =
      true ↔ oldResidentialCommunity = true ∧ hasPropertyManagement = false := by
  cases oldResidentialCommunity <;> cases hasPropertyManagement <;> decide

example : a53MayManageThroughResidentsCommittee true false = true := by decide
example : a53MayManageThroughResidentsCommittee true true = false := by decide
example : a53MayManageThroughResidentsCommittee false false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市住宅物业管理条例»
