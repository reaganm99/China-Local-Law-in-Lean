import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十一条（节选）　大中专毕业生、复退军人、就业困难人员等城乡劳动者自主创业、自谋职业的，享受国家和自治区的税收、行政事业性收费等优惠政策，并按规定给予贷款贴息扶持。
自主创业及自谋职业优惠
-/
-- 核对就业方式和明列优惠类别，具体国家、自治区政策另计。
def appliesTo_5f8ced0e476d_11 (urbanOrRuralWorker ownBusiness selfEmployment taxPreference administrativeFeePreference : Bool) : Bool :=
  urbanOrRuralWorker && (ownBusiness || selfEmployment) && (taxPreference || administrativeFeePreference)
theorem rule_5f8ced0e476d_11 : appliesTo_5f8ced0e476d_11 true false true false true = true ∧ appliesTo_5f8ced0e476d_11 false false true false true = false := by decide
example : appliesTo_5f8ced0e476d_11 true false true false true = true := by decide
example : appliesTo_5f8ced0e476d_11 true false true true false = true := by decide
example : appliesTo_5f8ced0e476d_11 true true false false true = true := by decide
example : appliesTo_5f8ced0e476d_11 true true false true false = true := by decide
example : appliesTo_5f8ced0e476d_11 false false true false true = false := by decide
example : appliesTo_5f8ced0e476d_11 true false false false true = false := by decide
example : appliesTo_5f8ced0e476d_11 true false true false false = false := by decide

end LocalLaw.Supplement
