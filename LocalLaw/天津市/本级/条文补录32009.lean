import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十二条（节选）　建设和管理
同一事项的多项并列要求
-/
def combined_c64f659481e4_22 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建设" = some true ∧ seen "管理" = some true))
theorem rule_c64f659481e4_22 (a : Bool) (seen : String → Option Bool) :
    combined_c64f659481e4_22 a seen = true ↔ a = true ∧ (seen "建设" = some true ∧ seen "管理" = some true) := by simp [combined_c64f659481e4_22]
example : combined_c64f659481e4_22 true (fun _ => some true) = true := by decide
example : combined_c64f659481e4_22 true (fun _ => some false) = false := by decide
example : combined_c64f659481e4_22 true (fun s => if s == "建设" then some true else none) = false := by decide
example : combined_c64f659481e4_22 false (fun _ => some true) = false := by decide

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第九条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_b60a6dd5fd31_9 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_b60a6dd5fd31_9 (a : Bool) (seen : String → Option Bool) :
    combined_b60a6dd5fd31_9 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_b60a6dd5fd31_9]
example : combined_b60a6dd5fd31_9 true (fun _ => some true) = true := by decide
example : combined_b60a6dd5fd31_9 true (fun _ => some false) = false := by decide
example : combined_b60a6dd5fd31_9 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_b60a6dd5fd31_9 false (fun _ => some true) = false := by decide

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第二十六条（节选）　建设和管理
同一事项的多项并列要求
-/
def combined_b60a6dd5fd31_26 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建设" = some true ∧ seen "管理" = some true))
theorem rule_b60a6dd5fd31_26 (a : Bool) (seen : String → Option Bool) :
    combined_b60a6dd5fd31_26 a seen = true ↔ a = true ∧ (seen "建设" = some true ∧ seen "管理" = some true) := by simp [combined_b60a6dd5fd31_26]
example : combined_b60a6dd5fd31_26 true (fun _ => some true) = true := by decide
example : combined_b60a6dd5fd31_26 true (fun _ => some false) = false := by decide
example : combined_b60a6dd5fd31_26 true (fun s => if s == "建设" then some true else none) = false := by decide
example : combined_b60a6dd5fd31_26 false (fun _ => some true) = false := by decide

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第四十四条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_b60a6dd5fd31_44 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_b60a6dd5fd31_44 (a : Bool) (seen : String → Option Bool) :
    combined_b60a6dd5fd31_44 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_b60a6dd5fd31_44]
example : combined_b60a6dd5fd31_44 true (fun _ => some true) = true := by decide
example : combined_b60a6dd5fd31_44 true (fun _ => some false) = false := by decide
example : combined_b60a6dd5fd31_44 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_b60a6dd5fd31_44 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
