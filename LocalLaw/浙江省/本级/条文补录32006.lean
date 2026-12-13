import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第六条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_f85d4123949c_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_f85d4123949c_6 (a : Bool) (seen : String → Option Bool) :
    combined_f85d4123949c_6 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_f85d4123949c_6]
example : combined_f85d4123949c_6 true (fun _ => some true) = true := by decide
example : combined_f85d4123949c_6 true (fun _ => some false) = false := by decide
example : combined_f85d4123949c_6 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_f85d4123949c_6 false (fun _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第三条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_e6d1aa177d08_3 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_e6d1aa177d08_3 (a : Bool) (seen : String → Option Bool) :
    combined_e6d1aa177d08_3 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_e6d1aa177d08_3]
example : combined_e6d1aa177d08_3 true (fun _ => some true) = true := by decide
example : combined_e6d1aa177d08_3 true (fun _ => some false) = false := by decide
example : combined_e6d1aa177d08_3 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_e6d1aa177d08_3 false (fun _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第六条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_e6d1aa177d08_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_e6d1aa177d08_6 (a : Bool) (seen : String → Option Bool) :
    combined_e6d1aa177d08_6 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_e6d1aa177d08_6]
example : combined_e6d1aa177d08_6 true (fun _ => some true) = true := by decide
example : combined_e6d1aa177d08_6 true (fun _ => some false) = false := by decide
example : combined_e6d1aa177d08_6 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_e6d1aa177d08_6 false (fun _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第七条（节选）　制定和实施
同一事项的多项并列要求
-/
def combined_e6d1aa177d08_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "制定" = some true ∧ seen "实施" = some true))
theorem rule_e6d1aa177d08_7 (a : Bool) (seen : String → Option Bool) :
    combined_e6d1aa177d08_7 a seen = true ↔ a = true ∧ (seen "制定" = some true ∧ seen "实施" = some true) := by simp [combined_e6d1aa177d08_7]
example : combined_e6d1aa177d08_7 true (fun _ => some true) = true := by decide
example : combined_e6d1aa177d08_7 true (fun _ => some false) = false := by decide
example : combined_e6d1aa177d08_7 true (fun s => if s == "制定" then some true else none) = false := by decide
example : combined_e6d1aa177d08_7 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
