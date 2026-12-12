import Std

/- 《浙江省地方立法条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-09-28
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
-/

namespace LocalLaw.«浙江省».«本级».«浙江省地方立法条例»

/- 原文
第三十四条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公厅应当在会议举行的五日前将地方性法规草案及有关材料发给常务委员会组成人员。
-/

/- 列入省人大常委会会议议程的地方性法规案的会前材料送发。以会议举行日为参照，在一般情况下办公厅须至少提前五日将草案及有关材料发给常委会组成人员，特殊情况除外。 -/
def meetsOrdinaryDraftDistributionRequirement
    (specialCircumstances draftSent relatedMaterialsSent : Bool) (daysBefore : Nat) : Bool :=
  specialCircumstances || (draftSent && relatedMaterialsSent && decide (5 ≤ daysBefore))

theorem four_days_misses_ordinary_deadline :
    meetsOrdinaryDraftDistributionRequirement false true true 4 = false := by decide

example : meetsOrdinaryDraftDistributionRequirement false true true 5 = true := by decide
example : meetsOrdinaryDraftDistributionRequirement false true false 6 = false := by decide
example : meetsOrdinaryDraftDistributionRequirement true true true 4 = true := by decide

/- 原文
第三十六条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致，或者遇有紧急情形的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 地方性法规案经一次常委会会议审议后交付表决。须经主任会议决定，并具备紧急情形，或者具备调整事项比较单一或只作部分修改且各方面意见比较一致的条件。 -/
def eligibleForSingleDeliberation
    (chairsDecision narrowScope partialAmendment broadAgreement urgent : Bool) : Bool :=
  chairsDecision && (((narrowScope || partialAmendment) && broadAgreement) || urgent)

theorem urgent_case_requires_chairs_decision
    (narrowScope partialAmendment broadAgreement : Bool) :
    eligibleForSingleDeliberation false narrowScope partialAmendment broadAgreement true =
      false := by
  rfl

example : eligibleForSingleDeliberation true false true true false = true := by decide
example : eligibleForSingleDeliberation true false true false false = false := by decide
example : eligibleForSingleDeliberation true false false false true = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省地方立法条例»
