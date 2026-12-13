import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第五条（节选）　组织、支持和参与
同一事项的多项并列要求
-/
def combined_0f36afe8b8b3_5 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true))
theorem rule_0f36afe8b8b3_5 (a : Bool) (seen : String → Option Bool) :
    combined_0f36afe8b8b3_5 a seen = true ↔ a = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true) := by simp [combined_0f36afe8b8b3_5]
example : combined_0f36afe8b8b3_5 true (fun _ => some true) = true := by decide
example : combined_0f36afe8b8b3_5 true (fun _ => some false) = false := by decide
example : combined_0f36afe8b8b3_5 true (fun s => if s == "组织" then some true else none) = false := by decide
example : combined_0f36afe8b8b3_5 false (fun _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第四十一条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_32b7abce4e02_41 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_32b7abce4e02_41 (a : Bool) (seen : String → Option Bool) :
    combined_32b7abce4e02_41 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_32b7abce4e02_41]
example : combined_32b7abce4e02_41 true (fun _ => some true) = true := by decide
example : combined_32b7abce4e02_41 true (fun _ => some false) = false := by decide
example : combined_32b7abce4e02_41 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_32b7abce4e02_41 false (fun _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十九条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_bc1c7fcb64f3_19 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_bc1c7fcb64f3_19 (a : Bool) (seen : String → Option Bool) :
    combined_bc1c7fcb64f3_19 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_bc1c7fcb64f3_19]
example : combined_bc1c7fcb64f3_19 true (fun _ => some true) = true := by decide
example : combined_bc1c7fcb64f3_19 true (fun _ => some false) = false := by decide
example : combined_bc1c7fcb64f3_19 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_bc1c7fcb64f3_19 false (fun _ => some true) = false := by decide

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第六条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_67b1e7f64844_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_67b1e7f64844_6 (a : Bool) (seen : String → Option Bool) :
    combined_67b1e7f64844_6 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_67b1e7f64844_6]
example : combined_67b1e7f64844_6 true (fun _ => some true) = true := by decide
example : combined_67b1e7f64844_6 true (fun _ => some false) = false := by decide
example : combined_67b1e7f64844_6 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_67b1e7f64844_6 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
