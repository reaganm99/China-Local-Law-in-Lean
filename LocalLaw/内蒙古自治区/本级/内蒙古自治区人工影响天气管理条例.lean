import Std

/- 《内蒙古自治区人工影响天气管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-05-26，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人工影响天气管理条例»

/- 原文
第三十一条　实施人工影响天气作业的指挥车辆和作业车辆应当在公安机关交通管理部门办理备案，统一张贴标志。公安机关交通管理部门应当按照防灾减灾应急车辆管理的有关规定保障其通行。
-/

/- 指挥与作业车辆的备案及标志。指挥车辆和作业车辆都应向公安机关交通管理部门备案并统一张贴标志。 -/
inductive VehicleRole where
  | command
  | operation
  | other

def vehicleAdministrativeRequirementsMet
    (role : VehicleRole) (filed marked : Bool) : Bool :=
  match role with
  | .command | .operation => filed && marked
  | .other => true

theorem commandVehicleFilingAloneInsufficient :
    vehicleAdministrativeRequirementsMet .command true false = false := rfl

example : vehicleAdministrativeRequirementsMet .operation true true = true := rfl
example : vehicleAdministrativeRequirementsMet .operation false true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人工影响天气管理条例»
