import Std

/- 《鹤壁市社会治安综合治理条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2021-10-26，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市社会治安综合治理条例»

/- 原文
第一条　为了维护社会秩序，保障社会稳定，构建共建共治共享的社会治安综合治理格局，促进社会治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。建模维护社会秩序和保障社会稳定两项目的。 -/
def article1 (order stability : Bool) : Bool :=
  order && stability

theorem article1Rule : article1 true true = true := by decide

example : article1 true true = true := by decide
example : article1 true false = false := by decide

/- 原文
第三条　社会治安综合治理工作坚持党委领导、政府负责、社会协同、法治保障、科技支撑的原则，坚持系统治理、依法治理、综合治理、源头治理。
-/

/- 治理原则。建模政府负责与社会协同两项原则。 -/
def article3 (governmentResponsible socialCoordination : Bool) : Bool :=
  governmentResponsible && socialCoordination

theorem article3Rule : article3 true true = true := by decide

example : article3 true true = true := by decide
example : article3 true false = false := by decide

/- 原文
第四条　市、县（区）人民政府应当将社会治安综合治理工作纳入国民经济和社会发展规划，建设社会治安防控体系，将所需经费纳入本级财政预算。
-/

/- 规划和预算。市、县（区）人民政府应将工作纳入发展规划并将经费纳入本级预算。 -/
def article4 (inDevelopmentPlan inOwnBudget : Bool) : Bool :=
  inDevelopmentPlan && inOwnBudget

theorem article4Rule : article4 true true = true := by decide

example : article4 true true = true := by decide
example : article4 true false = false := by decide

/- 原文
第五条　各级社会治安综合治理机构，负责组织协调、推动和督促本地区及有关部门开展社会治安综合治理工作，汇总掌握社会治安综合治理动态，协调处置重大突发事件，研究社会治安综合治理有关重大问题，提出社会治安综合治理工作对策建议，统筹整合社会治理资源等。
-/

/- 治理机构职责。建模治理机构汇总掌握动态和提出对策建议两项职责。 -/
def article5 (summarizesDevelopments proposesMeasures : Bool) : Bool :=
  summarizesDevelopments && proposesMeasures

theorem article5Rule : article5 true true = true := by decide

example : article5 true true = true := by decide
example : article5 true false = false := by decide

/- 原文
第六条　社会治安综合治理实行领导责任制和目标管理责任制。国家机关、人民团体、社会组织、企业事业单位的法定代表人或者主要负责人，为本地区、本系统、本单位社会治安综合治理第一责任人。
-/

/- 第一责任人。所列单位的法定代表人或者主要负责人为第一责任人。 -/
def article6 (legalRepresentative principalOfficer : Bool) : Bool :=
  legalRepresentative || principalOfficer

theorem article6Rule : article6 false true = true := by decide

example : article6 false true = true := by decide
example : article6 false false = false := by decide

/- 原文
第十八条　完善110报警服务平台功能，畅通群众报警渠道。建立健全110报警服务平台与政务服务便民平台协调联动机制，实现警务类、非警务类事项分流。健全警情快速响应机制，提高警务事项的办理质量和效率。
-/

/- 便民事项分类。建模联动机制下非警务事项的便民服务分流条件。 -/
def article18 (linkedPlatforms nonPoliceMatter : Bool) : Bool :=
  linkedPlatforms && nonPoliceMatter

theorem article18Rule : article18 true true = true := by decide

example : article18 true true = true := by decide
example : article18 true false = false := by decide

/- 原文
第十九条　公安机关、检察机关、审判机关、司法行政部门应当各司其职，相互配合，准确有效地执行法律，依法惩罚违法犯罪行为。
-/

/- 行政与司法协作。建模所列机关各司其职并相互配合的要求。 -/
def article19 (performsOwnRole cooperates : Bool) : Bool :=
  performsOwnRole && cooperates

theorem article19Rule : article19 true true = true := by decide

example : article19 true true = true := by decide
example : article19 true false = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市社会治安综合治理条例»
