import Std

/- 《呼和浩特市残疾人保障条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2009-11-27，施行日 2010-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市残疾人保障条例»

/- 原文
第十八条　企业、非全额拨款的事业单位、民办非企业单位的残疾人就业保障金由地税部门依法征收，交财政专户存储，专款专用，并接受同级财政、审计部门监督检查。
未足额缴纳或者未经批准逾期不缴纳残疾人就业保障金的，由征收部门责令限期缴纳；逾期仍不缴纳的，从欠缴之日起按日加收千分之五的滞纳金。滞纳金的加收不得超过应缴纳的残疾人就业保障金。
-/

/- 第二款。未足额缴纳或未经批准逾期不缴纳，且责令限期后仍未缴纳的，模型以千分之一货币单位计算滞纳金，上限为应缴保障金 -/
def lateFeeMilli (due arrears days : Nat)
    (underpaid overdue approved unpaidAfterOrder : Bool) : Nat :=
  if (underpaid || (overdue && !approved)) && unpaidAfterOrder then
    min (due * 1000) (arrears * days * 5)
  else 0

theorem lateFeeCapped (due arrears days : Nat)
    (underpaid overdue approved unpaidAfterOrder : Bool) :
    lateFeeMilli due arrears days underpaid overdue approved unpaidAfterOrder ≤ due * 1000 := by
  unfold lateFeeMilli
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

example : lateFeeMilli 100 80 2 true false false true = 800 := by decide
example : lateFeeMilli 100 100 201 false true false true = 100000 := by decide
example : lateFeeMilli 100 100 201 false true true true = 0 := by decide
example : lateFeeMilli 100 80 2 true false false false = 0 := by decide

/- 原文
第二十一条　市和旗县区人民政府应当制定、完善有关政策，扶持兴办福利企业，对增加安置残疾人就业的福利企业给予一次性补贴；对扩大再生产的福利企业，给予贷款利息补贴；给福利企业的残疾职工办理意外伤害保险；对缴纳基本养老保险费的贫困残疾人个体工商户给予适当补贴。
-/

/- 福利企业补贴。福利企业增加安置残疾人就业和扩大再生产分别触发一次性补贴和贷款利息补贴 -/
def enterpriseSubsidies (welfare addedPlacements expanded : Bool) : Bool × Bool :=
  (welfare && addedPlacements, welfare && expanded)

theorem bothSubsidies (welfare addedPlacements expanded : Bool) :
    enterpriseSubsidies welfare addedPlacements expanded = (true, true) ↔
      welfare = true ∧ addedPlacements = true ∧ expanded = true := by
  cases welfare <;> cases addedPlacements <;> cases expanded <;> decide

example : enterpriseSubsidies true true true = (true, true) := by decide
example : enterpriseSubsidies true true false = (true, false) := by decide
example : enterpriseSubsidies false true true = (false, false) := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市残疾人保障条例»


/- 《呼和浩特市残疾人保障条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2009-11-27，施行日 2010-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市残疾人保障条例».Extra23

/- 原文
第二十三条　政府采购在同等条件下，优先购买残疾人集中就业单位的产品和服务。
-/

/- 政府采购优先适用条件。同等条件下政府采购优先购买残疾人集中就业单位产品服务。 -/
def disabilityEmploymentProcurementPreference (governmentProcurement equalConditions producerIsConcentratedDisabilityEmploymentUnit coveredProductsOrServices : Bool) : Bool :=
  governmentProcurement && equalConditions && producerIsConcentratedDisabilityEmploymentUnit && coveredProductsOrServices

theorem disabilityEmploymentProcurementPreferenceIff (governmentProcurement equalConditions producerIsConcentratedDisabilityEmploymentUnit coveredProductsOrServices : Bool) :
    disabilityEmploymentProcurementPreference governmentProcurement equalConditions producerIsConcentratedDisabilityEmploymentUnit coveredProductsOrServices = true ↔ governmentProcurement = true ∧ equalConditions = true ∧ producerIsConcentratedDisabilityEmploymentUnit = true ∧ coveredProductsOrServices = true := by
  simp [disabilityEmploymentProcurementPreference, Bool.and_eq_true, and_assoc]

example : disabilityEmploymentProcurementPreference true true true true = true := by decide
example : disabilityEmploymentProcurementPreference false true true true = false := by decide
example : disabilityEmploymentProcurementPreference true false true true = false := by decide
example : disabilityEmploymentProcurementPreference true true false true = false := by decide
example : disabilityEmploymentProcurementPreference true true true false = false := by decide

/- 原文
第二十四条　市和旗县区公共图书馆、图书阅览室设立盲文读物、盲人有声读物图书室，并采取多种方式为盲人阅读提供方便。
-/

/- 公共图书服务无障碍。市旗县区公共图书馆或阅览室须设置盲文和有声读物图书室并提供阅读便利。 -/
def accessiblePublicLibrary (cityOrCountyPublicLibraryOrReadingRoom brailleMaterials audioMaterials variedReadingAssistance : Bool) : Bool :=
  !(cityOrCountyPublicLibraryOrReadingRoom) || (brailleMaterials && audioMaterials && variedReadingAssistance)
theorem accessiblePublicLibraryRequired (brailleMaterials audioMaterials variedReadingAssistance : Bool) :
    accessiblePublicLibrary true brailleMaterials audioMaterials variedReadingAssistance = true ↔ brailleMaterials = true ∧ audioMaterials = true ∧ variedReadingAssistance = true := by
  simp [accessiblePublicLibrary, Bool.and_eq_true, and_assoc]
example : accessiblePublicLibrary true true true true = true := by decide
example : accessiblePublicLibrary true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市残疾人保障条例».Extra23
