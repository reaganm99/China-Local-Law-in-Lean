import Std

/- 《肇庆市扬尘污染防治条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市扬尘污染防治条例»

/- 原文
第二十六条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当密闭运输，配备卫星定位装置，经除泥、冲洗干净后方可驶出作业场所，并按照规定时间、路线行驶。
-/

/- 散装、流体物料车辆的运输条件。运输所列物料的车辆应密闭并配备卫星定位装置，除泥冲洗干净后方可驶出，行驶还应遵守规定时间和路线。 -/
def materialTransportComplies
    (sealed satellitePositioning mudRemoved washed prescribedTime prescribedRoute : Bool) :
    Bool :=
  washed && mudRemoved && sealed && satellitePositioning && prescribedTime && prescribedRoute

theorem unwashedVehicleFailsTransportRequirements
    (sealed positioning mudRemoved prescribedTime prescribedRoute : Bool) :
    materialTransportComplies sealed positioning mudRemoved false prescribedTime
      prescribedRoute = false := rfl

example : materialTransportComplies true true true true true true = true := rfl
example : materialTransportComplies true true true true true false = false := rfl

end LocalLaw.«广东省».«肇庆市».«肇庆市扬尘污染防治条例»
