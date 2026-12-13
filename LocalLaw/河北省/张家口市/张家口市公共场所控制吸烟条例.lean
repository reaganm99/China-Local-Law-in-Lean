import Std

/- 《张家口市公共场所控制吸烟条例》
张家口市人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市公共场所控制吸烟条例»

/- 原文
第十一条　公共场所、工作场所的室内区域以及公共交通工具内禁止吸烟。
-/

/- 禁烟场所。室内公共或工作场所及公共交通工具内适用本条禁烟规则 -/
def article11ProhibitsSmoking (indoor publicPlace workplace insidePublicTransport : Bool) : Bool :=
  (indoor && (publicPlace || workplace)) || insidePublicTransport

theorem article11_prohibitsSmoking_iff (indoor publicPlace workplace insidePublicTransport : Bool) :
    article11ProhibitsSmoking indoor publicPlace workplace insidePublicTransport = true ↔
      (indoor = true ∧ (publicPlace = true ∨ workplace = true)) ∨
        insidePublicTransport = true := by
  simp [article11ProhibitsSmoking]

example : article11ProhibitsSmoking false false false true = true := by decide
example : article11ProhibitsSmoking false true true false = false := by decide

/- 原文
第十五条　公民在禁止吸烟场所内发现吸烟行为的，可以行使下列权利：
（一）劝阻吸烟者停止吸烟;
（二）要求该场所的经营者、管理者劝阻吸烟者停止吸烟;
（三）向监督管理部门投诉举报。
-/

/- 公民监督权利。公民在禁烟场所发现吸烟行为时可行使条文明列的三项权利 -/
inductive Article15Right where
  | discourageSmoker
  | askOperatorOrManager
  | complainOrReportToRegulator
  deriving DecidableEq

def article15Rights (citizen smokeFreePlace observedSmoking : Bool) : List Article15Right :=
  if citizen && smokeFreePlace && observedSmoking then
    [.discourageSmoker, .askOperatorOrManager, .complainOrReportToRegulator]
  else []

theorem article15_complaintRight (citizen smokeFreePlace observedSmoking : Bool) :
    Article15Right.complainOrReportToRegulator ∈
      article15Rights citizen smokeFreePlace observedSmoking ↔
      citizen = true ∧ smokeFreePlace = true ∧ observedSmoking = true := by
  cases citizen <;> cases smokeFreePlace <;> cases observedSmoking <;> decide

example : Article15Right.askOperatorOrManager ∈ article15Rights true true true := by decide
example : Article15Right.complainOrReportToRegulator ∉ article15Rights true true false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市公共场所控制吸烟条例»
