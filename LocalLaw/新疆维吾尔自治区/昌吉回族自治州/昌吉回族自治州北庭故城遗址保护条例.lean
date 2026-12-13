import Std

/- 《昌吉回族自治州北庭故城遗址保护条例》
昌吉回族自治州人民代表大会 · 索引公布日 2025-04-30，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州北庭故城遗址保护条例»

/- 原文
第十一条　北庭故城遗址保护管理机构应当在北庭故城遗址禁止拍摄的区域设立警示标志。
不得在禁止拍摄的区域进行拍照、拍摄短视频或者直播等活动。
-/

/- 北庭故城遗址保护管理机构在禁止拍摄区域设置警示标志。按区域是否禁止拍摄，检查该区域是否满足本条第一款的警示标志要求。 -/
def warningSignRequirementMet (photographyProhibited signPosted : Bool) : Bool :=
  !photographyProhibited || signPosted

theorem missing_warning_sign_violates_requirement :
    warningSignRequirementMet true false = false := by
  rfl

example : warningSignRequirementMet true true = true := by rfl
example : warningSignRequirementMet true false = false := by rfl
example : warningSignRequirementMet false false = true := by rfl

/- 原文
第十二条　吉木萨尔县人民政府应当定期发布北庭故城遗址鼓励类、限制类、禁止类的经营项目目录，引导北庭故城遗址建设控制地带外各类业态合理布局；对鼓励类经营项目给予相应的政策扶持和资金支持。
-/

/- 鼓励类经营项目的政策扶持与资金支持。对已确定为鼓励类的经营项目，分别检查吉木萨尔县人民政府是否给予相应的政策扶持及资金支持。 -/
def projectSupportRequirementMet (encouraged policySupport fundingSupport : Bool) : Bool :=
  !encouraged || (policySupport && fundingSupport)

theorem encouraged_project_requires_both_forms_of_support (policySupport fundingSupport : Bool) :
    projectSupportRequirementMet true policySupport fundingSupport = true ↔
      policySupport = true ∧ fundingSupport = true := by
  cases policySupport <;> cases fundingSupport <;> decide

example : projectSupportRequirementMet true true true = true := by rfl
example : projectSupportRequirementMet true true false = false := by rfl
example : projectSupportRequirementMet true false true = false := by rfl

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州北庭故城遗址保护条例»
