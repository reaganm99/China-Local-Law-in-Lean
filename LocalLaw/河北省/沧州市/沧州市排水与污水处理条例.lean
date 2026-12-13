import Std

/- 《沧州市排水与污水处理条例》
沧州市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市排水与污水处理条例»

/- 原文
第八条　新建、改建、扩建建设工程应当按照排水与污水处理、海绵城市等专项规划和相关设计规范，预留排水与污水处理设施建设空间，配套设计、建设排水与污水处理设施。 
经规划确定的排水与污水处理设施建设用地，未经法定程序不得擅自改变用途。 
-/

/- 规划排水用地用途变更。规划确定的设施建设用地，未经法定程序不得擅自改变用途 -/
def unauthorizedLandUseChange (designated changed lawfulProcedure : Bool) : Bool :=
  designated && changed && !lawfulProcedure

theorem lawfulProcedureClearsSpecificProhibition (designated changed : Bool) :
    unauthorizedLandUseChange designated changed true = false := by
  simp [unauthorizedLandUseChange]

example : unauthorizedLandUseChange true true false = true := by decide
example : unauthorizedLandUseChange false true false = false := by decide

/- 原文
第十一条　城镇排水管网覆盖和具备条件的临近区域的农村，应当建设完善排水设施并将其接入城镇排水管网；远离城镇排水管网的区域，应相对集中建设污水收集设施或者污水处理设施，或者采取分散收集、统一管理等方式对污水进行集中处置，防止造成环境污染。 
-/

/- 农村排水设施完善与接网。城镇管网已覆盖的农村与具备条件的临近农村纳入完善设施及接网要求 -/
def ruralNetworkConnectionRequired (rural covered nearby suitable : Bool) : Bool :=
  rural && (covered || (nearby && suitable))

theorem nearbyUncoveredDependsOnConditions (suitable : Bool) :
    ruralNetworkConnectionRequired true false true suitable = suitable := by
  rfl

example : ruralNetworkConnectionRequired true true false false = true := by decide
example : ruralNetworkConnectionRequired true false true false = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市排水与污水处理条例»
