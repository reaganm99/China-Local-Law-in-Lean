import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第十二条（节选）　管理和使用
同一事项的多项并列要求
-/
def combined_d6a58bc94946_12 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "管理" = some true ∧ seen "使用" = some true))
theorem rule_d6a58bc94946_12 (a : Bool) (seen : String → Option Bool) :
    combined_d6a58bc94946_12 a seen = true ↔ a = true ∧ (seen "管理" = some true ∧ seen "使用" = some true) := by simp [combined_d6a58bc94946_12]
example : combined_d6a58bc94946_12 true (fun _ => some true) = true := by decide
example : combined_d6a58bc94946_12 true (fun _ => some false) = false := by decide
example : combined_d6a58bc94946_12 true (fun s => if s == "管理" then some true else none) = false := by decide
example : combined_d6a58bc94946_12 false (fun _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第三十二条（节选）　支持和保障
同一事项的多项并列要求
-/
def combined_13a30ea78c84_32 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "支持" = some true ∧ seen "保障" = some true))
theorem rule_13a30ea78c84_32 (a : Bool) (seen : String → Option Bool) :
    combined_13a30ea78c84_32 a seen = true ↔ a = true ∧ (seen "支持" = some true ∧ seen "保障" = some true) := by simp [combined_13a30ea78c84_32]
example : combined_13a30ea78c84_32 true (fun _ => some true) = true := by decide
example : combined_13a30ea78c84_32 true (fun _ => some false) = false := by decide
example : combined_13a30ea78c84_32 true (fun s => if s == "支持" then some true else none) = false := by decide
example : combined_13a30ea78c84_32 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
