import Std

/- 《池州市文明行为促进条例》
池州市人民代表大会常务委员会 · 索引公布日 2020-08-11，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
-/

namespace LocalLaw.«安徽省».«池州市».«池州市文明行为促进条例»

/- 原文
第四条　市和县、区精神文明建设指导委员会统筹本行政区域内文明行为促进工作。
市和县、区精神文明建设指导委员会办事机构具体负责本区域内文明行为促进工作的指导协调、督促检查和测评评估。
-/

/- 第二款办事机构职责。同一行政区域内，市、县、区精神文明建设指导委员会办事机构负责指导协调、督促检查及测评评估 -/
inductive CivilityDuty where
  | guidance | inspection | evaluation | directManagement
  deriving DecidableEq

def civilityOfficeResponsible (localOffice withinJurisdiction : Bool)
    (duty : CivilityDuty) : Prop :=
  localOffice = true ∧ withinJurisdiction = true ∧
    (duty = .guidance ∨ duty = .inspection ∨ duty = .evaluation)

theorem localCivilityOfficeDuties (localOffice withinJurisdiction : Bool)
    (office : localOffice = true) (within : withinJurisdiction = true) :
    civilityOfficeResponsible localOffice withinJurisdiction .guidance ∧
    civilityOfficeResponsible localOffice withinJurisdiction .inspection ∧
    civilityOfficeResponsible localOffice withinJurisdiction .evaluation := by
  simp [civilityOfficeResponsible, office, within]

example : civilityOfficeResponsible true true .evaluation := by
  simp [civilityOfficeResponsible]

example : ¬ civilityOfficeResponsible true false .evaluation := by
  simp [civilityOfficeResponsible]

/- 原文
第十四条　尊重和关爱见义勇为人员，保护见义勇为人员合法权益，并依法为其提供法律援助。
尊重造血干细胞、遗体、人体器官捐献者的捐献意愿，依法保护其人格权。
无偿献血者本人及其配偶、直系亲属可以在血液临床使用方面依法获得优惠待遇。
对慈善公益活动中表现突出的单位和人员按照规定给予表彰。捐赠财产用于慈善活动的，依法享受税收优惠。
-/

/- 第四款慈善公益表彰。单位和个人在慈善公益活动中表现突出并符合适用规定的，应当获得表彰 -/
def charityRecognitionDue (outstandingCharitableActivity meetsCriteria : Bool) : Bool :=
  outstandingCharitableActivity && meetsCriteria

theorem charityRecognitionRequiresApplicableCriteria (outstanding meetsCriteria : Bool)
    (recognized : charityRecognitionDue outstanding meetsCriteria = true) :
    meetsCriteria = true := by
  cases outstanding <;> cases meetsCriteria <;> simp_all [charityRecognitionDue]

example : charityRecognitionDue true true = true := by decide
example : charityRecognitionDue true false = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市文明行为促进条例»
