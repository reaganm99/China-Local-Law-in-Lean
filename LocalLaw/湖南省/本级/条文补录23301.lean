import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第六十四条（节选）　地方性法规、自治条例和单行条例、规章不溯及既往，但为了更好地保护公民、法人和其他组织的权益而作的特别规定除外。
但书及除外情形与一般规则
-/
def check_fc8a9b27dd84_64 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "地方性法规、自治条例和单行条例、规章不溯及既往" && (condition "为了更好地保护公民、法人和其他组织的权益而作的特别规定" == .no)
theorem rule_fc8a9b27dd84_64 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_fc8a9b27dd84_64 s f linked = true ↔ linked = true ∧ s "地方性法规、自治条例和单行条例、规章不溯及既往" = true ∧ f "为了更好地保护公民、法人和其他组织的权益而作的特别规定" = .no := by
  simp [check_fc8a9b27dd84_64, and_assoc]
example : check_fc8a9b27dd84_64 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_fc8a9b27dd84_64 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_fc8a9b27dd84_64 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_fc8a9b27dd84_64 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
