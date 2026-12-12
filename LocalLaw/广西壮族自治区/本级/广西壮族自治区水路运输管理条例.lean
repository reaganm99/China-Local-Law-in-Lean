import Std

/- 《广西壮族自治区水路运输管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区水路运输管理条例»

/- 原文
第十条　自治区对从事载客十二人以下的客运船舶运输、乡镇客运渡船运输实行备案管理。
从事载客十二人以下的客运船舶运输、乡镇客运渡船运输的经营者，应当自开航之日起十日内向业务经营所在地县级人民政府负责水路运输管理的部门备案。
本条第一款、第二款所称载客十二人以下的客运船舶是指载客定额不超过十二人的载客船舶，乡镇客运渡船是指航行于乡镇、村屯渡口间的载客船舶。
-/

/- 小型客运船舶与乡镇客运渡船的开航备案。以载客定额不超过十二人或航行于乡镇、村屯渡口间为触发条件，核对开航后十日内向经营地县级主管部门备案。 -/
def openingFilingCompliant (capacity : Nat)
    (townshipFerry filedWithLocalCounty : Bool) (daysAfterOpening : Nat) : Bool :=
  !(decide (capacity ≤ 12) || townshipFerry) ||
    (filedWithLocalCounty && decide (daysAfterOpening ≤ 10))

theorem townshipFerryFilingWithinTenDays (capacity days : Nat) (filed : Bool) :
    openingFilingCompliant capacity true filed days =
      (filed && decide (days ≤ 10)) := by
  simp [openingFilingCompliant]

example : openingFilingCompliant 12 false true 10 = true := by decide
example : openingFilingCompliant 12 false true 11 = false := by decide
example : openingFilingCompliant 16 true false 10 = false := by decide

/- 原文
第十四条　从事载客十二人以下的客运船舶运输的经营者有下列情形之一的，应当自变更之日起十日内向原备案部门变更备案：
（一）变更法定代表人；
（二）变更固定的办公场所；
（三）变更专职安全管理人员；
（四）变更运力；
（五）变更经营航线。
-/

/- 载客定额不超过十二人的客运船舶经营变更。核对五项变更是否触发向原备案部门办理变更备案的义务及十日时限。 -/
def passengerVesselChangeFilingCompliant (capacity : Nat)
    (legalRepresentative office fullTimeSafetyStaff carryingCapacity serviceRoute : Bool)
    (filedWithOriginalDepartment : Bool) (daysAfterChange : Nat) : Bool :=
  !(decide (capacity ≤ 12) &&
    (legalRepresentative || office || fullTimeSafetyStaff || carryingCapacity || serviceRoute)) ||
  (filedWithOriginalDepartment && decide (daysAfterChange ≤ 10))

theorem routeChangeRequiresTimelyFiling (capacity days : Nat)
    (h : capacity ≤ 12) (filed : Bool) :
    passengerVesselChangeFilingCompliant capacity false false false false true filed days =
      (filed && decide (days ≤ 10)) := by
  simp [passengerVesselChangeFilingCompliant, h]

example : passengerVesselChangeFilingCompliant 12 false true false false false true 10 = true := by decide
example : passengerVesselChangeFilingCompliant 12 false false false true false true 11 = false := by decide
example : passengerVesselChangeFilingCompliant 12 true false false false false false 1 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区水路运输管理条例»
