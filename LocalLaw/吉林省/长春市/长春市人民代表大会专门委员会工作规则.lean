import Std

/- 《长春市人民代表大会专门委员会工作规则》
长春市人民代表大会常务委员会 · 索引公布日 2023-04-14，施行日 2023-04-14
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
-/

namespace LocalLaw.«吉林省».«长春市».«长春市人民代表大会专门委员会工作规则»

/- 原文
第四条　专门委员会由主任委员、副主任委员和委员若干人组成。专门委员会主任委员、副主任委员和委员人选，由主席团在代表中提名，市人民代表大会全体会议通过。市人民代表大会闭会期间，常务委员会可以任免专门委员会的个别副主任委员和部分委员，由主任会议在代表中提名，常务委员会会议通过。
专门委员会每届任期同市人民代表大会每届任期相同，履行职责到下届市人民代表大会产生新的专门委员会为止。
-/

/- 闭会期间的个别副主任委员和部分委员任免。闭会期间的常委会任免程序以规定的人选范围、主任会议在代表中提名及常委会会议通过为条件。 -/
def interimCommitteeChange (inRecess eligibleOffice candidateIsDeputy nominatedByChairs approvedByStandingCommittee : Bool) : Bool :=
  inRecess && eligibleOffice && candidateIsDeputy && nominatedByChairs && approvedByStandingCommittee

theorem interimChangeRequiresEligibleOfficeAndNomination (recess office deputy nominated approved : Bool)
    (h : interimCommitteeChange recess office deputy nominated approved = true) :
    recess = true ∧ office = true ∧ nominated = true := by
  cases recess <;> cases office <;> cases deputy <;> cases nominated <;> cases approved <;>
    simp_all [interimCommitteeChange]

example : interimCommitteeChange true true true true true = true := rfl
example : interimCommitteeChange true true true false true = false := rfl
example : interimCommitteeChange true false true true true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市人民代表大会专门委员会工作规则»


/- 《长春市人民代表大会专门委员会工作规则》
长春市人民代表大会常务委员会 · 索引公布日 2023-04-14，施行日 2023-04-14
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
-/

namespace LocalLaw.«吉林省».«长春市».«长春市人民代表大会专门委员会工作规则».Extra7

/- 原文
第七条　专门委员会主任委员主持专门委员会的工作，副主任委员协助主任委员工作。
-/

/- 全文。主任主持，副主任协助。 -/
def specialCommitteeLeadership7 (chair leads deputy assistsChair : Bool) : Bool := (chair && leads) || (deputy && assistsChair)
theorem specialCommitteeLeadership7Positive : specialCommitteeLeadership7 false false true true = true := rfl
example : specialCommitteeLeadership7 false false true true = true := rfl
example : specialCommitteeLeadership7 false false true false = false := rfl

/- 原文
第八条　向主席团或者常务委员会提出属于市人民代表大会或者常务委员会职权范围内与本委员会有关的议案，组织起草有关议案草案。
-/

/- 全文。专门委员会向主席团或常委会提议案并组织起草，事项须在法定职权且与本委员会有关。 -/
def specialCommitteeLegislation8 (committeeRelated withinCongressOrStandingPowers toPresidium toStandingCommittee organizesDraft : Bool) : Bool := committeeRelated && withinCongressOrStandingPowers && (toPresidium || toStandingCommittee) && organizesDraft
theorem specialCommitteeLegislation8Positive : specialCommitteeLegislation8 true true false true true = true := rfl
example : specialCommitteeLegislation8 true true false true true = true := rfl
example : specialCommitteeLegislation8 true false false true true = false := rfl

/- 原文
第九条　审议主席团或者常务委员会交付的议案，提出报告。
-/

/- 全文。审议主席团、常委会交付议案并报告。 -/
def specialCommitteeBillReview9 (referredByPresidium referredByStandingCommittee bill reviews reports : Bool) : Bool := (referredByPresidium || referredByStandingCommittee) && bill && reviews && reports
theorem specialCommitteeBillReview9Positive : specialCommitteeBillReview9 false true true true true = true := rfl
example : specialCommitteeBillReview9 false true true true true = true := rfl
example : specialCommitteeBillReview9 false true true true false = false := rfl

/- 原文
第十二条　承担常务委员会专题询问的具体组织实施工作。
-/

/- 全文。负责常委会专题询问的组织实施。 -/
def specialCommitteeInquiry12 (standingCommitteeInquiry specificOrganization implementation : Bool) : Bool := standingCommitteeInquiry && specificOrganization && implementation
theorem specialCommitteeInquiry12Positive : specialCommitteeInquiry12 true true true = true := rfl
example : specialCommitteeInquiry12 true true true = true := rfl
example : specialCommitteeInquiry12 false true true = false := rfl

/- 原文
第十三条　按照常务委员会工作安排，听取市人民政府工作部门、市监察委员会、市中级人民法院、市人民检察院的专题汇报，提出建议。
-/

/- 全文。依常委会安排听取四类机关专题汇报并提出建议。 -/
def specialCommitteeBriefing13 (standingCommitteeArranged cityDepartment supervisionCommission intermediateCourt cityProcuratorate recommendations : Bool) : Bool := standingCommitteeArranged && (cityDepartment || supervisionCommission || intermediateCourt || cityProcuratorate) && recommendations
theorem specialCommitteeBriefing13Positive : specialCommitteeBriefing13 true false false false true true = true := rfl
example : specialCommitteeBriefing13 true false false false true true = true := rfl
example : specialCommitteeBriefing13 false false false false true true = false := rfl

/- 原文
第十五条　研究办理代表议案、建议、批评和意见，负责有关议案、建议、批评和意见的督促办理工作。
-/

/- 全文。研究处理代表议案及建议批评意见并督办。 -/
def specialCommitteeDeputyItems15 (deputyProposal bill suggestion criticism opinion processing supervision : Bool) : Bool := deputyProposal && (bill || suggestion || criticism || opinion) && processing && supervision
theorem specialCommitteeDeputyItems15Positive : specialCommitteeDeputyItems15 true false false false true true true = true := rfl
example : specialCommitteeDeputyItems15 true false false false true true true = true := rfl
example : specialCommitteeDeputyItems15 false false false false true true true = false := rfl

/- 原文
第十六条　审议主席团或者主任会议交付的质询案，听取受质询机关的答复，进行审议、提出报告。
-/

/- 全文。审议交付质询案、听取答复并报告。 -/
def specialCommitteeInterpellation16 (presidiumReferral chairsMeetingReferral hearsAnswer deliberates reports : Bool) : Bool := (presidiumReferral || chairsMeetingReferral) && hearsAnswer && deliberates && reports
theorem specialCommitteeInterpellation16Positive : specialCommitteeInterpellation16 false true true true true = true := rfl
example : specialCommitteeInterpellation16 false true true true true = true := rfl
example : specialCommitteeInterpellation16 false true false true true = false := rfl

/- 原文
第二十条　承担常务委员会视察的具体组织实施工作。
-/

/- 全文。承办常委会视察组织实施。 -/
def specialCommitteeInspection20 (standingCommitteeInspection specificOrganization implementation : Bool) : Bool := standingCommitteeInspection && specificOrganization && implementation
theorem specialCommitteeInspection20Positive : specialCommitteeInspection20 true true true = true := rfl
example : specialCommitteeInspection20 true true true = true := rfl
example : specialCommitteeInspection20 true true false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市人民代表大会专门委员会工作规则».Extra7
