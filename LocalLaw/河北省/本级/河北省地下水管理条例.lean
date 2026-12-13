import Std

/- 《河北省地下水管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
-/

namespace LocalLaw.«河北省».«本级».«河北省地下水管理条例»

/- 原文
第十八条　省人民政府水行政主管部门对地下水取用水总量或者地下水水位接近控制指标的行政区域，应当限制审批建设项目新增取用地下水；对地下水取用水总量或者地下水水位已经达到或者超过控制指标的行政区域，应当暂停审批建设项目新增取用地下水。
-/

/- 建设项目新增取用地下水审批。分别判断取用总量或水位是否接近、是否已达到或超过各自的控制指标。 -/
inductive IndicatorState where
  | below | near | atOrAbove
  deriving DecidableEq

def restrictApproval (volume level : IndicatorState) : Bool :=
  decide (volume = .near ∨ level = .near)

def suspendApproval (volume level : IndicatorState) : Bool :=
  decide (volume = .atOrAbove ∨ level = .atOrAbove)

theorem atLimitTriggersSuspension (volume level : IndicatorState)
    (h : volume = .atOrAbove ∨ level = .atOrAbove) :
    suspendApproval volume level = true := by
  simp [suspendApproval, h]

example : restrictApproval .below .near = true ∧
    suspendApproval .below .near = false := by decide
example : suspendApproval .atOrAbove .near = true ∧
    suspendApproval .below .below = false := by decide

/- 原文
第五十二条　本条例所称地下水源热泵系统，是指利用地表以下200米以内、温度低于25摄氏度的地下水作为低位热源，利用热泵技术，实现冷热量转移，为使用对象供热（冷）的系统。
-/

/- 地下水源热泵系统的深度和水温条件。以米和毫摄氏度输入已具备其他定义要件的系统，深度取地表以下正值，最大200米，水温严格低于25摄氏度。 -/
def groundwaterSourceThresholds (depthMeters : Nat) (tempMilliC : Int) : Bool :=
  decide (0 < depthMeters ∧ depthMeters ≤ 200 ∧ tempMilliC < 25000)

theorem atMaximumDepth (tempMilliC : Int) :
    groundwaterSourceThresholds 200 tempMilliC = true ↔ tempMilliC < 25000 := by
  simp [groundwaterSourceThresholds]

example : groundwaterSourceThresholds 200 24999 = true := by decide
example : groundwaterSourceThresholds 200 25000 = false ∧
    groundwaterSourceThresholds 201 24999 = false := by decide

end LocalLaw.«河北省».«本级».«河北省地下水管理条例»
