import Std

/- 《贵港市畜禽养殖污染防治条例》
贵港市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市畜禽养殖污染防治条例»

/- 原文
第十一条　因畜禽养殖发展规划、国土空间规划调整以及划定禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合整治，确需搬迁或者关闭现有畜禽养殖场所的，由所在县（市、区）人民政府依法关闭或者搬迁，致使畜禽养殖专业户、散养户遭受经济损失的，应当依法予以补偿。
-/

/- 县级人民政府处置及损失补偿。法定原因下确需关闭或搬迁的，由所在地县级人民政府依法办理。致专业户或散养户经济损失的，依法补偿。 -/
def article11CountyAction (listedCause necessary : Bool) : Bool :=
  listedCause && necessary

def article11Compensates (listedCause necessary eligibleHousehold economicLoss : Bool) : Bool :=
  article11CountyAction listedCause necessary && eligibleHousehold && economicLoss

theorem article11_compensation_requires_loss (cause necessary household : Bool) :
    article11Compensates cause necessary household false = false := by
  simp [article11Compensates]

example : article11Compensates true true true true = true := rfl
example : article11Compensates false true true true = false := rfl

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市畜禽养殖污染防治条例»


/- 《贵港市畜禽养殖污染防治条例》
贵港市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市畜禽养殖污染防治条例».Extra17

/- 原文
第十七条　畜禽养殖专业户、散养户对染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照动物防疫有关的法律、法规规定进行深埋、化制、焚烧等无害化处理，不得随意处置。
-/

/- 本条末句节选，仅建模禁止随意处置的主体和对象。畜禽养殖专业户、散养户不得随意处置病害畜禽养殖废弃物。 -/
inductive FarmOperator where
  | specializedHousehold
  | household
  | other
  deriving DecidableEq

def article17Prohibited (operator : FarmOperator)
    (isCoveredWaste arbitraryDisposal : Bool) : Bool :=
  (decide (operator = .specializedHousehold) ||
   decide (operator = .household)) && isCoveredWaste && arbitraryDisposal

theorem householdArbitraryDisposalProhibited :
    article17Prohibited .household true true = true := by decide

example : article17Prohibited .specializedHousehold true true = true := by decide
example : article17Prohibited .other true true = false := by decide
example : article17Prohibited .household false true = false := by decide
example : article17Prohibited .household true false = false := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市畜禽养殖污染防治条例».Extra17
