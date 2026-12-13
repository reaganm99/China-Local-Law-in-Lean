import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第二十六条（节选）　经营涉及旅游者人身安全的客运索道、缆车、船艇、游乐设施等特种旅游项目，其设备设施应当经国家指定的检测部门检测合格，取得安全许可证后，方可运营。
明示必要前提与行为顺序
-/
def check_664afed4335e_26 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "运营" && (condition "经营涉及旅游者人身安全的客运索道、缆车、船艇、游乐设施等特种旅游项目，其设备设施应当经国家指定的检测部门检测合格，取得安全许可证后" == .yes)
theorem rule_664afed4335e_26 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_664afed4335e_26 s f linked = true ↔ linked = true ∧ s "运营" = true ∧ f "经营涉及旅游者人身安全的客运索道、缆车、船艇、游乐设施等特种旅游项目，其设备设施应当经国家指定的检测部门检测合格，取得安全许可证后" = .yes := by
  simp [check_664afed4335e_26, and_assoc]
example : check_664afed4335e_26 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_664afed4335e_26 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_664afed4335e_26 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_664afed4335e_26 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
