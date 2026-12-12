import Std

/- 《扬州市大运河文化遗产保护条例》
扬州市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-06-22
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市大运河文化遗产保护条例»

/- 原文
第十五条　大运河文化遗产保护实行专家咨询制度，具体办法由市文化广电和旅游（文物）部门制定，报市人民政府批准后实施。
编制和调整保护名录，开展建设项目遗产影响评估，以及决定涉及大运河文化遗产的其他重要事项，应当征求专家意见。
-/

/- 第二款专家咨询事项。编制或调整保护名录、建设项目遗产影响评估、其他涉及大运河文化遗产的重要决定均须征求专家意见。 -/
def expertOpinionRequired
    (listsPreparedOrRevised heritageAssessment otherImportantDecision : Bool) : Bool :=
  listsPreparedOrRevised || heritageAssessment || otherImportantDecision

theorem assessment_requires_expert_opinion (listsPreparedOrRevised otherImportantDecision : Bool) :
    expertOpinionRequired listsPreparedOrRevised true otherImportantDecision = true := by
  cases listsPreparedOrRevised <;> cases otherImportantDecision <;> decide

example : expertOpinionRequired false false true = true := by decide
example : expertOpinionRequired false false false = false := by decide

/- 原文
第二十三条　市、县（市、区）人民政府应当统筹推进大运河非物质文化遗产保护，设立文化生态保护区，对非物质文化遗产资源丰富和代表性项目集中、形式和内涵完整、自然生态和人文环境较好的大运河沿线村镇、街区或者特定区域实行整体保护。
-/

/- 大运河沿线区域整体保护。沿线村镇、街区或特定区域须同时具备资源丰富、代表性项目集中、形式和内涵完整以及自然生态和人文环境较好的条件。 -/
def wholeAreaProtectionRequired
    (qualifyingCanalArea abundantResources concentratedProjects
      intactFormAndContent favorableNaturalAndHumanEnvironment : Bool) : Bool :=
  qualifyingCanalArea && abundantResources && concentratedProjects &&
    intactFormAndContent && favorableNaturalAndHumanEnvironment

theorem whole_area_protection_requires_representative_project_concentration
    (qualifyingCanalArea abundantResources intactFormAndContent favorableEnvironment : Bool) :
    wholeAreaProtectionRequired qualifyingCanalArea abundantResources false
      intactFormAndContent favorableEnvironment = false := by
  simp [wholeAreaProtectionRequired]

example : wholeAreaProtectionRequired true true true true true = true := by decide
example : wholeAreaProtectionRequired true true true true false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市大运河文化遗产保护条例»
