import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第七十七条（节选）　市地方性法规、市人民政府规章不溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作出的特别规定除外。
但书及除外情形与一般规则
-/
def check_3c64ec771c33_77 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "市地方性法规、市人民政府规章不溯及既往" && (condition "为了更好地保护公民、法人和其他组织的权利和利益而作出的特别规定" == .no)
theorem rule_3c64ec771c33_77 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_3c64ec771c33_77 s f linked = true ↔ linked = true ∧ s "市地方性法规、市人民政府规章不溯及既往" = true ∧ f "为了更好地保护公民、法人和其他组织的权利和利益而作出的特别规定" = .no := by
  simp [check_3c64ec771c33_77, and_assoc]
example : check_3c64ec771c33_77 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_3c64ec771c33_77 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_3c64ec771c33_77 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_3c64ec771c33_77 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第二十七条（节选）　城市公共供水管网未到达区域的自建设施供水单位需要对外供水的，经水行政主管部门审查同意后，办理相关手续，方可从事供水活动。
明示必要前提与行为顺序
-/
def check_ae05c865e4a8_27 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事供水活动" && (condition "城市公共供水管网未到达区域的自建设施供水单位需要对外供水的，经水行政主管部门审查同意后，办理相关手续" == .yes)
theorem rule_ae05c865e4a8_27 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_ae05c865e4a8_27 s f linked = true ↔ linked = true ∧ s "从事供水活动" = true ∧ f "城市公共供水管网未到达区域的自建设施供水单位需要对外供水的，经水行政主管部门审查同意后，办理相关手续" = .yes := by
  simp [check_ae05c865e4a8_27, and_assoc]
example : check_ae05c865e4a8_27 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_ae05c865e4a8_27 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_ae05c865e4a8_27 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_ae05c865e4a8_27 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
