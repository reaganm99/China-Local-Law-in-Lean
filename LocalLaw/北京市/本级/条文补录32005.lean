import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第八条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_233cc09763ac_8 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_233cc09763ac_8 (a : Bool) (seen : String → Option Bool) :
    combined_233cc09763ac_8 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_233cc09763ac_8]
example : combined_233cc09763ac_8 true (fun _ => some true) = true := by decide
example : combined_233cc09763ac_8 true (fun _ => some false) = false := by decide
example : combined_233cc09763ac_8 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_233cc09763ac_8 false (fun _ => some true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十五条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_233cc09763ac_15 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_233cc09763ac_15 (a : Bool) (seen : String → Option Bool) :
    combined_233cc09763ac_15 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_233cc09763ac_15]
example : combined_233cc09763ac_15 true (fun _ => some true) = true := by decide
example : combined_233cc09763ac_15 true (fun _ => some false) = false := by decide
example : combined_233cc09763ac_15 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_233cc09763ac_15 false (fun _ => some true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第二十六条（节选）　建设和管理
同一事项的多项并列要求
-/
def combined_233cc09763ac_26 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建设" = some true ∧ seen "管理" = some true))
theorem rule_233cc09763ac_26 (a : Bool) (seen : String → Option Bool) :
    combined_233cc09763ac_26 a seen = true ↔ a = true ∧ (seen "建设" = some true ∧ seen "管理" = some true) := by simp [combined_233cc09763ac_26]
example : combined_233cc09763ac_26 true (fun _ => some true) = true := by decide
example : combined_233cc09763ac_26 true (fun _ => some false) = false := by decide
example : combined_233cc09763ac_26 true (fun s => if s == "建设" then some true else none) = false := by decide
example : combined_233cc09763ac_26 false (fun _ => some true) = false := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第十五条（节选）　指导、监督
同一事项的多项并列要求
-/
def combined_51829f9577e9_15 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_51829f9577e9_15 (a : Bool) (seen : String → Option Bool) :
    combined_51829f9577e9_15 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_51829f9577e9_15]
example : combined_51829f9577e9_15 true (fun _ => some true) = true := by decide
example : combined_51829f9577e9_15 true (fun _ => some false) = false := by decide
example : combined_51829f9577e9_15 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_51829f9577e9_15 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
