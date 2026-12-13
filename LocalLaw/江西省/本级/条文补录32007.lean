import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第八条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_1e6ac418b375_8 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_1e6ac418b375_8 (a : Bool) (seen : String → Option Bool) :
    combined_1e6ac418b375_8 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_1e6ac418b375_8]
example : combined_1e6ac418b375_8 true (fun _ => some true) = true := by decide
example : combined_1e6ac418b375_8 true (fun _ => some false) = false := by decide
example : combined_1e6ac418b375_8 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_1e6ac418b375_8 false (fun _ => some true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第四条（节选）　建设和管理
同一事项的多项并列要求
-/
def combined_313f0374b5f5_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建设" = some true ∧ seen "管理" = some true))
theorem rule_313f0374b5f5_4 (a : Bool) (seen : String → Option Bool) :
    combined_313f0374b5f5_4 a seen = true ↔ a = true ∧ (seen "建设" = some true ∧ seen "管理" = some true) := by simp [combined_313f0374b5f5_4]
example : combined_313f0374b5f5_4 true (fun _ => some true) = true := by decide
example : combined_313f0374b5f5_4 true (fun _ => some false) = false := by decide
example : combined_313f0374b5f5_4 true (fun s => if s == "建设" then some true else none) = false := by decide
example : combined_313f0374b5f5_4 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
