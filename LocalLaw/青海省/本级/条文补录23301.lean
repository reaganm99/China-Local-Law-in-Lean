import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十四条（节选）　单位和个人购置的拖拉机、联合收割机等农用动力机械，应当经县级人民政府农业机械管理部门的安全监督管理机构注册登记、取得号牌、行驶证或者使用证后，方可使用。
明示必要前提与行为顺序
-/
def check_1da674b2f354_24 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "使用" && (condition "单位和个人购置的拖拉机、联合收割机等农用动力机械，应当经县级人民政府农业机械管理部门的安全监督管理机构注册登记、取得号牌、行驶证或者使用证后" == .yes)
theorem rule_1da674b2f354_24 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_1da674b2f354_24 s f linked = true ↔ linked = true ∧ s "使用" = true ∧ f "单位和个人购置的拖拉机、联合收割机等农用动力机械，应当经县级人民政府农业机械管理部门的安全监督管理机构注册登记、取得号牌、行驶证或者使用证后" = .yes := by
  simp [check_1da674b2f354_24, and_assoc]
example : check_1da674b2f354_24 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_1da674b2f354_24 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_1da674b2f354_24 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_1da674b2f354_24 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第四十六条（节选）　城市规划区内集体所有的土地，经依法征收转为国有土地后，方可用于房地产开发经营。
明示必要前提与行为顺序
-/
def check_fbe7b8f32a14_46 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "用于房地产开发经营" && (condition "城市规划区内集体所有的土地，经依法征收转为国有土地后" == .yes)
theorem rule_fbe7b8f32a14_46 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_fbe7b8f32a14_46 s f linked = true ↔ linked = true ∧ s "用于房地产开发经营" = true ∧ f "城市规划区内集体所有的土地，经依法征收转为国有土地后" = .yes := by
  simp [check_fbe7b8f32a14_46, and_assoc]
example : check_fbe7b8f32a14_46 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_fbe7b8f32a14_46 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_fbe7b8f32a14_46 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_fbe7b8f32a14_46 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十一条（节选）　电动自行车、残疾人机动轮椅车和省人民政府规定应当登记的非机动车，经公安机关交通管理部门登记后，悬挂号牌并随车携带行驶证，方可上道路行驶。
明示必要前提与行为顺序
-/
def check_066e86fbdc3a_21 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上道路行驶" && (condition "电动自行车、残疾人机动轮椅车和省人民政府规定应当登记的非机动车，经公安机关交通管理部门登记后，悬挂号牌并随车携带行驶证" == .yes)
theorem rule_066e86fbdc3a_21 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_066e86fbdc3a_21 s f linked = true ↔ linked = true ∧ s "上道路行驶" = true ∧ f "电动自行车、残疾人机动轮椅车和省人民政府规定应当登记的非机动车，经公安机关交通管理部门登记后，悬挂号牌并随车携带行驶证" = .yes := by
  simp [check_066e86fbdc3a_21, and_assoc]
example : check_066e86fbdc3a_21 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_066e86fbdc3a_21 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_066e86fbdc3a_21 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_066e86fbdc3a_21 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
