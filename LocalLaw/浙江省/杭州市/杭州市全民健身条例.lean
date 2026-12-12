import Std

/- 《杭州市全民健身条例》
杭州市人民代表大会常务委员会 · 索引公布日 2010-12-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市全民健身条例»

/- 原文
第十八条　公共体育设施的建设要严格执行国家、省和市有关规定，确保工程质量。严禁使用未经检测合格的健身器材。
-/

/- 公共体育设施中的健身器材使用。用于公共体育设施的健身器材须经检测合格 -/
def equipmentUseBarred (publicFacility tested passed : Bool) : Bool :=
  publicFacility && !(tested && passed)

theorem failedTestBarsEquipment :
    equipmentUseBarred true true false = true := by decide

example : equipmentUseBarred true false false = true := by decide
example : equipmentUseBarred true true true = false := by decide

/- 原文
第二十八条　违反本条例第十七条规定，新建、改建、扩建住宅区未按照规划同步建设公共体育设施的，由规划行政部门责令建设单位限期补建；逾期不补建的，由体育行政部门组织实施补建，其建设费用由建设单位承担。
-/

/- 住宅区配套公共体育设施的补建。适用的新建、改建、扩建项目未同步配建时责令限期补建，逾期仍未补建则由体育行政部门组织并由建设单位承担费用 -/
inductive RetrofitStage where
  | noAction | orderDeveloperToBuild | sportsDepartmentBuildsAtDeveloperExpense
  deriving DecidableEq

def retrofitStage (coveredProject builtAsPlanned deadlinePassed madeGood : Bool) :
    RetrofitStage :=
  if coveredProject && !builtAsPlanned then
    if madeGood then .noAction
    else if deadlinePassed then .sportsDepartmentBuildsAtDeveloperExpense
    else .orderDeveloperToBuild
  else .noAction

theorem expiredOrderTriggersPublicCompletion :
    retrofitStage true false true false = .sportsDepartmentBuildsAtDeveloperExpense := by decide

example : retrofitStage true false false false = .orderDeveloperToBuild := by decide
example : retrofitStage true false true true = .noAction := by decide
example : retrofitStage true true true false = .noAction := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市全民健身条例»
