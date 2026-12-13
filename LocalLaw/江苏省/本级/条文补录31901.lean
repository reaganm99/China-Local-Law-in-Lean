import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第五条（节选）　支持和保障
同一事项的多项并列要求
-/
def combined_64d5cea611c1_5 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "支持" = some true ∧ seen "保障" = some true))
theorem rule_64d5cea611c1_5 (a : Bool) (seen : String → Option Bool) :
    combined_64d5cea611c1_5 a seen = true ↔ a = true ∧ (seen "支持" = some true ∧ seen "保障" = some true) := by simp [combined_64d5cea611c1_5]
example : combined_64d5cea611c1_5 true (fun _ => some true) = true := by decide
example : combined_64d5cea611c1_5 true (fun _ => some false) = false := by decide
example : combined_64d5cea611c1_5 true (fun s => if s == "支持" then some true else none) = false := by decide
example : combined_64d5cea611c1_5 false (fun _ => some true) = false := by decide

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十九条（节选）　建设和管理
同一事项的多项并列要求
-/
def combined_09d692cefa33_19 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建设" = some true ∧ seen "管理" = some true))
theorem rule_09d692cefa33_19 (a : Bool) (seen : String → Option Bool) :
    combined_09d692cefa33_19 a seen = true ↔ a = true ∧ (seen "建设" = some true ∧ seen "管理" = some true) := by simp [combined_09d692cefa33_19]
example : combined_09d692cefa33_19 true (fun _ => some true) = true := by decide
example : combined_09d692cefa33_19 true (fun _ => some false) = false := by decide
example : combined_09d692cefa33_19 true (fun s => if s == "建设" then some true else none) = false := by decide
example : combined_09d692cefa33_19 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
