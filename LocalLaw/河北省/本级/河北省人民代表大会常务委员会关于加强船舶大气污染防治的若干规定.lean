import Std

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定»

/- 原文
第四条　海事管理机构按照职责，对非渔业船舶受电设施安装、燃油使用、船舶发动机及有关设备排放检验以及船舶靠港使用岸电实施监督管理。
县级以上人民政府渔业主管部门对渔业船舶燃油使用实施监督管理。
县级以上人民政府交通运输（港口）主管部门按照职责，对码头岸电设施建设以及向靠港船舶提供岸电服务等活动实施监督管理；对渔业船舶发动机及有关设备的排放检验实施监督管理。
县级以上人民政府市场监督管理部门对生产、销售的船舶燃油质量实施监督管理。
县级以上人民政府发展改革、生态环境、财政等有关部门，根据各自职责做好船舶及其有关作业活动的大气污染防治工作。
-/

/- 第一至三款，船舶燃油使用的监管职责。按照条文所定职责分工，海事机构监管非渔业船舶燃油使用，县级以上渔业主管部门监管渔业船舶燃油使用 -/
inductive FuelUseAuthority where
  | maritime | fisheryAtOrAboveCounty
  deriving DecidableEq

def fuelUseAuthority (fishingVessel : Bool) : FuelUseAuthority :=
  if fishingVessel then .fisheryAtOrAboveCounty else .maritime

theorem fishingVesselFuelFallsUnderFisheryAuthority :
    fuelUseAuthority true = .fisheryAtOrAboveCounty := by decide

example : fuelUseAuthority false = .maritime := by decide
example : fuelUseAuthority true ≠ .maritime := by decide

/- 原文
第十三条　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。相关港口码头应当对使用岸电的船舶实施优先靠泊、优先通行等措施。
省人民政府应当组织交通运输、海事、发展改革、财政、生态环境、电力等部门建立协作监管机制，制定鼓励、扶持码头岸电设施建设、使用的政策措施。
违反本条第一款规定的，由海事管理机构、交通运输（港口）主管部门根据各自职责责令改正。
-/

/- 第一款，靠港船舶的岸电使用义务。船舶靠港且具备岸电使用条件时应按国家规定使用岸电，使用清洁低碳能源的除外 -/
def shorePowerRequired (atPort shorePowerAvailable usesCleanLowCarbonEnergy : Bool) : Bool :=
  atPort && shorePowerAvailable && !usesCleanLowCarbonEnergy

theorem cleanLowCarbonEnergyExemptsShorePower :
    shorePowerRequired true true true = false := by decide

example : shorePowerRequired true true false = true := by decide
example : shorePowerRequired true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定»
