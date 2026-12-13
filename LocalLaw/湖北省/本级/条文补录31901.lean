import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十三条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_c07c8100ec8d_13 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_c07c8100ec8d_13 (a : Bool) (seen : String → Option Bool) :
    combined_c07c8100ec8d_13 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_c07c8100ec8d_13]
example : combined_c07c8100ec8d_13 true (fun _ => some true) = true := by decide
example : combined_c07c8100ec8d_13 true (fun _ => some false) = false := by decide
example : combined_c07c8100ec8d_13 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_c07c8100ec8d_13 false (fun _ => some true) = false := by decide

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第三条（节选）　保护和管理
同一事项的多项并列要求
-/
def combined_a4ed74d30762_3 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "保护" = some true ∧ seen "管理" = some true))
theorem rule_a4ed74d30762_3 (a : Bool) (seen : String → Option Bool) :
    combined_a4ed74d30762_3 a seen = true ↔ a = true ∧ (seen "保护" = some true ∧ seen "管理" = some true) := by simp [combined_a4ed74d30762_3]
example : combined_a4ed74d30762_3 true (fun _ => some true) = true := by decide
example : combined_a4ed74d30762_3 true (fun _ => some false) = false := by decide
example : combined_a4ed74d30762_3 true (fun s => if s == "保护" then some true else none) = false := by decide
example : combined_a4ed74d30762_3 false (fun _ => some true) = false := by decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十三条（节选）　保护和管理
同一事项的多项并列要求
-/
def combined_c51764d30e3d_13 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "保护" = some true ∧ seen "管理" = some true))
theorem rule_c51764d30e3d_13 (a : Bool) (seen : String → Option Bool) :
    combined_c51764d30e3d_13 a seen = true ↔ a = true ∧ (seen "保护" = some true ∧ seen "管理" = some true) := by simp [combined_c51764d30e3d_13]
example : combined_c51764d30e3d_13 true (fun _ => some true) = true := by decide
example : combined_c51764d30e3d_13 true (fun _ => some false) = false := by decide
example : combined_c51764d30e3d_13 true (fun s => if s == "保护" then some true else none) = false := by decide
example : combined_c51764d30e3d_13 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
