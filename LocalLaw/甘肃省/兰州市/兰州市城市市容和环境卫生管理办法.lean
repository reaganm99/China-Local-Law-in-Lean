import Std

/- 《兰州市城市市容和环境卫生管理办法》
兰州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市城市市容和环境卫生管理办法»

/- 原文
第四条　城市市容和环境卫生工作实行统一领导，分级负责，专业人员管理与公众参与、社会监督相结合的原则。
-/

/- 城市市容和环境卫生工作的原则。统一领导、分级负责、专业人员管理、公众参与及社会监督均属于条文所列原则 -/
def satisfiesWorkPrinciples (unifiedLeadership tieredResponsibility professionalManagement
    publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && professionalManagement &&
    publicParticipation && socialOversight

theorem social_oversight_is_required (leadership tiers professionals publicInput : Bool) :
    satisfiesWorkPrinciples leadership tiers professionals publicInput false = false := by
  simp [satisfiesWorkPrinciples]

example : satisfiesWorkPrinciples true true true true true = true := rfl
example : satisfiesWorkPrinciples true true true false true = false := rfl

end LocalLaw.«甘肃省».«兰州市».«兰州市城市市容和环境卫生管理办法»
