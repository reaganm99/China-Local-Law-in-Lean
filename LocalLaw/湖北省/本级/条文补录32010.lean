import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十条（节选）　管理和使用
同一事项的多项并列要求
-/
def combined_767fbe7d3fb1_10 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "管理" = some true ∧ seen "使用" = some true))
theorem rule_767fbe7d3fb1_10 (a : Bool) (seen : String → Option Bool) :
    combined_767fbe7d3fb1_10 a seen = true ↔ a = true ∧ (seen "管理" = some true ∧ seen "使用" = some true) := by simp [combined_767fbe7d3fb1_10]
example : combined_767fbe7d3fb1_10 true (fun _ => some true) = true := by decide
example : combined_767fbe7d3fb1_10 true (fun _ => some false) = false := by decide
example : combined_767fbe7d3fb1_10 true (fun s => if s == "管理" then some true else none) = false := by decide
example : combined_767fbe7d3fb1_10 false (fun _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十五条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_fdfd2162f3a1_25 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_fdfd2162f3a1_25 (a : Bool) (seen : String → Option Bool) :
    combined_fdfd2162f3a1_25 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_fdfd2162f3a1_25]
example : combined_fdfd2162f3a1_25 true (fun _ => some true) = true := by decide
example : combined_fdfd2162f3a1_25 true (fun _ => some false) = false := by decide
example : combined_fdfd2162f3a1_25 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_fdfd2162f3a1_25 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
