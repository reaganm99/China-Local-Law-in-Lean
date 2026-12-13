import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第二十三条（节选）　……保管单位应当按照规定的标准……
保管主体与标准的转引
仅核对本条所指保管单位的审查依据是否为规定标准、该标准下是否有肯定结论。标准标识与结论由外部提供。
-/
-- 编号仅用于比对同一依据。none 表示没有提供记录，false 仅表示未证成。
def check_23c078f79e1b_23 (custodian : Bool) (prescribedStandard : Nat) (basis : Option Nat) (finding : Option Bool) : Bool :=
  (custodian) && ((basis == some prescribedStandard) && (finding == some true))

theorem rule_23c078f79e1b_23 (custodian : Bool) (prescribedStandard : Nat) (basis : Option Nat) (finding : Option Bool) :
    check_23c078f79e1b_23 custodian prescribedStandard basis finding = true ↔
      (custodian = true) ∧ basis = some prescribedStandard ∧ finding = some true := by
  simp [check_23c078f79e1b_23]
example : check_23c078f79e1b_23 true 3 (some 3) (some true) = true := by decide
example : check_23c078f79e1b_23 true 3 (some 4) (some true) = false := by decide
example : check_23c078f79e1b_23 true 3 none (some true) = false := by decide
example : check_23c078f79e1b_23 true 3 (some 3) none = false := by decide
example : check_23c078f79e1b_23 true 3 (some 3) (some false) = false := by decide
example : check_23c078f79e1b_23 false 3 (some 3) (some true) = false := by decide

end LocalLaw.Supplement
