import Std

/- 《辽宁省实施《中华人民共和国防洪法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-07-27
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国防洪法》办法»

/- 原文
第二十二条　经批准在河道管理范围内占用河道堤防等水利工程设施的单位和个人，应当保证河道堤防等水利工程设施的原有功能；在行洪范围内占用水域、陆域的，应当向县以上水行政主管部门缴纳占河费。拒不缴纳的，责令停止占用。
因施工、排污造成河道淤积或者对河道堤防等水利工程设施造成损害的，由建设单位或者产权单位承担清淤和赔偿责任。
防洪区和防洪工程设施的管理
-/

/- 第一款占河费及停止占用。在行洪范围内占用水域或者陆域并拒不缴纳占河费时，责令停止占用 -/
def riverOccupationFeeDue (inFloodConveyance occupiesWater occupiesLand : Bool) : Bool :=
  inFloodConveyance && (occupiesWater || occupiesLand)

def stopOccupationForRefusal
    (inFloodConveyance occupiesWater occupiesLand refusesPayment : Bool) : Bool :=
  riverOccupationFeeDue inFloodConveyance occupiesWater occupiesLand && refusesPayment

theorem noFeeStopOutsideFloodConveyance (water land refusal : Bool) :
    stopOccupationForRefusal false water land refusal = false := rfl

example : stopOccupationForRefusal true false true true = true := by decide
example : stopOccupationForRefusal true true false false = false := by decide

/- 原文
第三十一条　在汛期，防汛指挥车辆和抢险救灾车辆免交过路（桥）费。防汛车辆标志按照行政区域由防汛指挥机构制发。
-/

/- 第一句过路及过桥费减免。汛期防汛指挥车辆和抢险救灾车辆免交过路费及过桥费 -/
def floodResponseTollExemption
    (inFloodSeason commandVehicle reliefVehicle : Bool) : Bool :=
  inFloodSeason && (commandVehicle || reliefVehicle)

theorem noTollExemptionOutsideFloodSeason (command relief : Bool) :
    floodResponseTollExemption false command relief = false := rfl

example : floodResponseTollExemption true false true = true := by decide
example : floodResponseTollExemption true false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国防洪法》办法»
