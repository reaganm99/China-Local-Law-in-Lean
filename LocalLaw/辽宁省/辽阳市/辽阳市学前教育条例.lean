import Std

/- 《辽阳市学前教育条例》
国家库镜像公布日 2019-05-15，施行日 2019-05-15
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
幼儿园教职工每年至少进行一次健康检查。
-/

namespace LocalLaw.«辽宁省».«辽阳市».«教职工年度健康检查»

/- 原文 · 第十七条（全文）
第十七条　幼儿园应当按照幼儿园教职工配备标准配备保育教育人员。
幼儿园教职工应当具备国家和省、市规定的任职条件或者取得相应的职业资格。
幼儿园教职工应当经具备资质的医疗卫生机构健康检查，取得健康合格证后，方可上岗。
幼儿园教职工每年应当至少进行一次健康检查。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«辽宁省».«辽阳市».«教职工年度健康检查»
