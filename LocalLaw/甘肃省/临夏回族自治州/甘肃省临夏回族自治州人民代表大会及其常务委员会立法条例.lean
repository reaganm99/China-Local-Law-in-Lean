import Std

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
临夏回族自治州人民代表大会 · 索引公布日 2024-04-19，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第一条　为了健全完善立法工作机制，发挥立法的引领和推动作用，推进依法立法、科学立法、民主立法，规范立法活动，提高立法质量。根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》等有关法律法规规定，结合自治州实际，制定本条例。
-/

/- 立法目的。将规范立法活动与提高立法质量建模为两个并列目的。 -/
def selectedPurposes (regulatesActivity improvesQuality : Bool) : Bool :=
  regulatesActivity && improvesQuality

theorem selected_purposes_covered : selectedPurposes true true = true := rfl

example : selectedPurposes true true = true := rfl
example : selectedPurposes false true = false := rfl

/- 原文
第二条　本条例适用自治州人民代表大会及其常务委员会制定、修改或者废止自治条例、单行条例和地方性法规及其相关的立法活动。
-/

/- 法规活动适用范围。自治州人大或常委会修改自治条例、单行条例或地方性法规时适用。 -/
inductive AmendmentActor where
  | congress | standingCommittee | other

inductive RegulationKind where
  | autonomy | separate | local | other

def coversAmendment : AmendmentActor → RegulationKind → Bool
  | .congress, .autonomy | .congress, .separate | .congress, .local => true
  | .standingCommittee, .autonomy | .standingCommittee, .separate
  | .standingCommittee, .local => true
  | _, _ => false

theorem standing_committee_amends_separate_regulation :
    coversAmendment .standingCommittee .separate = true := rfl

example : coversAmendment .congress .local = true := rfl
example : coversAmendment .other .local = false := rfl

/- 原文
第六条　自治州人民代表大会及其常务委员会通过聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，促进科学立法、民主立法。
-/

/- 促进科学立法、民主立法的明列措施。识别聘请立法顾问、建立基层立法联系点和设立立法研究咨询基地三项明列措施。 -/
inductive LegislativeMeasure where
  | adviser | grassrootsContact | researchBase | other

def expresslyListed : LegislativeMeasure → Bool
  | .adviser | .grassrootsContact | .researchBase => true
  | .other => false

theorem grassroots_contact_point_is_listed :
    expresslyListed .grassrootsContact = true := rfl

example : expresslyListed .researchBase = true := rfl
example : expresslyListed .other = false := rfl

/- 原文
第八条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本自治州或者有关区域内实施。
-/

/- 区域协同立法中的合作机关和区域协调需要。以区域协调发展需要及合作方为有关设区的市或自治州的人大或常委会为条件。 -/
inductive RegionalPartner where
  | districtCityCongress | districtCityCommittee | prefectureCongress | prefectureCommittee | other

def canFormRegionalMechanism (coordinationNeeded : Bool) : RegionalPartner → Bool
  | .districtCityCongress | .districtCityCommittee
  | .prefectureCongress | .prefectureCommittee => coordinationNeeded
  | .other => false

theorem regional_mechanism_with_city_committee :
    canFormRegionalMechanism true .districtCityCommittee = true := rfl

example : canFormRegionalMechanism true .prefectureCongress = true := rfl
example : canFormRegionalMechanism false .prefectureCongress = false := rfl

/- 原文
第十条　自治州内各级国家机关、政党、团体、组织以及公民均可以向人民代表大会常务委员会（以下简称常务委员会）提出立法建议项目。
-/

/- 立法建议项目的提出主体和受理机关。自治州内的国家机关、政党、团体、组织和公民均可向常委会提出。 -/
inductive ProposalSource where
  | stateOrgan | politicalParty | group | organization | citizen | other

def maySubmitToStandingCommittee (withinPrefecture : Bool) : ProposalSource → Bool
  | .stateOrgan | .politicalParty | .group | .organization | .citizen => withinPrefecture
  | .other => false

theorem local_citizen_may_submit_project :
    maySubmitToStandingCommittee true .citizen = true := rfl

example : maySubmitToStandingCommittee true .organization = true := rfl
example : maySubmitToStandingCommittee false .citizen = false := rfl

/- 原文
第二十三条　自治州人民代表大会闭会期间，拟提请自治州人民代表大会审议的法规案，先向常务委员会提出，经常务委员会会议依照本条例第六章的有关程序审议通过后，再提请自治州人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
-/

/- 闭会期间法规案提交大会前的审议程序。先向常委会提出，常委会依第六章程序审议通过后再提请大会。 -/
def followsRecessReferral (recess submittedToCommittee approvedUnderChapterSix : Bool) :
    Bool :=
  recess && submittedToCommittee && approvedUnderChapterSix

theorem recess_referral_requires_committee_approval (submitted : Bool) :
    followsRecessReferral true submitted false = false := by
  cases submitted <;> rfl

example : followsRecessReferral true true true = true := rfl
example : followsRecessReferral true false true = false := rfl

/- 原文
第四十五条　法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议第三次审议。
-/

/- 第二次审议后暂不付表决的条件。常委会已经第二次审议，仍有重大问题需进一步研究，并经主任会议同意时可暂不表决。 -/
def mayDeferVote (secondReview majorIssueNeedsStudy chairsConsent : Bool) : Bool :=
  secondReview && majorIssueNeedsStudy && chairsConsent

theorem deferral_requires_chairs_consent (secondReview needsStudy : Bool) :
    mayDeferVote secondReview needsStudy false = false := by
  cases secondReview <;> cases needsStudy <;> rfl

example : mayDeferVote true true true = true := rfl
example : mayDeferVote true false true = false := rfl

end LocalLaw.«甘肃省».«临夏回族自治州».«甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例»
