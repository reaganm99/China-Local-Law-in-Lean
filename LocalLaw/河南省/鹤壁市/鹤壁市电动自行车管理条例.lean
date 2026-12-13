import Std

/- 《鹤壁市电动自行车管理条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2022-08-25，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市电动自行车管理条例»

/- 原文
第十三条　鼓励和支持电动自行车销售者和所有权人采取以旧换新、折价回购等方式提前报废不符合国家安全技术标准的电动自行车。
鼓励和支持电动自行车所有权人投保第三者责任险、人身意外伤害险等非机动车保险。鼓励和支持商业保险企业为电动自行车所有权人投保提供优惠和便利。
-/

/- 鼓励措施。以旧换新或折价回购提前报废时，将不符合国家安全技术标准作为该条支持措施的对象条件。本条还鼓励车主投保非机动车保险，并鼓励商业保险企业为车主投保提供优惠和便利。 -/
def earlyRetirementSupported (meetsStandard tradeIn discountBuyback : Bool) : Bool :=
  !meetsStandard && (tradeIn || discountBuyback)

theorem compliant_vehicle_outside_trade_in_support (discountBuyback : Bool) :
    earlyRetirementSupported true true discountBuyback = false := by
  rfl

example : earlyRetirementSupported false false true = true := by decide
example : earlyRetirementSupported true false true = false := by decide

def ownerInsuranceEncouraged
    (isOwner thirdPartyLiability personalAccident otherNonMotorInsurance : Bool) : Bool :=
  isOwner && (thirdPartyLiability || personalAccident || otherNonMotorInsurance)

def insurerAssistanceEncouraged
    (commercialInsurer aidsOwnerEnrollment offersDiscount facilitatesEnrollment : Bool) : Bool :=
  commercialInsurer && aidsOwnerEnrollment && (offersDiscount || facilitatesEnrollment)

theorem no_owner_insurance_encouragement_for_non_owner
    (thirdPartyLiability personalAccident otherNonMotorInsurance : Bool) :
    ownerInsuranceEncouraged false thirdPartyLiability personalAccident otherNonMotorInsurance =
      false := by rfl

example : ownerInsuranceEncouraged true false true false = true := by decide
example : ownerInsuranceEncouraged true false false false = false := by decide
example : insurerAssistanceEncouraged true true false true = true := by decide
example : insurerAssistanceEncouraged true false true true = false := by decide

/- 原文
第十九条　违反本条例第十二条规定，电动自行车驾驶员或者乘坐人未佩戴安全头盔的，由公安机关交通管理部门处警告，拒不改正的，处二十元罚款。
-/

/- 头盔义务违反后的处理。以第十二条所涉未佩戴头盔的违反事实及拒不改正为罚款条件，未拒绝改正时保留警告。 -/
def helmetFine (helmetViolation refusesCorrection : Bool) : Nat :=
  if helmetViolation && refusesCorrection then 20 else 0

def helmetWarning (helmetViolation refusesCorrection : Bool) : Bool :=
  helmetViolation && !refusesCorrection

theorem no_refusal_no_helmet_fine (helmetViolation : Bool) :
    helmetFine helmetViolation false = 0 := by
  cases helmetViolation <;> rfl

example : helmetFine true true = 20 := by decide
example : helmetWarning true false = true ∧ helmetFine true false = 0 := by decide
example : helmetWarning false true = false ∧ helmetFine false true = 0 := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市电动自行车管理条例»
