import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第四十三条（节选）　责令改正
责任承担和处理环节的核对
-/
def remedy_c58b2087891c_43 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "改正命令记录" = some true)
theorem rule_c58b2087891c_43 (branch : Bool) (fact : String → Option Bool) :
    remedy_c58b2087891c_43 branch fact = true ↔ branch = true ∧ fact "改正命令记录" = some true := by simp [remedy_c58b2087891c_43]
example : remedy_c58b2087891c_43 true (fun _ => some true) = true := by decide
example : remedy_c58b2087891c_43 false (fun _ => some true) = false := by decide
example : remedy_c58b2087891c_43 true (fun _ => some false) = false := by decide
example : remedy_c58b2087891c_43 true (fun _ => none) = false := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第十九条（节选）　给予行政处分
责任承担和处理环节的核对
-/
def remedy_50dd268ac7a5_19 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true)
theorem rule_50dd268ac7a5_19 (branch : Bool) (fact : String → Option Bool) :
    remedy_50dd268ac7a5_19 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true := by simp [remedy_50dd268ac7a5_19]
example : remedy_50dd268ac7a5_19 true (fun _ => some true) = true := by decide
example : remedy_50dd268ac7a5_19 false (fun _ => some true) = false := by decide
example : remedy_50dd268ac7a5_19 true (fun _ => some false) = false := by decide
example : remedy_50dd268ac7a5_19 true (fun _ => none) = false := by decide

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三十四条（节选）　责令改正
责任承担和处理环节的核对
-/
def remedy_ea0fab5e7bb2_34 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "改正命令记录" = some true)
theorem rule_ea0fab5e7bb2_34 (branch : Bool) (fact : String → Option Bool) :
    remedy_ea0fab5e7bb2_34 branch fact = true ↔ branch = true ∧ fact "改正命令记录" = some true := by simp [remedy_ea0fab5e7bb2_34]
example : remedy_ea0fab5e7bb2_34 true (fun _ => some true) = true := by decide
example : remedy_ea0fab5e7bb2_34 false (fun _ => some true) = false := by decide
example : remedy_ea0fab5e7bb2_34 true (fun _ => some false) = false := by decide
example : remedy_ea0fab5e7bb2_34 true (fun _ => none) = false := by decide

end LocalLaw.Supplement
