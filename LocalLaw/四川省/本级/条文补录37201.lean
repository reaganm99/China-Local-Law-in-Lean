import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十三条（节选）　台湾同胞投资企业与本省企业同等适用相关用地政策。
企业适用用地政策的比较对象
-/
-- 核对同一用地事项两类企业适用的政策编号是否一致，不推断具体供地结果。
def landPolicy_831bb188b522_13 (taiwanInvested provincialPeer sameMatter : Bool) (policy peerPolicy : Nat) : Bool :=
  taiwanInvested && provincialPeer && sameMatter && policy == peerPolicy
theorem rule_831bb188b522_13 : landPolicy_831bb188b522_13 true true true 4 4 = true ∧ landPolicy_831bb188b522_13 true true true 4 5 = false := by decide
example : landPolicy_831bb188b522_13 true true true 4 4 = true := by decide
example : landPolicy_831bb188b522_13 true true true 4 5 = false := by decide
example : landPolicy_831bb188b522_13 true false true 4 4 = false := by decide
example : landPolicy_831bb188b522_13 true true false 4 4 = false := by decide

end LocalLaw.Supplement
