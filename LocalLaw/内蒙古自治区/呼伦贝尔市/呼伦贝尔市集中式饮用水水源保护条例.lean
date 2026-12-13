import Std

/- 《呼伦贝尔市集中式饮用水水源保护条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市集中式饮用水水源保护条例»

/- 原文
第二十八条　市、旗（市、区）人民政府其他有关部门应当按照各自职责做好集中式饮用水水源保护和管理相关工作：
（一）住房城乡建设主管部门负责本行政区域内城镇供水工作，负责供水设施建设以及监督管理；
（二）自然资源主管部门将集中式饮用水水源保护和相关建设项目纳入国土空间规划和矿产资源总体规划，依法查处集中式饮用水水源保护区内违法用地和矿产勘查、开采行为；
（三）农牧主管部门负责集中式饮用水水源保护区内种养殖业监督管理，指导农药、化肥使用、畜禽粪污等种养殖业废弃物的综合利用；
（四）应急管理主管部门协调指导集中式饮用水水源各类突发事件的应急救援工作；
（五）卫生健康主管部门负责集中式饮用水水质监测工作，并定期向社会公布出厂水和末梢水水质监测结果；
（六）交通运输主管部门建设并维护穿越集中式饮用水水源保护区新建、改建、扩建道路和桥梁的防护以及应急设施；
（七）公安机关加强对穿越集中式饮用水水源保护区危险化学品运输车辆的道路交通安全管理，依法查处故意损毁、盗窃集中式饮用水水源相关设施设备的行为。
上述主管部门应当履行法律、法规规定的集中式饮用水水源其他监督管理职责。
-/

/- 第六项交通运输主管部门职责。穿越水源保护区的新建、改建或扩建道路和桥梁须由交通运输主管部门建设并维护防护和应急设施 -/
inductive TransportProject where
  | road | bridge | other
  deriving DecidableEq

inductive TransportWork where
  | newConstruction | reconstruction | expansion | routineMaintenance
  deriving DecidableEq

def transportFacilitiesDuty (project : TransportProject) (work : TransportWork)
    (crossesProtectionZone : Bool) : Bool :=
  crossesProtectionZone &&
    (project == .road || project == .bridge) &&
    (work == .newConstruction || work == .reconstruction || work == .expansion)

theorem bridgeExpansionDutyRequiresCrossing (crossesProtectionZone : Bool) :
    transportFacilitiesDuty .bridge .expansion crossesProtectionZone = crossesProtectionZone := by
  cases crossesProtectionZone <;> rfl

example : transportFacilitiesDuty .road .reconstruction true = true := rfl
example : transportFacilitiesDuty .bridge .expansion false = false := rfl
example : transportFacilitiesDuty .road .routineMaintenance true = false := rfl

/- 原文
第三十条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 违法行为的处罚依据。违反本条例且有关法律、法规已有具体处罚规定的，依已有规定 -/
def refersToExistingPenalty (violatesOrdinance specificPenaltyAlreadyProvided : Bool) : Bool :=
  violatesOrdinance && specificPenaltyAlreadyProvided

theorem specificPenaltyRequiredForReferral (specificPenaltyAlreadyProvided : Bool) :
    refersToExistingPenalty true specificPenaltyAlreadyProvided = true ↔
      specificPenaltyAlreadyProvided = true := by
  cases specificPenaltyAlreadyProvided <;> decide

example : refersToExistingPenalty true true = true := rfl
example : refersToExistingPenalty true false = false := rfl
example : refersToExistingPenalty false true = false := rfl

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市集中式饮用水水源保护条例»
