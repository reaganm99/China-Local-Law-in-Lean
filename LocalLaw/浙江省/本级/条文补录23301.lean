import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第四十九条（节选）　公民、文物收藏单位以外的组织通过合法方式取得的文物，受法律保护，可以依法流通，但法律、法规禁止买卖的除外。
但书及除外情形与一般规则
-/
def check_50e39c7537f2_49 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "公民、文物收藏单位以外的组织通过合法方式取得的文物，受法律保护，可以依法流通" && (condition "法律、法规禁止买卖的" == .no)
theorem rule_50e39c7537f2_49 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_50e39c7537f2_49 s f linked = true ↔ linked = true ∧ s "公民、文物收藏单位以外的组织通过合法方式取得的文物，受法律保护，可以依法流通" = true ∧ f "法律、法规禁止买卖的" = .no := by
  simp [check_50e39c7537f2_49, and_assoc]
example : check_50e39c7537f2_49 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_50e39c7537f2_49 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_50e39c7537f2_49 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_50e39c7537f2_49 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十七条（节选）　经许可后，方可在规定的时间和地点用火。
明示必要前提与行为顺序
-/
def check_d5c92af4539d_17 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "在规定的时间和地点用火" && (condition "经许可后" == .yes)
theorem rule_d5c92af4539d_17 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_d5c92af4539d_17 s f linked = true ↔ linked = true ∧ s "在规定的时间和地点用火" = true ∧ f "经许可后" = .yes := by
  simp [check_d5c92af4539d_17, and_assoc]
example : check_d5c92af4539d_17 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_d5c92af4539d_17 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_d5c92af4539d_17 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_d5c92af4539d_17 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
