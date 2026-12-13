import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三十一条（节选）　各级军事领导指挥机关和基层人民武装部应当按照……的规定……
机关范围与所引规定
分别核对所列两类机构。对任一机构的单独审查，须使用本条所指的规定。依据编号和审查结果均由外部认定。
-/
-- 编号仅用于比对同一依据。none 表示没有提供记录，false 仅表示未证成。
def check_7b8bcce6671f_31 (commandBody grassrootsOffice : Bool) (citedProvision : Nat) (basis : Option Nat) (finding : Option Bool) : Bool :=
  (commandBody || grassrootsOffice) && ((basis == some citedProvision) && (finding == some true))

theorem rule_7b8bcce6671f_31 (commandBody grassrootsOffice : Bool) (citedProvision : Nat) (basis : Option Nat) (finding : Option Bool) :
    check_7b8bcce6671f_31 commandBody grassrootsOffice citedProvision basis finding = true ↔
      (commandBody = true ∨ grassrootsOffice = true) ∧ basis = some citedProvision ∧ finding = some true := by
  simp [check_7b8bcce6671f_31]
example : check_7b8bcce6671f_31 true false 3 (some 3) (some true) = true := by decide
example : check_7b8bcce6671f_31 true false 3 (some 4) (some true) = false := by decide
example : check_7b8bcce6671f_31 true false 3 none (some true) = false := by decide
example : check_7b8bcce6671f_31 true false 3 (some 3) none = false := by decide
example : check_7b8bcce6671f_31 true false 3 (some 3) (some false) = false := by decide
example : check_7b8bcce6671f_31 false false 3 (some 3) (some true) = false := by decide
example : check_7b8bcce6671f_31 false true 3 (some 3) (some true) = true := by decide

end LocalLaw.Supplement
