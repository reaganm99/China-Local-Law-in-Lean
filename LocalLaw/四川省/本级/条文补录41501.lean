import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第十六条（节选）　新建、改建、扩建的城市供水管道，在投入使用或者与城市供水管网系统连接通水前，建设单位和城市供水企业应当进行清洗消毒，经具有法定资质的水质检测机构检测合格后，方可投入使用。
城市供水管道投用条件
-/
-- 新改扩城市供水管道按原文时间节点核对投入使用的必要条件。
def appliesTo_c9d1e62c7bd2_16 (newPipe altered expanded cleaned disinfected authorizedTestingBody testPassed : Bool) : Bool :=
  (newPipe || altered || expanded) && cleaned && disinfected && authorizedTestingBody && testPassed
theorem rule_c9d1e62c7bd2_16 : appliesTo_c9d1e62c7bd2_16 false false true true true true true = true ∧ appliesTo_c9d1e62c7bd2_16 false false false true true true true = false := by decide
example : appliesTo_c9d1e62c7bd2_16 false false true true true true true = true := by decide
example : appliesTo_c9d1e62c7bd2_16 false true false true true true true = true := by decide
example : appliesTo_c9d1e62c7bd2_16 true false false true true true true = true := by decide
example : appliesTo_c9d1e62c7bd2_16 false false false true true true true = false := by decide
example : appliesTo_c9d1e62c7bd2_16 false false true false true true true = false := by decide
example : appliesTo_c9d1e62c7bd2_16 false false true true false true true = false := by decide
example : appliesTo_c9d1e62c7bd2_16 false false true true true false true = false := by decide
example : appliesTo_c9d1e62c7bd2_16 false false true true true true false = false := by decide

end LocalLaw.Supplement
