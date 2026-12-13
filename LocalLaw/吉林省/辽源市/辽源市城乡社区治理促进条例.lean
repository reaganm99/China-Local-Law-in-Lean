import Std

/- 《辽源市城乡社区治理促进条例》
辽源市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市城乡社区治理促进条例»

/- 原文
第十二条　健全社区网格员队伍，开展社区网格日常工作。社区网格配备一名网格长和若干专兼职网格员，城市网格建立网格长、楼栋长和单元长的组织体系，农村网格建立网格长和村民代表的组织体系。
-/

/- 城乡社区网格配置。网格配备一名网格长和专兼职网格员，城市网格设楼栋长、单元长，农村网格有村民代表 -/
def gridStaffing (urban : Bool) (heads staff : Nat)
    (buildingHead unitHead villageRepresentative : Bool) : Prop :=
  heads = 1 ∧ 0 < staff ∧
    (if urban then buildingHead = true ∧ unitHead = true
     else villageRepresentative = true)

theorem urbanGridRequiresBothLevels {heads staff : Nat}
    {buildingHead unitHead villageRepresentative : Bool}
    (h : gridStaffing true heads staff buildingHead unitHead villageRepresentative) :
    heads = 1 ∧ buildingHead = true ∧ unitHead = true :=
  ⟨h.1, h.2.2⟩

example : gridStaffing false 1 2 false false true := by
  unfold gridStaffing
  decide

example : ¬ gridStaffing true 1 2 true false true := by
  unfold gridStaffing
  decide

/- 原文
第三十三条　居（村）民委员会可以依托社区综合服务设施建立志愿者服务站点，建立志愿者、服务对象和服务项目对接平台，开展家政、文体、心理疏导、医疗保健、法律咨询、安全防范等社区志愿服务活动。
-/

/- 志愿服务站点及对接平台。核查居村民委员会依托综合服务设施设点且平台覆盖志愿者、服务对象及服务项目的组织安排 -/
def volunteerSetup (committee facility station volunteers recipients projects : Bool) : Prop :=
  committee = true ∧ facility = true ∧ station = true ∧
  volunteers = true ∧ recipients = true ∧ projects = true

theorem matchingPlatformIncludesRecipientsAndProjects
    {committee facility station volunteers recipients projects : Bool}
    (h : volunteerSetup committee facility station volunteers recipients projects) :
    recipients = true ∧ projects = true :=
  h.2.2.2.2

example : volunteerSetup true true true true true true := by
  unfold volunteerSetup
  decide

example : ¬ volunteerSetup true true true true false true := by
  unfold volunteerSetup
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市城乡社区治理促进条例»
