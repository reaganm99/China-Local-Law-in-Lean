import Std

/- 《苏州市人民代表大会代表议案工作条例》
苏州市人民代表大会 · 索引公布日 2026-04-10，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市人民代表大会代表议案工作条例»

/- 原文
第九条　代表议案一般在市人民代表大会会议期间提出，也可以在大会闭会期间提出。
在会议期间提出的代表议案，由各代表团记录、核对后，在市人民代表大会主席团（以下简称主席团）决定的代表议案截止时间前送交大会秘书处。
在闭会期间提出的代表议案，经县级市（区）人民代表大会常务委员会代表议案工作机构记录、核对后送交，或者由代表直接送交市人民代表大会常务委员会代表议案工作机构。
-/

/- 代表议案送交流程。会议期间由代表团记录、核对并在截止前交大会秘书处，闭会期间经县级市（区）常委会议案机构记录、核对后送交，或由代表直接送交市常委会议案机构 -/
inductive MotionSubmissionRoute where
  | delegationToSecretariat
  | districtOfficeForwarding
  | representativeToMunicipalOffice

def followsSubmissionRoute (inSession recorded checked beforeDeadline : Bool)
    (route : MotionSubmissionRoute) : Bool :=
  match route with
  | .delegationToSecretariat => inSession && recorded && checked && beforeDeadline
  | .districtOfficeForwarding => !inSession && recorded && checked
  | .representativeToMunicipalOffice => !inSession

theorem directRecessSubmission (recorded checked beforeDeadline : Bool) :
    followsSubmissionRoute false recorded checked beforeDeadline
      .representativeToMunicipalOffice = true := rfl

example : followsSubmissionRoute true true true false .delegationToSecretariat = false := by decide
example : followsSubmissionRoute false true true false .districtOfficeForwarding = true := by decide
example : followsSubmissionRoute false true false false .districtOfficeForwarding = false := by decide

/- 原文
第十六条　列入大会会议议程的代表议案，在交付全体会议表决或者决定前，提出议案的领衔代表书面要求撤回的或者部分附议代表要求撤回导致联名提出该议案代表不足十人的，经主席团同意，会议对该议案的审议即行终止。
未列入大会会议议程的代表议案，提出议案的领衔代表书面要求撤回的或者部分附议代表要求撤回导致联名提出该议案代表不足十人的，对该议案的处理即行终止。
-/

/- 撤回引起的议案审议或处理终止。领衔代表书面请求撤回，或者附议代表撤回请求使联名代表不足十人时，未列入议程的议案终止处理，已列入议程的议案须在交付全体会议表决或决定前且经主席团同意才终止审议 -/
def endsOnWithdrawal (onAgenda beforePlenary presidiumConsents leadWritten
    cosignerWithdrawal : Bool) (remainingJointSponsors : Nat) : Bool :=
  let withdrawalGround := leadWritten || (cosignerWithdrawal && decide (remainingJointSponsors < 10))
  withdrawalGround && (!onAgenda || (beforePlenary && presidiumConsents))

theorem agendaWithdrawalNeedsConsent (beforePlenary leadWritten cosignerWithdrawal : Bool)
    (remainingJointSponsors : Nat) :
    endsOnWithdrawal true beforePlenary false leadWritten cosignerWithdrawal
      remainingJointSponsors = false := by
  simp [endsOnWithdrawal]

example : endsOnWithdrawal true true true false true 9 = true := by decide
example : endsOnWithdrawal false false false false true 10 = false := by decide
example : endsOnWithdrawal false false false true false 12 = true := by decide
example : endsOnWithdrawal true false true true false 12 = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市人民代表大会代表议案工作条例»
