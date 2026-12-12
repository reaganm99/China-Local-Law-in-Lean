import Std

/- 《常州市住宅物业管理条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
-/

namespace LocalLaw.«江苏省».«常州市».«常州市住宅物业管理条例»

/- 原文
第十三条　筹备组成员人数应当为五至十一人的单数，其中业主成员不少于筹备组成员的百分之六十，并应当符合本条例规定的业主委员会成员任职条件。
-/

/- 筹备组人数和业主成员比例。总人数为五至十一之间的奇数，业主成员至少占百分之六十，且符合所述任职条件 -/
def a13PreparationGroupCompliant (members owners : Nat) (ownersEligible : Bool) : Prop :=
  5 ≤ members ∧ members ≤ 11 ∧ members % 2 = 1 ∧
    owners ≤ members ∧ 5 * owners ≥ 3 * members ∧ ownersEligible = true

theorem nineMemberGroupRequiresSixOwners (owners : Nat) (ownersEligible : Bool)
    (compliant : a13PreparationGroupCompliant 9 owners ownersEligible) :
    6 ≤ owners := by
  obtain ⟨_, _, _, _, minimumShare, _⟩ := compliant
  omega

example : a13PreparationGroupCompliant 5 3 true := by unfold a13PreparationGroupCompliant; decide
example : ¬ a13PreparationGroupCompliant 9 5 true := by unfold a13PreparationGroupCompliant; decide
example : ¬ a13PreparationGroupCompliant 6 4 true := by unfold a13PreparationGroupCompliant; decide
example : ¬ a13PreparationGroupCompliant 5 3 false := by unfold a13PreparationGroupCompliant; decide

/- 原文
第十五条　临时管理规约、管理规约和业主大会议事规则不得违反法律、法规，不得违背公序良俗，不得损害国家利益和社会公共利益，不得规定对部分业主显失公平的内容。
制定临时管理规约、管理规约和业主大会议事规则应当参照市物业管理主管部门提供的示范文本；作出与示范文本不一致的规定，或者规定示范文本之外的内容，应当对相关内容是否符合前款规定进行研究论证。
-/

/- 管理规约和议事规则的研究论证。与示范文本不一致或者规定示范文本之外的内容时，应研究论证相关内容是否符合第一款 -/
def a15SubstantiveReviewRequired
    (deviatesFromModel addsContentOutsideModel : Bool) : Bool :=
  deviatesFromModel || addsContentOutsideModel

theorem deviationAloneRequiresReview (addsContentOutsideModel : Bool) :
    a15SubstantiveReviewRequired true addsContentOutsideModel = true := by
  rfl

example : a15SubstantiveReviewRequired true false = true := by decide
example : a15SubstantiveReviewRequired false true = true := by decide
example : a15SubstantiveReviewRequired false false = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市住宅物业管理条例»
