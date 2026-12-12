import Std

/- 《舟山市烟花爆竹经营燃放管理规定》
舟山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市烟花爆竹经营燃放管理规定»

/- 原文
第六条　从事烟花爆竹经营活动，应当取得烟花爆竹经营许可证，在核准的地点、时间经营。
-/

/- 经营许可合规。本条要求取得经营许可证，并符合核准地点和时间。 -/
def operationCompliance (licensed approvedPlace approvedTime : Bool) : Bool :=
  licensed && approvedPlace && approvedTime

theorem operationComplianceRequiresLicense (place time : Bool) :
    operationCompliance false place time = false := rfl

example : operationCompliance true true true = true := rfl
example : operationCompliance true false true = false := rfl

/- 原文
第十二条　婚庆、殡葬服务提供者应当告知服务对象燃放烟花爆竹的规定，并遵守下列规定：
（一）不得在禁止燃放烟花爆竹的地点、时间提供燃放服务；
（二）不得为非法燃放烟花爆竹提供协助或者便利。
倡导使用安全、环保的方式替代燃放烟花爆竹。
-/

/- 服务对象告知。婚庆、殡葬服务提供者应告知服务对象有关规定。本模型限于告知义务。 -/
inductive ServiceKind where
  | wedding | funeral | other

def noticeRequired (kind : ServiceKind) (isClient : Bool) : Bool :=
  match kind with
  | .wedding | .funeral => isClient
  | .other => false

theorem noticeRequiredForCoveredServices :
    noticeRequired .wedding true = true ∧ noticeRequired .funeral true = true :=
  ⟨rfl, rfl⟩

example : noticeRequired .funeral true = true := rfl
example : noticeRequired .wedding false = false := rfl

end LocalLaw.«浙江省».«舟山市».«舟山市烟花爆竹经营燃放管理规定»
