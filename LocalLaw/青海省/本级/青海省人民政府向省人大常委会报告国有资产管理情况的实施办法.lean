import Std

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
青海省人民代表大会常务委员会 · 索引公布日 2018-11-28，施行日 2018-11-28
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
-/

namespace LocalLaw.«青海省».«本级».«青海省人民政府向省人大常委会报告国有资产管理情况的实施办法»

/- 原文
第七条　国有资产报告数据以年度会计核算与统计为基础，纳入年度报告的数据和信息，必须确保完整、真实、可靠、可核查。各类国有资产基础数据收集布置工作按照国有资产监管体制执行。
-/

/- 纳入年度报告的数据和信息质量。纳入年度报告的数据和信息须完整、真实、可靠、可核查。 -/
def annualReportDataQuality (complete truthful reliable verifiable : Bool) : Prop :=
  complete = true ∧ truthful = true ∧ reliable = true ∧ verifiable = true

theorem annualReportDataIsTrueAndVerifiable (complete truthful reliable verifiable : Bool)
    (h : annualReportDataQuality complete truthful reliable verifiable) :
    truthful = true ∧ verifiable = true :=
  ⟨h.2.1, h.2.2.2⟩

example : annualReportDataQuality true true true true := by
  unfold annualReportDataQuality
  decide

example : ¬ annualReportDataQuality true true true false := by
  unfold annualReportDataQuality
  decide

/- 原文
第二十条　省人大常委会按照监督法等法律法规规定，及时将国有资产管理情况报告及审议意见、省人民政府对审议意见研究处理情况或者执行决议情况的报告，向省人大代表通报并向社会公布（保密法律法规规定不宜公开的内容除外）。审议报告和有关视察、调研等活动，要深入基层和具体项目点，摸清情况、分析问题、提出有针对性的意见建议，可以邀请部分省人大代表参加，并广泛听取各方面意见，回应社会关切。
-/

/- 报告及审议意见等材料的通报和公布。属该款范围的材料应及时向省人大代表通报并向社会公布，保密法律法规规定不宜公开的内容适用例外。 -/
def disclosureObligation (covered exempt : Bool) : Prop :=
  covered = true ∧ exempt = false

def disclosureCompliant (covered exempt notified published : Bool) : Prop :=
  disclosureObligation covered exempt → notified = true ∧ published = true

theorem coveredMaterialRequiresBothDisclosures (notified published : Bool) :
    disclosureCompliant true false notified published ↔ notified = true ∧ published = true := by
  simp [disclosureCompliant, disclosureObligation]

example : disclosureCompliant true true false false := by
  unfold disclosureCompliant disclosureObligation
  decide

example : ¬ disclosureCompliant true false true false := by
  unfold disclosureCompliant disclosureObligation
  decide

end LocalLaw.«青海省».«本级».«青海省人民政府向省人大常委会报告国有资产管理情况的实施办法»
