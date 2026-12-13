import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第十条（节选）　公民凭居民身份证或者能够证明身份的其他有效证件，自愿参加单位组织的无偿献血，或者直接到血液中心、中心血站、中心血库（以下统称血站）及其固定采血点、流动采血车献血。
公民自愿参加献血的证件与渠道
-/
-- 证件与参加渠道各择其一，直接参加限本条列举的血站及固定点和流动车，未判断医学资格。
def appliesTo_47a5c4ea0190_10 (citizen voluntary identityCard otherValidIdentity unitOrganized directAtListedSite : Bool) : Bool :=
  citizen && voluntary && (identityCard || otherValidIdentity) && (unitOrganized || directAtListedSite)
theorem rule_47a5c4ea0190_10 : appliesTo_47a5c4ea0190_10 true true false true false true = true ∧ appliesTo_47a5c4ea0190_10 false true false true false true = false := by decide
example : appliesTo_47a5c4ea0190_10 true true false true false true = true := by decide
example : appliesTo_47a5c4ea0190_10 true true false true true false = true := by decide
example : appliesTo_47a5c4ea0190_10 true true true false false true = true := by decide
example : appliesTo_47a5c4ea0190_10 true true true false true false = true := by decide
example : appliesTo_47a5c4ea0190_10 false true false true false true = false := by decide
example : appliesTo_47a5c4ea0190_10 true false false true false true = false := by decide
example : appliesTo_47a5c4ea0190_10 true true false false false true = false := by decide
example : appliesTo_47a5c4ea0190_10 true true false true false false = false := by decide

end LocalLaw.Supplement
