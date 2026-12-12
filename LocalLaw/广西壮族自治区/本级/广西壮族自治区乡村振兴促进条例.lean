import Std

/- 《广西壮族自治区乡村振兴促进条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-03-24，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区乡村振兴促进条例»

/- 原文
第七十七条　国土空间规划确定为工业、商业、旅游等经营性用途，且已依法办理土地所有权登记的集体经营性建设用地，土地所有权人可以通过出让、出租等方式交由单位或者个人在一定年限内有偿使用。
-/

/- 第七十七条。建模集体经营性建设用地在规划确定为经营性用途且依法登记时，由所有权人交由单位或者个人定期有偿使用的许可 -/
def art77UseAllowed (collectiveCommercialLand plannedCommercialUse registeredOwnerTitle
    grantedByOwner unitOrIndividual fixedTerm paidUse : Bool) : Bool :=
  collectiveCommercialLand && plannedCommercialUse && registeredOwnerTitle &&
    grantedByOwner && unitOrIndividual && fixedTerm && paidUse

theorem art77_registration_required (land planned owner user term paid : Bool) :
    art77UseAllowed land planned false owner user term paid = false := by
  simp [art77UseAllowed]

example : art77UseAllowed true true true true true true true = true := by decide
example : art77UseAllowed true true true true true true false = false := by decide

/- 原文
第八十一条　各级人民政府应当按照国家和自治区有关规定，实行乡村振兴促进工作年度报告制度。
县级以上人民政府应当向上级人民政府和本级人民代表大会或者其常务委员会报告乡村振兴促进情况，并接受监督。
乡镇人民政府应当向上级人民政府和本级人民代表大会报告乡村振兴促进情况，并接受监督。
-/

/- 第八十一条第二、三款。县级以上政府向上级政府和本级人大或其常委会报告，乡镇政府向上级政府和本级人大报告 -/
def art81ReportRecipients (atLeastCounty upperGovernment ownCongress
    ownStandingCommittee : Bool) : Bool :=
  upperGovernment && (ownCongress || (atLeastCounty && ownStandingCommittee))

theorem art81_standing_committee_route (atLeastCounty upperGovernment : Bool) :
    art81ReportRecipients atLeastCounty upperGovernment false true =
      (upperGovernment && atLeastCounty) := by
  simp [art81ReportRecipients]

example : art81ReportRecipients true true false true = true := by decide
example : art81ReportRecipients false true false true = false := by decide
example : art81ReportRecipients false true true false = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区乡村振兴促进条例»
