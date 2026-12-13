import Std

/- 《天津市企业职工民主管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
-/

namespace LocalLaw.«天津市».«天津市企业职工民主管理条例»

/- 原文
第十一条　职工民主管理会议一般每半年召开一次。三分之一以上职工或者企业工会提议，经与企业协商，可以临时召开职工民主管理会议；企业也可以提议临时召开职工民主管理会议。
-/

/- 职工或企业工会提议的临时会议。职工提议达到三分之一或企业工会提议时，还须经与企业协商。 -/
def temporaryMeetingByWorkersOrUnion
    (employees proposing : Nat) (unionProposed consulted : Bool) : Bool :=
  ((decide (0 < employees ∧ employees ≤ 3 * proposing)) || unionProposed) && consulted

theorem noTemporaryMeetingWithoutConsultation (employees proposing : Nat)
    (unionProposed : Bool) :
    temporaryMeetingByWorkersOrUnion employees proposing unionProposed false = false := by
  simp [temporaryMeetingByWorkersOrUnion]

example : temporaryMeetingByWorkersOrUnion 30 10 false true = true := by decide
example : temporaryMeetingByWorkersOrUnion 30 9 false true = false := by decide
example : temporaryMeetingByWorkersOrUnion 30 0 true true = true := by decide

/- 原文
第十六条　职工董事、职工监事通过职工大会、职工代表大会或者其他形式民主选举产生，应当经全体职工过半数或者全体职工代表过半数同意。工会主席、副主席可以作为职工董事、职工监事的候选人。
职工董事、职工监事的罢免案，由五分之一以上的职工或者五分之一以上的职工代表联名提出，经全体职工过半数或者全体职工代表过半数同意，方可罢免。
职工董事、职工监事出缺的，应当在三个月内按照程序补选。
-/

/- 罢免案的联名提案和表决门槛。全体职工或全体职工代表各为一组，任一组联名达到五分之一即可提出罢免案，任一组过半数同意方可罢免。 -/
def passesRemovalThresholds
    (employees delegates employeeSigners delegateSigners employeeVotes delegateVotes : Nat) : Prop :=
  ((0 < employees ∧ employees ≤ 5 * employeeSigners) ∨
    (0 < delegates ∧ delegates ≤ 5 * delegateSigners)) ∧
  (employees < 2 * employeeVotes ∨ delegates < 2 * delegateVotes)

theorem exactHalfInsufficientWithoutDelegateMajority
    (employees delegates employeeSigners delegateSigners employeeVotes delegateVotes : Nat)
    (half : 2 * employeeVotes = employees) (noMajority : 2 * delegateVotes ≤ delegates) :
    ¬ passesRemovalThresholds employees delegates employeeSigners delegateSigners
      employeeVotes delegateVotes := by
  intro passed
  rcases passed.2 with employeeMajority | delegateMajority
  · omega
  · omega

example : passesRemovalThresholds 100 30 20 0 0 16 := by
  unfold passesRemovalThresholds
  decide

example : ¬ passesRemovalThresholds 100 30 20 0 50 15 := by
  unfold passesRemovalThresholds
  decide

end LocalLaw.«天津市».«天津市企业职工民主管理条例»


/- 《天津市企业职工民主管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
-/

namespace LocalLaw.«天津市».«本级».«天津市企业职工民主管理条例».Extra8

/- 原文
第八条　集体企业职工，通过职工大会或者职工代表大会行使城镇集体所有制企业条例和乡村集体所有制企业条例规定的民主管理权利。
-/

/- 集体企业职工民主管理渠道。职工通过职工大会或职工代表大会行使民主管理权 -/
def collectiveEnterpriseWorkerParticipation (collectiveEnterpriseEmployee employeesMeeting employeesRepresentativeCongress : Bool) : Bool :=
  collectiveEnterpriseEmployee && (employeesMeeting || employeesRepresentativeCongress)

theorem collectiveEnterpriseWorkerParticipationBoundary :
    collectiveEnterpriseWorkerParticipation true true true = true ∧ collectiveEnterpriseWorkerParticipation false true true = false := by decide

example : collectiveEnterpriseWorkerParticipation true true true = true := by decide
example : collectiveEnterpriseWorkerParticipation false true true = false := by decide

/- 原文
第十五条　有限责任公司、股份有限公司的董事会、监事会中的职工代表（以下称为职工董事、职工监事），代表职工参与企业民主管理。
-/

/- 公司职工董事监事的代表职责。有限责任公司股份公司中职工董事监事代表职工参与企业民主管理 -/
def employeeDirectorSupervisorRepresentation (limitedLiabilityCompany jointStockCompany employeeDirector employeeSupervisor workerRepresentation : Bool) : Bool :=
  (limitedLiabilityCompany || jointStockCompany) && (employeeDirector || employeeSupervisor) && workerRepresentation

theorem employeeDirectorSupervisorRepresentationBoundary :
    employeeDirectorSupervisorRepresentation true true true true true = true ∧ employeeDirectorSupervisorRepresentation true true true true false = false := by decide

example : employeeDirectorSupervisorRepresentation true true true true true = true := by decide
example : employeeDirectorSupervisorRepresentation true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市企业职工民主管理条例».Extra8
