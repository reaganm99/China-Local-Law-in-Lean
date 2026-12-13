import Std

/- 《河北省地方铁路条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286835b826e7
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
-/

namespace LocalLaw.«河北省».«本级».«河北省地方铁路条例»

/- 原文
第十条　地方铁路发展规划建设用地应当纳入土地利用总体规划。在城市规划区域内，地方铁路的线路、车站、枢纽以及相关设施的规划，应当纳入所在城市发展的总体规划。
-/

/- 建设用地和城市规划区域内的设施规划。建设用地纳入土地利用总体规划，城市规划区域内还须将线路、车站、枢纽及相关设施规划纳入城市发展总体规划 -/
def planningRequirementsMet (landIncluded inUrbanPlanningArea facilitiesIncluded : Bool) : Bool :=
  landIncluded && (!inUrbanPlanningArea || facilitiesIncluded)

theorem missingUrbanPlanFailsEvenWithLandPlan (landIncluded : Bool) :
    planningRequirementsMet landIncluded true false = false := by
  cases landIncluded <;> rfl

example : planningRequirementsMet true true true = true := rfl
example : planningRequirementsMet true true false = false := rfl
example : planningRequirementsMet true false false = true := rfl
example : planningRequirementsMet false false true = false := rfl

/- 原文
第四十一条　违反本条例第十九条规定，地方铁路建设项目未经验收或者验收不合格交付使用的，由省铁路管理机构责令停止使用，处工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
-/

/- 违反第十九条交付使用时的工程合同价款罚款幅度。未经验收或验收不合格的项目交付使用时，按合同价款百分之二以上百分之四以下确定罚款幅度，两端均计入 -/
inductive ProjectAcceptance where
  | notInspected
  | failed
  | passed

def fineInArticle41Range (acceptance : ProjectAcceptance) (handedOver : Bool)
    (contractPrice fine : Nat) : Bool :=
  let acceptanceDefect := match acceptance with
    | .notInspected | .failed => true
    | .passed => false
  handedOver && acceptanceDefect &&
    decide (2 * contractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * contractPrice)

theorem failedAcceptanceWithoutHandoverDoesNotTriggerFine (contractPrice fine : Nat) :
    fineInArticle41Range .failed false contractPrice fine = false := rfl

example : fineInArticle41Range .notInspected true 10000 200 = true := by decide
example : fineInArticle41Range .failed true 10000 400 = true := by decide
example : fineInArticle41Range .failed true 10000 401 = false := by decide
example : fineInArticle41Range .notInspected true 10000 199 = false := by decide
example : fineInArticle41Range .passed true 10000 300 = false := by decide

end LocalLaw.«河北省».«本级».«河北省地方铁路条例»
