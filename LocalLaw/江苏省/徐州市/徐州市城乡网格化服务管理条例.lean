import Std

/- 《徐州市城乡网格化服务管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城乡网格化服务管理条例»

/- 原文
第七条　网格员是指在网格中从事服务管理工作的人员，包括网格长、专职网格员和兼职网格员。
综合网格的网格长和专职网格员是城乡社区工作者的组成部分。
城市综合网格应当配备专职网格员，有条件的农村综合网格根据需要配备专职网格员。
-/

/- 城市和农村综合网格配备专职网格员的不同条件。城市综合网格应当配备专职网格员；农村综合网格在具备条件时根据需要配备 -/
def fullTimeGridStaffingComplies
    (urbanGrid ruralGrid ableToStaff staffingNeeded fullTimeStaffAssigned : Prop) : Prop :=
  (urbanGrid → fullTimeStaffAssigned) ∧
    (ruralGrid → ableToStaff → staffingNeeded → fullTimeStaffAssigned)

theorem urbanGrid_requires_full_time_staff
    {urbanGrid ruralGrid ableToStaff staffingNeeded fullTimeStaffAssigned : Prop}
    (complies : fullTimeGridStaffingComplies urbanGrid ruralGrid ableToStaff
      staffingNeeded fullTimeStaffAssigned)
    (urban : urbanGrid) :
    fullTimeStaffAssigned :=
  complies.1 urban

example : fullTimeGridStaffingComplies False True True False False :=
  ⟨id, fun _ _ need => need⟩

example : ¬ fullTimeGridStaffingComplies True False False False False :=
  fun complies => urbanGrid_requires_full_time_staff complies trivial

example : ¬ fullTimeGridStaffingComplies False True True True False :=
  fun complies => complies.2 trivial trivial trivial

/- 原文
第十三条　市、县（市）、区网格化机构应当会同有关部门和单位编制网格服务管理事项清单，报经批准后向社会公布。
-/

/- 网格服务管理事项清单的共同编制、批准与社会公布。市、县（市）、区网格化机构会同有关部门和单位编制事项清单，并在批准后向社会公布 -/
def gridListProcedureCompleted
    (preparedJointly approvedBeforePublication publishedToPublic : Prop) : Prop :=
  preparedJointly ∧ approvedBeforePublication ∧ publishedToPublic

theorem publishedGridList_requires_prior_approval
    {preparedJointly approvedBeforePublication publishedToPublic : Prop}
    (prepared : preparedJointly) (published : publishedToPublic) :
    gridListProcedureCompleted preparedJointly approvedBeforePublication publishedToPublic ↔
      approvedBeforePublication :=
  ⟨fun completed => completed.2.1, fun approved => ⟨prepared, approved, published⟩⟩

example : gridListProcedureCompleted True True True :=
  (publishedGridList_requires_prior_approval trivial trivial).mpr trivial

example : ¬ gridListProcedureCompleted True False True :=
  (publishedGridList_requires_prior_approval trivial trivial).mp

end LocalLaw.«江苏省».«徐州市».«徐州市城乡网格化服务管理条例»
