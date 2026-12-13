import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第二十七条（节选）　责令改正
责任承担和处理环节的核对
-/
def remedy_4b1bbe0b176b_27 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "改正命令记录" = some true)
theorem rule_4b1bbe0b176b_27 (branch : Bool) (fact : String → Option Bool) :
    remedy_4b1bbe0b176b_27 branch fact = true ↔ branch = true ∧ fact "改正命令记录" = some true := by simp [remedy_4b1bbe0b176b_27]
example : remedy_4b1bbe0b176b_27 true (fun _ => some true) = true := by decide
example : remedy_4b1bbe0b176b_27 false (fun _ => some true) = false := by decide
example : remedy_4b1bbe0b176b_27 true (fun _ => some false) = false := by decide
example : remedy_4b1bbe0b176b_27 true (fun _ => none) = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第五十条（节选）　责令停止违法行为
责任承担和处理环节的核对
-/
def remedy_09fa367ed826_50 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "停止违法行为命令记录" = some true)
theorem rule_09fa367ed826_50 (branch : Bool) (fact : String → Option Bool) :
    remedy_09fa367ed826_50 branch fact = true ↔ branch = true ∧ fact "停止违法行为命令记录" = some true := by simp [remedy_09fa367ed826_50]
example : remedy_09fa367ed826_50 true (fun _ => some true) = true := by decide
example : remedy_09fa367ed826_50 false (fun _ => some true) = false := by decide
example : remedy_09fa367ed826_50 true (fun _ => some false) = false := by decide
example : remedy_09fa367ed826_50 true (fun _ => none) = false := by decide

end LocalLaw.Supplement
