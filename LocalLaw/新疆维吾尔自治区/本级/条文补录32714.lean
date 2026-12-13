import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第十九条（节选）　责令停止违法行为
责任承担和处理环节的核对
-/
def remedy_0c077ca88687_19 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "停止违法行为命令记录" = some true)
theorem rule_0c077ca88687_19 (branch : Bool) (fact : String → Option Bool) :
    remedy_0c077ca88687_19 branch fact = true ↔ branch = true ∧ fact "停止违法行为命令记录" = some true := by simp [remedy_0c077ca88687_19]
example : remedy_0c077ca88687_19 true (fun _ => some true) = true := by decide
example : remedy_0c077ca88687_19 false (fun _ => some true) = false := by decide
example : remedy_0c077ca88687_19 true (fun _ => some false) = false := by decide
example : remedy_0c077ca88687_19 true (fun _ => none) = false := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三十三条（节选）　依法承担民事责任
责任承担和处理环节的核对
-/
def remedy_141abe6d9494_33 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "承担民事责任记录" = some true ∧ fact "承担民事责任有法律依据" = some true)
theorem rule_141abe6d9494_33 (branch : Bool) (fact : String → Option Bool) :
    remedy_141abe6d9494_33 branch fact = true ↔ branch = true ∧ fact "承担民事责任记录" = some true ∧ fact "承担民事责任有法律依据" = some true := by simp [remedy_141abe6d9494_33]
example : remedy_141abe6d9494_33 true (fun _ => some true) = true := by decide
example : remedy_141abe6d9494_33 false (fun _ => some true) = false := by decide
example : remedy_141abe6d9494_33 true (fun _ => some false) = false := by decide
example : remedy_141abe6d9494_33 true (fun _ => none) = false := by decide
example : remedy_141abe6d9494_33 true (fun name => if name == "承担民事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三十五条（节选）　依法追究法律责任
责任承担和处理环节的核对
-/
def remedy_141abe6d9494_35 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "追究法律责任记录" = some true ∧ fact "追究法律责任有法律依据" = some true)
theorem rule_141abe6d9494_35 (branch : Bool) (fact : String → Option Bool) :
    remedy_141abe6d9494_35 branch fact = true ↔ branch = true ∧ fact "追究法律责任记录" = some true ∧ fact "追究法律责任有法律依据" = some true := by simp [remedy_141abe6d9494_35]
example : remedy_141abe6d9494_35 true (fun _ => some true) = true := by decide
example : remedy_141abe6d9494_35 false (fun _ => some true) = false := by decide
example : remedy_141abe6d9494_35 true (fun _ => some false) = false := by decide
example : remedy_141abe6d9494_35 true (fun _ => none) = false := by decide
example : remedy_141abe6d9494_35 true (fun name => if name == "追究法律责任有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
