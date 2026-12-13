import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第十二条（节选）　因特殊情况需要临时占用城市道路的(含开设停车场)，应向市城市道路行政主管部门提出申请，经市城市道路行政主管部门和公安交通管理部门批准后，方可按规定占用。
明示必要前提与行为顺序
-/
def check_5263dfcf94ea_12 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "按规定占用" && (condition "因特殊情况需要临时占用城市道路的(含开设停车场)，应向市城市道路行政主管部门提出申请，经市城市道路行政主管部门和公安交通管理部门批准后" == .yes)
theorem rule_5263dfcf94ea_12 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_5263dfcf94ea_12 s f linked = true ↔ linked = true ∧ s "按规定占用" = true ∧ f "因特殊情况需要临时占用城市道路的(含开设停车场)，应向市城市道路行政主管部门提出申请，经市城市道路行政主管部门和公安交通管理部门批准后" = .yes := by
  simp [check_5263dfcf94ea_12, and_assoc]
example : check_5263dfcf94ea_12 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_5263dfcf94ea_12 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_5263dfcf94ea_12 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_5263dfcf94ea_12 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
