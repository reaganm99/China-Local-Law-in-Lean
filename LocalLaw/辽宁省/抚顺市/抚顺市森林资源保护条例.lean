import Std

/- 《抚顺市森林资源保护条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2025-12-19，施行日 2026-03-12
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市森林资源保护条例»

/- 原文
第十九条　用于矿藏勘查、开采的林地，由矿业权人承担生态修复责任，其矿山生态修复责任不因采矿权消灭而免除。未取得采矿许可证擅自采矿的或者超越批准的矿区范围采矿的，非法开采行为人除依法承担相应法律责任外，还应当承担生态修复责任；矿山地质环境治理恢复责任人灭失或者无法确认的，由矿山所在地的市、县（区）自然资源主管部门，使用经市、县（区）人民政府批准设立的政府专项资金进行治理恢复。
-/

/- 第十九条末句。矿山地质环境治理恢复责任人灭失或无法确认时，由所在地自然资源主管部门使用经相应人民政府批准设立的专项资金进行治理恢复 -/
def publicRestorationRequired (responsiblePartyCeased identifiable : Bool) : Prop :=
  responsiblePartyCeased = true ∨ identifiable = false

theorem unidentifiableResponsibilityTriggersPublicRestoration (ceased : Bool) :
    publicRestorationRequired ceased false :=
  Or.inr rfl

example : publicRestorationRequired false false := Or.inr rfl
example : ¬ publicRestorationRequired false true := by
  unfold publicRestorationRequired
  decide

/- 原文
第二十八条　森林和林木的采伐实行限额管理。法律、法规规定不纳入森林采伐限额的林木和树木除外。
市、县（区）、乡（镇）人民政府不得突破上级人民政府下达的集体林五年森林采伐限额总量。在同一个五年计划期内，同一编限单位上年度结余限额可向以后各年度结转。
非林地上的农田防护林、防风固沙林、护路林、护岸护堤林和城镇林木等的更新采伐，由有关主管部门按照规定管理。
-/

/- 第二十八条第二款。同一五年计划期内，同一编限单位可以向以后各年度结转上年度结余限额，集体林五年采伐总量不得突破上级下达的限额 -/
def unusedQuotaCarryover (samePlan sameUnit : Bool) (unused : Nat) : Prop :=
  samePlan = true ∧ sameUnit = true ∧ 0 < unused

theorem carryoverRequiresSamePlanAndUnit
    (samePlan sameUnit : Bool) (unused : Nat)
    (eligible : unusedQuotaCarryover samePlan sameUnit unused) :
    samePlan = true ∧ sameUnit = true :=
  ⟨eligible.1, eligible.2.1⟩

example : unusedQuotaCarryover true true 3 := by
  unfold unusedQuotaCarryover
  decide
example : ¬ unusedQuotaCarryover false true 3 := by
  unfold unusedQuotaCarryover
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市森林资源保护条例»


/- 《抚顺市森林资源保护条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2025-12-19，施行日 2026-03-12
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市森林资源保护条例».Extra2

/- 原文
第二条　凡在本市行政区域内从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动，均须遵守本条例。
-/

/- 地域及活动范围。市域内森林、林木的保护、培育、利用及森林、林木、林地经营管理均适用。 -/
def forestryActivityInScope (withinCity : Bool) (forestOrTrees : Bool) (protection : Bool) (cultivation : Bool) (utilization : Bool) (forestTreesOrLand : Bool) (management : Bool) : Bool := withinCity && ((forestOrTrees && (protection || cultivation || utilization)) || (forestTreesOrLand && management))

theorem forestryActivityInScope_criterion (withinCity : Bool) (forestOrTrees : Bool) (protection : Bool) (cultivation : Bool) (utilization : Bool) (forestTreesOrLand : Bool) (management : Bool) :
    forestryActivityInScope withinCity forestOrTrees protection cultivation utilization forestTreesOrLand management = true ↔ (withinCity && ((forestOrTrees && (protection || cultivation || utilization)) || (forestTreesOrLand && management))) = true := by
  simp [forestryActivityInScope]

example : forestryActivityInScope true false false false false true true = true := by decide
example : forestryActivityInScope false true true true true true true = false := by decide

/- 原文
第三十条　对下列林木优先安排采伐指标：
（一）因病虫、火烧、风倒和雪压等灾害，需要及时清理的林木；
（二）旨在加强森林保护和培育试验性质采伐的林木；
（三）国家规定的其他应当优先安排采伐的林木。
-/

/- 优先安排采伐指标。灾害后需要及时清理、为加强森林保护和培育作试验采伐、国家规定的其他优先情形均优先。 -/
def hasHarvestPriority (disaster : Bool) (urgentClearance : Bool) (protectionAndCultivationTrial : Bool) (nationalPriority : Bool) : Bool := (disaster && urgentClearance) || protectionAndCultivationTrial || nationalPriority

theorem hasHarvestPriority_criterion (disaster : Bool) (urgentClearance : Bool) (protectionAndCultivationTrial : Bool) (nationalPriority : Bool) :
    hasHarvestPriority disaster urgentClearance protectionAndCultivationTrial nationalPriority = true ↔ ((disaster && urgentClearance) || protectionAndCultivationTrial || nationalPriority) = true := by
  simp [hasHarvestPriority]

example : hasHarvestPriority true true false false = true := by decide
example : hasHarvestPriority true false false false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市森林资源保护条例».Extra2
