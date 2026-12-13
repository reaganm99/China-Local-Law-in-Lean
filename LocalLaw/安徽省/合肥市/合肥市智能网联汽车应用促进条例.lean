import Std

/- 《合肥市智能网联汽车应用促进条例》
合肥市人民代表大会常务委员会 · 索引公布日 2024-12-27，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市智能网联汽车应用促进条例»

/- 原文
第十条　智能网联汽车道路测试、示范应用主体应当凭确认的安全性自我声明以及其他有关资料，向公安机关交通管理部门申领试验用机动车临时行驶车号牌，取得试验用机动车临时行驶车号牌的，可以开展道路测试、示范应用。
-/

/- 智能网联汽车道路测试、示范应用的临时号牌程序。主体凭已确认的安全性自我声明和其他有关资料向公安机关交通管理部门申领试验用机动车临时行驶车号牌，取得后可以开展道路测试、示范应用。 -/
inductive ApplicationAuthority where
  | publicSecurityTrafficManagement | other

def canApplyForTrialPlate (authority : ApplicationAuthority)
    (confirmedDeclaration otherRelevantMaterials : Bool) : Bool :=
  match authority with
  | .publicSecurityTrafficManagement => confirmedDeclaration && otherRelevantMaterials
  | .other => false

def mayConductRoadTestingOrDemonstration (hasTrialPlate : Bool) : Prop :=
  hasTrialPlate = true

theorem applicationPapersAloneDoNotAuthorizeActivity :
    canApplyForTrialPlate .publicSecurityTrafficManagement true true = true ∧
      ¬ mayConductRoadTestingOrDemonstration false := by
  unfold mayConductRoadTestingOrDemonstration
  decide

example : canApplyForTrialPlate .other true true = false := rfl
example : canApplyForTrialPlate .publicSecurityTrafficManagement true false = false := rfl
example : mayConductRoadTestingOrDemonstration true := rfl
example : ¬ mayConductRoadTestingOrDemonstration false := by
  unfold mayConductRoadTestingOrDemonstration
  decide

end LocalLaw.«安徽省».«合肥市».«合肥市智能网联汽车应用促进条例»
