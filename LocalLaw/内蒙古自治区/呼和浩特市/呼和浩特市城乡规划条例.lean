import Std

/- 《呼和浩特市城乡规划条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城乡规划条例»

/- 原文
第九条　城市总体规划、镇总体规划的规划期限一般为二十年，乡规划、村庄规划的规划期限一般为十年。城市总体规划还应当对城市更长远的发展作出预测。
-/

/- 通常规划期限和城市总体规划的远期预测。城市、镇总体规划通常为二十年，乡、村庄规划通常为十年；城市总体规划另有远期预测要求。 -/
inductive PlanningKind where
  | city | town | township | village

def matchesOrdinaryPlan (kind : PlanningKind) (years : Nat) (hasForecast : Bool) : Bool :=
  match kind with
  | .city => (years == 20) && hasForecast
  | .town => years == 20
  | .township | .village => years == 10

theorem township_plan_accepts_ten_years :
    matchesOrdinaryPlan .township 10 false = true := by decide

example : matchesOrdinaryPlan .city 20 true = true := by decide
example : matchesOrdinaryPlan .city 20 false = false := by decide

/- 原文
第二十二条　城乡规划确定的饮用水源地、生态绿地、自然资源与历史文化遗产保护区域，以及山体、湖泊、湿地、河流等因生态环境保护、景观特色塑造需要特别控制的区域，应当划定建设管制区域，制定专门的管理措施和规划设计导则，严格控制和有效指导区域内的建设。
-/

/- 需管制区域的划定和专门规划管理文件。适用区域内，须划定建设管制区域，并制定专门管理措施与规划设计导则。 -/
def hasPlanningControls (coveredArea designated measures guidelines : Bool) : Bool :=
  !coveredArea || (designated && measures && guidelines)

theorem controlled_area_requires_design_guidelines (designated measures : Bool) :
    hasPlanningControls true designated measures false = false := by
  cases designated <;> cases measures <;> decide

example : hasPlanningControls true true true true = true := by decide
example : hasPlanningControls true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城乡规划条例»
