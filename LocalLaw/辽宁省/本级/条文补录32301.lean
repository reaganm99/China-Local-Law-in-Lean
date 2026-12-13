import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三十六条（节选）　依法给予行政处分
责任承担和处理环节的核对
-/
def remedy_e126017d3aba_36 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true ∧ fact "行政处分有法律依据" = some true)
theorem rule_e126017d3aba_36 (branch : Bool) (fact : String → Option Bool) :
    remedy_e126017d3aba_36 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true ∧ fact "行政处分有法律依据" = some true := by simp [remedy_e126017d3aba_36]
example : remedy_e126017d3aba_36 true (fun _ => some true) = true := by decide
example : remedy_e126017d3aba_36 false (fun _ => some true) = false := by decide
example : remedy_e126017d3aba_36 true (fun _ => some false) = false := by decide
example : remedy_e126017d3aba_36 true (fun _ => none) = false := by decide
example : remedy_e126017d3aba_36 true (fun name => if name == "行政处分有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第二十三条（节选）　责令限期改正
责任承担和处理环节的核对
-/
def remedy_766e483c27e4_23 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true)
theorem rule_766e483c27e4_23 (branch : Bool) (fact : String → Option Bool) :
    remedy_766e483c27e4_23 branch fact = true ↔ branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true := by simp [remedy_766e483c27e4_23]
example : remedy_766e483c27e4_23 true (fun _ => some true) = true := by decide
example : remedy_766e483c27e4_23 false (fun _ => some true) = false := by decide
example : remedy_766e483c27e4_23 true (fun _ => some false) = false := by decide
example : remedy_766e483c27e4_23 true (fun _ => none) = false := by decide
example : remedy_766e483c27e4_23 true (fun name => if name == "限期改正命令载明期限" then none else (fun _ => some true) name) = false := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第二十六条（节选）　给予行政处分
责任承担和处理环节的核对
-/
def remedy_766e483c27e4_26 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true)
theorem rule_766e483c27e4_26 (branch : Bool) (fact : String → Option Bool) :
    remedy_766e483c27e4_26 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true := by simp [remedy_766e483c27e4_26]
example : remedy_766e483c27e4_26 true (fun _ => some true) = true := by decide
example : remedy_766e483c27e4_26 false (fun _ => some true) = false := by decide
example : remedy_766e483c27e4_26 true (fun _ => some false) = false := by decide
example : remedy_766e483c27e4_26 true (fun _ => none) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第四十一条（节选）　责令限期改正
责任承担和处理环节的核对
-/
def remedy_5f807ff1a5ba_41 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true)
theorem rule_5f807ff1a5ba_41 (branch : Bool) (fact : String → Option Bool) :
    remedy_5f807ff1a5ba_41 branch fact = true ↔ branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true := by simp [remedy_5f807ff1a5ba_41]
example : remedy_5f807ff1a5ba_41 true (fun _ => some true) = true := by decide
example : remedy_5f807ff1a5ba_41 false (fun _ => some true) = false := by decide
example : remedy_5f807ff1a5ba_41 true (fun _ => some false) = false := by decide
example : remedy_5f807ff1a5ba_41 true (fun _ => none) = false := by decide
example : remedy_5f807ff1a5ba_41 true (fun name => if name == "限期改正命令载明期限" then none else (fun _ => some true) name) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第四十二条（节选）　责令改正
责任承担和处理环节的核对
-/
def remedy_5f807ff1a5ba_42 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "改正命令记录" = some true)
theorem rule_5f807ff1a5ba_42 (branch : Bool) (fact : String → Option Bool) :
    remedy_5f807ff1a5ba_42 branch fact = true ↔ branch = true ∧ fact "改正命令记录" = some true := by simp [remedy_5f807ff1a5ba_42]
example : remedy_5f807ff1a5ba_42 true (fun _ => some true) = true := by decide
example : remedy_5f807ff1a5ba_42 false (fun _ => some true) = false := by decide
example : remedy_5f807ff1a5ba_42 true (fun _ => some false) = false := by decide
example : remedy_5f807ff1a5ba_42 true (fun _ => none) = false := by decide

end LocalLaw.Supplement
