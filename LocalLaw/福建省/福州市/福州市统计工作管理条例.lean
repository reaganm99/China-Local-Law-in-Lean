import Std

/- 《福州市统计工作管理条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612869e93e287e
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
-/

namespace LocalLaw.«福建省».«福州市».«福州市统计工作管理条例»

/- 原文
第五条　 市、县(市、区)人民政府各部门、企业事业组织根据统计任务需要设立统计机构，或者在有关机构中设置统计人员，并指定统计负责人。
-/

/- 统计任务所需的机构或者人员设置。有统计任务需要时，应设立统计机构或者在有关机构中设置统计人员，并指定统计负责人。 -/
def staffingCompliant (needed agency staff designatedLead : Bool) : Bool :=
  !needed || ((agency || staff) && designatedLead)

theorem statistics_staffing_requires_designated_lead (agency staff : Bool) :
    staffingCompliant true agency staff false = false := by
  cases agency <;> cases staff <;> decide

example : staffingCompliant true false true true = true := by decide
example : staffingCompliant true false false true = false := by decide

end LocalLaw.«福建省».«福州市».«福州市统计工作管理条例»
