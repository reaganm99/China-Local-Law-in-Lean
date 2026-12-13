import Std

/- 《内蒙古自治区企业工资集体协商条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区企业工资集体协商条例»

/- 原文
第二十二条　实行计件工资的企业，应当协商确定劳动定额和计件单价。劳动定额标准应当是本企业80%以上的职工，在法定工作时间或者劳动合同约定的时间内能够完成的工作量。
-/

/- 计件工资的劳动定额标准。以能在法定工作时间或合同约定时间内完成定额的本企业职工占比核对百分之八十门槛 -/
def quotaThreshold (canFinish : List Bool) : Bool :=
  decide (0 < canFinish.length ∧
    4 * canFinish.length ≤ 5 * (canFinish.filter id).length)

theorem quotaThreshold_atFourOfFive :
    quotaThreshold [true, false, true, true, true] = true := by decide

example : quotaThreshold [true, false, true, true, false] = false := by decide
example : quotaThreshold [true, true] = true := by decide

/- 原文
第二十六条　工资集体协商会议召开的五个工作日前，协商双方应当各自向对方提供协商方案以及相关的信息和资料。
-/

/- 会前相互提供材料。双方应各自提前五个工作日提供方案、信息及资料 -/
structure Delivery where
  workdaysBefore : Nat
  hasPlan : Bool
  hasInformation : Bool
  hasMaterials : Bool

def deliveredInTime (delivery : Delivery) : Prop :=
  5 ≤ delivery.workdaysBefore ∧ delivery.hasPlan = true ∧
    delivery.hasInformation = true ∧ delivery.hasMaterials = true

def exchangedInTime (worker employer : Delivery) : Prop :=
  deliveredInTime worker ∧ deliveredInTime employer

theorem exchangeIncomplete_ofLate (worker employer : Delivery)
    (late : worker.workdaysBefore < 5 ∨ employer.workdaysBefore < 5) :
    ¬ exchangedInTime worker employer := by
  intro exchange
  rcases late with late | late
  · exact (Nat.not_le_of_lt late) exchange.1.1
  · exact (Nat.not_le_of_lt late) exchange.2.1

example : exchangedInTime ⟨5, true, true, true⟩ ⟨6, true, true, true⟩ := by
  unfold exchangedInTime deliveredInTime
  decide

example : ¬ exchangedInTime ⟨5, true, false, true⟩ ⟨6, true, true, true⟩ := by
  unfold exchangedInTime deliveredInTime
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区企业工资集体协商条例»
