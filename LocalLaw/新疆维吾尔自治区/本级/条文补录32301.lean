import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第二十二条（节选）　给予行政处分
责任承担和处理环节的核对
-/
def remedy_53433dbe71d5_22 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true)
theorem rule_53433dbe71d5_22 (branch : Bool) (fact : String → Option Bool) :
    remedy_53433dbe71d5_22 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true := by simp [remedy_53433dbe71d5_22]
example : remedy_53433dbe71d5_22 true (fun _ => some true) = true := by decide
example : remedy_53433dbe71d5_22 false (fun _ => some true) = false := by decide
example : remedy_53433dbe71d5_22 true (fun _ => some false) = false := by decide
example : remedy_53433dbe71d5_22 true (fun _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第五十二条（节选）　依法追究刑事责任
责任承担和处理环节的核对
-/
def remedy_e68acf1bd3be_52 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_e68acf1bd3be_52 (branch : Bool) (fact : String → Option Bool) :
    remedy_e68acf1bd3be_52 branch fact = true ↔ branch = true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_e68acf1bd3be_52]
example : remedy_e68acf1bd3be_52 true (fun _ => some true) = true := by decide
example : remedy_e68acf1bd3be_52 false (fun _ => some true) = false := by decide
example : remedy_e68acf1bd3be_52 true (fun _ => some false) = false := by decide
example : remedy_e68acf1bd3be_52 true (fun _ => none) = false := by decide
example : remedy_e68acf1bd3be_52 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十六条（节选）　依法追究法律责任
责任承担和处理环节的核对
-/
def remedy_3eae60db6476_36 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "追究法律责任记录" = some true ∧ fact "追究法律责任有法律依据" = some true)
theorem rule_3eae60db6476_36 (branch : Bool) (fact : String → Option Bool) :
    remedy_3eae60db6476_36 branch fact = true ↔ branch = true ∧ fact "追究法律责任记录" = some true ∧ fact "追究法律责任有法律依据" = some true := by simp [remedy_3eae60db6476_36]
example : remedy_3eae60db6476_36 true (fun _ => some true) = true := by decide
example : remedy_3eae60db6476_36 false (fun _ => some true) = false := by decide
example : remedy_3eae60db6476_36 true (fun _ => some false) = false := by decide
example : remedy_3eae60db6476_36 true (fun _ => none) = false := by decide
example : remedy_3eae60db6476_36 true (fun name => if name == "追究法律责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十三条（节选）　责令停止违法行为
责任承担和处理环节的核对
-/
def remedy_a2e0db76f97d_73 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "停止违法行为命令记录" = some true)
theorem rule_a2e0db76f97d_73 (branch : Bool) (fact : String → Option Bool) :
    remedy_a2e0db76f97d_73 branch fact = true ↔ branch = true ∧ fact "停止违法行为命令记录" = some true := by simp [remedy_a2e0db76f97d_73]
example : remedy_a2e0db76f97d_73 true (fun _ => some true) = true := by decide
example : remedy_a2e0db76f97d_73 false (fun _ => some true) = false := by decide
example : remedy_a2e0db76f97d_73 true (fun _ => some false) = false := by decide
example : remedy_a2e0db76f97d_73 true (fun _ => none) = false := by decide

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十五条（节选）　责令改正
责任承担和处理环节的核对
-/
def remedy_a2e0db76f97d_75 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "改正命令记录" = some true)
theorem rule_a2e0db76f97d_75 (branch : Bool) (fact : String → Option Bool) :
    remedy_a2e0db76f97d_75 branch fact = true ↔ branch = true ∧ fact "改正命令记录" = some true := by simp [remedy_a2e0db76f97d_75]
example : remedy_a2e0db76f97d_75 true (fun _ => some true) = true := by decide
example : remedy_a2e0db76f97d_75 false (fun _ => some true) = false := by decide
example : remedy_a2e0db76f97d_75 true (fun _ => some false) = false := by decide
example : remedy_a2e0db76f97d_75 true (fun _ => none) = false := by decide

end LocalLaw.Supplement
