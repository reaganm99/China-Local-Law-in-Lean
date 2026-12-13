import Std

/- 《大同市水污染防治条例》
大同市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
-/

namespace LocalLaw.«山西省».«大同市».«大同市水污染防治条例»

/- 原文
第九条　依法取得排污许可证的排污单位应当按照排污许可证规定排放水污染物的种类、浓度、总量和排放去向等要求排放水污染物。
-/

/- 持证排污单位的四项列举要求。分别核对水污染物种类、浓度、总量和排放去向是否符合许可证 -/
def satisfiesListedPermitRequirements (kind concentration total destination : Bool) : Bool :=
  kind && concentration && total && destination

theorem excessTotalFailsPermitCheck (kind concentration destination : Bool) :
    satisfiesListedPermitRequirements kind concentration false destination = false := by
  simp [satisfiesListedPermitRequirements]

example : satisfiesListedPermitRequirements true true true true = true := by decide
example : satisfiesListedPermitRequirements true true true false = false := by decide

/- 原文
第三十一条　水产养殖实行水域滩涂规划制度。
在禁止养殖区严禁水产养殖。在限制养殖区和允许养殖区，鼓励水产养殖尾水生态治理，科学合理布设网箱或者围网，使用无污染的渔用饲料和渔药，减少化学药品的使用，防止污染水环境。
-/

/- 水产养殖分区管理中的禁止规则。判断在规划分区内开展水产养殖是否触发本条禁养规则 -/
inductive AquacultureZone where
  | prohibited
  | restricted
  | permitted

def prohibitedAquaculture (zone : AquacultureZone) (farming : Bool) : Bool :=
  match zone with
  | .prohibited => farming
  | .restricted | .permitted => false

theorem permittedZoneDoesNotTriggerBan (farming : Bool) :
    prohibitedAquaculture .permitted farming = false := by rfl

example : prohibitedAquaculture .prohibited true = true := by decide
example : prohibitedAquaculture .prohibited false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市水污染防治条例»
