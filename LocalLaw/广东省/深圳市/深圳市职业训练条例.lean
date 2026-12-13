import Std

/- 《深圳市职业训练条例》
深圳市人民代表大会常务委员会 · 索引公布日 2003-05-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市职业训练条例»

/- 原文
第九条　市、区劳动行政管理部门（以下简称劳动部门）是本行政区域内职业训练工作的主管部门，负责本条例的实施。
-/

/- 行政区域内职业训练主管和条例实施职责。市、区劳动行政管理部门负责其本行政区域内职业训练工作及条例实施。 -/
inductive TrainingAuthority where
  | municipalLabor | districtLabor | other
  deriving DecidableEq

def trainingSupervision (authority : TrainingAuthority) (withinRegion : Bool) : Bool :=
  withinRegion && (authority == .municipalLabor || authority == .districtLabor)

def ordinanceImplementation (authority : TrainingAuthority) (withinRegion : Bool) : Bool :=
  trainingSupervision authority withinRegion

theorem district_labor_department_has_both_duties :
    trainingSupervision .districtLabor true = true ∧
    ordinanceImplementation .districtLabor true = true := by decide

example : trainingSupervision .municipalLabor true = true := by decide
example : ordinanceImplementation .districtLabor false = false := by decide
example : trainingSupervision .other true = false := by decide

/- 原文
第二十八条　政府兴办的职业训练机构和公共实训基地所需的经费纳入市、区财政预算。
-/

/- 政府兴办职业训练机构和公共实训基地的所需经费。符合举办主体及机构类别的所需经费纳入市、区财政预算。 -/
inductive TrainingFacility where
  | trainingInstitution | publicTrainingBase | other
  deriving DecidableEq

def belongsInTrainingBudget
    (governmentEstablished neededExpense : Bool) (facility : TrainingFacility) : Bool :=
  governmentEstablished && neededExpense &&
    (facility == .trainingInstitution || facility == .publicTrainingBase)

theorem public_training_base_cost_is_budgeted :
    belongsInTrainingBudget true true .publicTrainingBase = true := by decide

example : belongsInTrainingBudget true true .trainingInstitution = true := by decide
example : belongsInTrainingBudget false true .publicTrainingBase = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市职业训练条例»
