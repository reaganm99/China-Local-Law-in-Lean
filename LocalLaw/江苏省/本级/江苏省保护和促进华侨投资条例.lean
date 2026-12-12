import Std

/- 《江苏省保护和促进华侨投资条例》
江苏省人民代表大会常务委员会 · 索引公布日 2016-01-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
-/

namespace LocalLaw.«江苏省».«本级».«江苏省保护和促进华侨投资条例»

/- 原文
第二十三条　华侨投资者及其所聘华侨员工的子女在本省就学的，享受与当地学生同等待遇，并可以按照规定给予适当照顾。
-/

/- 子女在本省就学。华侨投资者和受聘华侨员工的子女在本省就学时享受同等待遇，按规定可以获得适当照顾。 -/
def equalSchoolTreatment (studiesInProvince investorChild employeeChild : Bool) : Bool :=
  studiesInProvince && (investorChild || employeeChild)

def permitsAdditionalSchoolCare
    (studiesInProvince investorChild employeeChild meetsCareRules : Bool) : Bool :=
  equalSchoolTreatment studiesInProvince investorChild employeeChild && meetsCareRules

theorem equalTreatmentIndependentOfExtraCare (investorChild employeeChild : Bool)
    (h : (investorChild || employeeChild) = true) :
    equalSchoolTreatment true investorChild employeeChild = true ∧
    permitsAdditionalSchoolCare true investorChild employeeChild false = false := by
  simp [equalSchoolTreatment, permitsAdditionalSchoolCare, h]

example : permitsAdditionalSchoolCare true false true true = true := by decide
example : equalSchoolTreatment false true false = false := by decide

/- 原文
第二十六条　因公共利益的需要，确需对华侨投资者投资的、华侨本人购置的不动产进行征收的，应当按照法定程序办理，并依法给予补偿。
-/

/- 不动产征收程序和补偿。出于公共利益且确需征收华侨投资者投资或者华侨本人购置的不动产时，应履行法定程序并依法补偿。 -/
def coveredExpropriation
    (publicInterest necessary investorProperty personallyPurchased : Bool) : Bool :=
  publicInterest && necessary && (investorProperty || personallyPurchased)

def satisfiesExpropriationDuties
    (publicInterest necessary investorProperty personallyPurchased procedure compensation : Bool) :
    Bool :=
  !coveredExpropriation publicInterest necessary investorProperty personallyPurchased ||
    (procedure && compensation)

theorem requiredExpropriationNeedsCompensation (investorProperty personallyPurchased : Bool)
    (h : (investorProperty || personallyPurchased) = true) (compensation : Bool) :
    satisfiesExpropriationDuties true true investorProperty personallyPurchased true compensation =
      compensation := by
  simp [satisfiesExpropriationDuties, coveredExpropriation, h]

example : satisfiesExpropriationDuties true true false true true true = true := by decide
example : satisfiesExpropriationDuties true true true false true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省保护和促进华侨投资条例»
