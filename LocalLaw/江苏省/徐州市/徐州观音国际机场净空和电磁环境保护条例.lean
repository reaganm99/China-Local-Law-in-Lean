import Std

/- 《徐州观音国际机场净空和电磁环境保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-12-08，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州观音国际机场净空和电磁环境保护条例»

/- 原文
第五条　机场管理机构负责观音机场净空和电磁环境保护日常管理和组织协调，协助市、相关县级人民政府做好相关工作，并接受市人民政府的监督。
-/

/- 机场管理机构职责。机场管理机构的职责包括日常管理、组织协调、协助市和相关县级人民政府以及接受市政府监督 -/
def airportAdministration (dailyManagement coordination helpsCity helpsCounties cityOversight : Bool) : Bool :=
  dailyManagement && coordination && helpsCity && helpsCounties && cityOversight

theorem oversightRequired (dailyManagement coordination helpsCity helpsCounties : Bool) :
    airportAdministration dailyManagement coordination helpsCity helpsCounties false = false := by
  simp [airportAdministration]

example : airportAdministration true true true true true = true := by decide
example : airportAdministration true true true false true = false := by decide

/- 原文
第六条　市、相关县级人民政府及其有关部门、镇人民政府、街道办事处和机场管理机构，应当做好观音机场净空和电磁环境保护的宣传工作，提高公众的机场净空和电磁环境安全保护意识。
任何单位和个人对破坏观音机场净空和电磁环境的行为，均有权劝阻和举报。接到举报的部门和单位应当及时处置。
-/

/- 宣传及举报处理。有关责任主体履行宣传职责，接到举报的部门和单位及时处置 -/
def outreachAndHandling (outreach receivedReport timelyHandling : Bool) : Bool :=
  outreach && (!receivedReport || timelyHandling)

theorem reportHandlingRequired (outreach : Bool) :
    outreachAndHandling outreach true false = false := by
  simp [outreachAndHandling]

example : outreachAndHandling true false false = true := by decide
example : outreachAndHandling true true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州观音国际机场净空和电磁环境保护条例»
