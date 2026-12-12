import Std

/- 《杭州市建设工程施工安全管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2010-10-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市建设工程施工安全管理条例»

/- 原文
第二条　杭州市行政区域范围内从事建设工程新建、扩建、改建活动及实施对建设工程施工安全监督管理，应当遵守本条例。
本条例所称建设工程，是指房屋建筑工程、市政基础设施工程、线路管道和设备安装工程及装修工程，但抢险救灾工程和农民自建低层住宅工程除外。
-/

/- 条例的适用范围。在杭州市从事列举工程的新建、扩建、改建或监督管理，排除抢险救灾工程和农民自建低层住宅工程 -/
def constructionInScope (inHangzhou listedProject coveredActivity emergencyWorks
    ruralSelfBuiltLowRise : Bool) : Bool :=
  inHangzhou && listedProject && coveredActivity && !emergencyWorks && !ruralSelfBuiltLowRise

theorem excludedWorksOutsideScope (h p a e r : Bool) (excluded : e = true ∨ r = true) :
    constructionInScope h p a e r = false := by
  rcases excluded with he | hr
  · simp [constructionInScope, he]
  · simp [constructionInScope, hr]

example : constructionInScope true true true false false = true := by decide
example : constructionInScope true true true false true = false := by decide

/- 原文
第九条　合同约定施工期限在一年以内的建设工程，建设单位应当在办理施工许可证前将不低于费用总额百分之五十的安全防护、文明施工措施所需费用先行拨付给施工单位。合同约定施工期限在一年以上（含）的，先行拨付的费用应当不低于费用总额的百分之三十。
-/

/- 建设单位先行拨付的金额。按合同期限是否达到一年区分费额下限，并用交叉相乘比较金额 -/
def advanceAmountSufficient (atLeastOneYear : Bool) (total advanced : Nat) : Prop :=
  (if atLeastOneYear then 30 else 50) * total ≤ 100 * advanced

theorem longContractUsesThirtyPercent (total advanced : Nat) :
    advanceAmountSufficient true total advanced ↔
      30 * total ≤ 100 * advanced := by
  rfl

example : advanceAmountSufficient true 100 30 := by
  unfold advanceAmountSufficient
  decide
example : ¬ advanceAmountSufficient false 100 49 := by
  unfold advanceAmountSufficient
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市建设工程施工安全管理条例»
