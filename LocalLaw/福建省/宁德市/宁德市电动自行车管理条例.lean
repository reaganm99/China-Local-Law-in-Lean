import Std

/- 《宁德市电动自行车管理条例》
宁德市人民代表大会常务委员会 · 索引公布日 2022-08-02，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市电动自行车管理条例»

/- 原文
第十四条　市、县（市、区）人民政府应当组织自然资源、住房和城乡建设、公安机关交通管理、交通运输、城市管理等有关行政主管部门科学规划，合理设置电动自行车专用道或者非机动车道，非机动车信号灯和隔离护栏，为电动自行车通行提供条件。
-/

/- 电动自行车通行设施中的车道选择和配套设施。规范所列车道可选电动自行车专用道或者非机动车道，并列有非机动车信号灯和隔离护栏。 -/
def listedFacilitiesPresent (dedicatedLane nonMotorLane nonMotorSignal barrier : Prop) : Prop :=
  (dedicatedLane ∨ nonMotorLane) ∧ nonMotorSignal ∧ barrier

theorem eitherLaneSatisfiesLaneRequirement
    (dedicatedLane nonMotorLane nonMotorSignal barrier : Prop)
    (lane : dedicatedLane ∨ nonMotorLane) (signal : nonMotorSignal) (guardrail : barrier) :
    listedFacilitiesPresent dedicatedLane nonMotorLane nonMotorSignal barrier :=
  ⟨lane, signal, guardrail⟩

example : listedFacilitiesPresent False True True True := by
  unfold listedFacilitiesPresent
  decide

example : ¬listedFacilitiesPresent True False True False := by
  unfold listedFacilitiesPresent
  decide

end LocalLaw.«福建省».«宁德市».«宁德市电动自行车管理条例»
