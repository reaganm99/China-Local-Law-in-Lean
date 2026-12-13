import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第十条（节选）　对繁殖保护大黄鱼资源有显著贡献，或使大黄鱼资源免受重大损失的，管理站应给予表彰或奖励。
资源保护奖励触发
-/
-- 两项分别针对大黄鱼繁殖保护和避免其资源重大损失，任一成立则管理站应表彰或奖励。
def appliesTo_2b5ab6ebacc1_10 (significantContribution avertedMajorLoss : Bool) : Bool :=
  significantContribution || avertedMajorLoss
theorem rule_2b5ab6ebacc1_10 : appliesTo_2b5ab6ebacc1_10 false true = true ∧ appliesTo_2b5ab6ebacc1_10 false false = false := by decide
example : appliesTo_2b5ab6ebacc1_10 false true = true := by decide
example : appliesTo_2b5ab6ebacc1_10 true false = true := by decide
example : appliesTo_2b5ab6ebacc1_10 false false = false := by decide

end LocalLaw.Supplement
