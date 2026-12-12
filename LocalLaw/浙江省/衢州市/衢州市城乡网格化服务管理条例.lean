import Std

/- 《衢州市城乡网格化服务管理条例》
衢州市人民代表大会常务委员会 · 索引公布日 2019-12-09，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市城乡网格化服务管理条例»

/- 原文
第九条　乡（镇）人民政府、街道办事处根据网格划分的具体办法在村、社区划分网格。其他部门、单位不得在村、社区另行划分网格，法律法规另有规定的除外。
网格以村民小组、居民小区、楼幢、路街等为单位进行划分，网格内常住村（居）民户数一般为三百户至五百户。
网格划分具体办法由县（市、区）城乡网格化服务管理工作主管部门根据地域面积、人口分布、产业布局、社会发展等因素的要求制定。
-/

/- 第二款常住户数。网格通常有三百至五百户常住村（居）民，两端均计入一般范围 -/
def ordinaryHouseholdRange (households : Nat) : Prop :=
  300 ≤ households ∧ households ≤ 500

theorem outsideOrdinaryHouseholdRange (households : Nat)
    (outside : households < 300 ∨ 500 < households) :
    ¬ ordinaryHouseholdRange households := by
  intro within
  rcases outside with below | above
  · exact (Nat.not_lt_of_ge within.1) below
  · exact (Nat.not_lt_of_ge within.2) above

example : ordinaryHouseholdRange 300 ∧ ordinaryHouseholdRange 500 := by
  unfold ordinaryHouseholdRange
  decide

example : ¬ ordinaryHouseholdRange 501 :=
  outsideOrdinaryHouseholdRange 501 (Or.inr (by decide))

/- 原文
第十七条　网格长、专职网格员、兼职网格员、网格指导员、联村（社区）服务团队成员、联户党员、村（居）民小组长、村（居）民代表等人员组成网格工作队伍，共同做好城乡网格化服务管理工作。
网格长、专职网格员、兼职网格员、网格指导员应当参与所在网格的物业管理协调联动工作。
-/

/- 第二款物业管理协调联动。网格长、专职网格员、兼职网格员及网格指导员均应当参与所在网格的物业管理协调联动 -/
inductive PropertyCoordinationRole
  | gridLeader | fullTimeGridWorker | partTimeGridWorker | gridInstructor | otherRole

def propertyCoordinationDuty (role : PropertyCoordinationRole) (assignedGrid workGrid : Nat) : Prop :=
  assignedGrid = workGrid ∧
    match role with
    | .gridLeader | .fullTimeGridWorker | .partTimeGridWorker | .gridInstructor => True
    | .otherRole => False

theorem noPropertyCoordinationDutyOutsideAssignedGrid
    (role : PropertyCoordinationRole) (assignedGrid workGrid : Nat)
    (differentGrids : assignedGrid ≠ workGrid) :
    ¬ propertyCoordinationDuty role assignedGrid workGrid := by
  intro duty
  exact differentGrids duty.1

example : propertyCoordinationDuty .partTimeGridWorker 4 4 := ⟨rfl, trivial⟩

example : ¬ propertyCoordinationDuty .gridLeader 4 5 :=
  noPropertyCoordinationDutyOutsideAssignedGrid .gridLeader 4 5 (by decide)

end LocalLaw.«浙江省».«衢州市».«衢州市城乡网格化服务管理条例»
