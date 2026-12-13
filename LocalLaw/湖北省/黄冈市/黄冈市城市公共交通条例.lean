import Std

/- 《黄冈市城市公共交通条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2025-06-18，施行日 2025-06-18
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市城市公共交通条例»

/- 原文
第十九条　城市公共交通企业应当配备具备下列条件的公共汽车：
（一）符合国家规定的公共汽车技术标准和安全、环境保护要求；
（二）经公安部门机动车登记并确认使用性质为城市公共交通客运；
（三）性能良好、设施完好；
（四）法律法规规定的其他条件。
-/

/- 城市公共交通公共汽车的配备条件。抽象核对标准、安全环保要求、登记和使用性质、性能设施及其他法定条件。 -/
def Art19Eligible (standards safetyEnvironment registered classified
    performance facilities otherConditions : Bool) : Prop :=
  standards = true ∧ safetyEnvironment = true ∧ registered = true ∧
    classified = true ∧ performance = true ∧ facilities = true ∧ otherConditions = true

theorem registered_bus_requires_service_classification
    (standards safetyEnvironment performance facilities otherConditions : Bool) :
    ¬ Art19Eligible standards safetyEnvironment true false performance facilities otherConditions := by
  intro eligible
  cases eligible.2.2.2.1

example : Art19Eligible true true true true true true true := by unfold Art19Eligible; decide
example : ¬ Art19Eligible true true true true true false true := by unfold Art19Eligible; decide

/- 原文
第四十一条　城市公共交通依法实行政府定价或者政府指导价，并建立动态调整机制。
市、县（市）人民政府对城市公共交通企业执行的低于运营成本的低票价及承担老年人、残疾人、现役军人、消防救援人员、学生等减免票和完成政府指令的应急任务等形成的政策性亏损，应当给予全额补偿；因技术改造、节能减排、经营冷僻线路等原因增加的成本，应当给予合理补贴。
-/

/- 城市公共交通政策性亏损的全额补偿。对形成政策性亏损的低于运营成本票价、规定的减免票或政府指令应急任务，适用全额补偿。 -/
def Art41FullCompensation (policyLoss belowCostFare statutoryConcessions
    orderedEmergency : Bool) : Bool :=
  policyLoss && (belowCostFare || statutoryConcessions || orderedEmergency)

theorem ordered_emergency_loss_qualifies :
    Art41FullCompensation true false false true = true := by decide

example : Art41FullCompensation true false true false = true := by decide
example : Art41FullCompensation false true true true = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市城市公共交通条例»
