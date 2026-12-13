import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任
明示责任条件和处理类别
-/
def remedy_c6be35123998_28 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_c6be35123998_28 (branch : Bool) (fact : String → Option Bool) :
    remedy_c6be35123998_28 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_c6be35123998_28]
example : remedy_c6be35123998_28 true (fun _ => some true) = true := by decide
example : remedy_c6be35123998_28 false (fun _ => some true) = false := by decide
example : remedy_c6be35123998_28 true (fun _ => some false) = false := by decide
example : remedy_c6be35123998_28 true (fun _ => none) = false := by decide
example : remedy_c6be35123998_28 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第五十一条（节选）　造成损失的，依法承担赔偿责任
明示责任条件和处理类别
-/
def remedy_f3c80488bb5b_51 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "造成损失" = some true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true)
theorem rule_f3c80488bb5b_51 (branch : Bool) (fact : String → Option Bool) :
    remedy_f3c80488bb5b_51 branch fact = true ↔ branch = true ∧ fact "造成损失" = some true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true := by simp [remedy_f3c80488bb5b_51]
example : remedy_f3c80488bb5b_51 true (fun _ => some true) = true := by decide
example : remedy_f3c80488bb5b_51 false (fun _ => some true) = false := by decide
example : remedy_f3c80488bb5b_51 true (fun _ => some false) = false := by decide
example : remedy_f3c80488bb5b_51 true (fun _ => none) = false := by decide
example : remedy_f3c80488bb5b_51 true (fun name => if name == "承担赔偿责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第十九条（节选）　尚不构成犯罪的，依法给予行政处分
明示责任条件和处理类别
-/
def remedy_c1eca703cd1d_19 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some false ∧ fact "行政处分记录" = some true ∧ fact "行政处分有法律依据" = some true)
theorem rule_c1eca703cd1d_19 (branch : Bool) (fact : String → Option Bool) :
    remedy_c1eca703cd1d_19 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some false ∧ fact "行政处分记录" = some true ∧ fact "行政处分有法律依据" = some true := by simp [remedy_c1eca703cd1d_19]
example : remedy_c1eca703cd1d_19 true (fun f => some (!(f == "构成犯罪"))) = true := by decide
example : remedy_c1eca703cd1d_19 false (fun f => some (!(f == "构成犯罪"))) = false := by decide
example : remedy_c1eca703cd1d_19 true (fun _ => some true) = false := by decide
example : remedy_c1eca703cd1d_19 true (fun _ => none) = false := by decide
example : remedy_c1eca703cd1d_19 true (fun name => if name == "行政处分有法律依据" then none else (fun f => some (!(f == "构成犯罪"))) name) = false := by decide

end LocalLaw.Supplement
