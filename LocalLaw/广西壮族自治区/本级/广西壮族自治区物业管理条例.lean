import Std

/- 《广西壮族自治区物业管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区物业管理条例»

/- 原文
第十二条　物业管理区域的划分遵循规划在先、有利于实施物业管理的原则，综合考虑建设用地宗地范围、物业类型、建筑物规模、共用设施设备、自然界限、社区建设等因素确定。
新建物业项目内住宅和非住宅等不同物业类型，具有独立的配套设施设备并能够独立管理的，可以分别划分为独立的物业管理区域。
已经投入使用且形成二个以上独立院落或者封闭区域的，在明确附属设施设备管理、维护责任和不影响使用功能的情况下，可以分别划分为独立的物业管理区域。
-/

/- 物业管理区域的分别划分。新建项目与已投入使用物业分别适用条文所列条件 -/
def newProjectMayDivide (differentTypes independentFacilities independentManagement : Bool) : Bool :=
  differentTypes && independentFacilities && independentManagement

def inUseMayDivide (independentAreas : Nat) (responsibilityDefined functionUnaffected : Bool) : Bool :=
  decide (2 ≤ independentAreas) && responsibilityDefined && functionUnaffected

theorem inUseRequiresTwoAreas (responsibilityDefined functionUnaffected : Bool) :
    inUseMayDivide 1 responsibilityDefined functionUnaffected = false := rfl

example : inUseMayDivide 2 true true = true := rfl
example : inUseMayDivide 3 true false = false := rfl
example : newProjectMayDivide true true true = true := rfl
example : newProjectMayDivide true false true = false := rfl

/- 原文
第八十七条　物业专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照相关规定以及业主大会的决定续筹。
国家实施专项维修资金制度之前已交付使用的物业项目、物业专项维修资金余额不足首期筹集金额百分之三十的，公共收益应当优先补足物业专项维修资金。
物业所有权发生转移时，交存的物业专项维修资金随物业转移。
-/

/- 物业专项维修资金的续筹与公共收益优先补足。不足首期筹集金额百分之三十触发续筹；制度实施前已交付项目在同一余额条件下适用公共收益优先补足 -/
def balanceTriggersReplenishment (balance initialAmount : Nat) : Bool :=
  decide (10 * balance < 3 * initialAmount)

def publicIncomePriority (balance initialAmount : Nat) (deliveredBeforeSystem : Bool) : Bool :=
  deliveredBeforeSystem && balanceTriggersReplenishment balance initialAmount

theorem priorityImpliesLowBalance (balance initialAmount : Nat) (deliveredBeforeSystem : Bool)
    (h : publicIncomePriority balance initialAmount deliveredBeforeSystem = true) :
    balanceTriggersReplenishment balance initialAmount = true := by
  cases deliveredBeforeSystem <;> simp_all [publicIncomePriority]

example : publicIncomePriority 29 100 true = true := rfl
example : publicIncomePriority 30 100 true = false := rfl
example : publicIncomePriority 29 100 false = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区物业管理条例»
