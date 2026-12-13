import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十九条（节选）　造成损失的，依法承担赔偿责任
明示责任条件和处理类别
-/
def remedy_546193f402a3_39 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "造成损失" = some true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true)
theorem rule_546193f402a3_39 (branch : Bool) (fact : String → Option Bool) :
    remedy_546193f402a3_39 branch fact = true ↔ branch = true ∧ fact "造成损失" = some true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true := by simp [remedy_546193f402a3_39]
example : remedy_546193f402a3_39 true (fun _ => some true) = true := by decide
example : remedy_546193f402a3_39 false (fun _ => some true) = false := by decide
example : remedy_546193f402a3_39 true (fun _ => some false) = false := by decide
example : remedy_546193f402a3_39 true (fun _ => none) = false := by decide
example : remedy_546193f402a3_39 true (fun name => if name == "承担赔偿责任有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
