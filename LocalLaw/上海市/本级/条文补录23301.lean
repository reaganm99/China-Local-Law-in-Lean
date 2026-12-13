import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十三条（节选）　本条例第二章、第三章、第四章中的规定，不适用于非全日制的劳动合同，但第八条、第二十条和第二十一条除外。
但书及除外情形与一般规则
-/
def check_0c5515efa38c_53 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "本条例第二章、第三章、第四章中的规定，不适用于非全日制的劳动合同" && (condition "第八条、第二十条和第二十一条" == .no)
theorem rule_0c5515efa38c_53 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_0c5515efa38c_53 s f linked = true ↔ linked = true ∧ s "本条例第二章、第三章、第四章中的规定，不适用于非全日制的劳动合同" = true ∧ f "第八条、第二十条和第二十一条" = .no := by
  simp [check_0c5515efa38c_53, and_assoc]
example : check_0c5515efa38c_53 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_0c5515efa38c_53 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_0c5515efa38c_53 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_0c5515efa38c_53 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十五条（节选）　经过修理的计量计费的工作计量器具应当经计量器具强制检定合格后，方可交付使用。
明示必要前提与行为顺序
-/
def check_65e3201e740e_15 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "交付使用" && (condition "经过修理的计量计费的工作计量器具应当经计量器具强制检定合格后" == .yes)
theorem rule_65e3201e740e_15 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_65e3201e740e_15 s f linked = true ↔ linked = true ∧ s "交付使用" = true ∧ f "经过修理的计量计费的工作计量器具应当经计量器具强制检定合格后" = .yes := by
  simp [check_65e3201e740e_15, and_assoc]
example : check_65e3201e740e_15 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_65e3201e740e_15 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_65e3201e740e_15 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_65e3201e740e_15 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
