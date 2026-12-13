import Std

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2024-09-26
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第十二条　审查要求由接收登记机构接收、登记，转送有关专门委员会、常务委员会工作机构进行审查。
审查建议由法制工作机构接收、登记并研究。必要时，送有关专门委员会、常务委员会工作机构进行审查，提出意见。
对审查建议中提出审查的规范性文件有关规定进行过审查，已有审查结论或者处理意见的，可以不再进行审查。
-/

/- 规范性文件备案审查。对审查建议所指有关规定，已经审查并已有审查结论或者处理意见的，可不再审查。 -/
def mayOmitRepeatReview (reviewed hasConclusion hasDisposition : Bool) : Bool :=
  reviewed && (hasConclusion || hasDisposition)
theorem mayOmitRepeatReview_iff (reviewed hasConclusion hasDisposition : Bool) :
    mayOmitRepeatReview reviewed hasConclusion hasDisposition = true ↔
      reviewed = true ∧ (hasConclusion = true ∨ hasDisposition = true) := by
  cases reviewed <;> cases hasConclusion <;> cases hasDisposition <;> decide
example : mayOmitRepeatReview true false true = true := by decide
example : mayOmitRepeatReview false true true = false := by decide
example : mayOmitRepeatReview true false false = false := by decide

/- 原文
第二十九条　违反本条例规定，制定机关迟报、漏报规范性文件，或者未按时补充报送、重新报送备案的，由人民代表大会常务委员会予以通报，并责令限期改正；逾期未改正的，应当提出处理意见，经常务委员会主任会议决定后，建议制定机关对相关责任人员依法给予处分。
-/

/- 备案违规处理。对法定报送违规，经责令限期改正仍逾期未改正的，提出处理意见，经主任会议决定后，建议制定机关依法处分相关责任人员。 -/
inductive FilingViolation where
  | none
  | late
  | omitted
  | lateSupplement
  | lateResubmission
  deriving DecidableEq

def suggestDiscipline (violation : FilingViolation)
    (uncorrectedAfterDeadline directorsMeetingDecided : Bool) : Bool :=
  decide (violation ≠ FilingViolation.none) &&
    uncorrectedAfterDeadline && directorsMeetingDecided
theorem suggestDiscipline_iff (violation : FilingViolation)
    (uncorrectedAfterDeadline directorsMeetingDecided : Bool) :
    suggestDiscipline violation uncorrectedAfterDeadline directorsMeetingDecided = true ↔
      violation ≠ FilingViolation.none ∧ uncorrectedAfterDeadline = true ∧
        directorsMeetingDecided = true := by
  cases violation <;> cases uncorrectedAfterDeadline <;> cases directorsMeetingDecided <;> decide
example : suggestDiscipline .lateSupplement true true = true := by decide
example : suggestDiscipline .omitted true false = false := by decide
example : suggestDiscipline .late false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省各级人民代表大会常务委员会规范性文件备案审查条例»
