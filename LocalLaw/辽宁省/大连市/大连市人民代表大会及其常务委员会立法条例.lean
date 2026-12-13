import Std

/- 《大连市人民代表大会及其常务委员会立法条例》
大连市人民代表大会 · 索引公布日 2025-04-09，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市人民代表大会及其常务委员会立法条例»

/- 原文
第五十五条　列入常务委员会会议议程的地方性法规案，在下列重要立法事项上有较大争议的，可以进行第三方评估：
（一）立法的调整范围；
（二）主要制度和重要规范的必要性、可行性；
（三）对公民、法人和其他组织权利义务关系做出重大调整；
（四）重要概念的含义；
（五）其他有较大争议的事项。
-/

/- 第三方评估的适用条件。已列入常委会会议议程的法规案，在重要立法事项上有较大争议时，可以评估 -/
def AssessmentPermitted (listed substantialDisputeOnImportantMatter : Prop) : Prop :=
  listed ∧ substantialDisputeOnImportantMatter

theorem assessmentOfListedBill (listed substantialDisputeOnImportantMatter : Prop)
    (onAgenda : listed) :
    AssessmentPermitted listed substantialDisputeOnImportantMatter ↔
      substantialDisputeOnImportantMatter :=
  ⟨fun h => h.2, fun dispute => ⟨onAgenda, dispute⟩⟩

example : AssessmentPermitted True True := ⟨trivial, trivial⟩
example : ¬ AssessmentPermitted False True := fun h => h.1

/- 原文
第七十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以依照本条例规定的立法程序重新提出。其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过的地方性法规案重新提出及市人民代表大会审议。未获通过且提案人认为必须制定时可以依程序重提，原由市人民代表大会表决未获通过的，应提请该大会审议决定 -/
def ResubmissionPermitted (failedPlenaryVote sponsorDeemsNecessary : Prop) : Prop :=
  failedPlenaryVote ∧ sponsorDeemsNecessary

def CongressReviewRequired (permitted failedAtCongress : Prop) : Prop :=
  permitted ∧ failedAtCongress

theorem congressReviewOnResubmission (failed necessary failedAtCongress : Prop)
    (permitted : ResubmissionPermitted failed necessary) :
    CongressReviewRequired (ResubmissionPermitted failed necessary) failedAtCongress ↔
      failedAtCongress :=
  ⟨fun h => h.2, fun atCongress => ⟨permitted, atCongress⟩⟩

example : CongressReviewRequired (ResubmissionPermitted True True) True :=
  ⟨⟨trivial, trivial⟩, trivial⟩
example : ¬ CongressReviewRequired (ResubmissionPermitted True True) False := fun h => h.2

end LocalLaw.«辽宁省».«大连市».«大连市人民代表大会及其常务委员会立法条例»
