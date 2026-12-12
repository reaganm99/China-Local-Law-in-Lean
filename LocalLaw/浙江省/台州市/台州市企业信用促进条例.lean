import Std

/- 《台州市企业信用促进条例》
台州市人民代表大会常务委员会 · 索引公布日 2020-04-02，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
-/

namespace LocalLaw.«浙江省».«台州市».«台州市企业信用促进条例»

/- 原文
第二十条　各级国家机关实施财政性资金和项目支持，应当在同等条件下优先选择信用较好的企业。限制被列入严重失信名单的企业享受财政资金补助等政策扶持。
-/

/- 财政性资金和项目支持。各级国家机关在同等条件下优先选择信用较好的企业，对列入严重失信名单的企业适用政策扶持限制 -/
def fiscalSupportCreditEffects (stateOrgan fiscalSupport equalConditions betterCredit
    seriouslyDiscredited : Bool) : Bool × Bool :=
  (stateOrgan && fiscalSupport && equalConditions && betterCredit,
    stateOrgan && fiscalSupport && seriouslyDiscredited)

theorem listedEnterpriseFacesSupportRestriction (equalConditions betterCredit : Bool) :
    (fiscalSupportCreditEffects true true equalConditions betterCredit true).2 =
      true := rfl

example : fiscalSupportCreditEffects true true true true false = (true, false) := rfl
example : fiscalSupportCreditEffects true true false true true = (false, true) := rfl

/- 原文
第二十一条　各级国家机关、群团组织和事业单位进行政府采购活动，应当在同等条件下优先选择信用较好的企业提供的货物、工程和服务，依法限制被列入严重失信名单的企业参加政府采购活动。
-/

/- 政府采购中的信用择优和限制。各级国家机关、群团组织和事业单位在政府采购中，同等条件下优先选择信用较好的企业所供标的，并依法限制严重失信名单企业参与 -/
def procurementCreditEffects (coveredPurchaser governmentProcurement equalConditions
    betterCredit seriouslyDiscredited : Bool) : Bool × Bool :=
  (coveredPurchaser && governmentProcurement && equalConditions && betterCredit,
    coveredPurchaser && governmentProcurement && seriouslyDiscredited)

theorem procurementPreferenceRequiresBoth (equalConditions betterCredit listed : Bool) :
    (procurementCreditEffects true true equalConditions betterCredit listed).1 = true ↔
      equalConditions = true ∧ betterCredit = true := by
  simp [procurementCreditEffects]

example : procurementCreditEffects true true true true false = (true, false) := rfl
example : procurementCreditEffects true true true false true = (false, true) := rfl
example : procurementCreditEffects true false true true true = (false, false) := rfl

end LocalLaw.«浙江省».«台州市».«台州市企业信用促进条例»
