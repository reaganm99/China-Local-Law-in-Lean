import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第三十九条（节选）　依法承担赔偿责任
责任承担和处理环节的核对
-/
def remedy_8c7969bfd8c5_39 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true)
theorem rule_8c7969bfd8c5_39 (branch : Bool) (fact : String → Option Bool) :
    remedy_8c7969bfd8c5_39 branch fact = true ↔ branch = true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true := by simp [remedy_8c7969bfd8c5_39]
example : remedy_8c7969bfd8c5_39 true (fun _ => some true) = true := by decide
example : remedy_8c7969bfd8c5_39 false (fun _ => some true) = false := by decide
example : remedy_8c7969bfd8c5_39 true (fun _ => some false) = false := by decide
example : remedy_8c7969bfd8c5_39 true (fun _ => none) = false := by decide
example : remedy_8c7969bfd8c5_39 true (fun name => if name == "承担赔偿责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第二十二条（节选）　依法给予处分
责任承担和处理环节的核对
-/
def remedy_a218555e218d_22 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true)
theorem rule_a218555e218d_22 (branch : Bool) (fact : String → Option Bool) :
    remedy_a218555e218d_22 branch fact = true ↔ branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true := by simp [remedy_a218555e218d_22]
example : remedy_a218555e218d_22 true (fun _ => some true) = true := by decide
example : remedy_a218555e218d_22 false (fun _ => some true) = false := by decide
example : remedy_a218555e218d_22 true (fun _ => some false) = false := by decide
example : remedy_a218555e218d_22 true (fun _ => none) = false := by decide
example : remedy_a218555e218d_22 true (fun name => if name == "处分有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
