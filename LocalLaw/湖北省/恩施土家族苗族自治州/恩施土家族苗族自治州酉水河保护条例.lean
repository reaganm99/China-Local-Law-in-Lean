import Std

/- 《恩施土家族苗族自治州酉水河保护条例》
恩施土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州酉水河保护条例»

/- 原文
第二十一条　跨行政区域的水污染纠纷，由有关人民政府生态环境主管部门协商处理；协商不成的，可以报请本级人民政府启动跨行政区域联席会议处理，或者通过其他法定途径解决。
-/

/- 跨行政区域水污染纠纷的处理。跨行政区域的水污染纠纷由有关人民政府生态环境主管部门协商处理；协商不成时，可以报请本级人民政府启动跨行政区域联席会议，或者通过其他法定途径解决。 -/
def mayRequestJointMeeting (crossRegionalWaterPollutionDispute consultationFailed : Bool) : Bool :=
  crossRegionalWaterPollutionDispute && consultationFailed

theorem jointMeetingRequestConditions (crossRegionalWaterPollutionDispute consultationFailed : Bool) :
    mayRequestJointMeeting crossRegionalWaterPollutionDispute consultationFailed = true ↔
      crossRegionalWaterPollutionDispute = true ∧ consultationFailed = true := by
  simp [mayRequestJointMeeting]

example : mayRequestJointMeeting true true = true := by decide
example : mayRequestJointMeeting true false = false := by decide
example : mayRequestJointMeeting false true = false := by decide

/- 原文
第三十四条　违反本条例第二十九条规定，对船舶未配备污水、废油和垃圾等污染物、废弃物收集设施的，由交通运输主管部门责令限期改正，处五千元以上五万元以下的罚款；逾期不改正的，责令船舶临时停航。
-/

/- 船舶收集设施违法的罚款及临时停航。对违反第二十九条且未配备规定收集设施的船舶，由交通运输主管部门责令限期改正并处五千元以上五万元以下的罚款；逾期不改正的，责令船舶临时停航。 -/
def vesselFineInRange (yuan : Nat) : Prop :=
  5000 ≤ yuan ∧ yuan ≤ 50000

def vesselSuspensionRequired (equipmentViolation uncorrectedAfterDeadline : Bool) : Bool :=
  equipmentViolation && uncorrectedAfterDeadline

theorem vesselPenaltyConditions (yuan : Nat) (equipmentViolation uncorrectedAfterDeadline : Bool) :
    (vesselFineInRange yuan ∧ vesselSuspensionRequired equipmentViolation uncorrectedAfterDeadline = true) ↔
      (5000 ≤ yuan ∧ yuan ≤ 50000) ∧
        (equipmentViolation = true ∧ uncorrectedAfterDeadline = true) := by
  simp [vesselFineInRange, vesselSuspensionRequired]

example : vesselFineInRange 5000 := by unfold vesselFineInRange; decide
example : vesselFineInRange 50000 := by unfold vesselFineInRange; decide
example : ¬ vesselFineInRange 4999 := by unfold vesselFineInRange; decide
example : ¬ vesselFineInRange 50001 := by unfold vesselFineInRange; decide
example : vesselSuspensionRequired true true = true := by decide
example : vesselSuspensionRequired true false = false := by decide
example : vesselSuspensionRequired false true = false := by decide

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州酉水河保护条例»
