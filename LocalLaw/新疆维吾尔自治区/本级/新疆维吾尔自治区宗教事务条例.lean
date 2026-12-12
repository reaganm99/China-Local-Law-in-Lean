import Std

/- 《新疆维吾尔自治区宗教事务条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-01-04，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区宗教事务条例»

/- 原文
第二十二条　宗教活动场所经批准筹备并建设完工后，应当向所在地县级人民政府宗教事务部门申请登记，县级人民政府宗教事务部门应当自收到申请之日起三十日内对该宗教活动场所的管理组织、规章制度建设等情况进行审核，对符合条件的予以登记，发给《宗教活动场所登记证》。
-/

/- 宗教活动场所登记的审核期限与办理结果。县级宗教事务部门应自收到申请之日起三十日内审核，对符合条件的场所予以登记并发证。 -/
def venueRegistrationProcedure (daysFromReceiptToReview : Nat)
    (qualifies registered certificateIssued : Bool) : Prop :=
  daysFromReceiptToReview ≤ 30 ∧
    (qualifies = true → registered = true ∧ certificateIssued = true)

theorem reviewAfterThirtyDaysMissesDeadline (days : Nat)
    (late : 30 < days) :
    ¬ venueRegistrationProcedure days true true true := by
  intro compliant
  exact (Nat.not_le_of_lt late) compliant.1

example : venueRegistrationProcedure 30 true true true := by
  unfold venueRegistrationProcedure
  decide

example : ¬ venueRegistrationProcedure 30 true true false := by
  unfold venueRegistrationProcedure
  decide

/- 原文
第五十六条　为了公共利益确需征收宗教团体、宗教院校或者宗教活动场所房屋、构筑物的，征收人应当与该宗教团体、宗教院校或者宗教活动场所协商，并征求房屋、构筑物所在地州、市（地）人民政府（行政公署）宗教事务部门的意见，按照国家房屋征收的有关规定执行。宗教团体、宗教院校、宗教活动场所可以选择货币补偿，也可以选择房屋产权调换或者重建。
-/

/- 因公共利益确需征收房屋、构筑物时的办理要求。征收人须与相关宗教团体、院校或场所协商，征求所在地州、市（地）宗教事务部门意见，并按国家房屋征收规定执行。 -/
def expropriationProcedure (consultedInstitution soughtLocalAffairsOpinion
    followedNationalRules : Bool) : Bool :=
  consultedInstitution && soughtLocalAffairsOpinion && followedNationalRules

theorem expropriationNeedsReligiousAffairsOpinion (soughtOpinion : Bool) :
    expropriationProcedure true soughtOpinion true = soughtOpinion := by
  cases soughtOpinion <;> rfl

example : expropriationProcedure true true true = true := by decide
example : expropriationProcedure true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区宗教事务条例»
