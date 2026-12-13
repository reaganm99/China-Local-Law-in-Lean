import Std

/- 《怀化市扬尘污染防治条例》
怀化市人民代表大会常务委员会 · 索引公布日 2026-08-25，施行日 2026-08-25
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市扬尘污染防治条例»

/- 原文
第八条　实行监理的建设工程，监理单位应当按照有关技术标准将扬尘污染防治纳入工程监理范围，对施工单位未按扬尘污染防治实施方案施工的，应当要求施工单位立即改正，并及时报告工程建设单位和有关主管部门。
-/

/- 实行监理的建设工程中施工偏离防尘实施方案。监理单位应要求立即改正，并及时报告建设单位和主管部门。 -/
def responseDuties (supervised deviates : Bool) : Bool × Bool × Bool :=
  let triggered := supervised && deviates
  (triggered, triggered, triggered)
theorem deviationTriggersAll : responseDuties true true = (true, true, true) := rfl
example : (responseDuties true true).2.2 = true := by decide
example : responseDuties true false = (false, false, false) := by decide

/- 原文
第二十五条　对违反扬尘污染防治法律法规受到处罚的企业事业单位及其负责人，相关主管部门应当将其违法信息录入市场主体信用信息公示系统。
-/

/- 企业事业单位及其负责人受扬尘污染防治违法处罚。相关主管部门应将该违法信息录入市场主体信用信息公示系统。 -/
def creditEntryDue (coveredSubject dustViolation penalizedForViolation : Bool) : Bool :=
  coveredSubject && dustViolation && penalizedForViolation
theorem unpenalizedNoEntry (coveredSubject dustViolation : Bool) :
    creditEntryDue coveredSubject dustViolation false = false := by
  cases coveredSubject <;> cases dustViolation <;> decide
example : creditEntryDue true true true = true := by decide
example : creditEntryDue true false true = false := by decide

end LocalLaw.«湖南省».«怀化市».«怀化市扬尘污染防治条例»
