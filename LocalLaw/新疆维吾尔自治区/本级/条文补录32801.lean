import Std

/- 按地方文本的完整单句分别翻译。补选使用经核实的选区标识。志愿者注册按当事人的申请和相应批准核对。
   服务项目只核对列举项，未列项目仍可属于公益服务。经费只判别来源，不据此判断管理、支出和其他合法性。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第十二条（节选）　志愿者向志愿者组织提出申请，经志愿者组织批准，成为注册志愿者。
志愿者申请及组织批准
-/
def registered_141abe6d9494_12 (volunteer appliedTo approvedBy : Nat)
    (application approval : Nat → Nat → Bool) : Bool :=
  decide (appliedTo = approvedBy ∧ application volunteer appliedTo = true ∧ approval volunteer approvedBy = true)
theorem rule_141abe6d9494_12 (v a b : Nat) (x y : Nat → Nat → Bool) (h : a ≠ b) :
    registered_141abe6d9494_12 v a b x y = false := by simp [registered_141abe6d9494_12, h]
example : registered_141abe6d9494_12 1 7 7 (fun _ _ => true) (fun _ _ => true) = true := by decide
example : registered_141abe6d9494_12 1 7 7 (fun _ _ => true) (fun _ _ => false) = false := by decide
example : registered_141abe6d9494_12 1 7 7 (fun _ _ => false) (fun _ _ => true) = false := by decide

end LocalLaw.Supplement
