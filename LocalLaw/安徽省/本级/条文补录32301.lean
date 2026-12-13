import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第四十九条（节选）　依法追究法律责任
责任承担和处理环节的核对
-/
def remedy_a57eea822575_49 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "追究法律责任记录" = some true ∧ fact "追究法律责任有法律依据" = some true)
theorem rule_a57eea822575_49 (branch : Bool) (fact : String → Option Bool) :
    remedy_a57eea822575_49 branch fact = true ↔ branch = true ∧ fact "追究法律责任记录" = some true ∧ fact "追究法律责任有法律依据" = some true := by simp [remedy_a57eea822575_49]
example : remedy_a57eea822575_49 true (fun _ => some true) = true := by decide
example : remedy_a57eea822575_49 false (fun _ => some true) = false := by decide
example : remedy_a57eea822575_49 true (fun _ => some false) = false := by decide
example : remedy_a57eea822575_49 true (fun _ => none) = false := by decide
example : remedy_a57eea822575_49 true (fun name => if name == "追究法律责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四十九条（节选）　责令改正
责任承担和处理环节的核对
-/
def remedy_f641ea2e23fc_49 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "改正命令记录" = some true)
theorem rule_f641ea2e23fc_49 (branch : Bool) (fact : String → Option Bool) :
    remedy_f641ea2e23fc_49 branch fact = true ↔ branch = true ∧ fact "改正命令记录" = some true := by simp [remedy_f641ea2e23fc_49]
example : remedy_f641ea2e23fc_49 true (fun _ => some true) = true := by decide
example : remedy_f641ea2e23fc_49 false (fun _ => some true) = false := by decide
example : remedy_f641ea2e23fc_49 true (fun _ => some false) = false := by decide
example : remedy_f641ea2e23fc_49 true (fun _ => none) = false := by decide

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三十九条（节选）　依法给予处分
责任承担和处理环节的核对
-/
def remedy_afac3910cb48_39 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true)
theorem rule_afac3910cb48_39 (branch : Bool) (fact : String → Option Bool) :
    remedy_afac3910cb48_39 branch fact = true ↔ branch = true ∧ fact "处分记录" = some true ∧ fact "处分有法律依据" = some true := by simp [remedy_afac3910cb48_39]
example : remedy_afac3910cb48_39 true (fun _ => some true) = true := by decide
example : remedy_afac3910cb48_39 false (fun _ => some true) = false := by decide
example : remedy_afac3910cb48_39 true (fun _ => some false) = false := by decide
example : remedy_afac3910cb48_39 true (fun _ => none) = false := by decide
example : remedy_afac3910cb48_39 true (fun name => if name == "处分有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
