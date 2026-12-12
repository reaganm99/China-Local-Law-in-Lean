import Std

/- 《衢州市围棋发展振兴条例》
衢州市人民代表大会常务委员会 · 索引公布日 2022-03-15，施行日 2022-04-01
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市围棋发展振兴条例»

/- 原文
第三十八条　市、县（市、区）旅游主管部门在编制旅游发展规划时应当体现烂柯围棋文化的传承和围棋产业的发展。
鼓励旅行社设置与烂柯围棋文化相关的旅游线路，规范和引导围棋旅游线路的建设。
市、县（市、区）旅游主管部门对本行政区域内导游提供免费的烂柯围棋文化以及相关知识岗前培训。
-/

/- 旅游发展规划。市、县（市、区）旅游主管部门编制的旅游发展规划应同时体现烂柯围棋文化传承和围棋产业发展。 -/
def tourismPlanContent (cultureHeritage goIndustryDevelopment : Bool) : Bool :=
  cultureHeritage && goIndustryDevelopment

theorem tourismPlanIncludesBothSubjects :
    tourismPlanContent true true = true := rfl

example : tourismPlanContent true false = false := rfl
example : tourismPlanContent false true = false := rfl

/- 原文
第四十条　市、县（市、区）人民政府对本行政区域内在围棋发展振兴工作中有下列突出成绩的组织和个人，应当予以奖励：
（一）围棋文化艺术作品获得省部级以上奖项荣誉的；
（二）幼儿园、中小学校围棋教育成绩突出的；
（三）围棋协会、围棋棋院、围棋俱乐部以及围棋培训机构等单位，组织开展公益性围棋普及活动，成效明显的；
（四）围棋队伍代表衢州参加全国性围棋赛事，成绩突出的；
（五）组织或者个人参加省部级以上围棋赛事，成绩突出的；
（六）新获得围棋一定段位的棋手及其教练；
（七）旅行社设置与烂柯围棋文化相关的旅游线路，被纳入精品线路的；
（八）其他对围棋发展振兴有突出贡献的。
-/

/- 围棋文化艺术作品获奖奖励。对本行政区域内凭围棋文化艺术作品获得省部级以上奖项荣誉的组织和个人，市、县（市、区）人民政府应予奖励。 -/
inductive GoArtsAwardLevel where
  | belowProvincialOrMinisterial
  | provincialOrMinisterial
  | aboveProvincialOrMinisterial

def qualifiesForGoArtsReward
    (withinJurisdiction goArtsWork : Bool) (level : GoArtsAwardLevel) : Bool :=
  withinJurisdiction && goArtsWork &&
    match level with
    | .belowProvincialOrMinisterial => false
    | .provincialOrMinisterial | .aboveProvincialOrMinisterial => true

theorem provincialAwardQualifies :
    qualifiesForGoArtsReward true true .provincialOrMinisterial = true := rfl

example : qualifiesForGoArtsReward true true .aboveProvincialOrMinisterial = true := rfl
example : qualifiesForGoArtsReward true true .belowProvincialOrMinisterial = false := rfl
example : qualifiesForGoArtsReward false true .provincialOrMinisterial = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市围棋发展振兴条例»
