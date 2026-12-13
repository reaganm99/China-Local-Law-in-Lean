import Std

/- 《赤峰市红山文化遗址群保护条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2022-10-26，施行日 2022-10-26
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市红山文化遗址群保护条例»

/- 原文
第二十三条　红山文化遗址群出土文物经过研究、修复、登记造册，妥善保管，经文物行政部门批准后，由红山文化遗址博物馆收藏，除需要特殊保护的文物外，应当免费向公众展示。
-/

/- 出土文物的博物馆收藏和免费展示。经过研究、修复、登记造册、妥善保管并获文物行政部门批准的出土文物，由博物馆收藏；无需特殊保护的应免费展示。 -/
def collectionConditions
    (studied restored registered safeguarded approved : Bool) : Prop :=
  studied = true ∧ restored = true ∧ registered = true ∧
    safeguarded = true ∧ approved = true

def freeDisplayRequired
    (studied restored registered safeguarded approved specialProtection : Bool) : Prop :=
  collectionConditions studied restored registered safeguarded approved ∧
    specialProtection = false

theorem eligibleOrdinaryArtifactRequiresDisplay
    (studied restored registered safeguarded approved specialProtection : Bool)
    (eligible : collectionConditions studied restored registered safeguarded approved)
    (ordinary : specialProtection = false) :
    freeDisplayRequired studied restored registered safeguarded approved specialProtection :=
  ⟨eligible, ordinary⟩

example : freeDisplayRequired true true true true true false := by unfold freeDisplayRequired collectionConditions; decide
example : ¬ freeDisplayRequired true true true true true true := by unfold freeDisplayRequired collectionConditions; decide
example : ¬ collectionConditions true true true true false := by unfold collectionConditions; decide

/- 原文
第二十六条　在红山文化遗址群保护范围和建设控制地带内拍摄电影、电视剧（片）、广告等活动，应当确保文物和环境安全，依照国家和自治区有关规定需要取得相关部门批准文件的，同时将批准文件交市及红山区文物行政主管部门和红山文化遗址群保护管理机构备案。
-/

/- 保护范围和建设控制地带内拍摄批准文件的备案。对于区域内依法需要批准文件的拍摄活动，应向市、红山区文物行政主管部门及遗址保护管理机构三方备案，同时确保文物和环境安全。 -/
def filmingCompliant
    (heritageSafe environmentSafe needsApproval hasApproval cityFiled districtFiled managerFiled : Bool) :
    Prop :=
  heritageSafe = true ∧ environmentSafe = true ∧
    (needsApproval = true →
      hasApproval = true ∧ cityFiled = true ∧ districtFiled = true ∧ managerFiled = true)

theorem missingCityFilingFails (heritageSafe environmentSafe hasApproval districtFiled managerFiled : Bool) :
    ¬ filmingCompliant heritageSafe environmentSafe true hasApproval false districtFiled managerFiled := by
  intro compliant
  cases (compliant.2.2 rfl).2.1

example : filmingCompliant true true true true true true true := by unfold filmingCompliant; decide
example : ¬ filmingCompliant true true true true false true true := by unfold filmingCompliant; decide
example : filmingCompliant true true false false false false false := by unfold filmingCompliant; decide

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市红山文化遗址群保护条例»
