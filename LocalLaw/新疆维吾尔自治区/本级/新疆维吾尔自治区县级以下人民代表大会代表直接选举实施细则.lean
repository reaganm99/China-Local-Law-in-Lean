import Std

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-03-25，施行日 2021-03-25
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则»

/- 原文
第二十四条　选区的大小，按照每一选区选一至三名代表划分。
本行政区域内各选区每一代表所代表的人口数应当大体相等。
-/

/- 每一选区代表席位。席位数为一至三席。 -/
def districtSeatCountValid (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem fourSeatsExceedLimit : ¬ districtSeatCountValid 4 := by
  unfold districtSeatCountValid; decide

example : districtSeatCountValid 1 := by unfold districtSeatCountValid; decide
example : ¬ districtSeatCountValid 0 := by unfold districtSeatCountValid; decide

/- 原文
第三十三条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。
-/

/- 选民名单申诉程序。校验申诉与处理时限，分别从名单公布和收到申诉计日。 -/
def objectionDeadlinesMet (objectionDelay decisionDelay : Nat) : Prop :=
  objectionDelay ≤ 5 ∧ decisionDelay ≤ 3

theorem sameDayObjectionAndTimelyDecision :
    objectionDeadlinesMet 0 3 := by
  unfold objectionDeadlinesMet; decide

example : objectionDeadlinesMet 5 3 := by unfold objectionDeadlinesMet; decide
example : ¬ objectionDeadlinesMet 6 2 := by unfold objectionDeadlinesMet; decide
example : ¬ objectionDeadlinesMet 5 4 := by unfold objectionDeadlinesMet; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则»
