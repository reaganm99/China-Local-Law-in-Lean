import Std

/- 《南京市城市绿化条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-08-13，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
-/

namespace LocalLaw.«江苏省».«南京市».«南京市城市绿化条例»

/- 原文
第十六条　建设工程项目附属绿化工程应当与主体工程统一安排施工，在不迟于主体工程建成后的第一个绿化季节完成。建设工程项目附属绿化工程建设费用纳入建设工程项目总投资。
居住区建设工程项目分期建设的，其附属绿化工程的建设时序，根据规划条件，作为国有土地使用权出让合同或者划拨土地条件的内容应当予以明确。居住区建设工程项目附属绿化用地的面积和位置应当在房屋买卖合同中予以明示。
-/

/- 建设工程项目附属绿化工程的施工安排与完工期限。附属绿化工程与主体工程统一安排施工，最迟在主体工程建成后的第一个绿化季节完成。 -/
def ancillaryGreeningSchedule (coordinated : Bool)
    (completionSeason firstGreeningSeason : Nat) : Prop :=
  coordinated = true ∧ completionSeason ≤ firstGreeningSeason

theorem ancillaryGreeningAtFirstSeason (season : Nat) :
    ancillaryGreeningSchedule true season season :=
  ⟨rfl, Nat.le_refl _⟩

example : ancillaryGreeningSchedule true 3 4 := by
  unfold ancillaryGreeningSchedule
  decide

example : ¬ ancillaryGreeningSchedule true 5 4 := by
  unfold ancillaryGreeningSchedule
  decide

example : ¬ ancillaryGreeningSchedule false 4 4 := by
  unfold ancillaryGreeningSchedule
  decide

/- 原文
第三十八条　除抢险救灾外，大修剪、移植或者砍伐城市树木，大修剪、移植古树名木以及临时占用城市绿地的，施工单位应当在现场显著位置设立公示牌进行公示。公示期自施工之日起至完工之日止。公示牌应当注明批准机关、批准项目、批准期限、施工单位、施工负责人及监督电话等。
-/

/- 第38条所列施工的现场公示义务。对列举的树木处理及临时占用绿地施工设置现场公示牌，抢险救灾除外。 -/
inductive GreeningWork
  | urbanTreeMajorPruning | urbanTreeTransplant | urbanTreeFelling
  | heritageTreeMajorPruning | heritageTreeTransplant | temporaryGreenSpaceUse | other

def greeningWorkRequiresNotice (work : GreeningWork) (emergency : Bool) : Bool :=
  match work with
  | .other => false
  | _ => !emergency

theorem emergencyWorkExemptFromNotice (work : GreeningWork) :
    greeningWorkRequiresNotice work true = false := by
  cases work <;> rfl

example : greeningWorkRequiresNotice .temporaryGreenSpaceUse false = true := rfl

example : greeningWorkRequiresNotice .urbanTreeTransplant true = false := rfl

example : greeningWorkRequiresNotice .other false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市城市绿化条例»
