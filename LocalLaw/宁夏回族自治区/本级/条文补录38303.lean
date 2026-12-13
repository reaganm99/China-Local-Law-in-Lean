import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十四条（节选）　除历史因素或者采用通用地名作为宗教活动场所名称前缀外，宗教活动场所名称不得以教会、教派、人名、家族姓氏命名，不得冠以中华、中国等字样，不得有违背公序良俗等可能造成不良影响的文字。
宗教活动场所命名的一般禁令
-/
-- 只核对首组禁止命名情形，历史因素和通用地名前缀例外须符合原文。
def appliesTo_cb084507879e_24 (venueName historicalException geographicPrefixException church denomination personalName familyName : Bool) : Bool :=
  venueName && !historicalException && !geographicPrefixException && (church || denomination || personalName || familyName)
theorem rule_cb084507879e_24 : appliesTo_cb084507879e_24 true false false false false false true = true ∧ appliesTo_cb084507879e_24 false false false false false false true = false := by decide
example : appliesTo_cb084507879e_24 true false false false false false true = true := by decide
example : appliesTo_cb084507879e_24 true false false false false true false = true := by decide
example : appliesTo_cb084507879e_24 true false false false true false false = true := by decide
example : appliesTo_cb084507879e_24 true false false true false false false = true := by decide
example : appliesTo_cb084507879e_24 false false false false false false true = false := by decide
example : appliesTo_cb084507879e_24 true true false false false false true = false := by decide
example : appliesTo_cb084507879e_24 true false true false false false true = false := by decide
example : appliesTo_cb084507879e_24 true false false false false false false = false := by decide

end LocalLaw.Supplement
