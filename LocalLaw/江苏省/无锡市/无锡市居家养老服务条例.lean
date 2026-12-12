import Std

/- 《无锡市居家养老服务条例》
无锡市人民代表大会常务委员会 · 索引公布日 2024-04-03，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市居家养老服务条例»

/- 原文
第十二条　镇人民政府、街道办事处应当至少配置一个建筑面积不少于一千平方米的综合性养老服务中心，在城市社区和农村社区至少配置一个建筑面积分别不少于三百平方米、一百五十平方米的社区养老服务站。
-/

/- 综合性中心与社区站的建筑面积及最低数量。综合性中心至少一个且建筑面积不少于一千平方米，城市站和农村站分别至少一个达到各自面积标准 -/
def facilityCoverage (centers urbanStations ruralStations : List Nat) : Bool :=
  centers.any (fun area => decide (1000 ≤ area)) &&
  urbanStations.any (fun area => decide (300 ≤ area)) &&
  ruralStations.any (fun area => decide (150 ≤ area))

theorem minimumFacilityAreasSuffice (center urban rural : Nat)
    (hc : 1000 ≤ center) (hu : 300 ≤ urban) (hr : 150 ≤ rural) :
    facilityCoverage [center] [urban] [rural] = true := by
  simp [facilityCoverage, hc, hu, hr]

example : facilityCoverage [1000] [300] [150] = true := by decide
example : facilityCoverage [1000] [299] [150, 150] = false := by decide
example : facilityCoverage [] [300] [150] = false := by decide

/- 原文
第十四条　新建住宅区配套建设社区居家养老服务设施的，应当依法纳入供应地块的规划条件，并在国有建设用地使用权出让合同或者划拨决定书中明确配套建设、移交的条件和要求。
-/

/- 新建住宅区配套设施的规划和用地文书。须纳入地块规划条件并由出让合同或划拨决定书明确配建、移交条件与要求 -/
def facilitiesDocumented
    (includedInPlanning contractSpecifies allocationSpecifies : Bool) : Bool :=
  includedInPlanning && (contractSpecifies || allocationSpecifies)

theorem landInstrumentsCannotReplacePlanning (contract allocation : Bool) :
    facilitiesDocumented false contract allocation = false := rfl

example : facilitiesDocumented true true false = true := by decide
example : facilitiesDocumented true false true = true := by decide
example : facilitiesDocumented true false false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市居家养老服务条例»
