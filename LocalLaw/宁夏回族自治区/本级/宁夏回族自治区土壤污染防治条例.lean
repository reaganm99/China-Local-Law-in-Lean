import Std

/- 《宁夏回族自治区土壤污染防治条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区土壤污染防治条例»

/- 原文
第十二条　自治区人民政府对国家土壤污染风险管控标准中未作规定的项目，可以制定地方土壤污染风险管控标准；对国家土壤污染风险管控标准中已作规定的项目，可以制定严于国家土壤污染风险管控标准的地方土壤污染风险管控标准，并予以公布。
-/

/- 自治区人民政府制定地方土壤污染风险管控标准的条件。国家标准未规定的项目可以制定地方标准，已有国家标准的项目须采用更严格的地方标准并予以公布。 -/
def localSoilStandardCompliant (nationallyRegulated stricterThanNational published : Bool) :
    Bool :=
  !nationallyRegulated || (stricterThanNational && published)

theorem existingNationalStandardRequiresStricterPublishedStandard
    {regulated stricter published : Bool} (national : regulated = true)
    (h : localSoilStandardCompliant regulated stricter published = true) :
    stricter = true ∧ published = true := by
  simpa [localSoilStandardCompliant, national, Bool.and_eq_true] using h

example : localSoilStandardCompliant true true true = true := by decide
example : localSoilStandardCompliant true true false = false := by decide
example : localSoilStandardCompliant true false true = false := by decide
example : localSoilStandardCompliant false false true = true := by decide

/- 原文
第十五条　各类涉及土地利用的规划和可能造成土壤污染的建设项目，应当依法进行环境影响评价。环境影响评价文件应当包括对土壤可能造成的不良影响以及应当采取的相应预防措施等内容。
-/

/- 土地利用规划与可能造成土壤污染的建设项目的环境影响评价。两类情形均须依法进行环境影响评价，文件应载明土壤可能受到的不良影响和相应预防措施等内容。 -/
def soilAssessmentCompliant (landUsePlan possiblyPollutingConstruction lawfulAssessment
    describesSoilImpacts describesPrevention : Bool) : Bool :=
  !(landUsePlan || possiblyPollutingConstruction) ||
    (lawfulAssessment && describesSoilImpacts && describesPrevention)

theorem triggeredAssessmentRequiresBothSoilDisclosures
    {plan construction assessed impacts prevention : Bool}
    (trigger : (plan || construction) = true)
    (h : soilAssessmentCompliant plan construction assessed impacts prevention = true) :
    assessed = true ∧ impacts = true ∧ prevention = true := by
  unfold soilAssessmentCompliant at h
  rw [trigger] at h
  simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : soilAssessmentCompliant true false true true true = true := by decide
example : soilAssessmentCompliant false true true true false = false := by decide
example : soilAssessmentCompliant false true false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区土壤污染防治条例»
