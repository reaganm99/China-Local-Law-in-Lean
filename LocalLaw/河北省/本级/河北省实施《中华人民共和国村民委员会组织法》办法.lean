import Std

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2011-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第七条　村民委员会由主任、副主任和委员共三至七人组成。
村民委员会成员中，要有妇女成员，多民族村民居住的村应当有人数较少的民族的成员。
对村民委员会成员，根据工作情况给予适当补贴。
-/

/- 村民委员会的组成人数及代表构成。成员总数为三至七人且有妇女成员。多民族村民居住的村还须有村内人数较少的民族的成员。 -/
def validCommitteeComposition (members : Nat)
    (hasWoman isMultiethnic hasSmallerEthnicGroupMember : Bool) : Bool :=
  decide (3 ≤ members ∧ members ≤ 7) && hasWoman &&
    (!isMultiethnic || hasSmallerEthnicGroupMember)

theorem withoutWomanFails (members : Nat) (multi smaller : Bool) :
    validCommitteeComposition members false multi smaller = false := by
  simp [validCommitteeComposition]

example : validCommitteeComposition 3 true false false = true := by decide
example : validCommitteeComposition 7 true true true = true := by decide
example : validCommitteeComposition 7 true true false = false := by decide
example : validCommitteeComposition 8 true true true = false := by decide

/- 原文
第十二条　村民委员会向村民会议、村民代表会议负责，每年至少向村民会议或者村民代表会议报告一次工作，报告的事项为本办法第十七条和其他相关条款规定的内容。
-/

/- 村民委员会年度工作报告的频次和报告对象。按年度汇总已向村民会议或村民代表会议作出的工作报告，合计至少一次。 -/
def meetsAnnualReportingFrequency (toVillageMeeting toRepresentativeMeeting : Nat) : Prop :=
  1 ≤ toVillageMeeting + toRepresentativeMeeting

theorem representativeReportsSufficeWithoutVillageReports (reports : Nat) :
    meetsAnnualReportingFrequency 0 reports ↔ 1 ≤ reports := by
  simp [meetsAnnualReportingFrequency]

example : meetsAnnualReportingFrequency 1 0 := by
  unfold meetsAnnualReportingFrequency
  decide

example : ¬ meetsAnnualReportingFrequency 0 0 := by
  unfold meetsAnnualReportingFrequency
  decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国村民委员会组织法》办法»
