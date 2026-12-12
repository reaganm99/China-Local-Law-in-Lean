import Std

/- 《南京市雨花台烈士陵园保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-01-24，施行日 2022-04-05
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
-/

namespace LocalLaw.«江苏省».«南京市».«南京市雨花台烈士陵园保护条例»

/- 原文
第十四条　雨花台烈士陵园保护范围和建设控制地带内既有建（构）筑物，不符合文物保护和英雄烈士纪念设施保护法律、法规以及相关保护规划要求的，应当依法治理。
-/

/- 既有建（构）筑物治理。既有建（构）筑物位于保护范围或建设控制地带，并不符合相关法律法规及保护规划要求时，应当依法治理 -/
def remediationDuty (inProtectedArea inConstructionControlZone complies : Bool) : Bool :=
  (inProtectedArea || inConstructionControlZone) && !complies

theorem compliancePrecludesArticle14Duty (inProtectedArea : Bool) :
    remediationDuty inProtectedArea true true = false := by
  cases inProtectedArea <;> rfl

example : remediationDuty false true false = true := rfl
example : remediationDuty false false false = false := rfl

/- 原文
第二十条　除警车、消防车、救护车、工程救险车等执行特种任务的车辆和残疾人专用车以外，未经陵园管理机构同意，其他车辆不得进入雨花台烈士陵园保护范围。
-/

/- 车辆进入保护范围的限制及例外。普通车辆未经陵园管理机构同意不得进入保护范围，执行特种任务的车辆和残疾人专用车除外 -/
def vehicleEntryBar
    (entersProtectedArea managementConsent onSpecialMission disabilityVehicle : Bool) : Bool :=
  entersProtectedArea && !managementConsent && !(onSpecialMission || disabilityVehicle)

theorem specialMissionVehicleExemptFromEntryBar (disabilityVehicle : Bool) :
    vehicleEntryBar true false true disabilityVehicle = false := rfl

example : vehicleEntryBar true false false false = true := rfl
example : vehicleEntryBar true false false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市雨花台烈士陵园保护条例»
