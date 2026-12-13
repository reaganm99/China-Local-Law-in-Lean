import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第十六条（节选）　严格控制高耗水项目建设。在本省黄河流域列入高耗水产业准入负面清单和淘汰类高耗水产业目录的建设项目，取水申请不予批准。
黄河流域取水申请不予批准
-/
-- 仅处理同时在准入负面清单与淘汰目录列名的项目，不推定仅列其一的情形。
def appliesTo_c8ac1cd755d4_16 (provincialYellowRiverBasin constructionProject listedOnBoth : Bool) : Bool :=
  provincialYellowRiverBasin && constructionProject && listedOnBoth
theorem rule_c8ac1cd755d4_16 : appliesTo_c8ac1cd755d4_16 true true true = true ∧ appliesTo_c8ac1cd755d4_16 false true true = false := by decide
example : appliesTo_c8ac1cd755d4_16 true true true = true := by decide
example : appliesTo_c8ac1cd755d4_16 false true true = false := by decide
example : appliesTo_c8ac1cd755d4_16 true false true = false := by decide
example : appliesTo_c8ac1cd755d4_16 true true false = false := by decide

end LocalLaw.Supplement
