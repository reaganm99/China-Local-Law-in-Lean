import Std

/- 《长治市漳河流域生态修复与保护条例》
长治市人民代表大会常务委员会 · 索引公布日 2022-12-18，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
-/

namespace LocalLaw.«山西省».«长治市».«长治市漳河流域生态修复与保护条例»

/- 原文
第十一条　市人民政府根据需要与上游同级人民政府在政府规章制定、规划编制、监督执法等方面，建立协作机制。
市人民政府应当与上游同级人民政府协商建立监测信息共享、生态环境风险报告与预警、突发生态环境事件应急联动工作机制。
-/

/- 同级政府协作。第一款协作机制依需要建立，第二款三类机制由市政府与上游同级政府协商建立。 -/
def coordination (need general sharing warning emergency : Bool) : Bool :=
  (!need || general) && sharing && warning && emergency

theorem coordination_without_general_need (general sharing warning emergency : Bool) :
    coordination false general sharing warning emergency = (sharing && warning && emergency) := by
  rfl

example : coordination false false true true true = true := by decide
example : coordination true false true true true = false := by decide
example : coordination false true true false true = false := by decide

/- 原文
第二十八条　市、县（区）人民政府有关部门应当采取措施，加强农业面源污染治理工作，指导农产品产地环境管理和农业清洁生产，积极推广节水灌溉、测土配方施肥等技术以及低毒低残留农药，倡导使用生物农药，组织开展病虫害绿色防控，实施农药、化肥减量增效工作。
禁止不达标的污泥进入农田。
-/

/- 不达标污泥进入农田。仅建模第二款的禁止规则。 -/
def sludgeEntryProhibited (entersFarmland meetsStandards : Bool) : Bool :=
  entersFarmland && !meetsStandards

theorem compliant_sludge_not_prohibited (entersFarmland : Bool) :
    sludgeEntryProhibited entersFarmland true = false := by
  cases entersFarmland <;> rfl

example : sludgeEntryProhibited true false = true := by decide
example : sludgeEntryProhibited false false = false := by decide

end LocalLaw.«山西省».«长治市».«长治市漳河流域生态修复与保护条例»
