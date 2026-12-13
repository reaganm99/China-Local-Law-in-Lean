import Std

/- 《盘锦市物业管理条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2019-04-11，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市物业管理条例»

/- 原文
第二十九条　物业管理区域内，供水、供电、供气、供热等专业经营单位应当按照最终用户使用的计量器具显示计量值向其收取费用（未安装供热计量器具的除外），不得转嫁户外管线或者其他设施的损耗和损失。\
物业管理区域内的公共路灯、楼梯灯、人民防空工程、车库、电梯、二次供水、安全防范设施设备的用电，绿化用水用电，消防用水等的收费，应当执行居民使用价格标准。洗车、餐饮等经营性用水、用电、用气、用热除外。
专业经营单位可以委托物业服务企业代收有关费用，并按照约定支付手续费，但接受委托的物业服务企业，不得向业主收取手续费等额外费用。
专业经营单位应当承担最终用户计量器具外的户外管线或者其他设施的维修、养护责任。
-/

/- 第一款最终用户计量收费。物业管理区域内的专业经营单位依最终用户计量器具显示值收费，未安装供热计量器具的供热除外 -/
def requiresMeterBasedBilling
    (inPropertyArea professionalOperator heating heatingMeterInstalled : Bool) : Bool :=
  inPropertyArea && professionalOperator && (!heating || heatingMeterInstalled)

theorem unmeteredHeatingExcluded (inPropertyArea professionalOperator : Bool) :
    requiresMeterBasedBilling inPropertyArea professionalOperator true false = false := by
  simp [requiresMeterBasedBilling]

example : requiresMeterBasedBilling true true true true = true := by decide
example : requiresMeterBasedBilling true true true false = false := by decide
example : requiresMeterBasedBilling true true false false = true := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市物业管理条例»
