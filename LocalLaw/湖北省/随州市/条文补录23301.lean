import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第十四条（节选）　电动自行车经公安机关交通管理部门登记，并取得电动自行车号牌后，方可上道路行驶。
明示必要前提与行为顺序
-/
def check_fb02ac69ccf7_14 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上道路行驶" && (condition "电动自行车经公安机关交通管理部门登记，并取得电动自行车号牌后" == .yes)
theorem rule_fb02ac69ccf7_14 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_fb02ac69ccf7_14 s f linked = true ↔ linked = true ∧ s "上道路行驶" = true ∧ f "电动自行车经公安机关交通管理部门登记，并取得电动自行车号牌后" = .yes := by
  simp [check_fb02ac69ccf7_14, and_assoc]
example : check_fb02ac69ccf7_14 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_fb02ac69ccf7_14 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_fb02ac69ccf7_14 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_fb02ac69ccf7_14 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第三十一条（节选）　公安机关交通管理部门可以会同有关部门及新闻媒体，对一年内多次实施同一道路交通违法行为的电动自行车驾驶人予以曝光，必要时向其本人和所在单位、村（社区）通报，但涉及国家秘密、商业秘密、个人隐私和未成年人个人信息等法律规定不得曝光的信息除外。
但书及除外情形与一般规则
-/
def check_fb02ac69ccf7_31 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "公安机关交通管理部门可以会同有关部门及新闻媒体，对一年内多次实施同一道路交通违法行为的电动自行车驾驶人予以曝光，必要时向其本人和所在单位、村（社区）通报" && (condition "涉及国家秘密、商业秘密、个人隐私和未成年人个人信息等法律规定不得曝光的信息" == .no)
theorem rule_fb02ac69ccf7_31 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_fb02ac69ccf7_31 s f linked = true ↔ linked = true ∧ s "公安机关交通管理部门可以会同有关部门及新闻媒体，对一年内多次实施同一道路交通违法行为的电动自行车驾驶人予以曝光，必要时向其本人和所在单位、村（社区）通报" = true ∧ f "涉及国家秘密、商业秘密、个人隐私和未成年人个人信息等法律规定不得曝光的信息" = .no := by
  simp [check_fb02ac69ccf7_31, and_assoc]
example : check_fb02ac69ccf7_31 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_fb02ac69ccf7_31 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_fb02ac69ccf7_31 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_fb02ac69ccf7_31 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
