import Std

/- 《山西省地方立法条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-05-26，施行日 2023-05-26
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
-/

namespace LocalLaw.«山西省».«本级».«山西省地方立法条例»

/- 原文
第八条　地方立法应当遵循立法法确立的基本原则；防止不适当地强调地方和部门利益，避免不合理地规定公民、法人、其他组织的义务和国家机关的权力；除规范机构编制的专项法规外，不得规定机构设置、人员编制等内容。
制定法规、规章，应当从实际出发，突出地方特色；内容应当明确、具体，具有针对性和可操作性；对上位法已经明确规定的内容，一般不作重复性规定。
-/

/- 地方立法中的机构设置与人员编制规定。只有规范机构编制的专项法规可以免于本条对该类内容的禁止 -/
def meetsInstitutionalContentRestriction
    (specialStaffingRegulation setsInstitutions setsStaffing : Bool) : Bool :=
  specialStaffingRegulation || !(setsInstitutions || setsStaffing)

theorem institutionalSetupOutsideSpecialRegulation (setsStaffing : Bool) :
    meetsInstitutionalContentRestriction false true setsStaffing = false := by
  cases setsStaffing <;> decide

example : meetsInstitutionalContentRestriction true true true = true := by decide
example : meetsInstitutionalContentRestriction false false true = false := by decide
example : meetsInstitutionalContentRestriction false false false = true := by decide

/- 原文
第四十五条　法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。
-/

/- 两次审议后仍有重大问题的法规案。主任会议提出并经联组会议或者全体会议同意，可以暂不交付表决 -/
def mayDeferVote
    (twoReviews majorIssueNeedsStudy chairsProposed jointGroupAgreed plenaryAgreed : Bool) : Bool :=
  twoReviews && majorIssueNeedsStudy && chairsProposed && (jointGroupAgreed || plenaryAgreed)

theorem proposalWithoutMeetingConsentInsufficient :
    mayDeferVote true true true false false = false := by decide

example : mayDeferVote true true true true false = true := by decide
example : mayDeferVote true true true false true = true := by decide
example : mayDeferVote true true false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省地方立法条例»
