import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十三条（节选）　地方性法规不溯及既往，但为了更好地保护公民、法人和其他组织的合法权益而作的特别规定除外。
但书及除外情形与一般规则
-/
def check_d3f3ca786257_53 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "地方性法规不溯及既往" && (condition "为了更好地保护公民、法人和其他组织的合法权益而作的特别规定" == .no)
theorem rule_d3f3ca786257_53 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_d3f3ca786257_53 s f linked = true ↔ linked = true ∧ s "地方性法规不溯及既往" = true ∧ f "为了更好地保护公民、法人和其他组织的合法权益而作的特别规定" = .no := by
  simp [check_d3f3ca786257_53, and_assoc]
example : check_d3f3ca786257_53 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_d3f3ca786257_53 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_d3f3ca786257_53 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_d3f3ca786257_53 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第十五条（节选）　申请灰汤地热资源开采，应当先取得宁乡市水行政主管部门的取水许可，方可依法向地质矿产主管部门提出灰汤地热资源开采申请。
明示必要前提与行为顺序
-/
def check_6e79316bbad8_15 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "依法向地质矿产主管部门提出灰汤地热资源开采申请" && (condition "申请灰汤地热资源开采，应当先取得宁乡市水行政主管部门的取水许可" == .yes)
theorem rule_6e79316bbad8_15 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_6e79316bbad8_15 s f linked = true ↔ linked = true ∧ s "依法向地质矿产主管部门提出灰汤地热资源开采申请" = true ∧ f "申请灰汤地热资源开采，应当先取得宁乡市水行政主管部门的取水许可" = .yes := by
  simp [check_6e79316bbad8_15, and_assoc]
example : check_6e79316bbad8_15 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_6e79316bbad8_15 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_6e79316bbad8_15 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_6e79316bbad8_15 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
