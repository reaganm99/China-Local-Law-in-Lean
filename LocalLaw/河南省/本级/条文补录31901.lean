import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十四条（节选）　保护和利用
同一事项的多项并列要求
-/
def combined_1fe9cc259ca2_14 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "保护" = some true ∧ seen "利用" = some true))
theorem rule_1fe9cc259ca2_14 (a : Bool) (seen : String → Option Bool) :
    combined_1fe9cc259ca2_14 a seen = true ↔ a = true ∧ (seen "保护" = some true ∧ seen "利用" = some true) := by simp [combined_1fe9cc259ca2_14]
example : combined_1fe9cc259ca2_14 true (fun _ => some true) = true := by decide
example : combined_1fe9cc259ca2_14 true (fun _ => some false) = false := by decide
example : combined_1fe9cc259ca2_14 true (fun s => if s == "保护" then some true else none) = false := by decide
example : combined_1fe9cc259ca2_14 false (fun _ => some true) = false := by decide

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第二十四条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_5c94361fb9ef_24 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_5c94361fb9ef_24 (a : Bool) (seen : String → Option Bool) :
    combined_5c94361fb9ef_24 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_5c94361fb9ef_24]
example : combined_5c94361fb9ef_24 true (fun _ => some true) = true := by decide
example : combined_5c94361fb9ef_24 true (fun _ => some false) = false := by decide
example : combined_5c94361fb9ef_24 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_5c94361fb9ef_24 false (fun _ => some true) = false := by decide

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第四条（节选）　组织、支持和参与
同一事项的多项并列要求
-/
def combined_6dc7fcfb8e83_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true))
theorem rule_6dc7fcfb8e83_4 (a : Bool) (seen : String → Option Bool) :
    combined_6dc7fcfb8e83_4 a seen = true ↔ a = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true) := by simp [combined_6dc7fcfb8e83_4]
example : combined_6dc7fcfb8e83_4 true (fun _ => some true) = true := by decide
example : combined_6dc7fcfb8e83_4 true (fun _ => some false) = false := by decide
example : combined_6dc7fcfb8e83_4 true (fun s => if s == "组织" then some true else none) = false := by decide
example : combined_6dc7fcfb8e83_4 false (fun _ => some true) = false := by decide

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第四条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_74d5716a033c_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_74d5716a033c_4 (a : Bool) (seen : String → Option Bool) :
    combined_74d5716a033c_4 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_74d5716a033c_4]
example : combined_74d5716a033c_4 true (fun _ => some true) = true := by decide
example : combined_74d5716a033c_4 true (fun _ => some false) = false := by decide
example : combined_74d5716a033c_4 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_74d5716a033c_4 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
