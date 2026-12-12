import Std

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-09-25，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
-/

namespace LocalLaw.«河北省».«本级».«河北省各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第十九条　省人民代表大会常务委员会接到对设区的市人民政府规章的审查要求或者审查建议，可以将审查要求或者审查建议分送省人民政府司法行政机关和设区的市人民代表大会常务委员会进行审查。省人民政府司法行政机关和设区的市人民代表大会常务委员会应当将办理结果书面报送省人民代表大会常务委员会。
-/

/- 对设区的市政府规章的分送审查与结果报送。省人大常委会收到对设区的市政府规章的审查要求或者建议，可以分送省政府司法行政机关和该市人大常委会审查。分送后，两机关须向省人大常委会书面报送办理结果 -/
def municipalRuleReviewMayBeReferred
    (municipalGovernmentRule receivedRequest receivedSuggestion : Bool) : Bool :=
  municipalGovernmentRule && (receivedRequest || receivedSuggestion)

def referredReviewReportsComplete
    (jointReferral provincialAgencyReportedInWriting cityCommitteeReportedInWriting : Bool) :
    Bool :=
  !jointReferral || (provincialAgencyReportedInWriting && cityCommitteeReportedInWriting)

theorem article19_suggestion_permits_referral (receivedRequest : Bool) :
    municipalRuleReviewMayBeReferred true receivedRequest true = true := by
  simp [municipalRuleReviewMayBeReferred]

example : municipalRuleReviewMayBeReferred true false true = true := by decide
example : municipalRuleReviewMayBeReferred false true true = false := by decide
example : referredReviewReportsComplete true true true = true := by decide
example : referredReviewReportsComplete true true false = false := by decide

/- 原文
第三十六条　经审查，未发现规范性文件存在本条例第二十五条所列情形，但是有下列情形的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：
（一）引用的法律、法规、规范性文件已经修改或者废止；
（二）条文序号错误；
（三）语言表述不准确，可能造成理解歧义、执行不当等问题；
（四）其他可能影响规范性文件适用的情形。
-/

/- 备案审查后的提醒条件。未发现第二十五条所列情形时，如发现引用依据被修改或废止、条文序号错误、表述不准确且可能产生相关问题、或者其他可能影响适用的情形，备案审查工作机构可以提醒制定机关 -/
def filingReviewReminderAllowed
    (article25Finding citedInstrumentAmended citedInstrumentRepealed
      incorrectArticleNumber impreciseLanguage possibleInterpretationOrImplementationIssue
      otherPossibleApplicationIssue : Bool) : Bool :=
  !article25Finding &&
    (citedInstrumentAmended || citedInstrumentRepealed || incorrectArticleNumber ||
      (impreciseLanguage && possibleInterpretationOrImplementationIssue) ||
      otherPossibleApplicationIssue)

theorem article36_article25_finding_blocks_reminder
    (citedInstrumentAmended citedInstrumentRepealed incorrectArticleNumber
      impreciseLanguage possibleInterpretationOrImplementationIssue
      otherPossibleApplicationIssue : Bool) :
    filingReviewReminderAllowed true citedInstrumentAmended citedInstrumentRepealed
      incorrectArticleNumber impreciseLanguage possibleInterpretationOrImplementationIssue
      otherPossibleApplicationIssue = false := by
  simp [filingReviewReminderAllowed]

example : filingReviewReminderAllowed false false false true false false false = true := by decide
example : filingReviewReminderAllowed false false false false true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省各级人民代表大会常务委员会规范性文件备案审查条例»
