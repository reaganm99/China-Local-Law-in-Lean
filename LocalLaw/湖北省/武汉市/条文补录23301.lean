import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第十三条（节选）　前款所列单位应当经市卫生主管部门审核，取得利用捐献遗体资格，方可开展对捐献遗体的利用工作。
明示必要前提与行为顺序
-/
def check_40e4c52f193b_13 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "开展对捐献遗体的利用工作" && (condition "前款所列单位应当经市卫生主管部门审核，取得利用捐献遗体资格" == .yes)
theorem rule_40e4c52f193b_13 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_40e4c52f193b_13 s f linked = true ↔ linked = true ∧ s "开展对捐献遗体的利用工作" = true ∧ f "前款所列单位应当经市卫生主管部门审核，取得利用捐献遗体资格" = .yes := by
  simp [check_40e4c52f193b_13, and_assoc]
example : check_40e4c52f193b_13 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_40e4c52f193b_13 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_40e4c52f193b_13 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_40e4c52f193b_13 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
