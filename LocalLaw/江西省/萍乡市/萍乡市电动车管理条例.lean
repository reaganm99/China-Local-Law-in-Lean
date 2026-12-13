import Std

/- 《萍乡市电动车管理条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市电动车管理条例»

/- 原文
第七条　电动车经公安机关交通管理部门登记并取得号牌或者临时通行标志后，方可上道路行驶。
对已取得临时通行标志的电动车上道路行驶设置过渡期，过渡期截止2024年12月31日，期满后不得上道路行驶。
-/

/- 第一、二款的登记凭证和过渡期。按有效日的年月日整数检验登记、号牌或临时标志及过渡期截止日 -/
def roadCredentialCondition (registered plate temporaryMark : Prop) (day : Nat) : Prop :=
  registered ∧ (plate ∨ (temporaryMark ∧ day ≤ 20241231))

theorem temporaryOnlyRequiresTransition {day : Nat}
    (h : roadCredentialCondition True False True day) : day ≤ 20241231 := by
  rcases h.2 with absent | temporary
  · exact False.elim absent
  · exact temporary.2

example : roadCredentialCondition True False True 20241231 := by
  unfold roadCredentialCondition
  decide

example : ¬ roadCredentialCondition True False True 20250101 := by
  unfold roadCredentialCondition
  decide

/- 原文
第十七条　公安机关交通管理部门根据道路和交通流量的具体情况，可以对电动车实行限制通行、禁止通行等措施。遇有大型群众性活动、大范围施工等情况，需要采取限制交通的措施，或者作出与公众的道路交通活动直接有关的决定，应当提前向社会公告。
-/

/- 第二句的提前公告。大型活动或大范围施工等情形下需要限制交通，或者作出直接涉及公众道路交通活动的决定时，要求提前向社会公告 -/
def advanceNoticeRequired (eventOrWorksContext restrictionNeeded directPublicDecision : Prop) :
    Prop :=
  (eventOrWorksContext ∧ restrictionNeeded) ∨ directPublicDecision

theorem directPublicDecisionRequiresNotice {eventOrWorksContext restrictionNeeded
    directPublicDecision : Prop} (h : directPublicDecision) :
    advanceNoticeRequired eventOrWorksContext restrictionNeeded directPublicDecision :=
  Or.inr h

example : advanceNoticeRequired True True False := by
  unfold advanceNoticeRequired
  decide

example : ¬ advanceNoticeRequired True False False := by
  unfold advanceNoticeRequired
  decide

/- 原文
第二十条　电动车应当按照规定有序停放，不得妨碍其他车辆和行人通行。禁止在下列区域停放电动车：
（一）疏散通道、安全出口、消防通道等专用通道；
（二）机动车道、非机动车道、盲道、人行道的禁止停放区域；
（三）建筑物公共门厅、共用走道、楼梯间、楼道等共用部位；
（四）其他公共场所划定的禁止停放区域。
禁止电动车进入载人电梯。
公安机关交通管理部门和城市管理部门根据各自职责，应当在道路上合理设置电动车临时停放点。
-/

/- 第一款的停放条件。电动车须按规定有序停放，且不得妨碍车辆、行人通行或停放于明列禁停区域 -/
def parkingCondition (orderly obstructsVehicle obstructsPedestrian prohibitedArea : Prop) :
    Prop :=
  orderly ∧ ¬ obstructsVehicle ∧ ¬ obstructsPedestrian ∧ ¬ prohibitedArea

theorem pedestrianObstructionInvalidatesParking {orderly obstructsVehicle
    obstructsPedestrian prohibitedArea : Prop} (h : obstructsPedestrian) :
    ¬ parkingCondition orderly obstructsVehicle obstructsPedestrian prohibitedArea :=
  fun compliant => compliant.2.2.1 h

example : parkingCondition True False False False := by
  unfold parkingCondition
  decide

example : ¬ parkingCondition True False False True := by
  unfold parkingCondition
  decide

end LocalLaw.«江西省».«萍乡市».«萍乡市电动车管理条例»


/- 《萍乡市电动车管理条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市电动车管理条例».Extra14

/- 原文
第十四条　取得临时通行标志的电动车上道路行驶，除遵守本条例第十三条规定外，还应当遵守相关法律、法规、规章的规定。
-/

/- 持临时通行标志的电动车上道路行驶。本条同时要求遵守本条例第十三条和相关法律、法规、规章；适用性与已确认的遵守情况分别输入。 -/
def satisfiesArticle14
    (hasTemporarySign onRoad compliesWithArticle13 compliesWithOtherRules : Bool) : Bool :=
  !(hasTemporarySign && onRoad) || (compliesWithArticle13 && compliesWithOtherRules)

theorem temporarySignRoadUseRequiresBoth (article13 otherRules : Bool) :
    satisfiesArticle14 true true article13 otherRules = (article13 && otherRules) := by
  rfl

example : satisfiesArticle14 true true true true = true := by decide
example : satisfiesArticle14 true true true false = false := by decide
example : satisfiesArticle14 true true false true = false := by decide
example : satisfiesArticle14 false true false false = true := by decide
example : satisfiesArticle14 true false false false = true := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市电动车管理条例».Extra14
