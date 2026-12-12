import Std

/- 《江苏省水文条例》
江苏省人民代表大会常务委员会 · 索引公布日 2017-06-03，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
-/

namespace LocalLaw.«江苏省».«本级».«江苏省水文条例»

/- 原文
第二十四条　水文监测资料实行统一汇交制度。从事水文监测的单位应当按照下列规定汇交监测资料：
（一）国家基本水文测站的当年监测资料由市水文机构整编后，于次年一月底前向省水文机构汇交；
（二）其他从事水文监测的单位的当年水文监测资料由监测单位整编后，于次年二月底前向所在地市水文机构汇交。
-/

/- 当年水文监测资料的汇交。依国家基本水文测站与其他监测单位区分整编主体、截止月份和接收机构。月份编号从一开始，限定在次年。 -/
def hydrologySubmission (basicStation : Bool) (month : Nat)
    (compiledByCity receivedByProvince compiledByMonitor receivedByLocalCity : Bool) : Prop :=
  if basicStation then
    compiledByCity = true ∧ receivedByProvince = true ∧ 1 ≤ month ∧ month ≤ 1
  else
    compiledByMonitor = true ∧ receivedByLocalCity = true ∧ 1 ≤ month ∧ month ≤ 2

theorem basicStationSubmission (month : Nat) (compiledByCity receivedByProvince compiledByMonitor receivedByLocalCity : Bool)
    (h : hydrologySubmission true month compiledByCity receivedByProvince compiledByMonitor receivedByLocalCity) :
    compiledByCity = true ∧ receivedByProvince = true ∧ month = 1 := by
  unfold hydrologySubmission at h
  exact ⟨h.1, h.2.1, Nat.le_antisymm h.2.2.2 h.2.2.1⟩

example : hydrologySubmission false 2 false false true true := by
  unfold hydrologySubmission
  decide

example : ¬ hydrologySubmission true 2 true true false false := by
  unfold hydrologySubmission
  decide

/- 原文
第二十六条　编制重要规划、进行重点项目建设和水资源管理等使用的水文监测资料应当完整、可靠、一致。
-/

/- 重要规划、重点项目建设或水资源管理中使用的水文监测资料。所用资料须同时完整、可靠和一致。 -/
def hydrologyDataRequirement (specifiedUse complete reliable consistent : Bool) : Prop :=
  specifiedUse = true → complete = true ∧ reliable = true ∧ consistent = true

theorem inconsistencyPreventsCompliance (complete reliable : Bool) :
    ¬ hydrologyDataRequirement true complete reliable false := by
  intro h
  have inconsistent := (h rfl).2.2
  contradiction

example : hydrologyDataRequirement true true true true := by
  unfold hydrologyDataRequirement
  decide

example : ¬ hydrologyDataRequirement true true false true := by
  unfold hydrologyDataRequirement
  decide

end LocalLaw.«江苏省».«本级».«江苏省水文条例»
