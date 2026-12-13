import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十三条（节选）　建设和管理
同一事项的多项并列要求
-/
def combined_1ea174deb3c7_23 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建设" = some true ∧ seen "管理" = some true))
theorem rule_1ea174deb3c7_23 (a : Bool) (seen : String → Option Bool) :
    combined_1ea174deb3c7_23 a seen = true ↔ a = true ∧ (seen "建设" = some true ∧ seen "管理" = some true) := by simp [combined_1ea174deb3c7_23]
example : combined_1ea174deb3c7_23 true (fun _ => some true) = true := by decide
example : combined_1ea174deb3c7_23 true (fun _ => some false) = false := by decide
example : combined_1ea174deb3c7_23 true (fun s => if s == "建设" then some true else none) = false := by decide
example : combined_1ea174deb3c7_23 false (fun _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第七条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_54f2369f4c56_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_54f2369f4c56_7 (a : Bool) (seen : String → Option Bool) :
    combined_54f2369f4c56_7 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_54f2369f4c56_7]
example : combined_54f2369f4c56_7 true (fun _ => some true) = true := by decide
example : combined_54f2369f4c56_7 true (fun _ => some false) = false := by decide
example : combined_54f2369f4c56_7 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_54f2369f4c56_7 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
