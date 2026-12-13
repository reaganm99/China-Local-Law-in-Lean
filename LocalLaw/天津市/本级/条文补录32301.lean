import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第四十一条（节选）　尚不构成犯罪的，依法给予治安管理处罚
明示责任条件和处理类别
-/
def remedy_90dd59f693af_41 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some false ∧ fact "治安管理处罚记录" = some true ∧ fact "治安管理处罚有法律依据" = some true)
theorem rule_90dd59f693af_41 (branch : Bool) (fact : String → Option Bool) :
    remedy_90dd59f693af_41 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some false ∧ fact "治安管理处罚记录" = some true ∧ fact "治安管理处罚有法律依据" = some true := by simp [remedy_90dd59f693af_41]
example : remedy_90dd59f693af_41 true (fun f => some (!(f == "构成犯罪"))) = true := by decide
example : remedy_90dd59f693af_41 false (fun f => some (!(f == "构成犯罪"))) = false := by decide
example : remedy_90dd59f693af_41 true (fun _ => some true) = false := by decide
example : remedy_90dd59f693af_41 true (fun _ => none) = false := by decide
example : remedy_90dd59f693af_41 true (fun name => if name == "治安管理处罚有法律依据" then none else (fun f => some (!(f == "构成犯罪"))) name) = false := by decide

end LocalLaw.Supplement
