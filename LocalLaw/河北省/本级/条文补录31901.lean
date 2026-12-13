import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第十六条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_91cccdceef71_16 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_91cccdceef71_16 (a : Bool) (seen : String → Option Bool) :
    combined_91cccdceef71_16 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_91cccdceef71_16]
example : combined_91cccdceef71_16 true (fun _ => some true) = true := by decide
example : combined_91cccdceef71_16 true (fun _ => some false) = false := by decide
example : combined_91cccdceef71_16 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_91cccdceef71_16 false (fun _ => some true) = false := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第十五条（节选）　指导、监督
同一事项的多项并列要求
-/
def combined_e731cc5329d4_15 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_e731cc5329d4_15 (a : Bool) (seen : String → Option Bool) :
    combined_e731cc5329d4_15 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_e731cc5329d4_15]
example : combined_e731cc5329d4_15 true (fun _ => some true) = true := by decide
example : combined_e731cc5329d4_15 true (fun _ => some false) = false := by decide
example : combined_e731cc5329d4_15 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_e731cc5329d4_15 false (fun _ => some true) = false := by decide

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十五条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_63b1c111e238_35 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_63b1c111e238_35 (a : Bool) (seen : String → Option Bool) :
    combined_63b1c111e238_35 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_63b1c111e238_35]
example : combined_63b1c111e238_35 true (fun _ => some true) = true := by decide
example : combined_63b1c111e238_35 true (fun _ => some false) = false := by decide
example : combined_63b1c111e238_35 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_63b1c111e238_35 false (fun _ => some true) = false := by decide

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第五条（节选）　建立和落实
同一事项的多项并列要求
-/
def combined_64f30e7d3c81_5 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "落实" = some true))
theorem rule_64f30e7d3c81_5 (a : Bool) (seen : String → Option Bool) :
    combined_64f30e7d3c81_5 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "落实" = some true) := by simp [combined_64f30e7d3c81_5]
example : combined_64f30e7d3c81_5 true (fun _ => some true) = true := by decide
example : combined_64f30e7d3c81_5 true (fun _ => some false) = false := by decide
example : combined_64f30e7d3c81_5 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_64f30e7d3c81_5 false (fun _ => some true) = false := by decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十一条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_011995cd4a72_21 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_011995cd4a72_21 (a : Bool) (seen : String → Option Bool) :
    combined_011995cd4a72_21 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_011995cd4a72_21]
example : combined_011995cd4a72_21 true (fun _ => some true) = true := by decide
example : combined_011995cd4a72_21 true (fun _ => some false) = false := by decide
example : combined_011995cd4a72_21 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_011995cd4a72_21 false (fun _ => some true) = false := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四条（节选）　支持和保障
同一事项的多项并列要求
-/
def combined_861609c9625e_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "支持" = some true ∧ seen "保障" = some true))
theorem rule_861609c9625e_4 (a : Bool) (seen : String → Option Bool) :
    combined_861609c9625e_4 a seen = true ↔ a = true ∧ (seen "支持" = some true ∧ seen "保障" = some true) := by simp [combined_861609c9625e_4]
example : combined_861609c9625e_4 true (fun _ => some true) = true := by decide
example : combined_861609c9625e_4 true (fun _ => some false) = false := by decide
example : combined_861609c9625e_4 true (fun s => if s == "支持" then some true else none) = false := by decide
example : combined_861609c9625e_4 false (fun _ => some true) = false := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五十七条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_072129e34398_57 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_072129e34398_57 (a : Bool) (seen : String → Option Bool) :
    combined_072129e34398_57 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_072129e34398_57]
example : combined_072129e34398_57 true (fun _ => some true) = true := by decide
example : combined_072129e34398_57 true (fun _ => some false) = false := by decide
example : combined_072129e34398_57 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_072129e34398_57 false (fun _ => some true) = false := by decide

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第七条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_a84fe293e96d_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_a84fe293e96d_7 (a : Bool) (seen : String → Option Bool) :
    combined_a84fe293e96d_7 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_a84fe293e96d_7]
example : combined_a84fe293e96d_7 true (fun _ => some true) = true := by decide
example : combined_a84fe293e96d_7 true (fun _ => some false) = false := by decide
example : combined_a84fe293e96d_7 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_a84fe293e96d_7 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
