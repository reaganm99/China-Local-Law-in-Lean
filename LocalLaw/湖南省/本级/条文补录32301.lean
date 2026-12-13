import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第三十四条（节选）　依法给予行政处分
责任承担和处理环节的核对
-/
def remedy_99c123dc9228_34 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true ∧ fact "行政处分有法律依据" = some true)
theorem rule_99c123dc9228_34 (branch : Bool) (fact : String → Option Bool) :
    remedy_99c123dc9228_34 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true ∧ fact "行政处分有法律依据" = some true := by simp [remedy_99c123dc9228_34]
example : remedy_99c123dc9228_34 true (fun _ => some true) = true := by decide
example : remedy_99c123dc9228_34 false (fun _ => some true) = false := by decide
example : remedy_99c123dc9228_34 true (fun _ => some false) = false := by decide
example : remedy_99c123dc9228_34 true (fun _ => none) = false := by decide
example : remedy_99c123dc9228_34 true (fun name => if name == "行政处分有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第三十六条（节选）　依法承担法律责任
责任承担和处理环节的核对
-/
def remedy_47a5c4ea0190_36 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "承担法律责任记录" = some true ∧ fact "承担法律责任有法律依据" = some true)
theorem rule_47a5c4ea0190_36 (branch : Bool) (fact : String → Option Bool) :
    remedy_47a5c4ea0190_36 branch fact = true ↔ branch = true ∧ fact "承担法律责任记录" = some true ∧ fact "承担法律责任有法律依据" = some true := by simp [remedy_47a5c4ea0190_36]
example : remedy_47a5c4ea0190_36 true (fun _ => some true) = true := by decide
example : remedy_47a5c4ea0190_36 false (fun _ => some true) = false := by decide
example : remedy_47a5c4ea0190_36 true (fun _ => some false) = false := by decide
example : remedy_47a5c4ea0190_36 true (fun _ => none) = false := by decide
example : remedy_47a5c4ea0190_36 true (fun name => if name == "承担法律责任有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
