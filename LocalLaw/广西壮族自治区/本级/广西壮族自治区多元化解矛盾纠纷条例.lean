import Std

/- 《广西壮族自治区多元化解矛盾纠纷条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区多元化解矛盾纠纷条例»

/- 原文
第二十九条　调解组织可以依当事人申请调解，也可以主动调解，但当事人拒绝调解的除外。
对不适合调解或者调解不成的纠纷，调解组织可以向当事人提供咨询意见，引导其选择适宜的途径解决矛盾纠纷。
调解组织应当将调解规范、流程等内容在办公场所醒目位置公布，为当事人提供清晰、便捷的途径引导。
-/

/- 调解组织开始调解的情形。调解组织可以依申请或者主动调解，但当事人拒绝的除外。 -/
def mayStartMediation (requested initiated refused : Bool) : Bool :=
  (requested || initiated) && !refused

theorem refusal_blocks_mediation (requested initiated : Bool) :
    mayStartMediation requested initiated true = false := by
  cases requested <;> cases initiated <;> rfl

example : mayStartMediation false true false = true := rfl
example : mayStartMediation false false false = false := rfl

/- 原文
第三十二条　当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的，调解组织应当制作调解协议。依法不制作调解协议的，调解组织应当记录在案，并由当事人签字。
经当事人一致同意，调解组织可以仅对无争议事项作书面记载，并由当事人签字。
-/

/- 达成全部或部分协议时的文书义务。对全部或部分争议事项达成协议时应制作调解协议，依法不制作时应记录并由当事人签字。 -/
inductive AgreementScope where
  | allMatters | someMatters | none

inductive RecordDuty where
  | agreementDocument | signedRecord | noDutyFromFirstParagraph

def agreementRecordDuty (scope : AgreementScope) (lawfulException : Bool) : RecordDuty :=
  match scope with
  | .none => .noDutyFromFirstParagraph
  | .allMatters | .someMatters =>
    if lawfulException then .signedRecord else .agreementDocument

theorem partial_agreement_exception_requires_signed_record :
    agreementRecordDuty .someMatters true = .signedRecord := rfl

example : agreementRecordDuty .someMatters false = .agreementDocument := rfl
example : agreementRecordDuty .none true = .noDutyFromFirstParagraph := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区多元化解矛盾纠纷条例»
