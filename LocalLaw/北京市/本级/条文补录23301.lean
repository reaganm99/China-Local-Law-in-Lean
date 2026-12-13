import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十五条（节选）　符合本市新车污染物排放标准，或者经国家认可的检测机构检测确认与本市新车污染物排放标准相当的机动车，方可在本市办理注册登记或者转入手续。
明示必要前提与行为顺序
-/
def check_070b03337fb1_65 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "在本市办理注册登记或者转入手续" && (condition "符合本市新车污染物排放标准，或者经国家认可的检测机构检测确认与本市新车污染物排放标准相当的机动车" == .yes)
theorem rule_070b03337fb1_65 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_070b03337fb1_65 s f linked = true ↔ linked = true ∧ s "在本市办理注册登记或者转入手续" = true ∧ f "符合本市新车污染物排放标准，或者经国家认可的检测机构检测确认与本市新车污染物排放标准相当的机动车" = .yes := by
  simp [check_070b03337fb1_65, and_assoc]
example : check_070b03337fb1_65 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_070b03337fb1_65 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_070b03337fb1_65 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_070b03337fb1_65 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
