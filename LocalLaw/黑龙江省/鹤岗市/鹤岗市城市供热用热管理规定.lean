import Std

/- 《鹤岗市城市供热用热管理规定》
鹤岗市人民代表大会常务委员会 · 索引公布日 2021-12-23，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市城市供热用热管理规定»

/- 原文
第五条　工程建设开工前，建设单位或者施工单位应当向供热单位查询施工区域供热设施以及地下供热管网等相关情况，影响供热设施以及地下供热管网安全的，建设单位或者施工单位应当与供热单位商定并按照要求采取相应的保护措施。
-/

/- 第五条开工前查询及保护义务。建设单位或者施工单位在工程建设开工前向供热单位查询施工区域设施和地下管网情况，影响安全时还应与供热单位商定并按要求采取保护措施 -/
def heatingQueryRequired (beforeConstruction responsibleUnit : Bool) : Bool :=
  beforeConstruction && responsibleUnit

def heatingProtectionRequired
    (beforeConstruction responsibleUnit affectsFacilities affectsNetwork : Bool) : Bool :=
  heatingQueryRequired beforeConstruction responsibleUnit && (affectsFacilities || affectsNetwork)

theorem preconstruction_safety_impact_requires_consultation_and_protection
    (affectsFacilities affectsNetwork : Bool)
    (impact : affectsFacilities = true ∨ affectsNetwork = true) :
    heatingQueryRequired true true = true ∧
      heatingProtectionRequired true true affectsFacilities affectsNetwork = true := by
  rcases impact with facilities | network
  · simp [heatingProtectionRequired, heatingQueryRequired, facilities]
  · simp [heatingProtectionRequired, heatingQueryRequired, network]

example : heatingProtectionRequired true true false true = true := rfl

example : heatingQueryRequired true true = true ∧
    heatingProtectionRequired true true false false = false := by decide

example : heatingQueryRequired true false = false := rfl

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市城市供热用热管理规定»
