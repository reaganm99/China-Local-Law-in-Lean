import Std

/- 《忻州市电动车管理条例》
忻州市人民代表大会常务委员会 · 索引公布日 2024-08-06，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市电动车管理条例»

/- 原文
第二十四条　电动车应当取得公安机关交通管理部门核发的有效号牌、行驶证后，方可上路行驶。
-/

/- 电动车上路行驶的证牌条件。同时检查有效号牌、有效行驶证及各自的核发机关。 -/
def roadCredentials (plateValid permitValid plateAuthorized permitAuthorized : Bool) : Bool :=
  plateValid && permitValid && plateAuthorized && permitAuthorized

theorem roadCredentialsRequireAuthorizedPermit (a b c d : Bool)
    (h : roadCredentials a b c d = true) : d = true := by
  cases d <;> simp_all [roadCredentials]

example : roadCredentials true true true true = true := rfl
example : roadCredentials true true true false = false := rfl

/- 原文
第二十七条　电动车驾驶人应当在规定的地点按照标志、标线的指示方向停放电动车，不得占用盲道、妨碍车辆和行人通行、影响市容环境，不得在公共建筑内停放。
-/

/- 电动车停放地点、方向和禁止情形。合取规定地点、标志标线指示方向和各项禁止情形。 -/
def parkingCompliant (designated directed tactileBlocked vehiclesBlocked pedestriansBlocked cityAffected publicBuilding : Bool) : Bool :=
  designated && directed && !tactileBlocked && !vehiclesBlocked &&
    !pedestriansBlocked && !cityAffected && !publicBuilding

theorem publicBuildingParkingFails (a b c d e f : Bool) :
    parkingCompliant a b c d e f true = false := by
  simp [parkingCompliant]

example : parkingCompliant true true false false false false false = true := rfl
example : parkingCompliant true true true false false false false = false := rfl

end LocalLaw.«山西省».«忻州市».«忻州市电动车管理条例»
