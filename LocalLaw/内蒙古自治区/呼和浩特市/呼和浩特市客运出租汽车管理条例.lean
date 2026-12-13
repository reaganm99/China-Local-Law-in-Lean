import Std

/- 《呼和浩特市客运出租汽车管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市客运出租汽车管理条例»

/- 原文
第十六条　出租汽车驾驶员有下列情形之一的，由发证机关注销其从业资格证。从业资格证被注销的，应当及时收回；无法收回的，由发证机关公告作废：
（一）持证人死亡的；
（二）持证人申请注销的；
（三）持证人年龄超过六十五周岁的；
（四）持证人机动车驾驶证被注销或者被吊销的；
（五）出租汽车驾驶员从业资格证被撤销的；
（六）因身体健康等其他原因不宜继续从事出租汽车客运服务的。
-/

/- 年龄触发的从业资格注销及证件处理。超过六十五周岁构成独立的注销事由；注销后不能收回证件的，由发证机关公告作废。 -/
def ageGroundForCancellation (age : Nat) : Prop := 65 < age

def noticeRequired (cancelled recoverable : Bool) : Prop :=
  cancelled = true ∧ recoverable = false

theorem ageAndUnrecoverableRequireNotice (age : Nat) (recoverable : Bool)
    (old : 65 < age) (unrecoverable : recoverable = false) :
    ageGroundForCancellation age ∧ noticeRequired true recoverable :=
  ⟨old, rfl, unrecoverable⟩

example : ageGroundForCancellation 66 := by unfold ageGroundForCancellation; decide
example : ¬ ageGroundForCancellation 65 := by unfold ageGroundForCancellation; decide
example : ¬ noticeRequired true true := by unfold noticeRequired; decide

/- 原文
第三十四条　交通运输主管部门扣押车辆的期限不得超过三十日；情况复杂的，经交通运输主管部门负责人批准可以延长，但是延长期限不得超过三十日。
-/

/- 车辆扣押的初始期限与延长条件。初始期限至多三十日；延长须情况复杂并获主管部门负责人批准，延长期限同样至多三十日。 -/
def detentionTimeCompliant
    (initial extension : Nat) (complex approved : Bool) : Prop :=
  initial ≤ 30 ∧ (extension = 0 ∨
    (complex = true ∧ approved = true ∧ extension ≤ 30))

theorem extensionOverThirtyFails (initial extension : Nat)
    (complex approved : Bool) (tooLong : 30 < extension) :
    ¬ detentionTimeCompliant initial extension complex approved := by
  intro compliant
  rcases compliant.2 with zero | ⟨_, _, bound⟩
  · omega
  · omega

example : detentionTimeCompliant 30 30 true true := by unfold detentionTimeCompliant; decide
example : ¬ detentionTimeCompliant 20 5 true false := by unfold detentionTimeCompliant; decide
example : detentionTimeCompliant 30 0 false false := by unfold detentionTimeCompliant; decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市客运出租汽车管理条例»


/- 《呼和浩特市客运出租汽车管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市客运出租汽车管理条例».Extra27

/- 原文
第二十七条　出租汽车驾驶员应当优先运送老、幼、病、残、孕、现役军人乘客，需要帮助的，应当提供帮助。
-/

/- 出租车优先和协助。司机优先运送老幼病残孕及现役军人，需要帮助的应提供。 -/
def taxiDriverPassengerCompliance (priorityCategory needsHelp priorityProvided assistanceProvided : Bool) : Bool :=
  (!priorityCategory || priorityProvided) && (!needsHelp || assistanceProvided)
theorem priorityPassengerAssistanceIff (priorityProvided assistanceProvided : Bool) :
    taxiDriverPassengerCompliance true true priorityProvided assistanceProvided = true ↔
    priorityProvided = true ∧ assistanceProvided = true := by
  simp [taxiDriverPassengerCompliance, Bool.and_eq_true]
example : taxiDriverPassengerCompliance true true true true = true := by decide
example : taxiDriverPassengerCompliance true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市客运出租汽车管理条例».Extra27
