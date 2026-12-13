import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第三十九条（节选）　向城乡建设档案管理机构移交、捐赠、寄存城乡建设档案的单位和个人，对其档案享有优先利用权，并可以对其档案中不宜向社会开放的部分提出限制利用的意见，但涉及公共安全、公共利益需要利用的除外。
但书及除外情形与一般规则
-/
def check_acc2d22a4989_39 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "向城乡建设档案管理机构移交、捐赠、寄存城乡建设档案的单位和个人，对其档案享有优先利用权，并可以对其档案中不宜向社会开放的部分提出限制利用的意见" && (condition "涉及公共安全、公共利益需要利用的" == .no)
theorem rule_acc2d22a4989_39 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_acc2d22a4989_39 s f linked = true ↔ linked = true ∧ s "向城乡建设档案管理机构移交、捐赠、寄存城乡建设档案的单位和个人，对其档案享有优先利用权，并可以对其档案中不宜向社会开放的部分提出限制利用的意见" = true ∧ f "涉及公共安全、公共利益需要利用的" = .no := by
  simp [check_acc2d22a4989_39, and_assoc]
example : check_acc2d22a4989_39 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_acc2d22a4989_39 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_acc2d22a4989_39 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_acc2d22a4989_39 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
