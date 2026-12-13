import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第十三条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_2c16d4a8301a_13 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_2c16d4a8301a_13 (a : Bool) (seen : String → Option Bool) :
    combined_2c16d4a8301a_13 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_2c16d4a8301a_13]
example : combined_2c16d4a8301a_13 true (fun _ => some true) = true := by decide
example : combined_2c16d4a8301a_13 true (fun _ => some false) = false := by decide
example : combined_2c16d4a8301a_13 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_2c16d4a8301a_13 false (fun _ => some true) = false := by decide

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十九条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_ef5c8663406c_19 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_ef5c8663406c_19 (a : Bool) (seen : String → Option Bool) :
    combined_ef5c8663406c_19 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_ef5c8663406c_19]
example : combined_ef5c8663406c_19 true (fun _ => some true) = true := by decide
example : combined_ef5c8663406c_19 true (fun _ => some false) = false := by decide
example : combined_ef5c8663406c_19 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_ef5c8663406c_19 false (fun _ => some true) = false := by decide

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第十六条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_14c79919037a_16 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_14c79919037a_16 (a : Bool) (seen : String → Option Bool) :
    combined_14c79919037a_16 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_14c79919037a_16]
example : combined_14c79919037a_16 true (fun _ => some true) = true := by decide
example : combined_14c79919037a_16 true (fun _ => some false) = false := by decide
example : combined_14c79919037a_16 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_14c79919037a_16 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
