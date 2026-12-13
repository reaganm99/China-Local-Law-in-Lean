import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第六十条（节选）　本条例对快递企业的规定，适用于经营快递业务的邮政企业。
快递条款的延伸适用
-/
-- 仅判断邮政企业是否适用本条例关于快递企业的规定。
def appliesTo_2a37d639f7de_60 (postalEnterprise operatesExpressBusiness : Bool) : Bool :=
  postalEnterprise && operatesExpressBusiness
theorem rule_2a37d639f7de_60 : appliesTo_2a37d639f7de_60 true true = true ∧ appliesTo_2a37d639f7de_60 false true = false := by decide
example : appliesTo_2a37d639f7de_60 true true = true := by decide
example : appliesTo_2a37d639f7de_60 false true = false := by decide
example : appliesTo_2a37d639f7de_60 true false = false := by decide

end LocalLaw.Supplement
