import Std

/- 《沈阳市劳动争议调解条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2016-12-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市劳动争议调解条例»

/- 原文
第九条　企业劳动争议调解委员会由劳动者代表和企业代表组成，人数由双方协商确定。劳动者代表由工会成员担任或者由全体劳动者推举产生，企业代表由本企业负责人指定。推举或者指定的代表只能代表一方参加调解委员会。调解委员会主任由工会成员或者双方推举的人员担任。调解委员会的办事机构设在企业工会。
女性劳动者人数较多的企业，调解委员会中应当有女性劳动者代表。
-/

/- 企业劳动争议调解委员会代表。推举或指定的代表只能代表一方，女性劳动者人数较多的企业须有女性劳动者代表 -/
def representationRequirementsMet (manyWomenWorkers hasWomanWorkerRepresentative
    eachSelectedRepresentativeRepresentsOneSide : Prop) : Prop :=
  eachSelectedRepresentativeRepresentsOneSide ∧ (manyWomenWorkers → hasWomanWorkerRepresentative)

theorem women_representative_required (manyWomenWorkers hasWomanWorkerRepresentative
    eachSelectedRepresentativeRepresentsOneSide : Prop)
    (requirements : representationRequirementsMet manyWomenWorkers hasWomanWorkerRepresentative
      eachSelectedRepresentativeRepresentsOneSide)
    (many : manyWomenWorkers) : hasWomanWorkerRepresentative :=
  requirements.2 many

example : representationRequirementsMet True True True := by
  unfold representationRequirementsMet
  decide
example : ¬ representationRequirementsMet True False True := by
  unfold representationRequirementsMet
  decide
example : ¬ representationRequirementsMet False True False := by
  unfold representationRequirementsMet
  decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市劳动争议调解条例»


/- 《沈阳市劳动争议调解条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2016-12-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市劳动争议调解条例».Extra17

/- 原文
第十七条　劳动争议调解组织不受理本条例第三条所列情形之外的争议事项以及处于仲裁、诉讼和劳动行政监察处理过程中的劳动争议事项的调解申请。
-/

/- 劳动争议不受理情形。非第三条所列事项或已处于仲裁、诉讼、劳动监察的调解申请不予受理 -/
def laborDisputeMediationRejection (mediationApplication coveredByArticleThree arbitrationPending litigationPending laborInspectionPending : Bool) : Bool :=
  mediationApplication && (!coveredByArticleThree || arbitrationPending || litigationPending || laborInspectionPending)

theorem laborDisputeMediationRejectionBoundary :
    laborDisputeMediationRejection true true true true true = true ∧ laborDisputeMediationRejection false true true true true = false := by decide

example : laborDisputeMediationRejection true true true true true = true := by decide
example : laborDisputeMediationRejection false true true true true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市劳动争议调解条例».Extra17
