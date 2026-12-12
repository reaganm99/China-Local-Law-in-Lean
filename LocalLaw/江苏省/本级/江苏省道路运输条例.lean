import Std

/- 《江苏省道路运输条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-05-29，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
-/

namespace LocalLaw.«江苏省».«本级».«江苏省道路运输条例»

/- 原文
第二十二条　线路在县（市、区）境内或者毗邻县（市、区）间，起讫地至少有一端在乡（镇）、村，有道路旅客运输站（以下称客运站）或者固定发车点，并具备道路通行条件的，可以开行农村客运班线。
农村客运班线可以根据农村居民生产生活实际需求，实行循环营运、专线营运、公交化营运和预约营运等方式。
-/

/- 第一款农村客运班线。线路范围、乡村端点、客运站或固定发车点及道路通行条件均须符合规定。 -/
def ruralRouteEligible (sameCounty adjacentCounties ruralEndpoint passengerStation
    fixedDeparture roadPassable : Bool) : Bool :=
  (sameCounty || adjacentCounties) && ruralEndpoint &&
    (passengerStation || fixedDeparture) && roadPassable

theorem adjacentCountiesWithFixedDeparture :
    ruralRouteEligible false true true false true true = true := by decide

example : ruralRouteEligible true false true true false true = true := by decide
example : ruralRouteEligible true false false true true true = false := by decide

/- 原文
第四十三条　从事道路货物运输站（场）经营、机动车维修经营、机动车驾驶人员培训等经营活动，应当具备国家规定的条件；在依法向市场监管部门办理有关登记手续后，向所在地县（市、区）交通运输主管部门进行备案。交通运输主管部门应当将备案结果向社会公示。
-/

/- 备案时序和主管机关。所列经营活动应具备国家规定的条件，并在市场登记后向所在地县级交通运输主管部门备案。 -/
def filingDue (coveredActivity marketRegistrationComplete : Bool) : Bool :=
  coveredActivity && marketRegistrationComplete

theorem listedActivityAfterRegistration : filingDue true true = true := by decide

example : filingDue true false = false := by decide
example : filingDue false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省道路运输条例»
