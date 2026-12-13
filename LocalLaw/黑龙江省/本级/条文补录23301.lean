import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第十六条（节选）　对需要履行基本建设程序的农田水利工程，在建设项目立项后需经有审批权的水行政主管部门对初步设计文件进行审批，方可进行建设。
明示必要前提与行为顺序
-/
def check_342de8a767b8_16 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "进行建设" && (condition "对需要履行基本建设程序的农田水利工程，在建设项目立项后需经有审批权的水行政主管部门对初步设计文件进行审批" == .yes)
theorem rule_342de8a767b8_16 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_342de8a767b8_16 s f linked = true ↔ linked = true ∧ s "进行建设" = true ∧ f "对需要履行基本建设程序的农田水利工程，在建设项目立项后需经有审批权的水行政主管部门对初步设计文件进行审批" = .yes := by
  simp [check_342de8a767b8_16, and_assoc]
example : check_342de8a767b8_16 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_342de8a767b8_16 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_342de8a767b8_16 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_342de8a767b8_16 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第二十条（节选）　采集自然人社会信用信息应当征得本人同意，并明确告知采集信息的目的、内容、方式、用途以及享有的权利和承担的义务等事项，但法律、行政法规规定应当公示的信息除外。
但书及除外情形与一般规则
-/
def check_2d20dc786b57_20 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "采集自然人社会信用信息应当征得本人同意，并明确告知采集信息的目的、内容、方式、用途以及享有的权利和承担的义务等事项" && (condition "法律、行政法规规定应当公示的信息" == .no)
theorem rule_2d20dc786b57_20 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_2d20dc786b57_20 s f linked = true ↔ linked = true ∧ s "采集自然人社会信用信息应当征得本人同意，并明确告知采集信息的目的、内容、方式、用途以及享有的权利和承担的义务等事项" = true ∧ f "法律、行政法规规定应当公示的信息" = .no := by
  simp [check_2d20dc786b57_20, and_assoc]
example : check_2d20dc786b57_20 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_2d20dc786b57_20 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_2d20dc786b57_20 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_2d20dc786b57_20 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
