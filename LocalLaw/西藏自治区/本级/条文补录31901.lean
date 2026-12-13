import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第七条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_8ec04bb8721f_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_8ec04bb8721f_7 (a : Bool) (seen : String → Option Bool) :
    combined_8ec04bb8721f_7 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_8ec04bb8721f_7]
example : combined_8ec04bb8721f_7 true (fun _ => some true) = true := by decide
example : combined_8ec04bb8721f_7 true (fun _ => some false) = false := by decide
example : combined_8ec04bb8721f_7 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_8ec04bb8721f_7 false (fun _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第七条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_ded72bf6e466_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_ded72bf6e466_7 (a : Bool) (seen : String → Option Bool) :
    combined_ded72bf6e466_7 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_ded72bf6e466_7]
example : combined_ded72bf6e466_7 true (fun _ => some true) = true := by decide
example : combined_ded72bf6e466_7 true (fun _ => some false) = false := by decide
example : combined_ded72bf6e466_7 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_ded72bf6e466_7 false (fun _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第四条（节选）　教育和保护
同一事项的多项并列要求
-/
def combined_b7d1c1323c52_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "教育" = some true ∧ seen "保护" = some true))
theorem rule_b7d1c1323c52_4 (a : Bool) (seen : String → Option Bool) :
    combined_b7d1c1323c52_4 a seen = true ↔ a = true ∧ (seen "教育" = some true ∧ seen "保护" = some true) := by simp [combined_b7d1c1323c52_4]
example : combined_b7d1c1323c52_4 true (fun _ => some true) = true := by decide
example : combined_b7d1c1323c52_4 true (fun _ => some false) = false := by decide
example : combined_b7d1c1323c52_4 true (fun s => if s == "教育" then some true else none) = false := by decide
example : combined_b7d1c1323c52_4 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
