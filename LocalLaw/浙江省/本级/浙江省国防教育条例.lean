import Std

/- 《浙江省国防教育条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
-/

namespace LocalLaw.«浙江省».«本级».«浙江省国防教育条例»

/- 原文
第二十八条　国防教育基地应当向社会免费开放。
未被命名为国防教育基地的其他具有国防教育功能的场所，应当为单位和个人接受国防教育提供便利，对国防教育活动实行免费或者优惠。
-/

/- 教育场所开放及收费。教育基地须向社会免费开放。其他具有教育功能的场所须提供便利，并对教育活动实行免费或优惠 -/
inductive AccessPrice where
  | free
  | discounted
  | standard

def venueAccessCompliant
    (namedBase openToPublic facilitatesEducation : Bool) (price : AccessPrice) : Bool :=
  if namedBase then
    openToPublic && (match price with | .free => true | _ => false)
  else
    facilitatesEducation && (match price with | .standard => false | _ => true)

theorem discountSufficesOnlyAtOtherVenues :
    venueAccessCompliant false true true .discounted = true ∧
    venueAccessCompliant true true true .discounted = false := by
  decide

example : venueAccessCompliant true true false .free = true := by decide
example : venueAccessCompliant false true true .standard = false := by decide
example : venueAccessCompliant false true false .free = false := by decide

/- 原文
第二十九条　国防教育工作应当列入本地区武装工作、创建双拥模范城（县、区）和文明城市等考核内容。
负有国防教育职责的部门应当每年向国防教育委员会报告开展国防教育工作的情况。
-/

/- 负有教育职责部门的年度报告。负有职责的部门每年须向国防教育委员会报告教育工作开展情况。模型按单个年度检查报送对象与内容 -/
def annualReportingCompliant
    (hasEducationDuty filedThisYear sentToCommittee includesActivitySummary : Bool) : Bool :=
  !hasEducationDuty || (filedThisYear && sentToCommittee && includesActivitySummary)

theorem annualReportNeedsRecipientAndActivitySummary :
    annualReportingCompliant true true false true = false ∧
    annualReportingCompliant true true true false = false := by
  decide

example : annualReportingCompliant true true true true = true := by decide
example : annualReportingCompliant true false true true = false := by decide
example : annualReportingCompliant false false false false = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省国防教育条例»
