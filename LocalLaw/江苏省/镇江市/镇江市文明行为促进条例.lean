import Std

/- 《镇江市文明行为促进条例》
镇江市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-06-09
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市文明行为促进条例»

/- 原文
第九条　单位和个人有权对不文明行为予以劝阻，对不听劝阻的可以向政府公共服务热线或者有关部门投诉、举报。
市、县级市（区）人民政府及其有关部门应当受理不文明行为的投诉、举报，依法及时处理，并为投诉、举报的单位和个人保密。
-/

/- 不文明行为经劝阻未改后的投诉举报渠道。以不听劝阻为本条明示的投诉举报情形，区分政府公共服务热线、有关部门与其他渠道。 -/
inductive ComplaintChannel where
  | publicHotline
  | competentDepartment
  | other
  deriving DecidableEq

def UsesArticle9ComplaintRoute (uncivil ignoredDiscouragement : Bool)
    (channel : ComplaintChannel) : Prop :=
  uncivil = true ∧ ignoredDiscouragement = true ∧
    (channel = .publicHotline ∨ channel = .competentDepartment)

theorem complaintThroughListedChannel (channel : ComplaintChannel)
    (listed : channel = .publicHotline ∨ channel = .competentDepartment) :
    UsesArticle9ComplaintRoute true true channel :=
  ⟨rfl, rfl, listed⟩

example : UsesArticle9ComplaintRoute true true .competentDepartment := by
  unfold UsesArticle9ComplaintRoute
  decide

example : ¬ UsesArticle9ComplaintRoute true false .publicHotline := by
  unfold UsesArticle9ComplaintRoute
  decide

example : ¬ UsesArticle9ComplaintRoute true true .other := by
  unfold UsesArticle9ComplaintRoute
  decide

/- 原文
第十九条　鼓励、支持和保护个人采取合法、适当的方式实施见义勇为。市、县级市（区）人民政府应当依照有关规定，对见义勇为人员给予表扬或者奖励。
-/

/- 市、县级市（区）政府对见义勇为人员的表扬或者奖励。在见义勇为人员符合有关规定的情形下，以表扬和奖励为可选履责方式。 -/
def MeetsRecognitionDuty (eligible commended awarded : Bool) : Prop :=
  eligible = true → commended = true ∨ awarded = true

theorem awardRequiredIfNoCommendation (awarded : Bool)
    (compliance : MeetsRecognitionDuty true false awarded) : awarded = true := by
  rcases compliance rfl with impossible | award
  · cases impossible
  · exact award

example : MeetsRecognitionDuty true true false := by
  unfold MeetsRecognitionDuty
  decide

example : ¬ MeetsRecognitionDuty true false false := by
  unfold MeetsRecognitionDuty
  decide

end LocalLaw.«江苏省».«镇江市».«镇江市文明行为促进条例»


/- 《镇江市文明行为促进条例》
镇江市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-06-09
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市文明行为促进条例».Extra18

/- 原文
第十八条　鼓励个人无偿献血，自愿捐献造血干细胞、器官、遗体。尊重和保护捐献人的捐献意愿、隐私和人格尊严。
-/

/- 第二句。捐献人意愿、隐私和人格尊严须同时得到尊重和保护。 -/
def donorInterestsProtected18 (coveredDonation respectsIntent protectsPrivacy respectsDignity : Bool) : Bool := coveredDonation && respectsIntent && protectsPrivacy && respectsDignity
theorem donorInterestsProtected18Positive : donorInterestsProtected18 true true true true = true := rfl
example : donorInterestsProtected18 true true true true = true := rfl
example : donorInterestsProtected18 true true false true = false := rfl

end LocalLaw.«江苏省».«镇江市».«镇江市文明行为促进条例».Extra18
