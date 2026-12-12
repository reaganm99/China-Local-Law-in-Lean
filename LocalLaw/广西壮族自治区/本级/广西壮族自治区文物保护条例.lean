import Std

/- 《广西壮族自治区文物保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-03-31，施行日 2016-03-31
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区文物保护条例»

/- 原文
第二十三条　公民、法人和其他组织可以通过合法方式收藏文物，国家禁止流通的文物除外。
鼓励公民、法人和其他组织将其收藏的文物捐赠给文物收藏单位或者出借给文物收藏单位展览和研究。
-/

/- 第一款关于民间收藏文物的条件。公民、法人或其他组织通过合法方式收藏，且文物不在国家禁止流通之列。 -/
def privateCollectionPermitted (lawfulMethod prohibitedCirculation : Bool) : Bool :=
  lawfulMethod && !prohibitedCirculation

theorem prohibitedCirculationBarsPrivateCollection (lawfulMethod : Bool) :
    privateCollectionPermitted lawfulMethod true = false := by
  cases lawfulMethod <;> decide

example : privateCollectionPermitted true false = true := by decide
example : privateCollectionPermitted true true = false := by decide
example : privateCollectionPermitted false false = false := by decide

/- 原文
第二十六条　依法没收、追缴的文物，有关机关应当在结案后三十日内连同有关资料无偿移交同级人民政府文物行政部门指定的文物收藏单位收藏。
-/

/- 依法没收、追缴文物的结案移交。以结案后经过的日数判断三十日期限，并核查资料随附、无偿移交以及同级政府文物行政部门指定的接收单位。 -/
def confiscatedRelicTransferCompliant
    (daysAfterClosure : Nat) (recordsIncluded noCharge designatedByPeerDepartment : Prop) : Prop :=
  daysAfterClosure ≤ 30 ∧ recordsIncluded ∧ noCharge ∧ designatedByPeerDepartment

theorem confiscatedRelicTransferWithinThirtyDays
    {days : Nat} {records noCharge designated : Prop}
    (h : confiscatedRelicTransferCompliant days records noCharge designated) :
    days ≤ 30 := h.1

example : confiscatedRelicTransferCompliant 30 True True True := by
  unfold confiscatedRelicTransferCompliant
  decide
example : ¬ confiscatedRelicTransferCompliant 31 True True True := by
  unfold confiscatedRelicTransferCompliant
  decide
example : ¬ confiscatedRelicTransferCompliant 20 False True True := by
  unfold confiscatedRelicTransferCompliant
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区文物保护条例»
