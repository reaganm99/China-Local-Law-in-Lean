import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第四十一条（节选）　依法给予处分
责任承担和处理环节的核对
-/
def remedy_313f0374b5f5_41 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true)
theorem rule_313f0374b5f5_41 (branch : Bool) (fact : String → Option Bool) :
    remedy_313f0374b5f5_41 branch fact = true ↔ branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true := by simp [remedy_313f0374b5f5_41]
example : remedy_313f0374b5f5_41 true (fun _ => some true) = true := by decide
example : remedy_313f0374b5f5_41 false (fun _ => some true) = false := by decide
example : remedy_313f0374b5f5_41 true (fun _ => some false) = false := by decide
example : remedy_313f0374b5f5_41 true (fun _ => none) = false := by decide
example : remedy_313f0374b5f5_41 true (fun name => if name == "处分有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
