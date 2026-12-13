import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第八条（节选）　责令改正
责任承担和处理环节的核对
-/
def remedy_51829f9577e9_8 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "改正命令记录" = some true)
theorem rule_51829f9577e9_8 (branch : Bool) (fact : String → Option Bool) :
    remedy_51829f9577e9_8 branch fact = true ↔ branch = true ∧ fact "改正命令记录" = some true := by simp [remedy_51829f9577e9_8]
example : remedy_51829f9577e9_8 true (fun _ => some true) = true := by decide
example : remedy_51829f9577e9_8 false (fun _ => some true) = false := by decide
example : remedy_51829f9577e9_8 true (fun _ => some false) = false := by decide
example : remedy_51829f9577e9_8 true (fun _ => none) = false := by decide

end LocalLaw.Supplement
