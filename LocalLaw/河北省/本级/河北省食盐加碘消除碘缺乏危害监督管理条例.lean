import Std

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
-/

namespace LocalLaw.«河北省».«本级».«河北省食盐加碘消除碘缺乏危害监督管理条例»

/- 原文
第二十一条　碘盐批发企业、碘盐零售单位和个人，在缺碘地区批发、零售非碘盐或者不合格碘盐的，由县级以上供销合作社没收其经营的全部盐产品和违法所得，可以并处该盐产品价值三倍以下的罚款。
-/

/- 行政处罚。对缺碘地区符合规定的销售违法行为，县级以上供销合作社没收全部经营盐产品和违法所得，可并处不超过盐产品价值三倍的罚款。 -/
def saltConfiscation (eligibleSeller iodineDeficientRegion wholesaleOrRetail unlawfulSalt countyOrAboveCooperative : Bool) : Bool :=
  eligibleSeller && iodineDeficientRegion && wholesaleOrRetail && unlawfulSalt && countyOrAboveCooperative

def saltFineAllowed (confiscationApplies : Bool) (fine saltValue : Nat) : Prop :=
  confiscationApplies = true ∧ fine ≤ 3 * saltValue

theorem fine_le_triple_salt_value (applies : Bool) (fine value : Nat)
    (h : saltFineAllowed applies fine value) : fine ≤ 3 * value :=
  h.2

example : saltFineAllowed (saltConfiscation true true true true true) 300 100 := by
  unfold saltFineAllowed saltConfiscation
  decide
example : ¬ saltFineAllowed (saltConfiscation true true true true true) 301 100 := by
  unfold saltFineAllowed saltConfiscation
  decide
example : ¬ saltFineAllowed (saltConfiscation true false true true true) 100 100 := by
  unfold saltFineAllowed saltConfiscation
  decide

/- 原文
第二十四条　当事人对依照本条例作出的行政处罚决定不服的，可以按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定申请复议或者提起行政诉讼。逾期不申请复议、不起诉又不履行处罚决定的，由作出处罚的机关申请人民法院强制执行。
-/

/- 行政救济和执行。条例项下处罚逾期未申请复议、未起诉且未履行的，由作出处罚的机关申请法院强制执行。 -/
def saltEnforcementApplies (underRegulation deadlinePassed reviewFiled suitFiled complied : Bool) : Bool :=
  underRegulation && deadlinePassed && !reviewFiled && !suitFiled && !complied

theorem review_or_suit_blocks_salt_enforcement (reviewFiled suitFiled : Bool)
    (h : reviewFiled || suitFiled) :
    saltEnforcementApplies true true reviewFiled suitFiled false = false := by
  cases reviewFiled <;> cases suitFiled <;> simp_all [saltEnforcementApplies]

example : saltEnforcementApplies true true false false false = true := by decide
example : saltEnforcementApplies true true false true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省食盐加碘消除碘缺乏危害监督管理条例»
