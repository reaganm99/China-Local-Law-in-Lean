import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第六条（节选）　制定和实施
同一事项的多项并列要求
-/
def combined_d16edf810fe1_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "制定" = some true ∧ seen "实施" = some true))
theorem rule_d16edf810fe1_6 (a : Bool) (seen : String → Option Bool) :
    combined_d16edf810fe1_6 a seen = true ↔ a = true ∧ (seen "制定" = some true ∧ seen "实施" = some true) := by simp [combined_d16edf810fe1_6]
example : combined_d16edf810fe1_6 true (fun _ => some true) = true := by decide
example : combined_d16edf810fe1_6 true (fun _ => some false) = false := by decide
example : combined_d16edf810fe1_6 true (fun s => if s == "制定" then some true else none) = false := by decide
example : combined_d16edf810fe1_6 false (fun _ => some true) = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第二十条（节选）　管理和使用
同一事项的多项并列要求
-/
def combined_d16edf810fe1_20 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "管理" = some true ∧ seen "使用" = some true))
theorem rule_d16edf810fe1_20 (a : Bool) (seen : String → Option Bool) :
    combined_d16edf810fe1_20 a seen = true ↔ a = true ∧ (seen "管理" = some true ∧ seen "使用" = some true) := by simp [combined_d16edf810fe1_20]
example : combined_d16edf810fe1_20 true (fun _ => some true) = true := by decide
example : combined_d16edf810fe1_20 true (fun _ => some false) = false := by decide
example : combined_d16edf810fe1_20 true (fun s => if s == "管理" then some true else none) = false := by decide
example : combined_d16edf810fe1_20 false (fun _ => some true) = false := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第二十三条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_18edefbcb7cf_23 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_18edefbcb7cf_23 (a : Bool) (seen : String → Option Bool) :
    combined_18edefbcb7cf_23 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_18edefbcb7cf_23]
example : combined_18edefbcb7cf_23 true (fun _ => some true) = true := by decide
example : combined_18edefbcb7cf_23 true (fun _ => some false) = false := by decide
example : combined_18edefbcb7cf_23 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_18edefbcb7cf_23 false (fun _ => some true) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第六条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_476f89d34f92_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_476f89d34f92_6 (a : Bool) (seen : String → Option Bool) :
    combined_476f89d34f92_6 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_476f89d34f92_6]
example : combined_476f89d34f92_6 true (fun _ => some true) = true := by decide
example : combined_476f89d34f92_6 true (fun _ => some false) = false := by decide
example : combined_476f89d34f92_6 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_476f89d34f92_6 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
