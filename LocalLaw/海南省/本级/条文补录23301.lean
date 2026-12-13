import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第六条（节选）　制造、修理、安装、改造的计量器具应当依法检定合格，方可交付使用。
明示必要前提与行为顺序
-/
def check_80853f44d315_6 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "交付使用" && (condition "制造、修理、安装、改造的计量器具应当依法检定合格" == .yes)
theorem rule_80853f44d315_6 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_80853f44d315_6 s f linked = true ↔ linked = true ∧ s "交付使用" = true ∧ f "制造、修理、安装、改造的计量器具应当依法检定合格" = .yes := by
  simp [check_80853f44d315_6, and_assoc]
example : check_80853f44d315_6 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_80853f44d315_6 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_80853f44d315_6 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_80853f44d315_6 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十一条（节选）　计量监督员必须经省级人民政府计量行政部门培训考核合格，发给执法证件和执法标志后方可执法。
明示必要前提与行为顺序
-/
def check_80853f44d315_21 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "执法" && (condition "计量监督员必须经省级人民政府计量行政部门培训考核合格，发给执法证件和执法标志后" == .yes)
theorem rule_80853f44d315_21 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_80853f44d315_21 s f linked = true ↔ linked = true ∧ s "执法" = true ∧ f "计量监督员必须经省级人民政府计量行政部门培训考核合格，发给执法证件和执法标志后" = .yes := by
  simp [check_80853f44d315_21, and_assoc]
example : check_80853f44d315_21 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_80853f44d315_21 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_80853f44d315_21 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_80853f44d315_21 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
