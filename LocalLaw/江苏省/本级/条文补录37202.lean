import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十一条（节选）　台湾同胞投资企业与本省其他企业同等适用相关用地政策。
企业适用用地政策的比较对象
-/
-- 核对同一用地事项两类企业适用的政策编号是否一致，不推断具体供地结果。
def landPolicy_d012392b9e7c_11 (taiwanInvested provincialPeer sameMatter : Bool) (policy peerPolicy : Nat) : Bool :=
  taiwanInvested && provincialPeer && sameMatter && policy == peerPolicy
theorem rule_d012392b9e7c_11 : landPolicy_d012392b9e7c_11 true true true 4 4 = true ∧ landPolicy_d012392b9e7c_11 true true true 4 5 = false := by decide
example : landPolicy_d012392b9e7c_11 true true true 4 4 = true := by decide
example : landPolicy_d012392b9e7c_11 true true true 4 5 = false := by decide
example : landPolicy_d012392b9e7c_11 true false true 4 4 = false := by decide
example : landPolicy_d012392b9e7c_11 true true false 4 4 = false := by decide

end LocalLaw.Supplement
