import Std

/- 《徐州市堤坝管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市堤坝管理条例»

/- 原文
第十条　河道堤防应当在确保防洪安全、供水安全的前提下建设护堤林带、护坡草皮、排水沟、挡水子堰、跌水等工程；水库大坝可以种植草皮，不得栽植影响安全的树木。
土质较差的堤坝、洪水渗透可能诱发崩塌的堤坝以及重要地段的堤坝，应当进行工程加固处理。
-/

/- 第二款堤坝工程加固。土质较差、洪水渗透可能诱发崩塌、位于重要地段三者满足其一即须加固。 -/
def reinforcementRequired (poorSoil seepageCollapse importantSection : Bool) : Bool :=
  poorSoil || seepageCollapse || importantSection

theorem reinforcement_required_at_important_section (poorSoil seepageCollapse : Bool) :
    reinforcementRequired poorSoil seepageCollapse true = true := by
  cases poorSoil <;> cases seepageCollapse <;> decide

example : reinforcementRequired false true false = true := by decide
example : reinforcementRequired false false false = false := by decide

/- 原文
第十八条　违反本条例第十三条第一款规定，未经水行政主管部门同意，砍伐护堤、护岸林木的，由县级以上水行政主管部门责令停止违法行为、采取补救措施，没收违法所得，并可处以砍伐林木价值三倍以下的罚款。
-/

/- 未经同意砍伐护堤护岸林木的裁量罚款。以同一货币单位的自然数表示金额，本条罚款适用未经同意砍伐受保护林木的情形，罚款不得超过林木价值的三倍。 -/
def unauthorizedFellingFineWithinArticle
    (felledProtectedTrees obtainedConsent : Bool) (treeValue fine : Nat) : Bool :=
  felledProtectedTrees && !obtainedConsent && decide (fine ≤ 3 * treeValue)

theorem unauthorized_felling_fine_cap (felledProtectedTrees obtainedConsent : Bool)
    (treeValue fine : Nat)
    (h : unauthorizedFellingFineWithinArticle felledProtectedTrees obtainedConsent treeValue fine = true) :
    fine ≤ 3 * treeValue := by
  simp [unauthorizedFellingFineWithinArticle] at h
  exact h.2

example : unauthorizedFellingFineWithinArticle true false 100 300 = true := by decide
example : unauthorizedFellingFineWithinArticle true false 100 301 = false := by decide
example : unauthorizedFellingFineWithinArticle true true 100 300 = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市堤坝管理条例»
