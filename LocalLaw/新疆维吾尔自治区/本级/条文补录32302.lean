import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第二十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任
明示责任条件和处理类别
-/
def remedy_53433dbe71d5_23 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_53433dbe71d5_23 (branch : Bool) (fact : String → Option Bool) :
    remedy_53433dbe71d5_23 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_53433dbe71d5_23]
example : remedy_53433dbe71d5_23 true (fun _ => some true) = true := by decide
example : remedy_53433dbe71d5_23 false (fun _ => some true) = false := by decide
example : remedy_53433dbe71d5_23 true (fun _ => some false) = false := by decide
example : remedy_53433dbe71d5_23 true (fun _ => none) = false := by decide
example : remedy_53433dbe71d5_23 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任
明示责任条件和处理类别
-/
def remedy_b385f943b587_19 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_b385f943b587_19 (branch : Bool) (fact : String → Option Bool) :
    remedy_b385f943b587_19 branch fact = true ↔ branch = true ∧ fact "构成犯罪" = some true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_b385f943b587_19]
example : remedy_b385f943b587_19 true (fun _ => some true) = true := by decide
example : remedy_b385f943b587_19 false (fun _ => some true) = false := by decide
example : remedy_b385f943b587_19 true (fun _ => some false) = false := by decide
example : remedy_b385f943b587_19 true (fun _ => none) = false := by decide
example : remedy_b385f943b587_19 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
