import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二十一条（节选）　建设和管理
同一事项的多项并列要求
-/
def combined_09c8087cfe6e_21 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建设" = some true ∧ seen "管理" = some true))
theorem rule_09c8087cfe6e_21 (a : Bool) (seen : String → Option Bool) :
    combined_09c8087cfe6e_21 a seen = true ↔ a = true ∧ (seen "建设" = some true ∧ seen "管理" = some true) := by simp [combined_09c8087cfe6e_21]
example : combined_09c8087cfe6e_21 true (fun _ => some true) = true := by decide
example : combined_09c8087cfe6e_21 true (fun _ => some false) = false := by decide
example : combined_09c8087cfe6e_21 true (fun s => if s == "建设" then some true else none) = false := by decide
example : combined_09c8087cfe6e_21 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
