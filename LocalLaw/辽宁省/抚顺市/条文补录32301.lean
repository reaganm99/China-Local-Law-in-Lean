import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第三十六条（节选）　责令限期改正
责任承担和处理环节的核对
-/
def remedy_f03b27fc5762_36 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true)
theorem rule_f03b27fc5762_36 (branch : Bool) (fact : String → Option Bool) :
    remedy_f03b27fc5762_36 branch fact = true ↔ branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true := by simp [remedy_f03b27fc5762_36]
example : remedy_f03b27fc5762_36 true (fun _ => some true) = true := by decide
example : remedy_f03b27fc5762_36 false (fun _ => some true) = false := by decide
example : remedy_f03b27fc5762_36 true (fun _ => some false) = false := by decide
example : remedy_f03b27fc5762_36 true (fun _ => none) = false := by decide
example : remedy_f03b27fc5762_36 true (fun name => if name == "限期改正命令载明期限" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
