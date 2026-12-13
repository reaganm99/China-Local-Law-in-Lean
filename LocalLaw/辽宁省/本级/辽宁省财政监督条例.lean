import Std

/- 《辽宁省财政监督条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2006-04-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省财政监督条例»

/- 原文
第十二条　财政部门应当对检查组提交的财政检查报告以及其他有关材料予以复核，并根据不同情况作出处理：
（一）对未发现有财政违法行为的被监督单位或者个人作出检查结论；
（二）对有财政违法行为的被监督单位或者个人依法作出行政处理、处罚决定；
（三）对不属于本部门职权范围的事项依法移送。
-/

/- 财政检查复核后的处理。财政部门复核后，对超出职权范围事项移送；对职权内事项按是否发现财政违法行为分别决定处理处罚或作出检查结论。 -/
inductive FiscalReviewDisposition where
  | inspectionConclusion | administrativeDecision | referral
  deriving DecidableEq

def fiscalReviewDisposition (reviewed inJurisdiction violationFound : Bool) :
    Option FiscalReviewDisposition :=
  if reviewed then
    if inJurisdiction then
      if violationFound then some .administrativeDecision else some .inspectionConclusion
    else some .referral
  else none

theorem reviewedOutsideJurisdictionRefers (violationFound : Bool) :
    fiscalReviewDisposition true false violationFound = some .referral := rfl

example : fiscalReviewDisposition true true false = some .inspectionConclusion := by decide
example : fiscalReviewDisposition true false true ≠ some .administrativeDecision := by decide

/- 原文
第二十条　财政部门认为对有财政违法行为的被监督单位的有关主管人员和其他直接责任人员依法应当给予处分的，应当提出给予处分的书面建议，被监督单位或者其上级主管机关、监察机关应当依法及时作出决定，并将结果书面通知财政部门。
-/

/- 财政监督处分建议及反馈。财政部门认为有关主管人员和其他直接责任人员依法应处分时，提出书面建议，相关单位或机关依法及时决定并书面反馈。 -/
def disciplinaryProcedure (disciplineWarranted writtenProposal timelyLawfulDecision writtenNotice : Bool) : Bool :=
  !disciplineWarranted || (writtenProposal && timelyLawfulDecision && writtenNotice)

theorem missingWrittenNoticeFails (writtenProposal timelyLawfulDecision : Bool) :
    disciplinaryProcedure true writtenProposal timelyLawfulDecision false = false := by
  simp [disciplinaryProcedure]

example : disciplinaryProcedure true true true true = true := by decide
example : disciplinaryProcedure true true true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省财政监督条例»
