import Std

/- 《许昌市科技创新促进条例》
许昌市人民代表大会常务委员会 · 索引公布日 2021-10-28，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市科技创新促进条例»

/- 原文
第十一条　鼓励和支持企业单独或者与高等院校、科研机构、其他企业联合建立省级以上技术创新中心、工程技术研究中心、产业技术创新战略联盟、产业技术创新中心、新型研发机构、重点实验室等技术研发平台或者基础研究平台。
鼓励和支持高等院校、科研机构建设省级以上重点实验室等基础研究平台，申报国家、省自然科学基金重大项目，开展基础研究和应用基础研究，推动关键共性技术、前沿引领技术的突破和创新。
-/

/- 第一款及第二款的平台建设。按主体、平台类别及层级表示科技创新平台建设的鼓励和支持范围。企业可独立建设或与列明主体联合建设。 -/
inductive Builder where
  | enterprise | university | researchInstitution

inductive Platform where
  | development | basicResearch

inductive EnterpriseArrangement where
  | alone | withUniversity | withResearchInstitution | withEnterprise | other

def platformSupported (builder : Builder) (platform : Platform)
    (arrangement : EnterpriseArrangement) (provincialOrHigher : Bool) : Bool :=
  provincialOrHigher && match builder, platform, arrangement with
  | .enterprise, _, .other => false
  | .enterprise, _, _ => true
  | .university, .basicResearch, _ => true
  | .researchInstitution, .basicResearch, _ => true
  | _, _, _ => false

theorem researchInstitutionsSupported (arrangement : EnterpriseArrangement) :
    platformSupported .university .basicResearch arrangement true = true ∧
    platformSupported .researchInstitution .basicResearch arrangement true = true :=
  ⟨rfl, rfl⟩

example : platformSupported .enterprise .development .withUniversity true = true := rfl
example : platformSupported .enterprise .development .withUniversity false = false := rfl
example : platformSupported .enterprise .development .other true = false := rfl

end LocalLaw.«河南省».«许昌市».«许昌市科技创新促进条例»
