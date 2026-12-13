import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十五条（节选）　公墓管理组织凭死亡证明书或火化通知书，办理安葬事宜。
安葬办理的凭证
-/
-- 公墓管理组织凭两种凭证之一办理安葬事宜。
def appliesTo_1c5f20a953df_15 (cemeteryAdministration deathCertificate cremationNotice : Bool) : Bool :=
  cemeteryAdministration && (deathCertificate || cremationNotice)
theorem rule_1c5f20a953df_15 : appliesTo_1c5f20a953df_15 true false true = true ∧ appliesTo_1c5f20a953df_15 false false true = false := by decide
example : appliesTo_1c5f20a953df_15 true false true = true := by decide
example : appliesTo_1c5f20a953df_15 true true false = true := by decide
example : appliesTo_1c5f20a953df_15 false false true = false := by decide
example : appliesTo_1c5f20a953df_15 true false false = false := by decide

end LocalLaw.Supplement
