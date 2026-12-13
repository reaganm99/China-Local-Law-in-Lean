import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第十四条（节选）　绿化保护带内严格控制林木采伐，确实需要进行的采伐，应当事先做好工程规划和作业设计，经当地县级林业行政部门审核，并经市林业行政主管部门批准，向县级林业行政主管部门领取采伐许可证后，方可采伐。
明示必要前提与行为顺序
-/
def check_f7de1b83eb1d_14 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "采伐" && (condition "绿化保护带内严格控制林木采伐，确实需要进行的采伐，应当事先做好工程规划和作业设计，经当地县级林业行政部门审核，并经市林业行政主管部门批准，向县级林业行政主管部门领取采伐许可证后" == .yes)
theorem rule_f7de1b83eb1d_14 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_f7de1b83eb1d_14 s f linked = true ↔ linked = true ∧ s "采伐" = true ∧ f "绿化保护带内严格控制林木采伐，确实需要进行的采伐，应当事先做好工程规划和作业设计，经当地县级林业行政部门审核，并经市林业行政主管部门批准，向县级林业行政主管部门领取采伐许可证后" = .yes := by
  simp [check_f7de1b83eb1d_14, and_assoc]
example : check_f7de1b83eb1d_14 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_f7de1b83eb1d_14 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_f7de1b83eb1d_14 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_f7de1b83eb1d_14 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
