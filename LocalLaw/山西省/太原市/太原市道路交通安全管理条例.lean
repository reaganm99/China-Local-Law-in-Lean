import Std

/- 《太原市道路交通安全管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2019-04-08，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
-/

namespace LocalLaw.«山西省».«太原市».«太原市道路交通安全管理条例»

/- 原文
第十二条　新建、改建、扩建大型建筑项目，应当由市、县(市、区)人民政府组织城乡规划、公安机关交通管理部门以及其他有关部门进行道路交通影响评价。对道路交通有不利影响的，应当提出改进措施，消除不利影响;对道路交通有重大不利影响，又无法消除的，不予批准。
-/

/- 大型建筑项目道路交通影响评价后的不予批准。新建、改建、扩建的大型建筑项目有重大且无法消除的交通不利影响时不予批准 -/
def refuseForImpact (coveredProject majorAdverseImpact removable : Bool) : Bool :=
  coveredProject && majorAdverseImpact && !removable

theorem requiresScopeAndUnremovableMajorImpact (covered major removable : Bool) :
    refuseForImpact covered major removable = true ↔
      covered = true ∧ major = true ∧ removable = false := by
  cases covered <;> cases major <;> cases removable <;> decide

example : refuseForImpact true true false = true := rfl
example : refuseForImpact true true true = false := rfl

/- 原文
第二十四条　损坏道路交通安全设施的责任人应当承担恢复原状或者赔偿责任。
责任人要求自行恢复原状的，应当征得公安机关交通管理部门同意，并经公安机关交通管理部门验收合格后方可安装。
责任人缴纳赔偿费用的数额，应当依据评估机构出具的评估报告和成本进行赔偿。
-/

/- 损坏道路交通安全设施的责任人自行恢复并安装。在责任人要求自行恢复的情形，安装前须获得公安机关交通管理部门同意并经该部门验收合格 -/
def meetsInstallationConditions (consent accepted : Bool) : Bool :=
  consent && accepted

theorem installationRequiresConsentAndAcceptance (consent accepted : Bool) :
    meetsInstallationConditions consent accepted = true ↔
      consent = true ∧ accepted = true := by
  cases consent <;> cases accepted <;> decide

example : meetsInstallationConditions true true = true := rfl
example : meetsInstallationConditions true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市道路交通安全管理条例»


/- 《太原市道路交通安全管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2019-04-08，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
-/

namespace LocalLaw.«山西省».«太原市».«太原市道路交通安全管理条例».Extra18

/- 原文
第十八条　机动车驾驶人吸食、注射毒品或者长期服用国家管制的精神药品或者麻醉药品成瘾尚未戒除的，不得驾驶机动车。
-/

/- 行政禁驾。法定吸食注射毒品或未戒除受管制药品成瘾的机动车驾驶人不得驾驶。 -/
def motorDrivingRestriction18 (motorVehicleDriver usedIllegalDrugs unresolvedControlledMedicationDependence : Bool) : Bool := motorVehicleDriver && (usedIllegalDrugs || unresolvedControlledMedicationDependence)
theorem motorDrivingRestriction18Positive : motorDrivingRestriction18 true false true = true := rfl
example : motorDrivingRestriction18 true false true = true := rfl
example : motorDrivingRestriction18 true false false = false := rfl

/- 原文
第二十七条　禁止下列车辆在快速路、高架道路或者上跨式立交桥通行：
1.  特型机动车、中型和重型专项作业车、轮式专用机械车以及运输危险物品的车辆；
2.  悬挂教练汽车号牌和试验用临时行驶车号牌的机动车；
3.  铰接式客车、拖挂施工机具的车辆、专项作业车;
4.  非机动车；
（五）根据道路通行管理需要禁止通行的其他车辆。
-/

/- 全文。快速路高架及上跨立交禁止所列车辆通行。 -/
def limitedRoadVehicleBan27 (expressRoad elevatedRoad overpass specialVehicle trainingOrTestPlate articulatedOrConstructionTrailer nonMotorized otherDesignated : Bool) : Bool := (expressRoad || elevatedRoad || overpass) && (specialVehicle || trainingOrTestPlate || articulatedOrConstructionTrailer || nonMotorized || otherDesignated)
theorem limitedRoadVehicleBan27Positive : limitedRoadVehicleBan27 false false true false false false true false = true := rfl
example : limitedRoadVehicleBan27 false false true false false false true false = true := rfl
example : limitedRoadVehicleBan27 false false false false false false true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市道路交通安全管理条例».Extra18
