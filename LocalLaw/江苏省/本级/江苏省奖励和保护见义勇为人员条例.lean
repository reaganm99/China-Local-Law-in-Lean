import Std

/- 《江苏省奖励和保护见义勇为人员条例》
江苏省人民代表大会常务委员会 · 索引公布日 2018-11-23，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
-/

namespace LocalLaw.«江苏省».«本级».«江苏省奖励和保护见义勇为人员条例»

/- 原文
第二十一条　国家机关、企业事业单位、人民团体和其他社会组织按照规定可以对本系统、本单位的见义勇为人员给予除见义勇为称号以外的奖励。
工会、共青团、妇联等人民团体可以根据见义勇为人员的事迹，授予“五一劳动奖章”“青年五四奖章”“三八红旗手”等称号。
-/

/- 系统或单位奖励。列明类型的单位依规定可奖励本系统或本单位人员，并排除见义勇为称号这一奖励类型 -/
inductive OrganizationAward where
  | braveryTitle | otherAward

def organizationAwardPermitted (sameSystem sameUnit followsRules : Bool)
    (award : OrganizationAward) : Bool :=
  (sameSystem || sameUnit) && followsRules && (match award with
    | .braveryTitle => false
    | .otherAward => true)

theorem own_organization_cannot_use_general_award_for_title
    (sameSystem sameUnit followsRules : Bool) :
    organizationAwardPermitted sameSystem sameUnit followsRules .braveryTitle = false := by
  simp [organizationAwardPermitted]

example : organizationAwardPermitted false true true .otherAward = true := rfl
example : organizationAwardPermitted false false true .otherAward = false := rfl

/- 原文
第三十五条　住房城乡建设部门应当按照有关规定帮助符合住房保障条件的见义勇为人员家庭解决住房困难，对符合住房保障条件的见义勇为人员家庭，优先配租、配售保障性住房；对见义勇为人员家庭符合城市棚户区、农村危房改造条件的，优先安置、安排。
-/

/- 家庭住房保障。符合住房保障条件的家庭优先配租或配售，符合城市棚户区或农村危房改造条件的家庭优先安置或安排 -/
inductive HousingPriority where
  | allocation | renovation

def receivesHousingPriority (recognizedFamily housingEligible urbanEligible ruralEligible : Bool) :
    HousingPriority → Bool
  | .allocation => recognizedFamily && housingEligible
  | .renovation => recognizedFamily && (urbanEligible || ruralEligible)

theorem rural_renovation_qualifies_for_priority (housingEligible urbanEligible : Bool) :
    receivesHousingPriority true housingEligible urbanEligible true .renovation = true := by
  simp [receivesHousingPriority]

example : receivesHousingPriority true true false false .allocation = true := rfl
example : receivesHousingPriority true true false false .renovation = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省奖励和保护见义勇为人员条例»
