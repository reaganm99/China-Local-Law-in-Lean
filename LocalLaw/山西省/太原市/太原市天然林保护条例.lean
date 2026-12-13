import Std

/- 《太原市天然林保护条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128795f6b36a7
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
-/

namespace LocalLaw.«山西省».«太原市».«太原市天然林保护条例»

/- 原文
第十五条　市、县（市、区）林业行政主管部门应当定期对天然林资源消长、病虫害及火险等情况进行监测，并将监测结果报同级人民政府和上级林业行政主管部门。
-/

/- 天然林资源定期监测及其结果报送。以资源消长、病虫害及火险三个列举事项和两个报送对象作为覆盖条件 -/
def monitoringAndReports
    (resourceChange pests fireRisk sameLevelGovernment superiorForestry : Bool) : Bool :=
  resourceChange && pests && fireRisk && sameLevelGovernment && superiorForestry

theorem missingSuperiorReportFails (resourceChange pests fireRisk sameLevelGovernment : Bool) :
    monitoringAndReports resourceChange pests fireRisk sameLevelGovernment false = false := by
  simp [monitoringAndReports]

example : monitoringAndReports true true true true true = true := by decide
example : monitoringAndReports true true true false true = false := by decide

/- 原文
第二十六条　违反本条例第二十一条规定的，由林业行政主管部门没收非法经营的木材和违法所得，并处违法所得二倍以下的罚款。
-/

/- 违反第二十一条的没收项目和罚款上限。没收非法经营的木材及违法所得，并对罚款施加违法所得两倍上限 -/
def meetsPenaltyRequirements (woodConfiscated proceedsConfiscated : Bool)
    (illegalProceeds fine : Nat) : Prop :=
  woodConfiscated = true ∧ proceedsConfiscated = true ∧ fine ≤ 2 * illegalProceeds

theorem fineOverTwiceFails (woodConfiscated proceedsConfiscated : Bool)
    (illegalProceeds fine : Nat) (over : 2 * illegalProceeds < fine) :
    ¬ meetsPenaltyRequirements woodConfiscated proceedsConfiscated illegalProceeds fine :=
  fun penalty => Nat.not_le_of_lt over penalty.2.2

example : meetsPenaltyRequirements true true 700 1400 := by unfold meetsPenaltyRequirements; decide
example : ¬ meetsPenaltyRequirements true true 700 1401 := by unfold meetsPenaltyRequirements; decide

end LocalLaw.«山西省».«太原市».«太原市天然林保护条例»


/- 《太原市天然林保护条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128795f6b36a7
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
-/

namespace LocalLaw.«山西省».«太原市».«太原市天然林保护条例».Extra19

/- 原文
第十九条　在天然林保护范围内，严格限制勘查、开采矿藏和各项建设工程。
-/

/- 全文。天然林保护范围内严格限制矿产勘查开采及建设工程。 -/
def forestDevelopmentRestriction19 (withinNaturalForestProtection mineralExploration mining construction : Bool) : Bool := withinNaturalForestProtection && (mineralExploration || mining || construction)
theorem forestDevelopmentRestriction19Positive : forestDevelopmentRestriction19 true false false true = true := rfl
example : forestDevelopmentRestriction19 true false false true = true := rfl
example : forestDevelopmentRestriction19 false false false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市天然林保护条例».Extra19
