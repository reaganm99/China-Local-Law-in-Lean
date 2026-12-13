import Std

/- 《山西省涉及国家安全事项建设项目管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
-/

namespace LocalLaw.«山西省».«本级».«山西省涉及国家安全事项建设项目管理条例»

/- 原文
第十一条　设区的市国家安全机关对申请人提出的许可申请，应当根据下列情况分别作出处理：
（一）申请材料存在错误可以当场更正的，应当允许申请人当场更正；
（二）申请材料不齐全或者不符合法定形式的，应当当场或者在五个工作日内一次性告知申请人需要补正的全部内容，逾期未告知的，自收到申请材料之日起即为受理；
（三）申请事项属于国家安全机关职权范围，申请材料齐全、符合法定形式，或者申请人按照要求提交全部补正申请材料的，应当予以受理，并当场出具书面凭证。
-/

/- 申请材料不齐全或不符合法定形式时的补正告知。将当场或五个工作日内一次性告知全部补正内容作为有效告知，逾期未有效告知则自收件日起受理 -/
def correctionNoticeRequired (complete legallyFormatted : Bool) : Bool :=
  !complete || !legallyFormatted

def timelyCompleteNotice (notice : Option (Nat × Bool)) : Bool :=
  match notice with
  | none => false
  | some (elapsedWorkdays, allCorrectionsInOneNotice) =>
    decide (elapsedWorkdays ≤ 5) && allCorrectionsInOneNotice

def deemedAcceptedFromReceipt
    (complete legallyFormatted periodExpired : Bool) (notice : Option (Nat × Bool)) : Bool :=
  correctionNoticeRequired complete legallyFormatted &&
    periodExpired && !timelyCompleteNotice notice

theorem sixthWorkdayNoticeTriggersReceiptDateAcceptance (legallyFormatted : Bool) :
    deemedAcceptedFromReceipt false legallyFormatted true (some (6, true)) = true := rfl

example : deemedAcceptedFromReceipt true false true none = true := by decide
example : deemedAcceptedFromReceipt false true true (some (5, true)) = false := by decide
example : deemedAcceptedFromReceipt false true false none = false := by decide
example : deemedAcceptedFromReceipt false true true (some (5, false)) = true := by decide

/- 原文
第二十五条　涉及国家安全事项建设项目的投资人、所有人、管理人、使用人应当按照许可确定的条件和国家安全机关的要求进行项目建设、管理、使用等活动，履行维护国家安全义务，保守国家秘密。
国家安全机关工作人员实施监督检查，对国家秘密、商业秘密和个人隐私负有保密义务。
-/

/- 国家安全机关工作人员实施监督检查时的保密义务。将商业秘密和个人隐私与国家秘密并列纳入应保密事项 -/
def inspectionConfidentialityRequired
    (duringInspection stateSecret commercialSecret personalPrivacy : Bool) : Bool :=
  duringInspection && (stateSecret || commercialSecret || personalPrivacy)

theorem commercialSecretsAndPrivacyIndependentlyProtected :
    inspectionConfidentialityRequired true false true false = true ∧
    inspectionConfidentialityRequired true false false true = true :=
  ⟨rfl, rfl⟩

example : inspectionConfidentialityRequired true true false false = true := by decide
example : inspectionConfidentialityRequired true false false false = false := by decide
example : inspectionConfidentialityRequired false false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省涉及国家安全事项建设项目管理条例»
