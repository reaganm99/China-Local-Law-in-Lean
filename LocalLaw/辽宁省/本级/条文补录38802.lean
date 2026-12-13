import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十八条（节选）　常务委员会会议运用现代信息技术，在确保信息安全的情况下推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席会议人员履职提供便利和服务。
会议资料电子化前提
-/
-- 仅核对常委会推进会议资料电子化的场合与明示前提。
def appliesTo_fce6857bffaa_18 (standingCommitteeSession informationSecure : Bool) : Bool :=
  standingCommitteeSession && informationSecure
theorem rule_fce6857bffaa_18 : appliesTo_fce6857bffaa_18 true true = true ∧ appliesTo_fce6857bffaa_18 false true = false := by decide
example : appliesTo_fce6857bffaa_18 true true = true := by decide
example : appliesTo_fce6857bffaa_18 false true = false := by decide
example : appliesTo_fce6857bffaa_18 true false = false := by decide

end LocalLaw.Supplement
