import Std

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
-/

namespace LocalLaw.«山西省».«本级».«山西省各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第三条　本条例所称规范性文件，是指本省行政区域内有关国家机关依照法定权限和程序制定的，涉及公民、法人和其他组织权利、义务，具有普遍约束力，可以反复适用的文件。
制定机关内部的工作制度、机构编制、工作分工、任务分解、人事任免、奖惩、请示、报告等不具有普遍约束力的文件，不属于本条例所称的规范性文件。
-/

/- 规范性文件的认定。模型分别记录本省有关国家机关制定、法定权限与程序、涉及权利义务、普遍约束力及反复适用。 -/
def normativeDocument
    (regionalAuthority lawfulAuthority lawfulProcedure affectsRightsOrDuties
      generallyBinding repeatedlyApplicable : Bool) : Bool :=
  regionalAuthority && lawfulAuthority && lawfulProcedure && affectsRightsOrDuties &&
    generallyBinding && repeatedlyApplicable

theorem lacksGeneralBinding_excluded
    (regionalAuthority lawfulAuthority lawfulProcedure affectsRightsOrDuties
      repeatedlyApplicable : Bool) :
    normativeDocument regionalAuthority lawfulAuthority lawfulProcedure
      affectsRightsOrDuties false repeatedlyApplicable = false := by
  simp [normativeDocument]

example : normativeDocument true true true true true true = true := by decide
example : normativeDocument true true true true true false = false := by decide

/- 原文
第三十五条　经审查认为，规范性文件存在本条例第二十二条、第二十三条所列情形，需要予以纠正的，备案审查工作机构在提出书面审查意见前，可以与制定机关沟通，要求制定机关及时修改或者废止。制定机关同意对规范性文件进行修改或者废止，并书面提出明确处理计划和时限的，审查中止。
-/

/- 沟通纠正阶段的审查中止。在本条的沟通纠正阶段，制定机关同意修改或废止，并书面提出明确处理计划和时限，审查中止。 -/
def suspensionUnderArticle35
    (agreesToAmend agreesToRepeal writtenClearPlan writtenDeadline : Bool) : Bool :=
  (agreesToAmend || agreesToRepeal) && writtenClearPlan && writtenDeadline

theorem noWrittenPlan_noSuspension
    (agreesToAmend agreesToRepeal writtenDeadline : Bool) :
    suspensionUnderArticle35 agreesToAmend agreesToRepeal false writtenDeadline = false := by
  simp [suspensionUnderArticle35]

example : suspensionUnderArticle35 false true true true = true := by decide
example : suspensionUnderArticle35 true false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省各级人民代表大会常务委员会规范性文件备案审查条例»
