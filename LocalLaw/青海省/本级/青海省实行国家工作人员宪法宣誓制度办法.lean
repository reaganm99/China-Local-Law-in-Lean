import Std

/- 《青海省实行国家工作人员宪法宣誓制度办法》
青海省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
-/

namespace LocalLaw.«青海省».«本级».«青海省实行国家工作人员宪法宣誓制度办法»

/- 原文
第六条　除第五条第一款第五项规定外，省人民代表大会常务委员会任命的省高级人民法院、省人民检察院提请任命的审判、检察职务人员，在依照法定程序产生后，向宪法宣誓。宣誓仪式的组织方式，由省高级人民法院、省人民检察院确定并分别组织。省人民代表大会常务委员会委托相关工作机构负责人见证宣誓。
-/

/- 审判、检察职务人员的宣誓组织分工。常委会依法任命并由对应机关提请的人员适用本条，排除第五条第一款第五项人员 -/
inductive OathInstitution where
  | highCourt
  | procuratorate
  deriving DecidableEq

def judicialOathOrganization (appointedLawfully excepted : Bool)
    (proposer organizer : OathInstitution)
    (authorizedWitness : Bool) : Prop :=
  appointedLawfully = true ∧ excepted = false ∧ organizer = proposer ∧
    authorizedWitness = true

theorem judicialOathRequiresWitness (appointed excepted : Bool)
    (proposer organizer : OathInstitution) (witness : Bool)
    (h : judicialOathOrganization appointed excepted proposer organizer witness) :
    witness = true := h.2.2.2

example : judicialOathOrganization true false .highCourt .highCourt true := by
  unfold judicialOathOrganization
  decide

example : ¬ judicialOathOrganization true true .highCourt .highCourt true := by
  unfold judicialOathOrganization
  decide

/- 原文
第八条　宣誓仪式一般应当在有关国家工作人员依照法定程序产生后当即进行，遇特殊情况时应当在一个月内进行。宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。宣誓仪式奏唱中华人民共和国国歌，会议全体人员起立。宣誓人员应当着正装。
宣誓仪式，根据情况可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，拳心朝前，诵读誓词。集体宣誓时，在宣誓人中确定一名领誓人，领誓人左手抚按《中华人民共和国宪法》，右手举拳，拳心朝前，领诵誓词；其他宣誓人整齐排列，左手握宪法文本贴左胸，右手举拳，拳心朝前，跟诵誓词。诵读誓词后，由领誓人报宣誓人，宣誓人同时各自报自己姓名。
-/

/- 宣誓仪式的期限与共通要求。以依法产生为起点，区分通常当即举行和特殊情形一个月内举行，核对场所、标志、国歌、起立和着装 -/
def oathCeremonyRequirements
    (special immediate withinMonth solemn flag emblem anthem standing formal : Bool) : Prop :=
  (if special then withinMonth = true else immediate = true) ∧
    solemn = true ∧ (flag = true ∨ emblem = true) ∧
    anthem = true ∧ standing = true ∧ formal = true

theorem exceptionalCeremonyWithinMonth
    (immediate withinMonth solemn flag emblem anthem standing formal : Bool)
    (h : oathCeremonyRequirements true immediate withinMonth solemn flag emblem anthem
      standing formal) :
    withinMonth = true := h.1

example : oathCeremonyRequirements true false true true false true true true true := by
  unfold oathCeremonyRequirements
  decide

example : ¬ oathCeremonyRequirements false false true true true false true true true := by
  unfold oathCeremonyRequirements
  decide

end LocalLaw.«青海省».«本级».«青海省实行国家工作人员宪法宣誓制度办法»
