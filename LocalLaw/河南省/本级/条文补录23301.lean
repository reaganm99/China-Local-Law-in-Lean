import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第四十四条（节选）　城市规划区内集体所有的土地，经依法征收转为国有土地后，方可用于房地产开发经营。
明示必要前提与行为顺序
-/
def check_05959a896a9e_44 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "用于房地产开发经营" && (condition "城市规划区内集体所有的土地，经依法征收转为国有土地后" == .yes)
theorem rule_05959a896a9e_44 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_05959a896a9e_44 s f linked = true ↔ linked = true ∧ s "用于房地产开发经营" = true ∧ f "城市规划区内集体所有的土地，经依法征收转为国有土地后" = .yes := by
  simp [check_05959a896a9e_44, and_assoc]
example : check_05959a896a9e_44 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_05959a896a9e_44 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_05959a896a9e_44 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_05959a896a9e_44 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
