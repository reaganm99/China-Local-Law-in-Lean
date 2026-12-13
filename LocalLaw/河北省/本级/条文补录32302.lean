import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第五十二条（节选）　依法给予处分
责任承担和处理环节的核对
-/
def remedy_205d0eab00a0_52 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true)
theorem rule_205d0eab00a0_52 (branch : Bool) (fact : String → Option Bool) :
    remedy_205d0eab00a0_52 branch fact = true ↔ branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true := by simp [remedy_205d0eab00a0_52]
example : remedy_205d0eab00a0_52 true (fun _ => some true) = true := by decide
example : remedy_205d0eab00a0_52 false (fun _ => some true) = false := by decide
example : remedy_205d0eab00a0_52 true (fun _ => some false) = false := by decide
example : remedy_205d0eab00a0_52 true (fun _ => none) = false := by decide
example : remedy_205d0eab00a0_52 true (fun name => if name == "处分有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三十九条（节选）　责令限期改正
责任承担和处理环节的核对
-/
def remedy_7b8bcce6671f_39 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true)
theorem rule_7b8bcce6671f_39 (branch : Bool) (fact : String → Option Bool) :
    remedy_7b8bcce6671f_39 branch fact = true ↔ branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true := by simp [remedy_7b8bcce6671f_39]
example : remedy_7b8bcce6671f_39 true (fun _ => some true) = true := by decide
example : remedy_7b8bcce6671f_39 false (fun _ => some true) = false := by decide
example : remedy_7b8bcce6671f_39 true (fun _ => some false) = false := by decide
example : remedy_7b8bcce6671f_39 true (fun _ => none) = false := by decide
example : remedy_7b8bcce6671f_39 true (fun name => if name == "限期改正命令载明期限" then none else (fun _ => some true) name) = false := by decide

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第四十七条（节选）　责令限期改正
责任承担和处理环节的核对
-/
def remedy_b5e7776a47e1_47 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true)
theorem rule_b5e7776a47e1_47 (branch : Bool) (fact : String → Option Bool) :
    remedy_b5e7776a47e1_47 branch fact = true ↔ branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true := by simp [remedy_b5e7776a47e1_47]
example : remedy_b5e7776a47e1_47 true (fun _ => some true) = true := by decide
example : remedy_b5e7776a47e1_47 false (fun _ => some true) = false := by decide
example : remedy_b5e7776a47e1_47 true (fun _ => some false) = false := by decide
example : remedy_b5e7776a47e1_47 true (fun _ => none) = false := by decide
example : remedy_b5e7776a47e1_47 true (fun name => if name == "限期改正命令载明期限" then none else (fun _ => some true) name) = false := by decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十七条（节选）　给予行政处分
责任承担和处理环节的核对
-/
def remedy_cf68aa3299a4_17 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true)
theorem rule_cf68aa3299a4_17 (branch : Bool) (fact : String → Option Bool) :
    remedy_cf68aa3299a4_17 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true := by simp [remedy_cf68aa3299a4_17]
example : remedy_cf68aa3299a4_17 true (fun _ => some true) = true := by decide
example : remedy_cf68aa3299a4_17 false (fun _ => some true) = false := by decide
example : remedy_cf68aa3299a4_17 true (fun _ => some false) = false := by decide
example : remedy_cf68aa3299a4_17 true (fun _ => none) = false := by decide

end LocalLaw.Supplement
