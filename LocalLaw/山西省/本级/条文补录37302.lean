import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十七条（节选）　科技项目实行项目主持人负责制。项目主持人享有技术路线决策权、科研计划执行权、科研人员聘用权、经费支配权等科研自主权，并对经费使用的合法性、真实性负责。
科研项目主持人的自主权
-/
-- 仅核给定科技项目的主持人所享科研自主权，另有经费责任。未列明项不作扩大推断。
def researchAutonomy_e0be0ffad8fe_17 (projectLeader : Bool) (item : String) : Bool :=
  projectLeader && (["技术路线决策权", "科研计划执行权", "科研人员聘用权", "经费支配权"] : List String).contains item
theorem rule_e0be0ffad8fe_17 : researchAutonomy_e0be0ffad8fe_17 true "技术路线决策权" = true ∧ researchAutonomy_e0be0ffad8fe_17 false "技术路线决策权" = false := by decide
example : researchAutonomy_e0be0ffad8fe_17 true "技术路线决策权" = true := by decide
example : researchAutonomy_e0be0ffad8fe_17 true "经费支配权" = true := by decide
example : researchAutonomy_e0be0ffad8fe_17 false "技术路线决策权" = false := by decide
example : researchAutonomy_e0be0ffad8fe_17 true "未列项目" = false := by decide

end LocalLaw.Supplement
