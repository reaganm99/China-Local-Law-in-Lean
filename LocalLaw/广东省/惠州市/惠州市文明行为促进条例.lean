import Std

/- 《惠州市文明行为促进条例》
惠州市人民代表大会常务委员会 · 索引公布日 2022-10-12，施行日 2022-10-20
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市文明行为促进条例»

/- 原文
第三条　文明行为促进工作应当与惠州经济社会发展相适应、与“惠民之州”城市形象相契合，坚持法治和德治相结合、治理和倡导相结合、自律和他律相结合，构建党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作机制，推动城市文明共建、共治、共享。
-/

/- 文明行为促进工作机制。分别检查统一领导、组织实施、部门履责和社会参与。 -/
def CoordinationMechanism (party government departments society : Prop) : Prop :=
  party ∧ government ∧ departments ∧ society

theorem coordination_mechanism_of_roles {p g d s : Prop}
    (hp : p) (hg : g) (hd : d) (hs : s) : CoordinationMechanism p g d s :=
  ⟨hp, hg, hd, hs⟩

example : CoordinationMechanism True True True True := by
  unfold CoordinationMechanism
  decide

example : ¬ CoordinationMechanism True True True False := by
  unfold CoordinationMechanism
  decide

end LocalLaw.«广东省».«惠州市».«惠州市文明行为促进条例»
