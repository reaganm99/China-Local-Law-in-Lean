import Std

/- 《石家庄市水资源管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-04-04，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市水资源管理条例»

/- 原文
第二十三条　县级以上人民政府生态环境主管部门按照职责权限会同有关部门，拟定本行政区域内河流、水库的水功能区划，报同级人民政府批准，并报上一级生态环境主管部门备案。
-/

/- 河流和水库水功能区划的报批备案。生态环境主管部门会同有关部门拟定区划，报同级政府批准，并报上一级生态环境主管部门备案 -/
def waterFunctionZoningProcedureComplete
    (jointlyPrepared approvedBySameLevelGovernment filedWithHigherEnvironmentalDepartment : Bool) :
    Bool :=
  jointlyPrepared && approvedBySameLevelGovernment && filedWithHigherEnvironmentalDepartment

theorem approvalDoesNotReplaceFiling (jointlyPrepared : Bool) :
    waterFunctionZoningProcedureComplete jointlyPrepared true false = false := by
  simp [waterFunctionZoningProcedureComplete]

example : waterFunctionZoningProcedureComplete true true true = true := by decide
example : waterFunctionZoningProcedureComplete true true false = false := by decide
example : waterFunctionZoningProcedureComplete true false true = false := by decide

/- 原文
第三十八条　城市公共供水管网已经覆盖、水质水量能够满足需求的区域内，禁止取用地下水。法律、法规另有规定的情形除外。
城市公共供水管网尚未覆盖的区域，应当创造条件延伸公共供水管网，逐步停止取用地下水，并封停取水设施设备。
-/

/- 城市供水管网覆盖区的地下水取用。覆盖且水质水量均能满足需求时禁止取用，法律法规另有规定的除外 -/
def undergroundWithdrawalProhibited
    (networkCovered qualitySufficient quantitySufficient statutoryException : Bool) : Bool :=
  networkCovered && qualitySufficient && quantitySufficient && !statutoryException

theorem coveredAreaProhibitionSubjectToException (statutoryException : Bool) :
    undergroundWithdrawalProhibited true true true statutoryException = !statutoryException := rfl

example : undergroundWithdrawalProhibited true true true false = true := by decide
example : undergroundWithdrawalProhibited true true true true = false := by decide
example : undergroundWithdrawalProhibited true true false false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市水资源管理条例»
