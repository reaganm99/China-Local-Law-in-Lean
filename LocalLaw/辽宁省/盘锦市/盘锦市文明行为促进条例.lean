import Std

/- 《盘锦市文明行为促进条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2020-04-07，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市文明行为促进条例»

/- 原文
第二十九条　单位和个人有权利用手机、行车记录仪等电子设备，录制、拍摄不文明行为，并向有关部门投诉、举报。
市、县（区）人民政府应当设立投诉、举报平台并及时查处、反馈结果。受理投诉、举报的相关部门应当为投诉人、举报人保密。
-/

/- 投诉举报受理部门。相关部门受理不文明行为投诉或举报后，应当为相应人员保密。 -/
def confidentialityRequired (acceptedComplaint acceptedReport : Bool) : Bool :=
  acceptedComplaint || acceptedReport

theorem confidentialityAfterReport (acceptedComplaint : Bool) :
    confidentialityRequired acceptedComplaint true = true := by
  cases acceptedComplaint <;> decide

example : confidentialityRequired false true = true := by decide
example : confidentialityRequired false false = false := by decide

/- 原文
第三十条　市、县（区）人民政府应当设立不文明行为曝光平台。对违反本条例规定受到行政处罚且社会影响恶劣、群众反映集中的不文明行为，依法予以曝光，但涉及未成年人个人信息、个人隐私、国家秘密、商业秘密以及其他法律规定不得公开的信息除外。
-/

/- 不文明行为曝光条件。曝光须符合行政处罚、社会影响恶劣和群众反映集中三项条件，且不得涉及依法不得公开的信息。 -/
def exposureEligible (penalized severeImpact concentratedFeedback : Bool)
    (minorInfo privacy stateSecret tradeSecret otherwiseProtected : Bool) : Bool :=
  penalized && severeImpact && concentratedFeedback &&
    !(minorInfo || privacy || stateSecret || tradeSecret || otherwiseProtected)

theorem privacyBarsExposure (penalized severeImpact concentratedFeedback
    minorInfo stateSecret tradeSecret otherwiseProtected : Bool) :
    exposureEligible penalized severeImpact concentratedFeedback
      minorInfo true stateSecret tradeSecret otherwiseProtected = false := by
  simp [exposureEligible]

example : exposureEligible true true true false false false false false = true := by decide
example : exposureEligible true true false false false false false false = false := by decide
example : exposureEligible true true true true false false false false = false := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市文明行为促进条例»


/- 《盘锦市文明行为促进条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2020-04-07，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市文明行为促进条例».Extra25

/- 原文
第二十五条　无偿献血，捐献造血干细胞、人体器官（组织）、遗体的，本人及其配偶、直系亲属可以在临床用血、人体器官（组织）移植等方面，依法获得优先或者优惠待遇。
-/

/- 全文。对法定捐献情形，本人、配偶或直系亲属可在临床用血、人体器官（组织）移植等方面依法获得优先或优惠待遇；须满足相应法定条件。 -/
inductive Donation where
  | unpaidBlood | hematopoieticStemCells | organOrTissue | remains | other
  deriving DecidableEq

inductive Beneficiary where
  | donor | spouse | linealRelative | other
  deriving DecidableEq

inductive BenefitArea where
  | clinicalBlood | organOrTissueTransplant | other (coveredByLaw : Bool)

def coveredBenefitArea : BenefitArea → Bool
  | .clinicalBlood | .organOrTissueTransplant => true
  | .other coveredByLaw => coveredByLaw

def eligibleForPriorityOrPreference (donation : Donation) (person : Beneficiary)
    (area : BenefitArea) (legalConditionsMet : Bool) : Bool :=
  legalConditionsMet && donation != .other && person != .other && coveredBenefitArea area

theorem spouseRequiresLegalConditions (donation : Donation) (area : BenefitArea) :
    eligibleForPriorityOrPreference donation .spouse area false = false := rfl

example : eligibleForPriorityOrPreference .unpaidBlood .spouse .clinicalBlood true = true := by decide
example : eligibleForPriorityOrPreference .remains .other .organOrTissueTransplant true = false := by decide
example : eligibleForPriorityOrPreference .organOrTissue .linealRelative (.other false) true = false := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市文明行为促进条例».Extra25
