import Std

/- 《南京市公共客运管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2011-07-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
-/

namespace LocalLaw.«江苏省».«南京市».«南京市公共客运管理条例»

/- 原文
第八条　市交通运输行政主管部门会同市住房和城乡建设、规划、国土、公安等部门，根据城市总体规划编制本市公共客运发展规划和公共客运设施控地规划，报市人民政府批准后实施。
区、县人民政府根据本市公共客运发展规划组织编制本行政区域公共客运发展规划，报市交通运输行政主管部门备案。
编制公共客运发展规划应当广泛征求社会公众意见，并向社会公示规划草案。
-/

/- 市、区、县公共客运发展规划编制。市级规划由市政府批准后实施，区县规划报市交通运输主管部门备案，发展规划编制时征求公众意见并公示草案。 -/
def developmentPlanProcedure (cityLevel approved filed consulted published : Bool) : Bool :=
  (if cityLevel then approved else filed) && (consulted && published)

theorem cityPlanRequiresApprovalAndConsultation (approved filed consulted published : Bool) :
    developmentPlanProcedure true approved filed consulted published =
      (approved && (consulted && published)) := by
  rfl

example : developmentPlanProcedure false false true true true = true := by decide
example : developmentPlanProcedure true true false true false = false := by decide

/- 原文
第三十七条　乘坐公共汽车应当主动购票或者出示有效乘车凭证。
下列人员可以免费乘坐公共汽车：
（一）持有《革命伤残军人证》和《因公伤残警察证》的；
（二）持有《老干部离休荣誉证》的；
（三）盲人；
（四）持有老年免费优惠卡的；
（五）儿童身高符合免费乘车条件的。
六十至六十九周岁的老年人、十八周岁以下的在校学生，可以持卡优惠乘坐公共汽车。
禁止持伪造的免费、优惠凭证或者冒用他人免费、优惠凭证乘车。
-/

/- 公交持卡优惠及凭证限制。六十至六十九周岁老年人或十八周岁以下在校学生可持卡优惠乘车，禁止持伪造或冒用他人的优惠凭证乘车。 -/
def eligibleForBusDiscount (age : Nat) (currentlyEnrolled validOwnCard : Bool) : Bool :=
  validOwnCard &&
    ((decide (60 ≤ age) && decide (age ≤ 69)) ||
      (currentlyEnrolled && decide (age < 18)))

theorem studentAgedEighteenIneligible (validOwnCard : Bool) :
    eligibleForBusDiscount 18 true validOwnCard = false := by
  cases validOwnCard <;> decide

example : eligibleForBusDiscount 69 false true = true := by decide
example : eligibleForBusDiscount 17 true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市公共客运管理条例»
