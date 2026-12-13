import Std

/- 《大连市客运出租汽车管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2023-05-31，施行日 2023-05-31
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市客运出租汽车管理条例»

/- 原文
第二十九条　客运出租汽车经营者及驾驶员对侵犯其合法权益的行为，可以向交通主管部门、客运出租汽车管理机构或者客运出租汽车行业协会反映和投诉，交通主管部门、客运出租汽车管理机构或者客运出租汽车行业协会对反映或者投诉应当及时处理。
-/

/- 第二十九条的反映投诉。经营者或者驾驶员就权益受到侵害向列明机构反映或者投诉时，该机构负有及时处理的义务 -/
inductive ComplaintRecipient where
  | transportAuthority | taxiAdministration | tradeAssociation | other
  deriving DecidableEq

def MustHandleTaxiComplaint (operator driver infringed reported : Prop)
    (recipient : ComplaintRecipient) : Prop :=
  (operator ∨ driver) ∧ infringed ∧ reported ∧ recipient ≠ .other

theorem timelyComplaintHandling {operator driver infringed reported : Prop}
    (hRole : operator ∨ driver) (hInfringed : infringed) (hReported : reported)
    {recipient : ComplaintRecipient} (hRecipient : recipient ≠ .other) :
    MustHandleTaxiComplaint operator driver infringed reported recipient :=
  ⟨hRole, hInfringed, hReported, hRecipient⟩

example : MustHandleTaxiComplaint False True True True .tradeAssociation := by
  unfold MustHandleTaxiComplaint
  decide

example : ¬ MustHandleTaxiComplaint True False True True .other := by
  unfold MustHandleTaxiComplaint
  decide

/- 原文
第四十四条　客运出租汽车经营者在一个月内出现未按照出租汽车计价器显示金额收费、不按照规定使用出租汽车计价器、拒绝载客、不接受客运出租汽车管理机构日常检查的违法车辆台次达到其营运车辆总数百分之二十情形的，由客运出租汽车管理机构责令其停业整顿三日至七日。
客运出租汽车经营者年内出现单车未按出租汽车计价器显示金额收费、拒绝载客累计受到三次行政处罚情形的，由客运出租汽车管理机构吊销该车营运号牌。
客运出租汽车驾驶员年内出现未按照出租汽车计价器显示金额收费、拒绝载客累计受到三次行政处罚情形的，由客运出租汽车管理机构吊销其从业资格证。
-/

/- 第四十四条第一款。一个月内列明违法行为的车辆台次达到营运车辆总数的百分之二十时，由管理机构责令停业整顿三至七日 -/
def TaxiSuspensionOrder (operatingVehicles monthlyViolationOccurrences days : Nat) : Prop :=
  0 < operatingVehicles ∧ operatingVehicles ≤ 5 * monthlyViolationOccurrences ∧
    3 ≤ days ∧ days ≤ 7

theorem thresholdPermitsThreeDays {vehicles occurrences : Nat}
    (hFleet : 0 < vehicles) (hThreshold : vehicles ≤ 5 * occurrences) :
    TaxiSuspensionOrder vehicles occurrences 3 :=
  ⟨hFleet, hThreshold, by decide, by decide⟩

example : TaxiSuspensionOrder 25 5 7 := by
  unfold TaxiSuspensionOrder
  decide

example : ¬ TaxiSuspensionOrder 25 4 7 := by
  unfold TaxiSuspensionOrder
  decide

example : ¬ TaxiSuspensionOrder 25 5 8 := by
  unfold TaxiSuspensionOrder
  decide

end LocalLaw.«辽宁省».«大连市».«大连市客运出租汽车管理条例»
