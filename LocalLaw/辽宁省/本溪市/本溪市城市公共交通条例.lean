import Std

/- 《本溪市城市公共交通条例》
本溪市人民代表大会常务委员会 · 索引公布日 2018-10-29，施行日 2018-10-29
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市城市公共交通条例»

/- 原文
第二十五条　有下列情形之一，擅自从事城市公共交通运营，可依法暂扣非法营运车辆。
（一）无城市公共交通线路经营许可证或持过期、伪造、无效城市公共交通线路经营许可证，从事城市公共交通运营的；
（二）非营运车辆招揽乘客从事城市公共交通运营行为的；
（三）非营运车辆擅自安装城市公共交通营运标志和设施的。
-/

/- 非法营运车辆暂扣。以条列的三类情形刻画可依法暂扣车辆的事由 -/
def listedDetentionGround (operatesWithInvalidOrMissingLicense
    nonOperatingVehicleSolicitsForTransit nonOperatingVehicleFittedWithoutAuthorization : Bool) :
    Bool :=
  operatesWithInvalidOrMissingLicense || nonOperatingVehicleSolicitsForTransit ||
    nonOperatingVehicleFittedWithoutAuthorization

theorem detentionGroundOfUnauthorizedFitting (invalid solicitation : Bool) :
    listedDetentionGround invalid solicitation true = true := by
  cases invalid <;> cases solicitation <;> rfl

example : listedDetentionGround false true false = true := by decide
example : listedDetentionGround false false false = false := by decide

/- 原文
第四十一条　违反本条例第三十二条第（一）项规定，由道路运输管理机构责令改正，并处罚款：
（一）未按批准的线路营运的，处以3000元罚款；
（二）擅自调整站点、营运时间，减少车辆，变更车型，越线、越站营运的，处以2000元罚款。
-/

/- 第一、二项的罚款数额。对应不同违法情形分别记录法定罚款数额 -/
inductive OperationViolation where
  | offApprovedRoute
  | listedOperatingChange

def fineYuan : OperationViolation → Nat
  | .offApprovedRoute => 3000
  | .listedOperatingChange => 2000

theorem routeFineExceedsListedChangeFine :
    fineYuan .offApprovedRoute = fineYuan .listedOperatingChange + 1000 := by
  decide

example : fineYuan .listedOperatingChange = 2000 := by decide
example : fineYuan .offApprovedRoute ≠ 2000 := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市城市公共交通条例»
