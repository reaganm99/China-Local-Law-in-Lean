import Std

/- 《无锡市献血条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-03-12，施行日 2020-06-14
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市献血条例»

/- 原文
第十六条　报刊、广播、电视、网络等新闻媒体应当每年有计划地开展献血公益宣传，免费刊播献血公益广告。
车站、机场、码头、广场、公园、影剧院、商场、医院等公共场所和公交、地铁等公共交通工具的管理、运营单位，应当通过其设置或者管理的宣传栏、公共视听载体等设施，开展献血宣传。
鼓励其他具有广告发布资源的企业发布献血公益广告。
-/

/- 第一款新闻媒体公益宣传。新闻媒体每年应有计划地开展公益宣传，并免费刊播公益广告 -/
def newsMediaFulfillsPublicity (plannedAnnualPublicity freeAdvertisement : Bool) : Bool :=
  plannedAnnualPublicity && freeAdvertisement

theorem newsMediaPaidAdvertisementInsufficient (plannedAnnualPublicity : Bool) :
    newsMediaFulfillsPublicity plannedAnnualPublicity false = false := by
  cases plannedAnnualPublicity <;> decide

example : newsMediaFulfillsPublicity true true = true := by decide
example : newsMediaFulfillsPublicity false true = false := by decide

/- 原文
第三十一条　对下列单位和个人，市、县级市、区人民政府和红十字会应当按照有关规定给予表扬和奖励：
（一）无偿献血量累计一千毫升以上或者捐献造血干细胞的个人；
（二）超额完成年度献血计划的单位；
（三）在献血宣传、教育、组织、动员工作中成绩显著的单位和个人；
（四）在采供血、医疗临床用血工作中成绩显著的单位和个人；
（五）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
（六）其他对献血事业作出特殊贡献的单位和个人。
-/

/- 第二、三项对单位表扬和奖励。单位超额完成年度献血计划，或者在献血宣传、教育、组织、动员工作中成绩显著，满足所选项之一 -/
def unitQualifiesUnderItemsTwoOrThree (annualPlan actual : Nat)
    (outstandingPublicityEducationOrganizationOrMobilization : Bool) : Bool :=
  decide (annualPlan < actual) || outstandingPublicityEducationOrganizationOrMobilization

theorem unitExactlyMeetingPlanWithoutPublicityAchievement (annualPlan : Nat) :
    unitQualifiesUnderItemsTwoOrThree annualPlan annualPlan false = false := by
  simp [unitQualifiesUnderItemsTwoOrThree]

example : unitQualifiesUnderItemsTwoOrThree 10 11 false = true := by decide
example : unitQualifiesUnderItemsTwoOrThree 10 9 true = true := by decide
example : unitQualifiesUnderItemsTwoOrThree 10 10 false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市献血条例»
