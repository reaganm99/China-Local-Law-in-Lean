import Std

/- 《玉树藏族自治州野生动物保护条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州野生动物保护条例»

/- 原文
第四条　州、县（市）人民政府负责本行政区域内野生动物及其栖息地保护工作，将野生动物及其栖息地保护纳入国民经济和社会发展规划，制定野生动物及其栖息地相关保护规划和措施，保障野生动物保护所需经费。
乡镇人民政府、街道办事处应当协助上级人民政府做好野生动物保护的有关工作。
村（居）民委员会协助做好本辖区内野生动物保护的有关工作。
-/

/- 第一款。将保护纳入发展规划，制定相关保护规划和措施并保障保护经费。 -/
def article4PlanningAndFunding (included planned measures funded : Bool) : Prop :=
  included = true ∧ planned = true ∧ measures = true ∧ funded = true

theorem article4_requires_funding (included planned measures : Bool) :
    ¬ article4PlanningAndFunding included planned measures false := by
  simp [article4PlanningAndFunding]

example : article4PlanningAndFunding true true true true := by
  simp [article4PlanningAndFunding]

example : ¬ article4PlanningAndFunding true false true true := by
  simp [article4PlanningAndFunding]

/- 原文
第七条　任何组织和个人有保护野生动物及其栖息地的义务，有权举报违反野生动物保护法律法规的行为。
州、县（市）人民政府野生动物保护主管部门和其他有关部门应当建立举报制度，设立并公布野生动物违法行为举报方式；对接到的举报，及时依法处理，并将处理结果及时反馈举报人。
-/

/- 第二款。有关部门建立举报制度、设立并公布举报方式。收到举报后须及时依法处理并及时反馈。 -/
def article7ReportingDuties
    (system channelEstablished channelPublished received handled feedback : Bool) : Prop :=
  system = true ∧ channelEstablished = true ∧ channelPublished = true ∧
    (received = true → handled = true ∧ feedback = true)

theorem article7_received_requires_feedback
    (system channelEstablished channelPublished handled : Bool) :
    ¬ article7ReportingDuties system channelEstablished channelPublished true handled false := by
  simp [article7ReportingDuties]

example : article7ReportingDuties true true true false false false := by
  simp [article7ReportingDuties]

example : ¬ article7ReportingDuties true true true true false true := by
  simp [article7ReportingDuties]

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州野生动物保护条例»


/- 《玉树藏族自治州野生动物保护条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州野生动物保护条例».Extra20

/- 原文
第二十条　在本州行政区域内的长江、黄河、澜沧江的干流、支流、湖泊、水库等实施全面禁渔。禁止在本州行政区域内的长江、黄河、澜沧江流域开放水域养殖、投放外来物种或者其他非本地物种种质资源。
-/

/- 三江水域禁渔。州域内长江黄河澜沧江干支流及湖泊水库等全面禁渔 -/
def threeRiverFishingBan (withinPrefecture yangtze yellowRiver lancang coveredRiverOrWaterBody fishing : Bool) : Bool :=
  withinPrefecture && (yangtze || yellowRiver || lancang) && coveredRiverOrWaterBody && fishing

theorem threeRiverFishingBanBoundary :
    threeRiverFishingBan true true true true true true = true ∧ threeRiverFishingBan true true true true true false = false := by decide

example : threeRiverFishingBan true true true true true true = true := by decide
example : threeRiverFishingBan true true true true true false = false := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州野生动物保护条例».Extra20
