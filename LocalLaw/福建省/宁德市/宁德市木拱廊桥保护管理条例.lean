import Std

/- 《宁德市木拱廊桥保护管理条例》
宁德市人民代表大会常务委员会 · 索引公布日 2023-11-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市木拱廊桥保护管理条例»

/- 原文
第八条　木拱廊桥所在地村（居）民委员会做好以下工作：
（一）制定村规民约，指导、督促村（居）民按照木拱廊桥保护管理要求，合理使用木拱廊桥；
（二）协助开展木拱廊桥的灾害预防、施救等工作；
（三）收集、保护散落的木拱廊桥构件，并及时向乡（镇）人民政府、街道办事处报告；
（四）劝阻、制止违反木拱廊桥保护管理规定的行为。
-/

/- 村（居）民委员会对散落木拱廊桥构件的收集、保护和报告。所在地的村（居）民委员会应收集、保护散落构件并及时向相应乡镇政府或街道办事处报告。 -/
def componentDutyFulfilled (collected safeguarded reportedInTime : Prop) : Prop :=
  collected ∧ safeguarded ∧ reportedInTime

theorem missingReportLeavesComponentDutyUnfulfilled
    (collected safeguarded reportedInTime : Prop) (missingReport : ¬reportedInTime) :
    ¬componentDutyFulfilled collected safeguarded reportedInTime :=
  fun fulfilled => missingReport fulfilled.2.2

example : componentDutyFulfilled True True True := by
  unfold componentDutyFulfilled
  decide

example : ¬componentDutyFulfilled True True False := by
  unfold componentDutyFulfilled
  decide

/- 原文
第二十六条　违反本条例规定，破坏木拱廊桥的行为，法律规定的机关和有关组织可以依法提起公益诉讼。
-/

/- 破坏木拱廊桥的公益诉讼主体和行为条件。违反本条例且破坏木拱廊桥时，法律规定的机关和有关组织可以依法提起公益诉讼。 -/
def publicInterestSuitConditions (violatesRegulation damagesBridge statutoryStanding : Prop) :
    Prop :=
  violatesRegulation ∧ damagesBridge ∧ statutoryStanding

theorem publicInterestSuitRequiresStatutoryStanding
    (violatesRegulation damagesBridge statutoryStanding : Prop)
    (conditions : publicInterestSuitConditions violatesRegulation damagesBridge statutoryStanding) :
    statutoryStanding :=
  conditions.2.2

example : publicInterestSuitConditions True True True := by
  unfold publicInterestSuitConditions
  decide

example : ¬publicInterestSuitConditions True True False := by
  unfold publicInterestSuitConditions
  decide

end LocalLaw.«福建省».«宁德市».«宁德市木拱廊桥保护管理条例»
