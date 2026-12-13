import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第二十三条（节选）　电动自行车应当经登记并取得公安机关交通管理部门核发的有效号牌、行驶证后，方可上道路行驶。
明示必要前提与行为顺序
-/
def check_1ccf96265737_23 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上道路行驶" && (condition "电动自行车应当经登记并取得公安机关交通管理部门核发的有效号牌、行驶证后" == .yes)
theorem rule_1ccf96265737_23 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_1ccf96265737_23 s f linked = true ↔ linked = true ∧ s "上道路行驶" = true ∧ f "电动自行车应当经登记并取得公安机关交通管理部门核发的有效号牌、行驶证后" = .yes := by
  simp [check_1ccf96265737_23, and_assoc]
example : check_1ccf96265737_23 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_1ccf96265737_23 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_1ccf96265737_23 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_1ccf96265737_23 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
