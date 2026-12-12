import Std

/- 《新疆维吾尔自治区村民委员会选举办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-09-19，施行日 2020-09-19
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区村民委员会选举办法»

/- 原文
第五条　村民委员会由主任、副主任和委员三至七人单数组成。具体职数按村民人口数和实际工作量，由村民会议或者村民代表会议根据本村实际情况讨论决定。
村民委员会成员中应当有妇女、青年或者大学生村官；多民族村民居住的村一般应有人数较少的民族的成员。
-/

/- 村民委员会组成人数。组成人数须为三至七人之间的单数。 -/
def validCommitteeSize (members : Nat) : Bool :=
  decide (3 ≤ members ∧ members ≤ 7 ∧ members % 2 = 1)

theorem fiveMembersSatisfySizeRule : validCommitteeSize 5 = true := by decide

example : validCommitteeSize 7 = true := by decide
example : validCommitteeSize 4 = false := by decide
example : validCommitteeSize 9 = false := by decide

/- 原文
第九条　村民委员会的选举经费从村集体经济收益中支出，不足部分由县级人民政府给予适当补助，不得向村民摊派选举经费。
-/

/- 村民委员会选举经费。由村集体经济收益支出，存在不足时县级人民政府适当补助，禁止向村民摊派。 -/
def fundingGap (expense collectiveRevenue : Nat) : Nat :=
  expense - collectiveRevenue

def requiresCountySupport (expense collectiveRevenue : Nat) : Bool :=
  decide (0 < fundingGap expense collectiveRevenue)

def mayAssessVillagers : Bool := false

theorem shortfallIsPositiveAndAssessmentForbidden (expense collectiveRevenue : Nat)
    (h : collectiveRevenue < expense) :
    0 < fundingGap expense collectiveRevenue ∧ mayAssessVillagers = false := by
  exact ⟨Nat.sub_pos_of_lt h, rfl⟩

example : requiresCountySupport 100 80 = true := by decide
example : requiresCountySupport 100 100 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区村民委员会选举办法»
