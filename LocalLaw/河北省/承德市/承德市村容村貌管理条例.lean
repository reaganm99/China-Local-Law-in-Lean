import Std

/- 《承德市村容村貌管理条例》
承德市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
-/

namespace LocalLaw.«河北省».«承德市».«承德市村容村貌管理条例»

/- 原文
第二十九条　根据需要农村规划建设的停车场所等公共设施,建设单位或者个人应当向乡、镇人民政府提出申请,由乡、镇人民政府报市、县人民政府自然资源和规划主管部门核发建设规划许可证。
村庄内停放车辆要在规定的停车位置有序停放,不得妨碍交通、影响村容村貌。
-/

/- 村庄停车。村庄车辆停放须在规定位置且有序，不得妨碍交通或影响村容村貌。 -/
def compliantVillageParking (designated orderly obstructsTraffic harmsAppearance : Bool) : Bool :=
  designated && orderly && !obstructsTraffic && !harmsAppearance

theorem trafficObstructionPrecludesCompliantParking (designated orderly harmsAppearance : Bool) :
    compliantVillageParking designated orderly true harmsAppearance = false := by
  simp [compliantVillageParking]

example : compliantVillageParking true true false false = true := by decide
example : compliantVillageParking true true false true = false := by decide

/- 原文
第三十四条　违反本条例第十二条第一款规定,农村新建、改建、扩建项目不按照村庄规划许可规定进行建设的,由乡、镇人民政府责令停止建设,限期改正;逾期不改正的,可以拆除。
-/

/- 村庄规划许可违法建设的拆除条件。第十二条第一款所指的不按许可建设项目，在责令限期改正后逾期未改正的，可以拆除。 -/
def removalPermitted (violatesPermit correctionOrdered overdue corrected : Bool) : Bool :=
  violatesPermit && correctionOrdered && overdue && !corrected

theorem unexpiredPeriodPrecludesRemoval (violatesPermit correctionOrdered corrected : Bool) :
    removalPermitted violatesPermit correctionOrdered false corrected = false := by
  simp [removalPermitted]

example : removalPermitted true true true false = true := by decide
example : removalPermitted true true true true = false := by decide

end LocalLaw.«河北省».«承德市».«承德市村容村貌管理条例»
