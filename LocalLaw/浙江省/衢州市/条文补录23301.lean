import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第十二条（节选）　电动自行车经公安机关交通管理部门登记，取得行驶证并悬挂号牌后，方可上道路行驶。
明示必要前提与行为顺序
-/
def check_1fa2ea23285b_12 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上道路行驶" && (condition "电动自行车经公安机关交通管理部门登记，取得行驶证并悬挂号牌后" == .yes)
theorem rule_1fa2ea23285b_12 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_1fa2ea23285b_12 s f linked = true ↔ linked = true ∧ s "上道路行驶" = true ∧ f "电动自行车经公安机关交通管理部门登记，取得行驶证并悬挂号牌后" = .yes := by
  simp [check_1fa2ea23285b_12, and_assoc]
example : check_1fa2ea23285b_12 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_1fa2ea23285b_12 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_1fa2ea23285b_12 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_1fa2ea23285b_12 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
