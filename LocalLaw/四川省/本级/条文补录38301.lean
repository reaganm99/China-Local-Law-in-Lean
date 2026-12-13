import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第三十八条（节选）　城市道路划设的公共交通专用车道，在规定时间内，除公交客运车辆、校车和其他依法可以通行的车辆外，其他车辆不得通行。
公共交通专用道通行例外
-/
-- 只判定规定时间内不得通行的一般范围，列举与其他合法通行例外均排除。
def appliesTo_89eb25c392be_38 (urbanBusLane regulatedTime publicTransit schoolBus otherLawfulAccess : Bool) : Bool :=
  urbanBusLane && regulatedTime && !publicTransit && !schoolBus && !otherLawfulAccess
theorem rule_89eb25c392be_38 : appliesTo_89eb25c392be_38 true true false false false = true ∧ appliesTo_89eb25c392be_38 false true false false false = false := by decide
example : appliesTo_89eb25c392be_38 true true false false false = true := by decide
example : appliesTo_89eb25c392be_38 false true false false false = false := by decide
example : appliesTo_89eb25c392be_38 true false false false false = false := by decide
example : appliesTo_89eb25c392be_38 true true true false false = false := by decide
example : appliesTo_89eb25c392be_38 true true false true false = false := by decide
example : appliesTo_89eb25c392be_38 true true false false true = false := by decide

end LocalLaw.Supplement
