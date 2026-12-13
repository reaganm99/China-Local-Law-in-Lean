import Std

/- 《珠海市社会保险基金监督条例》
珠海市人民代表大会常务委员会 · 索引公布日 2012-09-17
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市社会保险基金监督条例»

/- 原文
第二条　本条例所称社会保险基金包括基本养老保险基金、基本医疗保险基金、失业保险基金、工伤保险基金、生育保险基金等。
-/

/- 社会保险基金列举项中的失业与工伤保险。失业保险基金与工伤保险基金均属于条文所称社会保险基金 -/
def unemploymentOrInjuryFundIncludedRule (unemploymentFund injuryFund : Bool) : Bool :=
  unemploymentFund || injuryFund
theorem unemploymentOrInjuryFundIncluded : unemploymentOrInjuryFundIncludedRule true false = true := by decide
example : unemploymentOrInjuryFundIncludedRule true false = true := by decide
example : unemploymentOrInjuryFundIncludedRule false false = false := by decide

/- 原文
第五条　社会保险基金的管理和监督实行公开原则。
-/

/- 公开原则的适用事项。社会保险基金管理和监督均适用公开原则 -/
def fundSupervisionSubjectToOpennessRule (fundManagement fundSupervision : Bool) : Bool :=
  fundManagement || fundSupervision
theorem fundSupervisionSubjectToOpenness : fundSupervisionSubjectToOpennessRule false true = true := by decide
example : fundSupervisionSubjectToOpennessRule false true = true := by decide
example : fundSupervisionSubjectToOpennessRule false false = false := by decide

/- 原文
第十六条　市人民代表大会常务委员会听取和审议市人民政府对社会保险基金的收支、管理、投资运营以及监督检查情况的专项工作报告，组织有关执法检查等，依法行使监督职权。
-/

/- 专项工作报告的听取和审议。市人大常委会听取并审议市政府就社会保险基金事项提交的专项工作报告 -/
def cityFundReportForStandingCommitteeRule (fromMunicipalGovernment specialReportOnFund : Bool) : Bool :=
  fromMunicipalGovernment && specialReportOnFund
theorem cityFundReportForStandingCommittee : cityFundReportForStandingCommitteeRule true true = true := by decide
example : cityFundReportForStandingCommitteeRule true true = true := by decide
example : cityFundReportForStandingCommitteeRule false true = false := by decide

/- 原文
第二十一条　市人民政府及其部门、单位挪用社会保险基金的，按照《中华人民共和国社会保险法》、《社会保险费征缴暂行条例》的有关规定处罚。
-/

/- 市政府及其部门、单位挪用基金的处罚衔接。所列机关或单位挪用社会保险基金触发引用法律和行政法规的处罚规定 -/
def fundDiversionTriggersReferencedPenaltiesRule (coveredMunicipalEntity divertedFund : Bool) : Bool :=
  coveredMunicipalEntity && divertedFund
theorem fundDiversionTriggersReferencedPenalties : fundDiversionTriggersReferencedPenaltiesRule true true = true := by decide
example : fundDiversionTriggersReferencedPenaltiesRule true true = true := by decide
example : fundDiversionTriggersReferencedPenaltiesRule true false = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市社会保险基金监督条例»
