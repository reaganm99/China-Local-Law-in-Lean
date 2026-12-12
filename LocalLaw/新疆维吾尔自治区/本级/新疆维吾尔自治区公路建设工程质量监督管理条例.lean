import Std

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-09-19，施行日 2020-09-19
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区公路建设工程质量监督管理条例»

/- 原文
第十条　建设单位应当严格执行合同约定的勘察、设计周期和施工工期。确需调整勘察、设计周期和施工工期的，不得影响工程质量，并应当征得设计、施工单位同意。
-/

/- 公路工程约定周期与工期调整。确需调整且不影响质量，并征得设计、施工单位同意 -/
def scheduleAdjustmentAllowed (necessary harmsQuality designConsent contractorConsent : Bool) : Bool :=
  necessary && !harmsQuality && designConsent && contractorConsent

theorem adjustment_requires_contractor_consent (necessary harmsQuality designConsent : Bool) :
    scheduleAdjustmentAllowed necessary harmsQuality designConsent false = false := by
  simp [scheduleAdjustmentAllowed]

example : scheduleAdjustmentAllowed true false true true = true := by decide
example : scheduleAdjustmentAllowed true true true true = false := by decide

/- 原文
第二十四条　施工单位应当对进入施工现场的建筑材料、设备设施及建筑构配件按照规定进行质量检验；未经检验或者检验不合格的不得使用。
质量检验信息应当予以记录并建档保存。
-/

/- 进场建材、设备设施与构配件的使用限制。未经检验或检验不合格的不得使用 -/
inductive SiteInspection where
  | pending | failed | passed

def clearsSiteInspection (inspection : SiteInspection) : Bool :=
  match inspection with
  | .passed => true
  | _ => false

theorem failed_inspection_bars_use : clearsSiteInspection .failed = false := rfl

example : clearsSiteInspection .passed = true := by decide
example : clearsSiteInspection .pending = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区公路建设工程质量监督管理条例»
