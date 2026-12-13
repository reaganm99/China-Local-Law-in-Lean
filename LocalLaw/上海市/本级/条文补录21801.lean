import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第十九条（节选）　选举村民委员会，有登记参加选举的村民过半数投票，选举有效。
过半数参选条件
-/
def check_c9dfe2428413_19 (voters electorate : Nat) : Bool := decide (2 * voters > electorate)
theorem rule_c9dfe2428413_19 (voters electorate : Nat) : check_c9dfe2428413_19 voters electorate = true ↔ ¬ (voters * 2 ≤ electorate) := by
  simp only [check_c9dfe2428413_19, decide_eq_true_eq]
  omega
example : check_c9dfe2428413_19 4 8 = false := rfl
example : check_c9dfe2428413_19 5 8 = true := rfl
example : check_c9dfe2428413_19 4 7 = true := rfl
example : check_c9dfe2428413_19 3 7 = false := rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二十四条（节选）　补选区和乡镇人民代表大会代表的时候，选区全体选民的过半数参加投票，选举有效。
过半数参选条件
-/
def check_a0cea540447a_24 (voters electorate : Nat) : Bool := decide (2 * voters > electorate)
theorem rule_a0cea540447a_24 (voters electorate : Nat) : check_a0cea540447a_24 voters electorate = true ↔ ¬ (voters * 2 ≤ electorate) := by
  simp only [check_a0cea540447a_24, decide_eq_true_eq]
  omega
example : check_a0cea540447a_24 4 8 = false := rfl
example : check_a0cea540447a_24 5 8 = true := rfl
example : check_a0cea540447a_24 4 7 = true := rfl
example : check_a0cea540447a_24 3 7 = false := rfl

end LocalLaw.Supplement
