import Std

/- 《辽阳市文明行为促进条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2017-12-20，施行日 2017-12-20
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市文明行为促进条例»

/- 原文
第三十三条　以辱骂、威胁、推搡或者公然侮辱等方式打击报复劝阻人、投诉人、举报人的，尚未构成违反治安管理行为的，责令改正，处警告或者二百元以下罚款。
法律、法规对前款规定的不文明行为已有处罚规定的，前款处罚由相关行政执法部门实施；法律、法规没有处罚规定的，前款处罚由公安机关实施。
行政执法部门应当将按照本条例规定作出的处罚决定，作为当事人个人信用信息予以记录。
-/

/- 第一、二款所规定的打击报复处理。对条文所列人员实施条文所称打击报复且尚未构成违反治安管理行为时，责令改正，并处警告或二百元以下罚款；法律、法规已有处罚规定时由相关行政执法部门执行，否则由公安机关执行。 -/
inductive RetaliationPenalty where
  | warning
  | fine (yuan : Nat)

def penaltyWithinLimit : RetaliationPenalty → Bool
  | .warning => true
  | .fine yuan => yuan <= 200

def policeRetaliationOrder (targetProtected retaliation constitutedPublicOrderViolation
    priorPenaltyRule : Bool) (penalty : RetaliationPenalty) : Bool :=
  targetProtected && retaliation && !constitutedPublicOrderViolation &&
    !priorPenaltyRule && penaltyWithinLimit penalty

theorem retaliationWithoutPriorPenaltyRule (yuan : Nat) :
    policeRetaliationOrder true true false false (.fine yuan) = true ↔ yuan ≤ 200 := by
  simp [policeRetaliationOrder, penaltyWithinLimit]

example : policeRetaliationOrder true true false false (.fine 200) = true := by decide
example : policeRetaliationOrder true true false false (.fine 201) = false := by decide
example : policeRetaliationOrder true true false true .warning = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市文明行为促进条例»


/- 《辽阳市文明行为促进条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2017-12-20，施行日 2017-12-20
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市文明行为促进条例».Extra15

/- 原文
第十五条　鼓励无偿献血和自愿捐献造血干细胞、遗体或者遗体器官。对捐献者及其配偶和直系亲属在临床用血、造血干细胞移植等方面，依法给予优先或者优惠待遇。
-/

/- 鼓励捐献与待遇。鼓励无偿献血及自愿捐献所列对象，捐献者、配偶、直系亲属在所列事项依法获得优先或优惠。 -/
inductive DonationCategory where
  | blood | hematopoieticStemCells | body | deceasedDonorOrgan | other
  deriving DecidableEq
inductive RelativeCategory where
  | donor | spouse | linealRelative | other
  deriving DecidableEq
inductive CareDomain where
  | clinicalBloodUse | stemCellTransplant | similarCoveredMatter | unrelated
  deriving DecidableEq
def encouragesLiaoyangDonation (category : DonationCategory) (unpaid voluntary : Bool) : Bool :=
  match category with
  | .blood => unpaid
  | .hematopoieticStemCells | .body | .deceasedDonorOrgan => voluntary
  | .other => false
def donationPreferenceEligibility (category : DonationCategory) (relation : RelativeCategory) (domain : CareDomain)
    (unpaid voluntary legallyProvided : Bool) : Bool :=
  encouragesLiaoyangDonation category unpaid voluntary && (relation != .other) &&
    (domain != .unrelated) && legallyProvided
theorem liaoyangSpouseTreatmentIff (legallyProvided : Bool) :
    donationPreferenceEligibility .blood .spouse .clinicalBloodUse true true legallyProvided = true ↔
    legallyProvided = true := by rfl
example : encouragesLiaoyangDonation .deceasedDonorOrgan false true = true := by decide
example : encouragesLiaoyangDonation .deceasedDonorOrgan true false = false := by decide
example : donationPreferenceEligibility .blood .other .clinicalBloodUse true true true = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市文明行为促进条例».Extra15
