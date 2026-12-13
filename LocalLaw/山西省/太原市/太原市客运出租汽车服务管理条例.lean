import Std

/- 《太原市客运出租汽车服务管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2021-10-08
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
-/

namespace LocalLaw.«山西省».«太原市».«太原市客运出租汽车服务管理条例»

/- 原文
第十七条　从事客运出租汽车服务的驾驶员，应当持相关资质证明材料,向市客运出租汽车管理机构提出申请，经审核并经市客运出租汽车管理机构考试合格后，核发客运出租汽车驾驶员从业资格证。不合格的不予核发，并书面通知申请人。
取得从业资格证的客运出租汽车驾驶员，经客运出租汽车管理机构注册后，方可从事出租汽车客运服务。
-/

/- 驾驶员从业手续。对本条规定的从业手续，以取得从业资格证和完成管理机构注册为条件 -/
def driverFormalitiesComplete (hasCertificate registered : Bool) : Bool :=
  hasCertificate && registered

theorem certificateAloneInsufficient :
    driverFormalitiesComplete true false = false := by decide

example : driverFormalitiesComplete true true = true := by decide
example : driverFormalitiesComplete false true = false := by decide

/- 原文
第二十一条　客运出租汽车应当在批准的范围内营运，不得超范围营运，不得在异地营运，但是根据乘客要求，可以将乘客送达异地或者返回。
-/

/- 跨区域载客例外。营运限于批准范围，依乘客要求送达异地或返回属于例外 -/
def tripAllowed (withinApprovedArea passengerRequested outOfAreaDropoffOrReturn : Bool) :
    Bool :=
  withinApprovedArea || (passengerRequested && outOfAreaDropoffOrReturn)

theorem requestedTripQualifies :
    tripAllowed false true true = true := by decide

example : tripAllowed true false false = true := by decide
example : tripAllowed false false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市客运出租汽车服务管理条例»
