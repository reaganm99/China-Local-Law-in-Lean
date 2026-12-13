import Std

/- 《浙江天目山国家级自然保护区条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-08-02，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
-/

namespace LocalLaw.«浙江省».«杭州市».«浙江天目山国家级自然保护区条例»

/- 原文
第三十一条　任何单位和个人都有权劝阻、制止和举报破坏天目山保护区内生态环境、自然资源和人文资源的违法行为，保护区管理机构和有关部门应当及时处理举报事项，并对举报人信息予以严格保密。
-/

/- 保护区违法行为举报处理。对损害保护区列明资源的违法行为进行举报后，处理机关有及时处理和严格保密两项义务。 -/
def qualifyingReserveReport (reported unlawful inReserve harmsListedResource : Bool) : Bool :=
  reported && unlawful && inReserve && harmsListedResource

def reserveReportDutiesMet (qualifyingReport handledPromptly keptConfidential : Bool) : Bool :=
  !qualifyingReport || (handledPromptly && keptConfidential)

theorem timelyHandlingWithoutConfidentialityFails :
    reserveReportDutiesMet (qualifyingReserveReport true true true true) true false = false := by decide

example : reserveReportDutiesMet (qualifyingReserveReport true true true true) true true = true := by decide
example : reserveReportDutiesMet (qualifyingReserveReport true true true true) false true = false := by decide

/- 原文
第三十五条　保护区管理机构发现违反本条例的行为，无权处理的，应当及时移送有权处理单位。有关单位应当依法及时处理并将处理情况反馈至保护区管理机构。
-/

/- 保护区管理机构移送及接收单位反馈。管理机构发现违规且无处理权限时及时移送有权单位，接收单位须依法及时处理并反馈。 -/
def reserveReferralTriggered (violationFound managementHasAuthority : Bool) : Bool :=
  violationFound && !managementHasAuthority

def reserveReferralDutiesMet
    (triggered timelyReferralToCompetentUnit timelyLawfulDisposition feedback : Bool) : Bool :=
  !triggered || (timelyReferralToCompetentUnit && timelyLawfulDisposition && feedback)

theorem transferAndDispositionWithoutFeedbackFail :
    reserveReferralDutiesMet (reserveReferralTriggered true false) true true false = false := by decide

example : reserveReferralDutiesMet (reserveReferralTriggered true false) true true true = true := by decide
example : reserveReferralDutiesMet (reserveReferralTriggered true false) false true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«浙江天目山国家级自然保护区条例»


/- 《浙江天目山国家级自然保护区条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-08-02，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
-/

namespace LocalLaw.«浙江省».«杭州市».«浙江天目山国家级自然保护区条例».Extra3

/- 原文
第三条　天目山保护区是国家级森林和野生动物类型自然保护区、世界生物圈保护区，位于杭州市临安区境内。天目山保护区的具体范围和界线以国家批准的天目山保护区规划为准。
-/

/- 具体范围和界线。保护区位于临安区，具体界线以国家批准的规划为准。 -/
def officialReserveBoundary3 (inLinan withinPlan approvedNationally : Bool) : Bool := inLinan && withinPlan && approvedNationally
theorem officialReserveBoundary3Positive : officialReserveBoundary3 true true true = true := rfl
example : officialReserveBoundary3 true true true = true := rfl
example : officialReserveBoundary3 true true false = false := rfl

/- 原文
第二十一条　禁止在天目山保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动，法律、行政法规另有规定的除外。
禁止或者限制在天目山保护区内引入外来物种、营造单一纯林、过量施洒农药等人为干扰、威胁野生动物生息繁衍的行为。
-/

/- 第一款。保护区内第一款所列活动禁止实施，法律或行政法规另有规定的除外。 -/
def reserveActivityProhibited21 (insideReserve coveredFirstParagraphActivity legalException administrativeRegulationException : Bool) : Bool := insideReserve && coveredFirstParagraphActivity && !(legalException || administrativeRegulationException)
theorem reserveActivityProhibited21Positive : reserveActivityProhibited21 true true false false = true := rfl
example : reserveActivityProhibited21 true true false false = true := rfl
example : reserveActivityProhibited21 true true false true = false := rfl

end LocalLaw.«浙江省».«杭州市».«浙江天目山国家级自然保护区条例».Extra3
