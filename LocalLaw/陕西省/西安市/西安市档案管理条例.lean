import Std

/- 《西安市档案管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2025-12-16，施行日 2025-12-16
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
-/

namespace LocalLaw.«陕西省».«西安市».«西安市档案管理条例»

/- 原文
第十三条　各单位及其工作人员在职务活动中形成的属于应当归档的各类文件材料，由文书部门或者业务部门收集齐全，规范整理，定期归档，集中管理。
-/

/- 职务文件材料归档职责。文书或业务部门齐集和整理应归档职务材料，定期归档并集中管理 -/
def workRecordsArchiving (createdInOfficialWork recordsSubjectToArchiving documentDepartment operationalDepartment completeCollection regularArchiving centralizedCustody : Bool) : Bool :=
  createdInOfficialWork && recordsSubjectToArchiving && (documentDepartment || operationalDepartment) && completeCollection && regularArchiving && centralizedCustody

theorem workRecordsArchivingBoundary :
    workRecordsArchiving true true true true true true true = true ∧ workRecordsArchiving true true true true true true false = false := by decide

example : workRecordsArchiving true true true true true true true = true := by decide
example : workRecordsArchiving true true true true true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市档案管理条例»
