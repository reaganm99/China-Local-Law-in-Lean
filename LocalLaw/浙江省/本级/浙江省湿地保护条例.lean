import Std

/- 《浙江省湿地保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-02-02
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
-/

namespace LocalLaw.«浙江省».«本级».«浙江省湿地保护条例»

/- 原文
第二十条　生态景观优美、生物多样性丰富、人文景观集中、旅游资源独特的湿地，可以按照国家和省有关规定设立国家湿地公园和省级湿地公园。
面积在二十公顷以上，并具备下列条件之一的湿地，可以申请设立省级湿地公园：
（一）具有独特的湿地自然景观和较高历史文化价值；
（二）湿地生态系统在本省范围内具有典型性；
（三）湿地生物多样性丰富，具有重要或者特殊科学研究、宣传教育价值。
新设立湿地公园不得与其他自然保护地重叠或者交叉。
-/

/- 第二款、第三款。省级湿地公园申请适用二十公顷起的面积门槛及三项择一条件，新设立还禁止与其他自然保护地重叠或者交叉。 -/
def provincialParkApplication (areaSquareMetres : Nat)
    (distinctLandscapeAndCulture representativeEcosystem biodiversityAndValue : Bool) : Bool :=
  decide (200000 ≤ areaSquareMetres) &&
    (distinctLandscapeAndCulture || representativeEcosystem || biodiversityAndValue)

def newParkSeparation (overlap intersection : Bool) : Bool :=
  !overlap && !intersection

theorem below_minimum_area_bars_application (area : Nat) (landscape typical diversity : Bool)
    (h : area < 200000) : provincialParkApplication area landscape typical diversity = false := by
  simp [provincialParkApplication, Nat.not_le.mpr h]

example : provincialParkApplication 200000 false true false = true := by decide
example : provincialParkApplication 199999 true true true = false := by decide
example : newParkSeparation false true = false := by decide

/- 原文
第三十六条　县级以上人民政府及其有关部门根据本行政区域湿地保护需要，对破碎化严重或者生态功能退化的湿地进行科学论证。经论证确需且有条件恢复的湿地，纳入湿地修复计划并组织实施，恢复湿地面积，提升湿地生态系统质量。
县级以上人民政府及其有关部门对生态功能严重退化的重要湿地、红树林湿地优先实施修复。
-/

/- 第一款、第二款。严重破碎或生态功能退化的湿地进入科学论证范围，经论证确需且有条件恢复者纳入修复计划，重要湿地和红树林湿地在生态功能严重退化时优先修复。 -/
def wetlandAssessment (severelyFragmented degraded : Bool) : Bool :=
  severelyFragmented || degraded

def wetlandRestorationPlan (assessed necessary feasible : Bool) : Bool :=
  assessed && necessary && feasible

def priorityWetlandRestoration (severelyDegraded important mangrove : Bool) : Bool :=
  severelyDegraded && (important || mangrove)

theorem plan_requires_restoration_feasibility (assessed necessary feasible : Bool) :
    wetlandRestorationPlan assessed necessary feasible = true → feasible = true := by
  simp [wetlandRestorationPlan]

example : wetlandRestorationPlan true true true = true := by decide
example : wetlandRestorationPlan true true false = false := by decide
example : priorityWetlandRestoration true false true = true := by decide
example : priorityWetlandRestoration false true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省湿地保护条例»
