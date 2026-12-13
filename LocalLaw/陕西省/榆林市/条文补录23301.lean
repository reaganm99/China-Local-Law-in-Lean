import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第七十条（节选）　市地方性法规、市人民政府规章不溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定除外。
但书及除外情形与一般规则
-/
def check_ddab9aed31ca_70 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "市地方性法规、市人民政府规章不溯及既往" && (condition "为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定" == .no)
theorem rule_ddab9aed31ca_70 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_ddab9aed31ca_70 s f linked = true ↔ linked = true ∧ s "市地方性法规、市人民政府规章不溯及既往" = true ∧ f "为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定" = .no := by
  simp [check_ddab9aed31ca_70, and_assoc]
example : check_ddab9aed31ca_70 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_ddab9aed31ca_70 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_ddab9aed31ca_70 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_ddab9aed31ca_70 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第二十六条（节选）　符合国家有关标准后，方可排放。
明示必要前提与行为顺序
-/
def check_4454751c6179_26 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "排放" && (condition "符合国家有关标准后" == .yes)
theorem rule_4454751c6179_26 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_4454751c6179_26 s f linked = true ↔ linked = true ∧ s "排放" = true ∧ f "符合国家有关标准后" = .yes := by
  simp [check_4454751c6179_26, and_assoc]
example : check_4454751c6179_26 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_4454751c6179_26 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_4454751c6179_26 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_4454751c6179_26 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
