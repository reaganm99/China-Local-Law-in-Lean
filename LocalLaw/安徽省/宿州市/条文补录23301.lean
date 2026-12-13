import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第二十八条（节选）　因城镇建设等确需在城镇干道绿化带开设机动车出入口的，经城乡规划行政主管部门批准、城镇绿化行政主管部门和公安机关交通管理部门同意后，方可实施。
明示必要前提与行为顺序
-/
def check_1f22c159645e_28 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "实施" && (condition "因城镇建设等确需在城镇干道绿化带开设机动车出入口的，经城乡规划行政主管部门批准、城镇绿化行政主管部门和公安机关交通管理部门同意后" == .yes)
theorem rule_1f22c159645e_28 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_1f22c159645e_28 s f linked = true ↔ linked = true ∧ s "实施" = true ∧ f "因城镇建设等确需在城镇干道绿化带开设机动车出入口的，经城乡规划行政主管部门批准、城镇绿化行政主管部门和公安机关交通管理部门同意后" = .yes := by
  simp [check_1f22c159645e_28, and_assoc]
example : check_1f22c159645e_28 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_1f22c159645e_28 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_1f22c159645e_28 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_1f22c159645e_28 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
