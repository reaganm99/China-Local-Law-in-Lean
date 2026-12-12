import Std

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2014-07-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国水土保持法》办法»

/- 原文
第十一条　在山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域，开办可能造成水土流失的生产建设项目，生产建设单位应当在项目环境影响评价编制阶段编制水土保持方案，报县级以上人民政府水行政主管部门审批，并按照经批准的水土保持方案，采取水土流失预防和治理措施。
生产建设单位没有能力编制水土保持方案的，应当委托具备相应技术条件的机构编制。
-/

/- 第一款方案编制和第二款委托编制。存在水土流失可能且项目位于山区、丘陵区或规划确定的其他易发生水土流失区域的，建设单位应编制方案。应编制方案但无编制能力的，须委托有相应技术条件的机构编制。 -/
def requiresConservationPlan (mountain hill plannedProneArea mayCauseErosion : Bool) :
    Prop :=
  (mountain = true ∨ hill = true ∨ plannedProneArea = true) ∧ mayCauseErosion = true

def requiresQualifiedCommission (mountain hill plannedProneArea mayCauseErosion
    canPrepare : Bool) : Prop :=
  requiresConservationPlan mountain hill plannedProneArea mayCauseErosion ∧
    canPrepare = false

theorem noErosionRiskExcludesCommissioning (mountain hill plannedProneArea : Bool) :
    ¬ requiresQualifiedCommission mountain hill plannedProneArea false false := by
  intro h
  exact Bool.noConfusion h.1.2

example : requiresQualifiedCommission false true false true false := by
  unfold requiresQualifiedCommission requiresConservationPlan
  decide

example : ¬ requiresQualifiedCommission false true false true true := by
  unfold requiresQualifiedCommission requiresConservationPlan
  decide

example : ¬ requiresQualifiedCommission false false false true false := by
  unfold requiresQualifiedCommission requiresConservationPlan
  decide

/- 原文
第十三条　生产建设单位在生产建设过程中，应当采取截排水沟、沉沙池、拦挡、苫盖、洒水等临时防护措施；对废弃的砂、石、土、矸石、尾矿、废渣等存放地，应当采取拦挡、坡面防护、防洪排导等措施；对连续堆放期超过一年的，应当分期分块采用植被或者复耕措施，防止水土流失。
-/

/- 废弃物连续堆放的附加措施。连续堆放废弃物超过一年时，应分期分块采取植被或复耕措施。时长参数以整年附加日数是否为零区分周年当天与周年以后。 -/
def requiresStagedRevegetationOrRecultivation
    (isWasteStockpile : Bool) (completeYears extraDays : Nat) : Prop :=
  isWasteStockpile = true ∧
    (1 < completeYears ∨ (completeYears = 1 ∧ 0 < extraDays))

theorem oneYearWithoutExtraDaysDoesNotTrigger (isWasteStockpile : Bool) :
    ¬ requiresStagedRevegetationOrRecultivation isWasteStockpile 1 0 := by
  intro h
  have impossible : ¬ (1 < (1 : Nat) ∨ ((1 : Nat) = 1 ∧ 0 < (0 : Nat))) := by decide
  exact impossible h.2

example : requiresStagedRevegetationOrRecultivation true 1 1 := by
  unfold requiresStagedRevegetationOrRecultivation
  decide

example : ¬ requiresStagedRevegetationOrRecultivation false 2 0 := by
  unfold requiresStagedRevegetationOrRecultivation
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国水土保持法》办法»
