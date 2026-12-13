import Std

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
深圳市人民代表大会常务委员会 · 索引公布日 2004-08-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会关于代表议案办理规定»

/- 原文
第四条　常务委员会主任会议（以下简称主任会议）领导、协调代表议案的督办工作。
常务委员会选举联络人事任免工作委员会是代表议案督办工作的办事部门，负责代表议案的登记、转交、联系等具体事务性工作。
具体督办工作由主任会议确定的专门委员会、工作委员会（以下简称督办部门）负责。
-/

/- 登记、转交及联系。由常务委员会选举联络人事任免工作委员会负责 -/
inductive MotionBody where
  | directorsMeeting | electionLiaisonAppointmentsCommittee | designatedSupervisionDepartment
  deriving DecidableEq

def handlesRegistrationTransferLiaison (body : MotionBody) : Prop :=
  body = .electionLiaisonAppointmentsCommittee

theorem directorsNotClericalOffice :
    ¬ handlesRegistrationTransferLiaison .directorsMeeting := by
  unfold handlesRegistrationTransferLiaison; decide

example : handlesRegistrationTransferLiaison .electionLiaisonAppointmentsCommittee := by
  rfl
example : ¬ handlesRegistrationTransferLiaison .designatedSupervisionDepartment := by
  unfold handlesRegistrationTransferLiaison; decide

/- 原文
第十条　市政府认为代表议案可以在六个月内办理完毕的，经主任会议同意，可以不提交办理方案，直接将办结报告提请常务委员会会议审议。
-/

/- 直接提请审议办结报告。市政府认为六个月内办结且主任会议同意时可免交办理方案 -/
def maySubmitDirectReport (estimatedMonths : Nat) (consent : Bool) : Bool :=
  decide (estimatedMonths ≤ 6) && consent

theorem consentRequiredForDirectReport (months : Nat) :
    maySubmitDirectReport months false = false := by
  simp [maySubmitDirectReport]

example : maySubmitDirectReport 6 true = true := by decide
example : maySubmitDirectReport 7 true = false := by decide

/- 原文
第二十一条　本规定自公布之日起实行。
-/

/- 公布日起实行。以题录公布日为起点，按年月日编码比较 -/
def commencementDate : Nat := 20040816

def reachedCommencement (dateCode : Nat) : Bool :=
  decide (commencementDate ≤ dateCode)

theorem publicationDayIncluded : reachedCommencement 20040816 = true := by decide

example : reachedCommencement 20040816 = true := by decide
example : reachedCommencement 20040815 = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会关于代表议案办理规定»
