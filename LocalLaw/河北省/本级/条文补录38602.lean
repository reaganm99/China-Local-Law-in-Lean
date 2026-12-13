import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第二十五条（节选）　对地方金融组织可能引发或者已经形成金融风险，影响金融秩序和金融稳定的，地方金融监管机构应当对其进行重点监控，向利益相关人进行风险提示，并可以责令地方金融组织暂停相关业务。
地方金融风险提示与重点监控
-/
-- 只译重点监控与向利益相关人提示风险的触发，暂停业务是可选措施。
def appliesTo_62e00ae2e86d_25 (localFinanceEntity riskPossible riskFormed impactOrderAndStability : Bool) : Bool :=
  localFinanceEntity && (riskPossible || riskFormed) && impactOrderAndStability
theorem rule_62e00ae2e86d_25 : appliesTo_62e00ae2e86d_25 true false true true = true ∧ appliesTo_62e00ae2e86d_25 false false true true = false := by decide
example : appliesTo_62e00ae2e86d_25 true false true true = true := by decide
example : appliesTo_62e00ae2e86d_25 true true false true = true := by decide
example : appliesTo_62e00ae2e86d_25 false false true true = false := by decide
example : appliesTo_62e00ae2e86d_25 true false false true = false := by decide
example : appliesTo_62e00ae2e86d_25 true false true false = false := by decide

end LocalLaw.Supplement
