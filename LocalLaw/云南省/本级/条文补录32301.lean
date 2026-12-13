import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五十七条（节选）　依法承担民事责任
责任承担和处理环节的核对
-/
def remedy_e18947a3f914_57 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "承担民事责任记录" = some true ∧ fact "承担民事责任有法律依据" = some true)
theorem rule_e18947a3f914_57 (branch : Bool) (fact : String → Option Bool) :
    remedy_e18947a3f914_57 branch fact = true ↔ branch = true ∧ fact "承担民事责任记录" = some true ∧ fact "承担民事责任有法律依据" = some true := by simp [remedy_e18947a3f914_57]
example : remedy_e18947a3f914_57 true (fun _ => some true) = true := by decide
example : remedy_e18947a3f914_57 false (fun _ => some true) = false := by decide
example : remedy_e18947a3f914_57 true (fun _ => some false) = false := by decide
example : remedy_e18947a3f914_57 true (fun _ => none) = false := by decide
example : remedy_e18947a3f914_57 true (fun name => if name == "承担民事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
