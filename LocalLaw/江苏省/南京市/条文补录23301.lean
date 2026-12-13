import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第十一条（节选）　旅游经营者及其从业人员按照国家规定必须具有岗位或者职业资格证书的，应当取得相应的资格证书方可上岗。
明示必要前提与行为顺序
-/
def check_8467310cf4b0_11 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上岗" && (condition "旅游经营者及其从业人员按照国家规定必须具有岗位或者职业资格证书的，应当取得相应的资格证书" == .yes)
theorem rule_8467310cf4b0_11 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_8467310cf4b0_11 s f linked = true ↔ linked = true ∧ s "上岗" = true ∧ f "旅游经营者及其从业人员按照国家规定必须具有岗位或者职业资格证书的，应当取得相应的资格证书" = .yes := by
  simp [check_8467310cf4b0_11, and_assoc]
example : check_8467310cf4b0_11 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_8467310cf4b0_11 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_8467310cf4b0_11 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_8467310cf4b0_11 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
