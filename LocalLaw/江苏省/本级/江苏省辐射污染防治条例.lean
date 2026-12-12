import Std

/- 《江苏省辐射污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
-/

namespace LocalLaw.«江苏省».«本级».«江苏省辐射污染防治条例»

/- 原文
第六条　对辐射污染行为，任何单位和个人都有权向生态环境、卫生健康、公安等部门投诉、举报。
对有关辐射污染行为的投诉和举报，生态环境、卫生健康、公安等部门应当按照国家规定调查处理，或者移送有关部门调查处理，并将处理情况告知投诉人或者举报人。
-/

/- 投诉举报处理反馈。部门依法自行调查处理或移送调查处理，并将处理情况告知投诉人或举报人。 -/
def complaintHandled
    (received handledDirectly referred notified : Bool) : Bool :=
  !received || ((handledDirectly || referred) && notified)

theorem complaintReferralNeedsNotice :
    complaintHandled true false true false = false := by decide

example : complaintHandled true false true true = true := by decide
example : complaintHandled true false false true = false := by decide

/- 原文
第二十条　省生态环境主管部门负责城市放射性废物暂存库的建设。城市放射性废物暂存库的建设、运行和维护费用由省级财政预算安排。
省生态环境主管部门应当加强对城市放射性废物暂存库的监督管理，设置安全警示标志，采取安全防护措施。
-/

/- 省级财政预算安排。城市放射性废物暂存库的建设、运行和维护费用均由省级财政预算安排。 -/
def provincialBudgetCoversCosts
    (constructionBudget operatingBudget maintenanceBudget : Bool) : Bool :=
  constructionBudget && operatingBudget && maintenanceBudget

theorem provincialBudgetNeedsOperations (construction maintenance : Bool) :
    provincialBudgetCoversCosts construction false maintenance = false := by
  simp [provincialBudgetCoversCosts]

example : provincialBudgetCoversCosts true true true = true := by decide
example : provincialBudgetCoversCosts true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省辐射污染防治条例»
