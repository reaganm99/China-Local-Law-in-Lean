import Std

/- 《株洲市工业遗产保护条例》
株洲市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市工业遗产保护条例»

/- 原文
第十一条　单位或者个人有下列事迹之一的，由市、县（市、区）人民政府给予表彰或者奖励：
（一）在工业遗产保护科学研究方面有重要发明创造或者其他重要贡献的；
（二）在工业遗产面临破坏危险时，抢救保护工业遗产有重要贡献的；
（三）将重要工业遗产捐献给国家或者为工业遗产保护事业作出捐赠的；
（四）长期从事工业遗产保护工作，成绩显著的；
（五）应当给予表彰或者奖励的其他事迹。
-/

/- 工业遗产保护表彰奖励。单位或者个人具备任一列举事迹或其他应奖励事迹，由市、县（市、区）人民政府表彰或者奖励。 -/
def qualifiesForHeritageRecognition
    (importantResearch importantRescue qualifyingDonation distinguishedLongService otherQualifyingDeed : Bool) : Bool :=
  importantResearch || importantRescue || qualifyingDonation || distinguishedLongService || otherQualifyingDeed

theorem donationSufficesForRecognition :
    qualifiesForHeritageRecognition false false true false false = true := rfl

example : qualifiesForHeritageRecognition false true false false false = true := rfl
example : qualifiesForHeritageRecognition false false false false false = false := rfl

/- 原文
第二十条　工业遗产保护责任人负责工业遗产的修缮整治、安全防卫、建立台账等维护管理工作。
工业遗产保护责任人应当根据工业遗产保护专项规划，制定工业遗产保护方案，明确工业遗产的保护形式、修缮维护、保护管理等具体要求，报市、县（市、区）人民政府文物行政主管部门备案。
工业遗产权属变更的，工业遗产所有权人应当将变更情况书面报告文物行政主管部门。
-/

/- 保护方案与权属变更报告。保护责任人须根据专项规划制定保护方案，明确保护形式、修缮维护、保护管理要求并向主管部门备案。权属变更时，所有权人另须书面报告变更。 -/
def meetsHeritagePlanAndReportRequirements
    (planBasedOnSpecialPlan protectionForm maintenance management filed ownershipChanged writtenReport : Bool) : Bool :=
  planBasedOnSpecialPlan && protectionForm && maintenance && management && filed &&
    (!ownershipChanged || writtenReport)

theorem ownershipChangeRequiresWrittenReport :
    meetsHeritagePlanAndReportRequirements true true true true true true false = false := rfl

example : meetsHeritagePlanAndReportRequirements true true true true true false false = true := rfl
example : meetsHeritagePlanAndReportRequirements true true true true false true true = false := rfl

end LocalLaw.«湖南省».«株洲市».«株洲市工业遗产保护条例»


/- 《株洲市工业遗产保护条例》
株洲市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市工业遗产保护条例».Extra7

/- 原文
第七条　市文物行政主管部门成立株洲市工业遗产保护专家委员会。专家委员会由文化、文物、工业、环保、历史、科技、规划、建筑、旅游和法律等方面的专业人士组成，为工业遗产调查、认定、调整、撤销、规划、保护和利用等工作提供咨询，对工业遗产进行评审。
-/

/- 工业遗产保护专家委员会的成立主体与职责。由市文物行政主管部门成立专家委员会。委员会提供工业遗产调查、认定、调整、撤销、规划、保护与利用等方面的咨询，并评审工业遗产。节选建模列举的咨询领域和评审职责。 -/
inductive ArticleActor where
  | municipalCulturalRelicsAuthority
  | expertCommittee
  | other

inductive ConsultationArea where
  | survey
  | designation
  | adjustment
  | revocation
  | planning
  | protection
  | use

inductive CommitteeFunction where
  | establishCommittee
  | consult (area : ConsultationArea)
  | reviewIndustrialHeritage

def assignedFunction : ArticleActor → CommitteeFunction → Bool
  | .municipalCulturalRelicsAuthority, .establishCommittee => true
  | .expertCommittee, .consult _ => true
  | .expertCommittee, .reviewIndustrialHeritage => true
  | _, _ => false

theorem formationAndReviewAreAssigned :
    assignedFunction .municipalCulturalRelicsAuthority .establishCommittee = true ∧
      assignedFunction .expertCommittee .reviewIndustrialHeritage = true :=
  ⟨rfl, rfl⟩

example : assignedFunction .expertCommittee (.consult .protection) = true := rfl
example : assignedFunction .other .establishCommittee = false := rfl
example : assignedFunction .municipalCulturalRelicsAuthority .reviewIndustrialHeritage = false := rfl

end LocalLaw.«湖南省».«株洲市».«株洲市工业遗产保护条例».Extra7
