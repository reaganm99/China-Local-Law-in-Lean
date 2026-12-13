import Std

/- 《宿迁市户外广告设施和店招标牌管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市户外广告设施和店招标牌管理条例»

/- 原文
第二十二条　因举办文化、旅游、体育、公益活动或者商品交易、产品展销、节日庆典、房地产开发等需要申请设置临时户外广告设施的，申请人应当在拟设置临时户外广告设施前五日向有关管理部门提出，并提供下列材料：
（一）申请表；
（二）申请人身份证、营业执照或者其他能证明主体资格合法有效的证件；
（三）申请人的信用承诺；
（四）临时户外广告设施设置形式、范围和期限的书面说明。
-/

/- 活动所需临时户外广告设施的申请时间与材料。申请在拟设置日前至少五日向有关管理部门提出，并具备申请表、有效主体资格证件、信用承诺及书面设置说明。 -/
structure TemporaryAdMaterials where
  applicationForm : Bool
  validApplicantCredential : Bool
  creditCommitment : Bool
  writtenForm : Bool
  writtenScope : Bool
  writtenTerm : Bool

def TemporaryAdFilingMeetsRequirements
    (daysBeforeSetting : Nat) (filedWithRelevantDepartment : Bool)
    (materials : TemporaryAdMaterials) : Prop :=
  5 ≤ daysBeforeSetting ∧ filedWithRelevantDepartment = true ∧
  materials.applicationForm = true ∧ materials.validApplicantCredential = true ∧
  materials.creditCommitment = true ∧ materials.writtenForm = true ∧
  materials.writtenScope = true ∧ materials.writtenTerm = true

theorem timelyTemporaryApplicationStillNeedsMaterials
    (days : Nat) (filedWithRelevantDepartment : Bool) (materials : TemporaryAdMaterials)
    (timely : 5 ≤ days) (filed : filedWithRelevantDepartment = true) :
    TemporaryAdFilingMeetsRequirements days filedWithRelevantDepartment materials ↔
      materials.applicationForm = true ∧ materials.validApplicantCredential = true ∧
      materials.creditCommitment = true ∧ materials.writtenForm = true ∧
      materials.writtenScope = true ∧ materials.writtenTerm = true := by
  simp [TemporaryAdFilingMeetsRequirements, timely, filed]

example : TemporaryAdFilingMeetsRequirements 5 true
    ⟨true, true, true, true, true, true⟩ := by
  unfold TemporaryAdFilingMeetsRequirements
  decide

example : ¬ TemporaryAdFilingMeetsRequirements 4 true
    ⟨true, true, true, true, true, true⟩ := by
  unfold TemporaryAdFilingMeetsRequirements
  decide

example : ¬ TemporaryAdFilingMeetsRequirements 5 true
    ⟨true, true, true, true, true, false⟩ := by
  unfold TemporaryAdFilingMeetsRequirements
  decide

/- 原文
第三十二条　除临街底层经营性用房外，多个单位共用同一建筑物且需设置店招标牌的，应当由该建筑物的所有人或者管理人在建筑物以及其附属设施或者建筑用地范围内的场地上，统一规划、规范设置。
-/

/- 同一建筑内多单位店招统一设置的适用范围。多个单位共用同一建筑且需设置店招标牌时，由该建筑所有人或者管理人统一规划和规范设置，临街底层经营性用房除外。 -/
def UnifiedSignSettingRequired
    (sharedByMultipleUnits needsSigns streetLevelBusinessPremises : Bool) : Prop :=
  sharedByMultipleUnits = true ∧ needsSigns = true ∧ streetLevelBusinessPremises = false

theorem groundFloorPremisesExcludeUnifiedSignDuty
    (sharedByMultipleUnits needsSigns : Bool) :
    ¬ UnifiedSignSettingRequired sharedByMultipleUnits needsSigns true := by
  simp [UnifiedSignSettingRequired]

example : UnifiedSignSettingRequired true true false := by
  unfold UnifiedSignSettingRequired
  decide

example : ¬ UnifiedSignSettingRequired true true true := by
  unfold UnifiedSignSettingRequired
  decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市户外广告设施和店招标牌管理条例»


/- 《宿迁市户外广告设施和店招标牌管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市户外广告设施和店招标牌管理条例».Extra15

/- 原文
第十五条　申请设置户外广告设施，由载体所有权人或者使用权人提出。
-/

/- 设置申请人资格。户外广告载体所有权人或使用权人提出设置申请 -/
def outdoorAdvertisingApplicationStanding (outdoorAdvertisingApplication carrierOwner holderOfUseRight : Bool) : Bool :=
  outdoorAdvertisingApplication && (carrierOwner || holderOfUseRight)

theorem outdoorAdvertisingApplicationStandingBoundary :
    outdoorAdvertisingApplicationStanding true true true = true ∧ outdoorAdvertisingApplicationStanding false true true = false := by decide

example : outdoorAdvertisingApplicationStanding true true true = true := by decide
example : outdoorAdvertisingApplicationStanding false true true = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市户外广告设施和店招标牌管理条例».Extra15
