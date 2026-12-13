import Std

/- 《常州市养犬管理条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
-/

namespace LocalLaw.«江苏省».«常州市».«常州市养犬管理条例»

/- 原文
第二十二条　犬只死亡的，应当按照动物防疫相关规定，进行无害化处理。重点管理区内，养犬人应当自行或者委托养犬登记办理机构将死亡犬只送交无害化处理场所处理。
-/

/- 重点管理区内死亡犬只的送交义务。养犬人须将死亡犬只送交无害化处理场所，可自行送交或委托养犬登记办理机构 -/
def KeyAreaCarcassDeliveryComplies (inKeyArea selfDelivered registrationAgencyDelivered : Bool) :
    Prop :=
  inKeyArea = true → selfDelivered = true ∨ registrationAgencyDelivered = true

theorem eitherDeliveryRouteSuffices {inKeyArea selfDelivered agencyDelivered : Bool}
    (h : selfDelivered = true ∨ agencyDelivered = true) :
    KeyAreaCarcassDeliveryComplies inKeyArea selfDelivered agencyDelivered := fun _ => h

example : KeyAreaCarcassDeliveryComplies true false true := by
  unfold KeyAreaCarcassDeliveryComplies
  decide
example : ¬ KeyAreaCarcassDeliveryComplies true false false := by
  unfold KeyAreaCarcassDeliveryComplies
  decide

/- 原文
第三十二条　违反本条例第二十条第一款第一项、第二项规定，携犬进入禁止进入场所的，由公安机关责令改正，处五十元以上五百元以下罚款。
违反本条例第二十条第二款规定，在禁止区域或者禁止时间携犬进入的，由公安机关责令改正，处五十元以上五百元以下罚款。
-/

/- 两款规定的责令改正与罚款。携犬进入第二十条第一款第一或第二项禁止场所，或违反第二款在禁止区域或禁止时间携犬进入，由公安机关责令改正，罚款五十至五百元 -/
def ProhibitedDogEntryPenaltyComplies
    (prohibitedListedPlace prohibitedArea prohibitedTime policeOrderedCorrection : Bool)
    (fineYuan : Nat) : Prop :=
  (prohibitedListedPlace = true ∨ prohibitedArea = true ∨ prohibitedTime = true) ∧
    policeOrderedCorrection = true ∧ 50 ≤ fineYuan ∧ fineYuan ≤ 500

theorem entryPenaltyCombinesCorrectionAndFine {place area time correction : Bool} {fine : Nat}
    (h : ProhibitedDogEntryPenaltyComplies place area time correction fine) :
    correction = true ∧ 50 ≤ fine ∧ fine ≤ 500 := h.2

example : ProhibitedDogEntryPenaltyComplies false false true true 50 := by
  unfold ProhibitedDogEntryPenaltyComplies
  decide
example : ProhibitedDogEntryPenaltyComplies true false false true 500 := by
  unfold ProhibitedDogEntryPenaltyComplies
  decide
example : ¬ ProhibitedDogEntryPenaltyComplies false true false true 501 := by
  unfold ProhibitedDogEntryPenaltyComplies
  decide
example : ¬ ProhibitedDogEntryPenaltyComplies true false false false 200 := by
  unfold ProhibitedDogEntryPenaltyComplies
  decide

end LocalLaw.«江苏省».«常州市».«常州市养犬管理条例»


/- 《常州市养犬管理条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
-/

namespace LocalLaw.«江苏省».«常州市».«常州市养犬管理条例».Extra7

/- 原文
第七条　本市实行犬只狂犬病强制免疫制度。
犬只出生满九十日起三十日内以及免疫有效期届满前，养犬人应当为犬只免疫接种狂犬病疫苗，并取得动物诊疗机构出具的犬只狂犬病免疫证明。
-/

/- 养犬人取得免疫证明的义务。在条文规定的初次及续期节点，养犬人应取得动物诊疗机构出具的犬只狂犬病免疫证明。 -/
def satisfiesCertificateDuty (dutyDue clinicCertificate : Bool) : Bool :=
  !dutyDue || clinicCertificate

theorem dueCertificateRequiresClinic (clinicCertificate : Bool) :
    satisfiesCertificateDuty true clinicCertificate = clinicCertificate := by
  cases clinicCertificate <;> rfl

example : satisfiesCertificateDuty true true = true := rfl
example : satisfiesCertificateDuty true false = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市养犬管理条例».Extra7
