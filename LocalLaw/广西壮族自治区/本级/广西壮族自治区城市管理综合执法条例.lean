import Std

/- 《广西壮族自治区城市管理综合执法条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-07-28，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区城市管理综合执法条例»

/- 原文
第十二条　除本条例第十一条规定外，其他需要集中行使行政处罚权的事项应当同时符合以下条件：
（一）与群众生产生活密切相关；
（二）执法频率高；
（三）多部门执法扰民问题突出；
（四）专业技术要求适宜；
（五）与城市管理密切相关且需要集中行使行政处罚权。
符合上述条件需要集中行使行政处罚权的事项，由设区的市、县（市、区）人民政府提出，经设区的市人民政府报自治区人民政府批准后，由提出的人民政府向社会公布。
-/

/- 第十一条以外拟集中行使行政处罚权事项。五项条件须同时满足。 -/
def consolidationCriteria (livelihood frequent disturbance technicallySuitable urbanNeed : Bool) : Bool :=
  livelihood && frequent && disturbance && technicallySuitable && urbanNeed

theorem consolidation_requires_all (a b c d e : Bool)
    (h : consolidationCriteria a b c d e = true) :
    a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp_all [consolidationCriteria]

example : consolidationCriteria true true true true true = true := by decide
example : consolidationCriteria true true false true true = false := by decide

/- 原文
第二十四条　在证据可能灭失或者以后难以取得的情况下，经城市管理综合执法部门负责人批准，可以先行登记保存，并向当事人出具证据登记保存通知书和物品清单。
-/

/- 先行登记保存证据的许可条件。证据可能灭失或以后难以取得，且经部门负责人批准，方可先行登记保存。 -/
def advanceEvidencePreservation (possibleLoss hardToObtainLater approved : Bool) : Bool :=
  (possibleLoss || hardToObtainLater) && approved

theorem preservation_needs_approval (loss hardLater : Bool) :
    advanceEvidencePreservation loss hardLater false = false := by
  simp [advanceEvidencePreservation]

example : advanceEvidencePreservation false true true = true := by decide
example : advanceEvidencePreservation true false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区城市管理综合执法条例»
