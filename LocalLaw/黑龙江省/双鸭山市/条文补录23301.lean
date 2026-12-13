import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第二十一条（节选）　在收费道路停车泊位停车三十分钟以内和非营业时间内免费，但道路以外的商业停车场除外。
但书及除外情形与一般规则
-/
def check_f8e95ad0b481_21 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "在收费道路停车泊位停车三十分钟以内和非营业时间内免费" && (condition "道路以外的商业停车场" == .no)
theorem rule_f8e95ad0b481_21 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_f8e95ad0b481_21 s f linked = true ↔ linked = true ∧ s "在收费道路停车泊位停车三十分钟以内和非营业时间内免费" = true ∧ f "道路以外的商业停车场" = .no := by
  simp [check_f8e95ad0b481_21, and_assoc]
example : check_f8e95ad0b481_21 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_f8e95ad0b481_21 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_f8e95ad0b481_21 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_f8e95ad0b481_21 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
