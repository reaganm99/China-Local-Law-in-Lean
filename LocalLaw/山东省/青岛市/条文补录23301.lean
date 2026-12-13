import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二十八条（节选）　使用空调采暖、制冷的公共建筑，其室内空调的温度设置，夏季不得低于二十六摄氏度，冬季不得高于二十摄氏度，但有特殊用途的除外。
但书及除外情形与一般规则
-/
def check_f571ba7bf12b_28 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "使用空调采暖、制冷的公共建筑，其室内空调的温度设置，夏季不得低于二十六摄氏度，冬季不得高于二十摄氏度" && (condition "有特殊用途的" == .no)
theorem rule_f571ba7bf12b_28 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_f571ba7bf12b_28 s f linked = true ↔ linked = true ∧ s "使用空调采暖、制冷的公共建筑，其室内空调的温度设置，夏季不得低于二十六摄氏度，冬季不得高于二十摄氏度" = true ∧ f "有特殊用途的" = .no := by
  simp [check_f571ba7bf12b_28, and_assoc]
example : check_f571ba7bf12b_28 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_f571ba7bf12b_28 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_f571ba7bf12b_28 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_f571ba7bf12b_28 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第四十条（节选）　采用海水脱硫工艺处理废气，所排废水的重金属离子浓度不超过海水第三类水质标准、其他污染物浓度符合流域水污染物综合排放标准有关规定的，方可排入胶州湾。
明示必要前提与行为顺序
-/
def check_d42550b1628a_40 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "排入胶州湾" && (condition "采用海水脱硫工艺处理废气，所排废水的重金属离子浓度不超过海水第三类水质标准、其他污染物浓度符合流域水污染物综合排放标准有关规定的" == .yes)
theorem rule_d42550b1628a_40 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_d42550b1628a_40 s f linked = true ↔ linked = true ∧ s "排入胶州湾" = true ∧ f "采用海水脱硫工艺处理废气，所排废水的重金属离子浓度不超过海水第三类水质标准、其他污染物浓度符合流域水污染物综合排放标准有关规定的" = .yes := by
  simp [check_d42550b1628a_40, and_assoc]
example : check_d42550b1628a_40 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_d42550b1628a_40 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_d42550b1628a_40 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_d42550b1628a_40 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
