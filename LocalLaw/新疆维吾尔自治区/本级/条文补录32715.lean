import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任
明示责任条件和处理类别
-/
def remedy_0c077ca88687_21 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_0c077ca88687_21 (branch : Bool) (fact : String → Option Bool) :
    remedy_0c077ca88687_21 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_0c077ca88687_21]
example : remedy_0c077ca88687_21 true (fun _ => some true) = true := by decide
example : remedy_0c077ca88687_21 false (fun _ => some true) = false := by decide
example : remedy_0c077ca88687_21 true (fun _ => some false) = false := by decide
example : remedy_0c077ca88687_21 true (fun _ => none) = false := by decide
example : remedy_0c077ca88687_21 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任
明示责任条件和处理类别
-/
def remedy_4bcab60e3e1d_33 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_4bcab60e3e1d_33 (branch : Bool) (fact : String → Option Bool) :
    remedy_4bcab60e3e1d_33 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_4bcab60e3e1d_33]
example : remedy_4bcab60e3e1d_33 true (fun _ => some true) = true := by decide
example : remedy_4bcab60e3e1d_33 false (fun _ => some true) = false := by decide
example : remedy_4bcab60e3e1d_33 true (fun _ => some false) = false := by decide
example : remedy_4bcab60e3e1d_33 true (fun _ => none) = false := by decide
example : remedy_4bcab60e3e1d_33 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任
明示责任条件和处理类别
-/
def remedy_4bcab60e3e1d_34 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_4bcab60e3e1d_34 (branch : Bool) (fact : String → Option Bool) :
    remedy_4bcab60e3e1d_34 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_4bcab60e3e1d_34]
example : remedy_4bcab60e3e1d_34 true (fun _ => some true) = true := by decide
example : remedy_4bcab60e3e1d_34 false (fun _ => some true) = false := by decide
example : remedy_4bcab60e3e1d_34 true (fun _ => some false) = false := by decide
example : remedy_4bcab60e3e1d_34 true (fun _ => none) = false := by decide
example : remedy_4bcab60e3e1d_34 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任
明示责任条件和处理类别
-/
def remedy_141abe6d9494_36 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_141abe6d9494_36 (branch : Bool) (fact : String → Option Bool) :
    remedy_141abe6d9494_36 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_141abe6d9494_36]
example : remedy_141abe6d9494_36 true (fun _ => some true) = true := by decide
example : remedy_141abe6d9494_36 false (fun _ => some true) = false := by decide
example : remedy_141abe6d9494_36 true (fun _ => some false) = false := by decide
example : remedy_141abe6d9494_36 true (fun _ => none) = false := by decide
example : remedy_141abe6d9494_36 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任
明示责任条件和处理类别
-/
def remedy_76852e1327f0_25 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_76852e1327f0_25 (branch : Bool) (fact : String → Option Bool) :
    remedy_76852e1327f0_25 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_76852e1327f0_25]
example : remedy_76852e1327f0_25 true (fun _ => some true) = true := by decide
example : remedy_76852e1327f0_25 false (fun _ => some true) = false := by decide
example : remedy_76852e1327f0_25 true (fun _ => some false) = false := by decide
example : remedy_76852e1327f0_25 true (fun _ => none) = false := by decide
example : remedy_76852e1327f0_25 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
