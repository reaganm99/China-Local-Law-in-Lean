import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十一条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_4568229a5cfb_21 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_4568229a5cfb_21 (a : Bool) (seen : String → Option Bool) :
    combined_4568229a5cfb_21 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_4568229a5cfb_21]
example : combined_4568229a5cfb_21 true (fun _ => some true) = true := by decide
example : combined_4568229a5cfb_21 true (fun _ => some false) = false := by decide
example : combined_4568229a5cfb_21 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_4568229a5cfb_21 false (fun _ => some true) = false := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十二条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_b778c354ebb3_42 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_b778c354ebb3_42 (a : Bool) (seen : String → Option Bool) :
    combined_b778c354ebb3_42 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_b778c354ebb3_42]
example : combined_b778c354ebb3_42 true (fun _ => some true) = true := by decide
example : combined_b778c354ebb3_42 true (fun _ => some false) = false := by decide
example : combined_b778c354ebb3_42 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_b778c354ebb3_42 false (fun _ => some true) = false := by decide

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第五条（节选）　组织、支持和参与
同一事项的多项并列要求
-/
def combined_43925676c8d7_5 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true))
theorem rule_43925676c8d7_5 (a : Bool) (seen : String → Option Bool) :
    combined_43925676c8d7_5 a seen = true ↔ a = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true) := by simp [combined_43925676c8d7_5]
example : combined_43925676c8d7_5 true (fun _ => some true) = true := by decide
example : combined_43925676c8d7_5 true (fun _ => some false) = false := by decide
example : combined_43925676c8d7_5 true (fun s => if s == "组织" then some true else none) = false := by decide
example : combined_43925676c8d7_5 false (fun _ => some true) = false := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三条（节选）　教育和保护
同一事项的多项并列要求
-/
def combined_0384efc776c0_3 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "教育" = some true ∧ seen "保护" = some true))
theorem rule_0384efc776c0_3 (a : Bool) (seen : String → Option Bool) :
    combined_0384efc776c0_3 a seen = true ↔ a = true ∧ (seen "教育" = some true ∧ seen "保护" = some true) := by simp [combined_0384efc776c0_3]
example : combined_0384efc776c0_3 true (fun _ => some true) = true := by decide
example : combined_0384efc776c0_3 true (fun _ => some false) = false := by decide
example : combined_0384efc776c0_3 true (fun s => if s == "教育" then some true else none) = false := by decide
example : combined_0384efc776c0_3 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
