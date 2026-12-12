import Std

/-
《北京市少数民族权益保障条例》 · 1998年11月5日通过，2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
-/

namespace LocalLaw.«北京市».«少数民族权益»

/- 原文
第十一条　少数民族人口达到总人口30％以上的乡级行政区域，可以设立民族乡；特殊情况的，可以略低于这个比例。民族乡的乡长由建立民族乡的少数民族公民担任。民族乡的建立以及合并、撤销，由区人民政府报请市人民政府审批。

少数民族人口达到总人口30％以上的村，可以向区人民政府申请认定为民族村。

民族村的主要领导成员中，应当有建立民族村的少数民族公民。
-/

-- 仅判断设立民族乡的人口比例条件。特殊情况以及是否属于“略低”
-- 由调用方按个案分别确认。区政府报市政府审批及乡长任职另属本条要求。
@[reducible]
def meetsPopulationCondition
    (total minority : Nat) (specialCase slightlyBelow : Bool) : Prop :=
  0 < total ∧ minority ≤ total ∧
    (30 * total ≤ 100 * minority ∨
      (100 * minority < 30 * total ∧ specialCase = true ∧ slightlyBelow = true))

theorem ordinaryCaseRequiresThirtyPercent {total minority : Nat} {slightlyBelow : Bool}
    (h : meetsPopulationCondition total minority false slightlyBelow) :
    30 * total ≤ 100 * minority := by
  simpa [meetsPopulationCondition] using h.2.2

example : meetsPopulationCondition 100 30 false false := by decide
example : meetsPopulationCondition 100 29 true true := by decide
example : ¬ meetsPopulationCondition 100 29 false true := by decide
example : ¬ meetsPopulationCondition 100 29 true false := by decide
example : ¬ meetsPopulationCondition 0 0 false false := by decide

end LocalLaw.«北京市».«少数民族权益»
