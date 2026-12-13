import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第三十四条（节选）　给予行政处分
责任承担和处理环节的核对
-/
def remedy_bed2130fce79_34 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true)
theorem rule_bed2130fce79_34 (branch : Bool) (fact : String → Option Bool) :
    remedy_bed2130fce79_34 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true := by simp [remedy_bed2130fce79_34]
example : remedy_bed2130fce79_34 true (fun _ => some true) = true := by decide
example : remedy_bed2130fce79_34 false (fun _ => some true) = false := by decide
example : remedy_bed2130fce79_34 true (fun _ => some false) = false := by decide
example : remedy_bed2130fce79_34 true (fun _ => none) = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第三十三条（节选）　给予行政处分
责任承担和处理环节的核对
-/
def remedy_fdfd2162f3a1_33 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true)
theorem rule_fdfd2162f3a1_33 (branch : Bool) (fact : String → Option Bool) :
    remedy_fdfd2162f3a1_33 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true := by simp [remedy_fdfd2162f3a1_33]
example : remedy_fdfd2162f3a1_33 true (fun _ => some true) = true := by decide
example : remedy_fdfd2162f3a1_33 false (fun _ => some true) = false := by decide
example : remedy_fdfd2162f3a1_33 true (fun _ => some false) = false := by decide
example : remedy_fdfd2162f3a1_33 true (fun _ => none) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三十八条（节选）　给予处分
责任承担和处理环节的核对
-/
def remedy_2128ffcf33db_38 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "处分记录" = some true)
theorem rule_2128ffcf33db_38 (branch : Bool) (fact : String → Option Bool) :
    remedy_2128ffcf33db_38 branch fact = true ↔ branch = true ∧ fact "处分记录" = some true := by simp [remedy_2128ffcf33db_38]
example : remedy_2128ffcf33db_38 true (fun _ => some true) = true := by decide
example : remedy_2128ffcf33db_38 false (fun _ => some true) = false := by decide
example : remedy_2128ffcf33db_38 true (fun _ => some false) = false := by decide
example : remedy_2128ffcf33db_38 true (fun _ => none) = false := by decide

end LocalLaw.Supplement
