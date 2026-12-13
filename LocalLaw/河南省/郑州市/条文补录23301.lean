import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十一条（节选）　从事机动车维修的专业技术人员、技术工人、质量检验人员应经专业技能培训，并按国家有关规定取得相应资格证书后，方可上岗。
明示必要前提与行为顺序
-/
def check_cb80a7714523_11 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上岗" && (condition "从事机动车维修的专业技术人员、技术工人、质量检验人员应经专业技能培训，并按国家有关规定取得相应资格证书后" == .yes)
theorem rule_cb80a7714523_11 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_cb80a7714523_11 s f linked = true ↔ linked = true ∧ s "上岗" = true ∧ f "从事机动车维修的专业技术人员、技术工人、质量检验人员应经专业技能培训，并按国家有关规定取得相应资格证书后" = .yes := by
  simp [check_cb80a7714523_11, and_assoc]
example : check_cb80a7714523_11 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_cb80a7714523_11 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_cb80a7714523_11 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_cb80a7714523_11 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二十一条（节选）　新型气体燃料必须经国家或省建设行政主管部门组织有关部门、专家鉴定合格后，方可作为民用气体燃料投入使用。
明示必要前提与行为顺序
-/
def check_c436ee3d9097_21 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "作为民用气体燃料投入使用" && (condition "新型气体燃料必须经国家或省建设行政主管部门组织有关部门、专家鉴定合格后" == .yes)
theorem rule_c436ee3d9097_21 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_c436ee3d9097_21 s f linked = true ↔ linked = true ∧ s "作为民用气体燃料投入使用" = true ∧ f "新型气体燃料必须经国家或省建设行政主管部门组织有关部门、专家鉴定合格后" = .yes := by
  simp [check_c436ee3d9097_21, and_assoc]
example : check_c436ee3d9097_21 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_c436ee3d9097_21 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_c436ee3d9097_21 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_c436ee3d9097_21 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
