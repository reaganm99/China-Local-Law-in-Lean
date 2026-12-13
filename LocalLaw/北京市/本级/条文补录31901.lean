import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第五条（节选）　制定和实施
同一事项的多项并列要求
-/
def combined_290ebfbcc630_5 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "制定" = some true ∧ seen "实施" = some true))
theorem rule_290ebfbcc630_5 (a : Bool) (seen : String → Option Bool) :
    combined_290ebfbcc630_5 a seen = true ↔ a = true ∧ (seen "制定" = some true ∧ seen "实施" = some true) := by simp [combined_290ebfbcc630_5]
example : combined_290ebfbcc630_5 true (fun _ => some true) = true := by decide
example : combined_290ebfbcc630_5 true (fun _ => some false) = false := by decide
example : combined_290ebfbcc630_5 true (fun s => if s == "制定" then some true else none) = false := by decide
example : combined_290ebfbcc630_5 false (fun _ => some true) = false := by decide

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第十五条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_660db7bdec4b_15 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_660db7bdec4b_15 (a : Bool) (seen : String → Option Bool) :
    combined_660db7bdec4b_15 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_660db7bdec4b_15]
example : combined_660db7bdec4b_15 true (fun _ => some true) = true := by decide
example : combined_660db7bdec4b_15 true (fun _ => some false) = false := by decide
example : combined_660db7bdec4b_15 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_660db7bdec4b_15 false (fun _ => some true) = false := by decide

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第三十七条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_d02355c26278_37 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_d02355c26278_37 (a : Bool) (seen : String → Option Bool) :
    combined_d02355c26278_37 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_d02355c26278_37]
example : combined_d02355c26278_37 true (fun _ => some true) = true := by decide
example : combined_d02355c26278_37 true (fun _ => some false) = false := by decide
example : combined_d02355c26278_37 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_d02355c26278_37 false (fun _ => some true) = false := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第六条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_6c4a53bd9021_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_6c4a53bd9021_6 (a : Bool) (seen : String → Option Bool) :
    combined_6c4a53bd9021_6 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_6c4a53bd9021_6]
example : combined_6c4a53bd9021_6 true (fun _ => some true) = true := by decide
example : combined_6c4a53bd9021_6 true (fun _ => some false) = false := by decide
example : combined_6c4a53bd9021_6 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_6c4a53bd9021_6 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
