import Std

/- 《黑龙江省汉语言文字应用管理条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284cf0080bb4
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省汉语言文字应用管理条例»

/- 原文
第十二条　因公共服务需要，招牌、广告、告示、标志牌等使用外国文字或者少数民族文字时，应当同时使用规范汉字。\
-/

/- 公共服务标牌等。公共服务需要下使用外国文字或少数民族文字时，须并用规范汉字。 -/
def parallelUseRequired (publicService publicSign foreignScript minorityScript : Bool) : Bool :=
  publicService && publicSign && (foreignScript || minorityScript)

theorem minorityScriptTriggersParallelUse (foreignScript : Bool) :
    parallelUseRequired true true foreignScript true = true := by
  cases foreignScript <;> rfl

example : parallelUseRequired true true false true = true := rfl
example : parallelUseRequired false true true false = false := rfl

/- 原文
第十六条　下列情况可以使用方言:\
（一）国家机关的工作人员执行公务时确需使用的;\
（二）戏曲、影视等艺术形式中需要使用的;\
（三）出版、教学、研究中确需使用的。\
-/

/- 国家机关工作人员执行公务使用方言。执行公务且确需使用方言时，国家机关工作人员可以使用方言。 -/
def officialDialectPermitted (stateOrganStaff onOfficialDuty dialectNecessary : Bool) : Bool :=
  stateOrganStaff && onOfficialDuty && dialectNecessary

theorem necessaryOfficialDialectUsePermitted (staff duty necessary : Bool)
    (hStaff : staff = true) (hDuty : duty = true) (hNecessary : necessary = true) :
    officialDialectPermitted staff duty necessary = true := by
  simp [officialDialectPermitted, hStaff, hDuty, hNecessary]

example : officialDialectPermitted true true true = true := rfl
example : officialDialectPermitted true true false = false := rfl

/- 原文
第三十二条　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。\
当事人逾期不申请复议，不提起诉讼，又不履行处罚决定的，由做出处罚决定的机关申请人民法院强制执行。
-/

/- 处罚决定机关申请法院强制执行。当事人逾期未申请复议、未提起诉讼且未履行处罚决定时，由决定机关申请人民法院强制执行。 -/
def agencyAppliesForCourtEnforcement
    (periodExpired reviewRequested litigationFiled penaltyPerformed : Bool) : Bool :=
  periodExpired && !reviewRequested && !litigationFiled && !penaltyPerformed

theorem litigationPrecludesThisEnforcementGround (expired review performed : Bool) :
    agencyAppliesForCourtEnforcement expired review true performed = false := by
  simp [agencyAppliesForCourtEnforcement]

example : agencyAppliesForCourtEnforcement true false false false = true := rfl
example : agencyAppliesForCourtEnforcement true false true false = false := rfl

end LocalLaw.«黑龙江省».«本级».«黑龙江省汉语言文字应用管理条例»
