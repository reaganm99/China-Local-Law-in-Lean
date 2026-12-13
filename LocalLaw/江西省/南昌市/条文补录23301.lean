import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第五条（节选）　举行集会、游行、示威必须依法向主管机关申请，经许可后，方可举行。
明示必要前提与行为顺序
-/
def check_372f3d8903c5_5 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "举行" && (condition "举行集会、游行、示威必须依法向主管机关申请，经许可后" == .yes)
theorem rule_372f3d8903c5_5 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_372f3d8903c5_5 s f linked = true ↔ linked = true ∧ s "举行" = true ∧ f "举行集会、游行、示威必须依法向主管机关申请，经许可后" = .yes := by
  simp [check_372f3d8903c5_5, and_assoc]
example : check_372f3d8903c5_5 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_372f3d8903c5_5 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_372f3d8903c5_5 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_372f3d8903c5_5 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第七条（节选）　新闻宣传单位应当及时宣传见义勇为事迹，报道奖励和保护见义勇为人员的活动，但需要保密或者当事人要求保密的除外。
但书及除外情形与一般规则
-/
def check_9d688e19a9fb_7 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "新闻宣传单位应当及时宣传见义勇为事迹，报道奖励和保护见义勇为人员的活动" && (condition "需要保密或者当事人要求保密的" == .no)
theorem rule_9d688e19a9fb_7 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_9d688e19a9fb_7 s f linked = true ↔ linked = true ∧ s "新闻宣传单位应当及时宣传见义勇为事迹，报道奖励和保护见义勇为人员的活动" = true ∧ f "需要保密或者当事人要求保密的" = .no := by
  simp [check_9d688e19a9fb_7, and_assoc]
example : check_9d688e19a9fb_7 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_9d688e19a9fb_7 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_9d688e19a9fb_7 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_9d688e19a9fb_7 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
