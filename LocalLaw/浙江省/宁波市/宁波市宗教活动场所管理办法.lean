import Std

/- 《宁波市宗教活动场所管理办法》
宁波市人民代表大会常务委员会 · 索引公布日 2021-08-12，施行日 2021-08-12
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市宗教活动场所管理办法»

/- 原文
第十九条　宗教活动场所的财产和收入应当由相应的管理组织依法依规进行管理和使用，其他任何组织和个人不得非法侵占或者无偿调用。
宗教活动场所应当在每年第一季度向宗教事务部门报告上一年度的财务收支情况和接受、使用捐赠情况，并以适当方式向信教公民公布。
-/

/- 第二款年度财务报告和公布。报告应在第一季度提交主管部门，覆盖上年收支和捐赠接受使用情况，并适当向信教公民公布 -/
def AnnualDisclosure (month : Nat)
    (toDepartment previousYear finances donations publication : Prop) : Prop :=
  1 ≤ month ∧ month ≤ 3 ∧ toDepartment ∧ previousYear ∧
    finances ∧ donations ∧ publication

theorem annualDisclosureIncludesDonationsAndPublication {month : Nat}
    {toDepartment previousYear finances donations publication : Prop}
    (h : AnnualDisclosure month toDepartment previousYear finances donations publication) :
    donations ∧ publication :=
  h.2.2.2.2.2

example : AnnualDisclosure 3 True True True True True := by
  unfold AnnualDisclosure
  decide

example : ¬ AnnualDisclosure 4 True True True True True := by
  unfold AnnualDisclosure
  decide

example : ¬ AnnualDisclosure 2 True True True True False := by
  unfold AnnualDisclosure
  decide

/- 原文
第二十四条　需购买门票的宗教活动场所和内设有宗教活动场所的旅游景区（点），应当对前往宗教活动场所的以下人员免收门票，但旅游景区（点）内提供索道、观光车、游艇等服务项目的费用可以不予免除：
（一）该宗教活动场所内的宗教教职人员及其工作人员；
（二）同一宗教的宗教教职人员；
（三）国家规定应当免收门票的其他人员。
-/

/- 门票减免及景区服务费例外。收费场所或内设场所的景区对前往场所的三类人员免收门票，景区另行提供的服务费用可不免 -/
inductive VenueCharge where
  | admission
  | scenicService

def WaiverRequired (charge : VenueCharge)
    (ticketedVenue visiting localWorker sameReligionClergy nationalExemption : Bool) : Bool :=
  match charge with
  | .admission =>
    ticketedVenue && visiting && (localWorker || sameReligionClergy || nationalExemption)
  | .scenicService => false

theorem nationalExemptionAppliesToAdmission (localWorker sameReligionClergy : Bool) :
    WaiverRequired .admission true true localWorker sameReligionClergy true = true ∧
    WaiverRequired .scenicService true true localWorker sameReligionClergy true = false := by
  cases localWorker <;> cases sameReligionClergy <;> decide

example : WaiverRequired .admission true true false true false = true := rfl
example : WaiverRequired .admission true false true false false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市宗教活动场所管理办法»


/- 《宁波市宗教活动场所管理办法》
宁波市人民代表大会常务委员会 · 索引公布日 2021-08-12，施行日 2021-08-12
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市宗教活动场所管理办法».Extra14

/- 原文
第十四条　信教公民的集体宗教活动，一般应当在宗教活动场所内举行，由宗教活动场所、宗教团体或者宗教院校组织，由宗教教职人员或者符合本宗教规定的其他人员主持，按照教义教规进行。
-/

/- 集体宗教活动通常安排。一般在宗教场所内举行，由所列机构组织，由教职人员或符合宗教规则者主持，并按教义教规进行。 -/
def ordinaryCollectiveReligiousActivity (insideReligiousVenue organizedByEligibleReligiousBody presidedByQualifiedPerson observesDoctrineAndRules : Bool) : Bool :=
  insideReligiousVenue && organizedByEligibleReligiousBody && presidedByQualifiedPerson && observesDoctrineAndRules

theorem ordinaryCollectiveReligiousActivityIff (insideReligiousVenue organizedByEligibleReligiousBody presidedByQualifiedPerson observesDoctrineAndRules : Bool) :
    ordinaryCollectiveReligiousActivity insideReligiousVenue organizedByEligibleReligiousBody presidedByQualifiedPerson observesDoctrineAndRules = true ↔ insideReligiousVenue = true ∧ organizedByEligibleReligiousBody = true ∧ presidedByQualifiedPerson = true ∧ observesDoctrineAndRules = true := by
  simp [ordinaryCollectiveReligiousActivity, Bool.and_eq_true, and_assoc]

example : ordinaryCollectiveReligiousActivity true true true true = true := by decide
example : ordinaryCollectiveReligiousActivity false true true true = false := by decide
example : ordinaryCollectiveReligiousActivity true false true true = false := by decide
example : ordinaryCollectiveReligiousActivity true true false true = false := by decide
example : ordinaryCollectiveReligiousActivity true true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市宗教活动场所管理办法».Extra14
