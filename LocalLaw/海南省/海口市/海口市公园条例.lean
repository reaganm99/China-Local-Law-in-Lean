import Std

/-!
《海口市公园条例》 · 2013年8月30日通过，2013年9月25日批准，依2021年6月1日批准的修改决定修正，国家库索引公布日2021年6月11日
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a

第13条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。

模型以整厘米计距离。布尔参数分别表示出入口是否属于综合公园或专类公园、拟设置物是否为商业服务设施或摊点。
-/

namespace LocalLaw.«海南省».«海口市».«公园»

/- 原文 · 第十三条（全文）
第十三条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。
-/
def prohibitedPlacement (coveredPark coveredPlacement : Bool) (distanceCm : Nat) : Prop :=
  coveredPark = true ∧ coveredPlacement = true ∧ distanceCm ≤ 5000

theorem fifty_meters_is_within_prohibition :
    prohibitedPlacement true true 5000 := by
  unfold prohibitedPlacement
  decide

example : prohibitedPlacement true true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true true 5001 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement false true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true false 4999 := by unfold prohibitedPlacement; decide

end LocalLaw.«海南省».«海口市».«公园»
