import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第十二条（节选）　勘查项目出资人是探矿权申请人。国家出资勘查的，国家委托的勘查单位是探矿权申请人；
国家出资勘查的探矿权申请人
-/
-- 国家出资勘查的探矿权申请人。只核对国家出资且指定申请人为国家委托的勘查单位这一分支。
def stateExploration_14d6367da2ce_12 (stateFunded stateDelegate : Bool)  : Bool :=
  stateFunded && stateDelegate
theorem rule_14d6367da2ce_12 : stateExploration_14d6367da2ce_12 true true = true ∧ stateExploration_14d6367da2ce_12 false true = false := by decide
example : stateExploration_14d6367da2ce_12 true true = true := by decide
example : stateExploration_14d6367da2ce_12 false true = false := by decide
example : stateExploration_14d6367da2ce_12 true false = false := by decide

end LocalLaw.Supplement
