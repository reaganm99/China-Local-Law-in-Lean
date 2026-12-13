import Std

/- 《呼和浩特市旅游管理条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612883c5843c1b
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市旅游管理条例»

/- 原文
第三十三条　旅游经营者在旅游活动中享有下列权利:
(一)拒绝任何单位和个人强行推销的商品、强行安置的人员和设置与旅游经营业务无关的项目的要求，拒绝违规的收费、罚款和摊派;
(二)拒绝向不遵守法律、法规和社会公德，且不听从劝诫的旅游者提供服务;
(三)拒绝旅游行政执法人员未出示证件实施检查;
(四)法律、法规规定的其他权利。
-/

/- 第二项拒绝提供服务。旅游者违反适用规范且不听从劝诫时，旅游经营者可拒绝向其提供服务 -/
def refusalUnderItemTwo (violatesApplicableNorm ignoresAdmonition : Bool) : Bool :=
  violatesApplicableNorm && ignoresAdmonition

theorem refusal_after_unheeded_warning (violatesApplicableNorm : Bool) :
    refusalUnderItemTwo violatesApplicableNorm true = violatesApplicableNorm := by
  cases violatesApplicableNorm <;> rfl

example : refusalUnderItemTwo true true = true := by decide
example : refusalUnderItemTwo true false = false := by decide

/- 原文
第四十一条　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼;逾期既不申请复议，又不提起诉讼，也不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
-/

/- 申请法院强制执行。逾期未申请复议、未提起诉讼且未履行行政处罚决定的，作出处罚决定的机关可以申请法院强制执行 -/
def mayApplyForEnforcement (deadlinePassed reviewFiled lawsuitFiled penaltyPerformed : Bool) :
    Bool :=
  deadlinePassed && !reviewFiled && !lawsuitFiled && !penaltyPerformed

theorem enforcement_after_deadline (deadlinePassed : Bool) :
    mayApplyForEnforcement deadlinePassed false false false = deadlinePassed := by
  cases deadlinePassed <;> rfl

example : mayApplyForEnforcement true false false false = true := by decide
example : mayApplyForEnforcement true false true false = false := by decide
example : mayApplyForEnforcement true false false true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市旅游管理条例»
