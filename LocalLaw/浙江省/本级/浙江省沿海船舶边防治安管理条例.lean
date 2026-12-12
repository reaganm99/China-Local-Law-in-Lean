import Std

/- 《浙江省沿海船舶边防治安管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2012-11-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
-/

namespace LocalLaw.«浙江省».«本级».«浙江省沿海船舶边防治安管理条例»

/- 原文
第三条　省和沿海设区的市、县（市、区）人民政府应当加强对沿海船舶边防治安管理工作的领导，建立健全协调机制，及时研究解决工作中的重大问题，并将沿海船舶边防治安管理有关经费列入本级财政预算。
-/

/- 本级财政预算。省人民政府和沿海设区的市、沿海县级人民政府应当将沿海船舶边防治安管理有关经费列入本级财政预算。 -/
inductive CoastalBudgetLevel where
  | province | cityWithDistricts | countyLevel | other

def coastalBudgetRequired (level : CoastalBudgetLevel) (coastal : Bool) : Bool :=
  match level with
  | .province => true
  | .cityWithDistricts | .countyLevel => coastal
  | .other => false

theorem provinceBudgetRequired (coastal : Bool) :
    coastalBudgetRequired .province coastal = true := rfl

example : coastalBudgetRequired .countyLevel true = true := by decide
example : coastalBudgetRequired .cityWithDistricts false = false := by decide
example : coastalBudgetRequired .other true = false := by decide

/- 原文
第六条　出海船舶应当向船籍港所在地公安边防部门申请办理船舶户籍注册，领取《出海船舶户口簿》。从事远洋渔业生产、国际客货运输、国内固定航线客运以及国家规定免予办理的船舶除外。
非沿海地区的出海船舶，可以向其作业地的公安边防部门申领《出海船舶户口簿》。
本条例所称船籍港，是指船舶办理所有权登记的港口。
-/

/- 出海船舶户籍注册义务。出海船舶原则上须申请办理船舶户籍注册并领取户口簿，远洋渔业生产、国际客货运输、国内固定航线客运及国家规定免办的船舶除外。 -/
def vesselRegistrationRequired (seagoing distantWaterFishing internationalTransport
    fixedRoutePassenger nationalExemption : Bool) : Bool :=
  seagoing && !(distantWaterFishing || internationalTransport ||
    fixedRoutePassenger || nationalExemption)

theorem fixedRoutePassenger_exempt
    (seagoing distantWaterFishing internationalTransport nationalExemption : Bool) :
    vesselRegistrationRequired seagoing distantWaterFishing internationalTransport
      true nationalExemption = false := by
  cases seagoing <;> cases distantWaterFishing <;> cases internationalTransport <;>
    cases nationalExemption <;> decide

example : vesselRegistrationRequired true false false false false = true := by decide
example : vesselRegistrationRequired true false true false false = false := by decide
example : vesselRegistrationRequired false false false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省沿海船舶边防治安管理条例»
