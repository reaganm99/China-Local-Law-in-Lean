import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十六条（节选）　鼓励和引导
同一事项的多项并列要求
-/
def combined_29f2b5dcb97a_36 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "引导" = some true))
theorem rule_29f2b5dcb97a_36 (a : Bool) (seen : String → Option Bool) :
    combined_29f2b5dcb97a_36 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "引导" = some true) := by simp [combined_29f2b5dcb97a_36]
example : combined_29f2b5dcb97a_36 true (fun _ => some true) = true := by decide
example : combined_29f2b5dcb97a_36 true (fun _ => some false) = false := by decide
example : combined_29f2b5dcb97a_36 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_29f2b5dcb97a_36 false (fun _ => some true) = false := by decide

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十九条（节选）　保护和管理
同一事项的多项并列要求
-/
def combined_28637dc7c46c_19 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "保护" = some true ∧ seen "管理" = some true))
theorem rule_28637dc7c46c_19 (a : Bool) (seen : String → Option Bool) :
    combined_28637dc7c46c_19 a seen = true ↔ a = true ∧ (seen "保护" = some true ∧ seen "管理" = some true) := by simp [combined_28637dc7c46c_19]
example : combined_28637dc7c46c_19 true (fun _ => some true) = true := by decide
example : combined_28637dc7c46c_19 true (fun _ => some false) = false := by decide
example : combined_28637dc7c46c_19 true (fun s => if s == "保护" then some true else none) = false := by decide
example : combined_28637dc7c46c_19 false (fun _ => some true) = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三十二条（节选）　真实、合法
同一事项的多项并列要求
-/
def combined_2ec210b2fe84_32 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "真实" = some true ∧ seen "合法" = some true))
theorem rule_2ec210b2fe84_32 (a : Bool) (seen : String → Option Bool) :
    combined_2ec210b2fe84_32 a seen = true ↔ a = true ∧ (seen "真实" = some true ∧ seen "合法" = some true) := by simp [combined_2ec210b2fe84_32]
example : combined_2ec210b2fe84_32 true (fun _ => some true) = true := by decide
example : combined_2ec210b2fe84_32 true (fun _ => some false) = false := by decide
example : combined_2ec210b2fe84_32 true (fun s => if s == "真实" then some true else none) = false := by decide
example : combined_2ec210b2fe84_32 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
