import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第十九条（节选）　依法给予处分
责任承担和处理环节的核对
-/
def remedy_a0da3fb73045_19 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true)
theorem rule_a0da3fb73045_19 (branch : Bool) (fact : String → Option Bool) :
    remedy_a0da3fb73045_19 branch fact = true ↔ branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true := by simp [remedy_a0da3fb73045_19]
example : remedy_a0da3fb73045_19 true (fun _ => some true) = true := by decide
example : remedy_a0da3fb73045_19 false (fun _ => some true) = false := by decide
example : remedy_a0da3fb73045_19 true (fun _ => some false) = false := by decide
example : remedy_a0da3fb73045_19 true (fun _ => none) = false := by decide
example : remedy_a0da3fb73045_19 true (fun name => if name == "处分有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十七条（节选）　责令改正
责任承担和处理环节的核对
-/
def remedy_96d0ed89e8f3_37 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "改正命令记录" = some true)
theorem rule_96d0ed89e8f3_37 (branch : Bool) (fact : String → Option Bool) :
    remedy_96d0ed89e8f3_37 branch fact = true ↔ branch = true ∧ fact "改正命令记录" = some true := by simp [remedy_96d0ed89e8f3_37]
example : remedy_96d0ed89e8f3_37 true (fun _ => some true) = true := by decide
example : remedy_96d0ed89e8f3_37 false (fun _ => some true) = false := by decide
example : remedy_96d0ed89e8f3_37 true (fun _ => some false) = false := by decide
example : remedy_96d0ed89e8f3_37 true (fun _ => none) = false := by decide

end LocalLaw.Supplement
