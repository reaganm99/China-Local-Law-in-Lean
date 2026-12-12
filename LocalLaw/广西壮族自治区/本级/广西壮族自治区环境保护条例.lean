import Std

/- 《广西壮族自治区环境保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区环境保护条例»

/- 原文
第十条　环境保护规划是生态环境保护和污染控制的基本依据，各种开发和建设活动应当符合环境保护规划的要求。
环境保护规划应当严格执行，不得擅自修改。因保护和改善环境确需修改的，县级以上人民政府生态环境主管部门应当按照原编制和批准程序办理；修改后的保护标准不得低于上级人民政府批准的环境保护规划的要求。
-/

/- 环境保护规划修改。因保护和改善环境确需修改的，由县级以上生态环境主管部门按原编制和批准程序办理，并维持上级批准的保护标准底线。 -/
def planAmendmentConditions (environmentalNeed competentDepartment originalProcedure : Bool)
    (approvedBaseline amendedStandard : Nat) : Prop :=
  environmentalNeed = true ∧ competentDepartment = true ∧ originalProcedure = true ∧
    approvedBaseline ≤ amendedStandard

theorem amendmentPreservesProtection {need department procedure : Bool} {baseline revised : Nat}
    (h : planAmendmentConditions need department procedure baseline revised) : baseline ≤ revised :=
  h.2.2.2

example : planAmendmentConditions true true true 5 5 := by unfold planAmendmentConditions; decide
example : ¬ planAmendmentConditions true true true 5 4 := by unfold planAmendmentConditions; decide

/- 原文
第三十六条　禁止在城市市区住宅楼、商住综合楼的居住功能区内，新建、扩建、改建产生油烟污染的餐饮服务业和产生环境噪声、振动污染的歌舞厅等娱乐业经营场所。商住综合楼的商业功能区内，新建、扩建、改建产生油烟污染的餐饮服务项目应当设置专用烟道，产生环境噪声、振动污染的歌舞厅等娱乐业经营场所应当符合国家规定的环境噪声标准。
禁止在商业经营活动中使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客。
-/

/- 商住综合楼商业功能区的餐饮及娱乐项目。新建、扩建或改建项目中，产生油烟污染的餐饮项目须设专用烟道，产生环境噪声或振动污染的娱乐经营场所须符合国家环境噪声标准。 -/
def commercialProjectConditions (coveredProject oilyCatering noisyEntertainment dedicatedFlue
    nationalNoiseStandardMet : Bool) : Prop :=
  (coveredProject = true ∧ oilyCatering = true → dedicatedFlue = true) ∧
  (coveredProject = true ∧ noisyEntertainment = true → nationalNoiseStandardMet = true)

theorem commercialProjectsMeetBothTriggeredRequirements {covered catering entertainment flue noise : Bool}
    (h : commercialProjectConditions covered catering entertainment flue noise)
    (hc : covered = true) (hf : catering = true) (hn : entertainment = true) :
    flue = true ∧ noise = true :=
  ⟨h.1 ⟨hc, hf⟩, h.2 ⟨hc, hn⟩⟩

example : commercialProjectConditions true true true true true := by unfold commercialProjectConditions; decide
example : ¬ commercialProjectConditions true true true true false := by unfold commercialProjectConditions; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区环境保护条例»
