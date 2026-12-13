import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十七条（节选）　从事动物实验应当根据应用目的，……
应用目的与审查依据
只核对本条首句的适用事项及审查记录所据目的。其他目的的结论不能替代本案结论，具体选用条件及后句另核。
-/
-- 编号仅用于比对同一依据。none 表示没有提供记录，false 仅表示未证成。
def check_2128ffcf33db_17 (coveredActivity : Bool) (applicationPurpose : Nat) (basis : Option Nat) (finding : Option Bool) : Bool :=
  (coveredActivity) && ((basis == some applicationPurpose) && (finding == some true))

theorem rule_2128ffcf33db_17 (coveredActivity : Bool) (applicationPurpose : Nat) (basis : Option Nat) (finding : Option Bool) :
    check_2128ffcf33db_17 coveredActivity applicationPurpose basis finding = true ↔
      (coveredActivity = true) ∧ basis = some applicationPurpose ∧ finding = some true := by
  simp [check_2128ffcf33db_17]
example : check_2128ffcf33db_17 true 3 (some 3) (some true) = true := by decide
example : check_2128ffcf33db_17 true 3 (some 4) (some true) = false := by decide
example : check_2128ffcf33db_17 true 3 none (some true) = false := by decide
example : check_2128ffcf33db_17 true 3 (some 3) none = false := by decide
example : check_2128ffcf33db_17 true 3 (some 3) (some false) = false := by decide
example : check_2128ffcf33db_17 false 3 (some 3) (some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十二条（节选）　实验动物的预防免疫，应当结合实验动物的特殊要求办理。
特殊要求的对应审查
只核对该事项是否考虑了本案相应的特殊要求。要求标识及是否已考虑的结论为外部事实，不判断专业方法或结果。
-/
-- 编号仅用于比对同一依据。none 表示没有提供记录，false 仅表示未证成。
def check_2128ffcf33db_22 (prevention : Bool) (specificRequirement : Nat) (basis : Option Nat) (finding : Option Bool) : Bool :=
  (prevention) && ((basis == some specificRequirement) && (finding == some true))

theorem rule_2128ffcf33db_22 (prevention : Bool) (specificRequirement : Nat) (basis : Option Nat) (finding : Option Bool) :
    check_2128ffcf33db_22 prevention specificRequirement basis finding = true ↔
      (prevention = true) ∧ basis = some specificRequirement ∧ finding = some true := by
  simp [check_2128ffcf33db_22]
example : check_2128ffcf33db_22 true 3 (some 3) (some true) = true := by decide
example : check_2128ffcf33db_22 true 3 (some 4) (some true) = false := by decide
example : check_2128ffcf33db_22 true 3 none (some true) = false := by decide
example : check_2128ffcf33db_22 true 3 (some 3) none = false := by decide
example : check_2128ffcf33db_22 true 3 (some 3) (some false) = false := by decide
example : check_2128ffcf33db_22 false 3 (some 3) (some true) = false := by decide

end LocalLaw.Supplement
