import Std

/- 《扬州市优化营商环境条例》
扬州市人民代表大会常务委员会 · 索引公布日 2024-12-12，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市优化营商环境条例»

/- 原文
第二十条　市、县（市、区）人民政府和有关部门应当建立完善惠企政策直达机制，动态梳理、及时公布、精准推送各类惠企政策。
优化惠企政策兑现流程，符合条件的企业免予申报、直接享受惠企政策；确需企业提出申请的惠企政策，应当合理设置并公开申请条件，简化申报手续，实现一次申报、全程网办、快速兑现。
-/

/- 第二十条第二款。区分惠企政策免申报兑现与依申请办理，对后者核对申请条件公开及办理流程。 -/
def enterprisePolicyDelivery (eligible applicationRequired conditionReasonable conditionPublished
    simplified singleFiling onlineThroughout promptPayment : Bool) : Bool :=
  if applicationRequired then
    conditionReasonable && conditionPublished && simplified && singleFiling &&
      onlineThroughout && promptPayment
  else eligible

theorem enterprisePolicyDeliveryCases (eligible reasonable published simplified single online prompt : Bool) :
    enterprisePolicyDelivery eligible false reasonable published simplified single online prompt = eligible ∧
    enterprisePolicyDelivery eligible true reasonable false simplified single online prompt = false := by
  simp [enterprisePolicyDelivery]

example : enterprisePolicyDelivery true false false false false false false false = true := by decide
example : enterprisePolicyDelivery true true true true true true false true = false := by decide

/- 原文
第二十九条　政务服务事项应当按照国家和省有关规定纳入一体化政务服务平台办理，实行“一网通办”，法律、法规另有规定的除外。
有多个办理渠道的政务服务事项，市场主体有权自主选择，除法律、法规另有规定外，不得限定办理渠道。
推动“高效办成一件事”，编制事项办理标准化工作规程和办事指南，线下设置综合受理窗口，线上依托政务服务平台设置网上办事入口。
-/

/- 第二十九条第二款。核对多渠道政务服务中限定办理渠道的禁止范围。 -/
def channelRestrictionViolatesRule (channels : Nat) (statutoryException restrictsChoice : Bool) : Bool :=
  decide (2 ≤ channels) && !statutoryException && restrictsChoice

theorem channelRestrictionRequiresException (channels : Nat) (multiple : 2 ≤ channels) :
    channelRestrictionViolatesRule channels false true = true ∧
    channelRestrictionViolatesRule channels true true = false := by
  simp [channelRestrictionViolatesRule, multiple]

example : channelRestrictionViolatesRule 2 false true = true := by decide
example : channelRestrictionViolatesRule 3 true true = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市优化营商环境条例»


/- 《扬州市优化营商环境条例》
扬州市人民代表大会常务委员会 · 索引公布日 2024-12-12，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市优化营商环境条例».Extra9

/- 原文
第九条　规范招商引资行为，积极构建高水平招商引资新模式，建设公开透明的咨询对接平台，打造“投资好地方”招商引资品牌。
-/

/- 招商引资建设职责。本条要求规范招商行为、构建招商新模式、建设公开透明的咨询对接平台及打造指定品牌。 -/
def investmentPromotionDutiesMet (regulatedConduct newModel consultationPlatform
    publicPlatform transparentPlatform designatedBrand : Bool) : Bool :=
  regulatedConduct && newModel && consultationPlatform && publicPlatform &&
    transparentPlatform && designatedBrand

theorem investmentPlatformMustBeTransparent :
    investmentPromotionDutiesMet true true true true false true = false := rfl

example : investmentPromotionDutiesMet true true true true true true = true := rfl
example : investmentPromotionDutiesMet true true true true true false = false := rfl

end LocalLaw.«江苏省».«扬州市».«扬州市优化营商环境条例».Extra9
