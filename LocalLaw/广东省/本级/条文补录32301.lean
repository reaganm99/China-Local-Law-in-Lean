import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第三十五条（节选）　给予批评教育，并责令限期改正
并列处理与改正命令
-/
def remedy_39cdaeadabad_35 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "批评教育记录" = some true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true)
theorem rule_39cdaeadabad_35 (branch : Bool) (fact : String → Option Bool) :
    remedy_39cdaeadabad_35 branch fact = true ↔ branch = true ∧ fact "批评教育记录" = some true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true := by simp [remedy_39cdaeadabad_35]
example : remedy_39cdaeadabad_35 true (fun _ => some true) = true := by decide
example : remedy_39cdaeadabad_35 false (fun _ => some true) = false := by decide
example : remedy_39cdaeadabad_35 true (fun _ => some false) = false := by decide
example : remedy_39cdaeadabad_35 true (fun _ => none) = false := by decide
example : remedy_39cdaeadabad_35 true (fun name => if name == "限期改正命令载明期限" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
