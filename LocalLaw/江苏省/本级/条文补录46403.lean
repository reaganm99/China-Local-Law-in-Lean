import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十九条（节选）　艾滋病病原携带者、抗体阳性者以及与上述两种人员密切接触者必须按照艾滋病监测管理的有关规定，接受下列部分或者全部措施：
分项核对（监测管理义务的主体）
-/
-- 按本条原文核对携带者、抗体阳性者及与这两类人员密切接触者，具体措施和适用范围另核。
def appliesTo_2393661c19f3_29 (carrier antibodyPositive closeContact : Bool) : Bool :=
  carrier || (antibodyPositive || closeContact)
theorem rule_2393661c19f3_29 (carrier antibodyPositive closeContact : Bool) :
    appliesTo_2393661c19f3_29 carrier antibodyPositive closeContact = true ↔ carrier = true ∨ (antibodyPositive = true ∨ closeContact = true) := by
  simp [appliesTo_2393661c19f3_29]
example : appliesTo_2393661c19f3_29 true true true = true := by decide
example : appliesTo_2393661c19f3_29 true true false = true := by decide
example : appliesTo_2393661c19f3_29 true false true = true := by decide
example : appliesTo_2393661c19f3_29 true false false = true := by decide
example : appliesTo_2393661c19f3_29 false true true = true := by decide
example : appliesTo_2393661c19f3_29 false false false = false := by decide

end LocalLaw.Supplement
