import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三十四条（节选）　依法给予处分
责任承担和处理环节的核对
-/
def remedy_0397479e945d_34 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true)
theorem rule_0397479e945d_34 (branch : Bool) (fact : String → Option Bool) :
    remedy_0397479e945d_34 branch fact = true ↔ branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true := by simp [remedy_0397479e945d_34]
example : remedy_0397479e945d_34 true (fun _ => some true) = true := by decide
example : remedy_0397479e945d_34 false (fun _ => some true) = false := by decide
example : remedy_0397479e945d_34 true (fun _ => some false) = false := by decide
example : remedy_0397479e945d_34 true (fun _ => none) = false := by decide
example : remedy_0397479e945d_34 true (fun name => if name == "处分有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三十五条（节选）　责令限期改正
责任承担和处理环节的核对
-/
def remedy_0397479e945d_35 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true)
theorem rule_0397479e945d_35 (branch : Bool) (fact : String → Option Bool) :
    remedy_0397479e945d_35 branch fact = true ↔ branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true := by simp [remedy_0397479e945d_35]
example : remedy_0397479e945d_35 true (fun _ => some true) = true := by decide
example : remedy_0397479e945d_35 false (fun _ => some true) = false := by decide
example : remedy_0397479e945d_35 true (fun _ => some false) = false := by decide
example : remedy_0397479e945d_35 true (fun _ => none) = false := by decide
example : remedy_0397479e945d_35 true (fun name => if name == "限期改正命令载明期限" then none else (fun _ => some true) name) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四十七条（节选）　依法承担法律责任
责任承担和处理环节的核对
-/
def remedy_19da1a6ddcf5_47 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "承担法律责任记录" = some true ∧ fact "承担法律责任有法律依据" = some true)
theorem rule_19da1a6ddcf5_47 (branch : Bool) (fact : String → Option Bool) :
    remedy_19da1a6ddcf5_47 branch fact = true ↔ branch = true ∧ fact "承担法律责任记录" = some true ∧ fact "承担法律责任有法律依据" = some true := by simp [remedy_19da1a6ddcf5_47]
example : remedy_19da1a6ddcf5_47 true (fun _ => some true) = true := by decide
example : remedy_19da1a6ddcf5_47 false (fun _ => some true) = false := by decide
example : remedy_19da1a6ddcf5_47 true (fun _ => some false) = false := by decide
example : remedy_19da1a6ddcf5_47 true (fun _ => none) = false := by decide
example : remedy_19da1a6ddcf5_47 true (fun name => if name == "承担法律责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四十八条（节选）　依法承担赔偿责任
责任承担和处理环节的核对
-/
def remedy_19da1a6ddcf5_48 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true)
theorem rule_19da1a6ddcf5_48 (branch : Bool) (fact : String → Option Bool) :
    remedy_19da1a6ddcf5_48 branch fact = true ↔ branch = true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true := by simp [remedy_19da1a6ddcf5_48]
example : remedy_19da1a6ddcf5_48 true (fun _ => some true) = true := by decide
example : remedy_19da1a6ddcf5_48 false (fun _ => some true) = false := by decide
example : remedy_19da1a6ddcf5_48 true (fun _ => some false) = false := by decide
example : remedy_19da1a6ddcf5_48 true (fun _ => none) = false := by decide
example : remedy_19da1a6ddcf5_48 true (fun name => if name == "承担赔偿责任有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
