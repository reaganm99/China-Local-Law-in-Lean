import Std

/- 《阳江市扬尘污染防治条例》
阳江市人民代表大会常务委员会 · 索引公布日 2022-02-18，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市扬尘污染防治条例»

/- 原文
第二十条　运输砂石、渣土、水泥、泥浆、瓷泥、煤炭、垃圾等散装、流体物料的车辆，应当密闭运输，配备卫星定位装置，在除泥、冲洗干净后方可驶出作业场所，按照规定的时间和路线行驶。
-/

/- 运输所列散装或流体物料的车辆。车辆应密闭运输、配备卫星定位装置，在除泥且冲洗干净后驶出作业场所，并按规定时间和路线行驶。 -/
def bulkTransportComplies (sealed satellitePositioning mudRemoved washedClean permittedTime permittedRoute : Bool) : Bool :=
  sealed && satellitePositioning && (mudRemoved && washedClean) && permittedTime && permittedRoute

theorem bulkTransport_requiresDepartureCleaning
    (sealed satellitePositioning mudRemoved washedClean permittedTime permittedRoute : Bool)
    (h : bulkTransportComplies sealed satellitePositioning mudRemoved washedClean permittedTime permittedRoute = true) :
    mudRemoved = true ∧ washedClean = true := by
  simp [bulkTransportComplies, Bool.and_eq_true] at h
  exact ⟨h.1.1.2.1, h.1.1.2.2⟩

example : bulkTransportComplies true true true true true true = true := by decide
example : bulkTransportComplies true true true false true true = false := by decide
example : bulkTransportComplies true true true true true false = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市扬尘污染防治条例»
