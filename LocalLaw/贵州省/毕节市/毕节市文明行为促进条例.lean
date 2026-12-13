import Std

/- 《毕节市文明行为促进条例》
毕节市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市文明行为促进条例»

/- 原文
第十一条　倡导不食用狗、猫等未列入国家畜禽遗传资源目录的动物。
-/

/- 饮食倡导。对未列入国家畜禽遗传资源目录的动物倡导不食用 -/
def discouragesConsumption (inNationalCatalogue : Bool) : Bool :=
  !inNationalCatalogue

theorem outside_catalogue_guidance :
    discouragesConsumption false = true := rfl

example : discouragesConsumption false = true := rfl
example : discouragesConsumption true = false := rfl

/- 原文
第十二条　培育、传承和弘扬以敬老爱幼、助残、家庭和睦、邻里互助为主要内容的家庭美德。
关爱空巢老人、留守儿童、困境儿童、残疾人。
-/

/- 家庭美德与关爱对象。列举主要家庭美德和重点关爱群体 -/
inductive CommunityConcern where
  | respectForOlderPeopleAndChildren | disabilityAssistance | familyHarmony | neighborSupport
  | emptyNestOlderPeople | leftBehindChildren | childrenInDifficulty | peopleWithDisabilities
  | other

def promotesFamilyVirtue : CommunityConcern → Bool
  | .respectForOlderPeopleAndChildren | .disabilityAssistance | .familyHarmony | .neighborSupport => true
  | _ => false

def namesCareGroup : CommunityConcern → Bool
  | .emptyNestOlderPeople | .leftBehindChildren | .childrenInDifficulty | .peopleWithDisabilities => true
  | _ => false

theorem neighbor_support_and_left_behind_children :
    promotesFamilyVirtue .neighborSupport = true ∧ namesCareGroup .leftBehindChildren = true :=
  ⟨rfl, rfl⟩

example : namesCareGroup .peopleWithDisabilities = true := rfl
example : promotesFamilyVirtue .other = false := rfl

/- 原文
第十六条　定期开展环境卫生集中整治，村民委员会、居民委员会辖区内的国家机关、企业事业单位、社会团体、其他组织和个人积极参与环境卫生集中整治。
-/

/- 环境卫生集中整治。定期开展集中整治并由村委会或居委会辖区内所列主体积极参与 -/
inductive CleanupArea where
  | villageCommittee | residentsCommittee | other

inductive CleanupParticipant where
  | publicBody | enterpriseOrInstitution | socialGroup | otherOrganization | individual

def expectedToJoinCleanup (_ : CleanupParticipant) : CleanupArea → Bool
  | .villageCommittee | .residentsCommittee => true
  | .other => false

def meetsCleanupRule (regularlyOrganized allLocalParticipantsEngaged : Bool) : Bool :=
  regularlyOrganized && allLocalParticipantsEngaged

theorem resident_area_individual_participates :
    expectedToJoinCleanup .individual .residentsCommittee = true := rfl

example : meetsCleanupRule true true = true := rfl
example : meetsCleanupRule false true = false := rfl

/- 原文
第二十六条　重点治理在医疗机构焚烧纸钱、搭设灵堂、摆放花圈挽幛、悬挂横幅、违规停放遗体，以及其他扰乱医疗机构正常诊疗服务的行为。
-/

/- 医疗机构秩序治理。识别列举的非诊疗行为和其他扰乱正常诊疗服务的行为 -/
inductive InstitutionConduct where
  | burningPaperMoney | settingUpMemorial | placingWreathsOrFuneralBanners
  | hangingBanners | improperlyKeepingBody | other

def priorityForOrderGovernance
    (atMedicalInstitution disruptsNormalService : Bool) (conduct : InstitutionConduct) : Bool :=
  match conduct with
  | .other => disruptsNormalService
  | _ => atMedicalInstitution

theorem institution_banner_is_governance_priority :
    priorityForOrderGovernance true false .hangingBanners = true := rfl

example : priorityForOrderGovernance true true .other = true := rfl
example : priorityForOrderGovernance true false .other = false := rfl

end LocalLaw.«贵州省».«毕节市».«毕节市文明行为促进条例»


/- 《毕节市文明行为促进条例》
毕节市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市文明行为促进条例».Extra13

/- 原文
第十三条　在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩。
患有传染病时，配合相关检验、隔离治疗等措施，如实提供有关情况。
在车站、机场、医疗机构、学校、大型商场、娱乐场所等公共场所以及其他人员密集场所自觉佩戴口罩等防护用品。
-/

/- 患者的配合及如实说明义务。患有传染病时须配合相关依法实施的措施，并如实提供有关情况 -/
def infectiousDiseaseTruthfulCooperation (infectiousDiseasePatient applicableMeasures cooperation truthfulInformation : Bool) : Bool :=
  infectiousDiseasePatient && applicableMeasures && cooperation && truthfulInformation

theorem infectiousDiseaseTruthfulCooperationBoundary :
    infectiousDiseaseTruthfulCooperation true true true true = true ∧ infectiousDiseaseTruthfulCooperation true true true false = false := by decide

example : infectiousDiseaseTruthfulCooperation true true true true = true := by decide
example : infectiousDiseaseTruthfulCooperation true true true false = false := by decide

end LocalLaw.«贵州省».«毕节市».«毕节市文明行为促进条例».Extra13
