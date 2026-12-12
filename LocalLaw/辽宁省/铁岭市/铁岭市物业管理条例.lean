import Std

/- 《铁岭市物业管理条例》
国家库镜像公布日 2024-06-12，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
业主委员会每年至少召开一次会议，不涉及提议触发的另行开会要求。
-/

namespace LocalLaw.«辽宁省».«铁岭市».«业主委员会会议»

/- 原文 · 第三十八条（全文）
第三十八条　业主委员会会议由主任召集和主持，主任因故不能履行职责，可以委托副主任召集。
三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，应当召开业主委员会会议。业主委员会会议每年至少召开一次。
召开业主委员会会议，应当有过半数委员出席。业主委员会作出决定应当经全体委员半数以上同意。
业主委员会的决定应当自决定作出之日起三日内，在物业管理区域内显著位置进行不少于七日的公告。
业主委员会委员不能委托代理人参加会议。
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

end LocalLaw.«辽宁省».«铁岭市».«业主委员会会议»
