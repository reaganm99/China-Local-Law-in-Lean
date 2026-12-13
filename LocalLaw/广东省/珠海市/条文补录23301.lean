import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十八条（节选）　一方不履行配合登记义务的，另一方可以凭法院的生效法律文书向登记机关申请变更登记，登记机关可以直接登记。
明示必要前提与行为顺序
-/
def check_ccfc7a60feb6_28 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "以凭法院的生效法律文书向登记机关申请变更登记，登记机关可以直接登记" && (condition "一方不履行配合登记义务的，另一" == .yes)
theorem rule_ccfc7a60feb6_28 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_ccfc7a60feb6_28 s f linked = true ↔ linked = true ∧ s "以凭法院的生效法律文书向登记机关申请变更登记，登记机关可以直接登记" = true ∧ f "一方不履行配合登记义务的，另一" = .yes := by
  simp [check_ccfc7a60feb6_28, and_assoc]
example : check_ccfc7a60feb6_28 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_ccfc7a60feb6_28 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_ccfc7a60feb6_28 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_ccfc7a60feb6_28 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
