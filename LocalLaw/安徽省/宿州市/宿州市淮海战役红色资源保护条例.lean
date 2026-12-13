import Std

/- 《宿州市淮海战役红色资源保护条例》
宿州市人民代表大会常务委员会 · 索引公布日 2024-12-30，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市淮海战役红色资源保护条例»

/- 原文
第五条　建立党委宣传部门牵头，党史研究、档案、文化和旅游、退役军人事务、发展改革、财政、公安、教育、自然资源和规划、住房城乡建设等部门为主要成员单位的红色资源保护和传承联席会议机制。联席会议负责统筹、指导、协调、推动淮海战役红色资源保护和传承工作，研究决定重大事项。
联席会议办事机构设在同级文化和旅游部门，负责淮海战役红色资源保护和传承的组织工作，落实综合协调、评价评估、督促检查、公开公布以及联席会议交办的其他工作。
-/

/- 第二款的联席会议办事机构设置。联席会议办事机构设在同级文化和旅游部门 -/
def liaisonOfficePlacement
    (meetingLevel departmentLevel : Nat) (cultureAndTourismDepartment : Bool) : Prop :=
  departmentLevel = meetingLevel ∧ cultureAndTourismDepartment = true

theorem liaisonOfficeRequiresSameLevel
    (meetingLevel departmentLevel : Nat) (cultureAndTourismDepartment : Bool)
    (differentLevel : departmentLevel ≠ meetingLevel) :
    ¬ liaisonOfficePlacement meetingLevel departmentLevel cultureAndTourismDepartment :=
  fun valid => differentLevel valid.1

example : liaisonOfficePlacement 1 1 true := by
  unfold liaisonOfficePlacement
  decide

example : ¬ liaisonOfficePlacement 1 2 true := by
  unfold liaisonOfficePlacement
  decide

end LocalLaw.«安徽省».«宿州市».«宿州市淮海战役红色资源保护条例»
