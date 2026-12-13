import Std

/- 《许昌市钧瓷文化保护和发展条例》
许昌市人民代表大会常务委员会 · 索引公布日 2024-06-27，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市钧瓷文化保护和发展条例»

/- 原文
第十二条　列入保护名录的钧瓷文化资源，有下列情形之一的，应当移出保护名录：
（一）钧瓷文化资源灭失或者丧失保护价值的；
（二）非物质文化遗产代表性传承人和技艺代表人丧失传承、传播能力，难以履行传承、传播义务的或者无正当理由不履行传承、传播义务的；
（三）应当移出保护名录的其他情形。
有前款规定情形的，钧瓷文化资源所在地县级文化广电和旅游主管部门应当向市文化广电和旅游主管部门提出移出保护名录的申请并经其审查，审查通过后报市人民政府核准移出保护名录并公布。
-/

/- 移出事由及程序。按名录状态和法定事由确认移出义务，并以所在地县级主管部门申请、市级主管部门审查通过、市人民政府核准为公布条件。 -/
structure RemovalGrounds where
  resourceLost : Bool
  protectionValueLost : Bool
  lostTransmissionCapacity : Bool
  difficultToFulfilDuties : Bool
  failedToFulfilDuties : Bool
  justifiedFailure : Bool
  otherStatutoryGround : Bool

def mustRemove (listed : Bool) (grounds : RemovalGrounds) : Prop :=
  listed = true ∧
    (grounds.resourceLost = true ∨ grounds.protectionValueLost = true ∨
      (grounds.lostTransmissionCapacity = true ∧ grounds.difficultToFulfilDuties = true) ∨
      (grounds.failedToFulfilDuties = true ∧ grounds.justifiedFailure = false) ∨
      grounds.otherStatutoryGround = true)

def publishRemoval (listed : Bool) (grounds : RemovalGrounds)
    (countyApplied cityReviewPassed municipalApproval : Bool) : Prop :=
  mustRemove listed grounds ∧ countyApplied = true ∧
    cityReviewPassed = true ∧ municipalApproval = true

theorem publicationRequiresReviewAndApproval
    (listed countyApplied cityReviewPassed municipalApproval : Bool) (grounds : RemovalGrounds)
    (publication : publishRemoval listed grounds countyApplied cityReviewPassed municipalApproval) :
    cityReviewPassed = true ∧ municipalApproval = true :=
  publication.2.2

example : publishRemoval true ⟨true, false, false, false, false, false, false⟩
    true true true := by
  unfold publishRemoval mustRemove
  decide

example : ¬ publishRemoval true ⟨true, false, false, false, false, false, false⟩
    true false true := by
  unfold publishRemoval mustRemove
  decide

end LocalLaw.«河南省».«许昌市».«许昌市钧瓷文化保护和发展条例»
