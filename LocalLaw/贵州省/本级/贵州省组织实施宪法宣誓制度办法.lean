import Std

/- 《贵州省组织实施宪法宣誓制度办法》
贵州省人民代表大会常务委员会 · 索引公布日 2019-03-30，施行日 2019-03-30
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502
-/

namespace LocalLaw.«贵州省».«本级».«贵州省组织实施宪法宣誓制度办法»

/- 原文
第二条　贵州省地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 就职时的公开宣誓。区分人大选举、人大或人大常委会决定任命和其他列举机关任命。人大常委会路径要求县级以上。 -/
def publicOathRequired (stateWorker assumingOffice electedByLocalCongress
    appointedByLocalCongress appointedByStandingCommittee committeeAtLeastCounty
    appointedByLocalGovernmentCommissionCourtOrProcuratorate : Bool) : Bool :=
  stateWorker && assumingOffice &&
    (electedByLocalCongress || appointedByLocalCongress ||
      (appointedByStandingCommittee && committeeAtLeastCounty) ||
      appointedByLocalGovernmentCommissionCourtOrProcuratorate)

theorem publicOathAtAssumption (elected congress committee county executive : Bool) :
    publicOathRequired true true elected congress committee county executive =
      (elected || congress || (committee && county) || executive) := rfl

example : publicOathRequired true true false false true true false = true := by decide
example : publicOathRequired true true false false true false false = false := by decide

/- 原文
第五条　县级以上地方各级人民代表大会选举的本级人民检察院检察长，经上一级人民代表大会常务委员会批准后，进行宪法宣誓。宣誓仪式由本级人民代表大会常务委员会主任会议组织。
-/

/- 人民检察院检察长宣誓。以县级以上地方人大选举本级检察长并取得上一级人大常委会批准为条件。 -/
inductive OathOrganizer where
  | localStandingCommitteeChairsMeeting
  deriving DecidableEq

def chiefProcuratorOrganizer (atLeastCounty electedBySameLevelCongress
    approvedByUpperStandingCommittee : Bool) : Option OathOrganizer :=
  if atLeastCounty && electedBySameLevelCongress && approvedByUpperStandingCommittee
  then some .localStandingCommitteeChairsMeeting else none

theorem chiefProcuratorOathOrganizer (county elected approved : Bool) :
    chiefProcuratorOrganizer county elected approved =
      some .localStandingCommitteeChairsMeeting ↔
      county = true ∧ elected = true ∧ approved = true := by
  cases county <;> cases elected <;> cases approved <;> decide

example : chiefProcuratorOrganizer true true true =
    some .localStandingCommitteeChairsMeeting := by decide
example : chiefProcuratorOrganizer true true false = none := by decide

end LocalLaw.«贵州省».«本级».«贵州省组织实施宪法宣誓制度办法»
