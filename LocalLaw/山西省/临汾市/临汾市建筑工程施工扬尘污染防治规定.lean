import Std

/- 《临汾市建筑工程施工扬尘污染防治规定》
临汾市人民代表大会常务委员会 · 索引公布日 2026-08-08，施行日 2026-08-08
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市建筑工程施工扬尘污染防治规定»

/- 原文
第七条　市、县（市、区）人民政府生态环境、住房城乡建设、规划和自然资源、城市管理、公安、交通运输等行政主管部门应当按照各自职责将建筑工程施工扬尘污染防治列入日常监督管理范围，定期组织扬尘污染防治专项检查，加强对重点区域、重点工程、重点环节的巡查，建立建筑工程施工扬尘污染防治信息互通共享机制，促进协调联动。
-/

/- 部门职责内的日常监管。主管部门应将施工扬尘防治纳入日常监管，定期专项检查，加强重点巡查，建立信息共享机制并促进协调联动 -/
def dustOversightComplete (routineOversight periodicChecks keyPatrols informationSharing coordination : Bool) : Bool :=
  routineOversight && periodicChecks && keyPatrols && informationSharing && coordination

theorem dustOversightRequiresAllMeasures (routineOversight periodicChecks keyPatrols informationSharing coordination : Bool) :
    dustOversightComplete routineOversight periodicChecks keyPatrols informationSharing coordination = true ↔
      routineOversight = true ∧ periodicChecks = true ∧ keyPatrols = true ∧
        informationSharing = true ∧ coordination = true := by
  simp [dustOversightComplete, Bool.and_eq_true, and_assoc]

example : dustOversightComplete true true true true true = true := by decide
example : dustOversightComplete true true true false true = false := by decide

/- 原文
第二十一条　建设、施工单位以及建筑土方、渣土、垃圾等物料运输单位因扬尘污染受到行政处罚的，按照有关规定记入建筑工程责任主体诚信档案。
-/

/- 扬尘污染行政处罚的诚信记录。建设单位、施工单位或所涉物料运输单位因扬尘污染受到行政处罚的，依有关规定记入诚信档案 -/
def dustSanctionRecordApplies (developer contractor materialCarrier sanctionedForDust : Bool) : Bool :=
  (developer || contractor || materialCarrier) && sanctionedForDust

theorem dustSanctionRecordRequiresCoveredParty (developer contractor materialCarrier sanctionedForDust : Bool) :
    dustSanctionRecordApplies developer contractor materialCarrier sanctionedForDust = true ↔
      (developer = true ∨ contractor = true ∨ materialCarrier = true) ∧ sanctionedForDust = true := by
  simp [dustSanctionRecordApplies, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : dustSanctionRecordApplies false false true true = true := by decide
example : dustSanctionRecordApplies true false false false = false := by decide
example : dustSanctionRecordApplies false false false true = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市建筑工程施工扬尘污染防治规定»
