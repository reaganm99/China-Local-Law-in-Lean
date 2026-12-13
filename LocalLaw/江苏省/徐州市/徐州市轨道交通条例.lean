import Std

/- 《徐州市轨道交通条例》
徐州市人民代表大会常务委员会 · 索引公布日 2019-07-26，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市轨道交通条例»

/- 原文
第十七条　轨道交通建设工程施工对城市交通安全造成影响的，公安机关交通管理部门应当会同住房和城乡建设、交通运输、城市管理等有关主管部门和轨道交通经营单位编制交通疏解方案，避免或者减少对城市交通造成的影响，并将方案提前向社会公告。
-/

/- 交通疏解方案的编制与公告。施工影响城市交通安全时，公安机关交通管理部门应会同有关主管部门及轨道交通经营单位编制方案并提前公告 -/
def trafficPlanProcedure (affectsTrafficSafety jointlyPrepared announcedInAdvance : Bool) : Bool :=
  !affectsTrafficSafety || (jointlyPrepared && announcedInAdvance)

theorem trafficPlanProcedureWhenAffected (jointlyPrepared announcedInAdvance : Bool) :
    trafficPlanProcedure true jointlyPrepared announcedInAdvance =
      (jointlyPrepared && announcedInAdvance) := rfl

example : trafficPlanProcedure true true true = true := rfl
example : trafficPlanProcedure true true false = false := rfl
example : trafficPlanProcedure true false true = false := rfl
example : trafficPlanProcedure false false false = true := rfl

/- 原文
第三十二条　轨道交通票价实行政府定价。
制定和调整轨道交通票价应当依法进行，广泛听取社会各方面意见。
-/

/- 轨道交通票价制定和调整。票价实行政府定价，制定和调整均须依法进行并广泛听取社会各方面意见 -/
inductive FareAction where
  | set
  | adjust

def fareProcedure (action : FareAction)
    (governmentPricing lawful broadConsultation : Bool) : Bool :=
  match action with
  | .set | .adjust => governmentPricing && lawful && broadConsultation

theorem fareSettingAndAdjustmentRequirements (action : FareAction)
    (governmentPricing lawful broadConsultation : Bool) :
    fareProcedure action governmentPricing lawful broadConsultation =
      (governmentPricing && lawful && broadConsultation) := by
  cases action <;> rfl

example : fareProcedure .set true true true = true := rfl
example : fareProcedure .adjust true true false = false := rfl
example : fareProcedure .set false true true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市轨道交通条例»


/- 《徐州市轨道交通条例》
徐州市人民代表大会常务委员会 · 索引公布日 2019-07-26，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市轨道交通条例».Extra23

/- 原文
第二十三条　在轨道交通特别保护区内，除下列工程建设项目外，不得进行其他建设活动：
依法办理许可手续的市政、交通、水务、园林和人防等工程；
应急抢修；
（三）控制保护区设立前已经取得规划许可的建设项目；
（四）依法取得规划、建设许可的改建、扩建项目；
（五）经依法批准的与轨道交通整体设计、融合建设的建设项目。
-/

/- 全文。特别保护区禁止非列举建设，依法许可等法定项目除外。 -/
def specialRailZoneProhibition23 (specialZone construction licensedPublicWorks emergencyRepair priorPlanningPermit licensedAlteration approvedIntegratedRail : Bool) : Bool := specialZone && construction && !(licensedPublicWorks || emergencyRepair || priorPlanningPermit || licensedAlteration || approvedIntegratedRail)
theorem specialRailZoneProhibition23Positive : specialRailZoneProhibition23 true true false false false false false = true := rfl
example : specialRailZoneProhibition23 true true false false false false false = true := rfl
example : specialRailZoneProhibition23 true true false false false false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市轨道交通条例».Extra23
