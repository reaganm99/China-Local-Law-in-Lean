import LocalLaw.BudgetEntries

/- 只核对所引经费是否在对应的每份预算中列明。先在外部核对单位、年份、地区、层级和经费项目，
按同一口径给每份预算唯一编号。前段用作经费项目与前提的定位键。“各级”须列出所有适用层级。
记录不足时不确认。预算列入、实际拨款、经费用途及是否足额分别核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BudgetEntries

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四条（节选）　乡、民族乡、镇人民代表大会及其主席团和代表活动所需经费，列入本级财政预算。
本级或同级预算列入核对
-/
def check_2469a33f4d6e_4 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会及其主席团和代表活动所需经费，", "本级财政预算", .local⟩
theorem rule_2469a33f4d6e_4 (l : Ledger) :
    covered check_2469a33f4d6e_4 l = true ↔ l.applies check_2469a33f4d6e_4.expense = true ∧
      l.identified check_2469a33f4d6e_4.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_2469a33f4d6e_4.expense) ∈ l.records :=
  covered_iff check_2469a33f4d6e_4 l
example : tests check_2469a33f4d6e_4 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第十三条（节选）　信访工作经费列入本级政府预算，保障工作需要。
本级或同级预算列入核对
-/
def check_1c2cf33144fc_13 : Rule :=
  ⟨"信访工作经费", "本级政府预算", .local⟩
theorem rule_1c2cf33144fc_13 (l : Ledger) :
    covered check_1c2cf33144fc_13 l = true ↔ l.applies check_1c2cf33144fc_13.expense = true ∧
      l.identified check_1c2cf33144fc_13.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_1c2cf33144fc_13.expense) ∈ l.records :=
  covered_iff check_1c2cf33144fc_13 l
example : tests check_1c2cf33144fc_13 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文节选
第十一条（节选）　人大街道工委的工作经费，列入财政预算。
明示预算列入核对
-/
def check_678f18e02841_11 : Rule :=
  ⟨"人大街道工委的工作经费，", "财政预算", .named⟩
theorem rule_678f18e02841_11 (l : Ledger) :
    covered check_678f18e02841_11 l = true ↔ l.applies check_678f18e02841_11.expense = true ∧
      l.identified check_678f18e02841_11.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_678f18e02841_11.expense) ∈ l.records :=
  covered_iff check_678f18e02841_11 l
example : tests check_678f18e02841_11 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第七条（节选）　本市各级人民代表大会的选举经费，列入财政预算。
明示预算列入核对
-/
def check_2a1150c521ab_7 : Rule :=
  ⟨"本市各级人民代表大会的选举经费，", "财政预算", .named⟩
theorem rule_2a1150c521ab_7 (l : Ledger) :
    covered check_2a1150c521ab_7 l = true ↔ l.applies check_2a1150c521ab_7.expense = true ∧
      l.identified check_2a1150c521ab_7.budget .named = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_2a1150c521ab_7.expense) ∈ l.records :=
  covered_iff check_2a1150c521ab_7 l
example : tests check_2a1150c521ab_7 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第十条（节选）　组织指导换届选举工作所需经费纳入本级财政预算。
本级或同级预算列入核对
-/
def check_5dc78122069b_10 : Rule :=
  ⟨"组织指导换届选举工作所需经费", "本级财政预算", .local⟩
theorem rule_5dc78122069b_10 (l : Ledger) :
    covered check_5dc78122069b_10 l = true ↔ l.applies check_5dc78122069b_10.expense = true ∧
      l.identified check_5dc78122069b_10.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_5dc78122069b_10.expense) ∈ l.records :=
  covered_iff check_5dc78122069b_10 l
example : tests check_5dc78122069b_10 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第十条（节选）　组织指导选举工作所需经费列入本级财政预算。
本级或同级预算列入核对
-/
def check_8932e57a0540_10 : Rule :=
  ⟨"组织指导选举工作所需经费", "本级财政预算", .local⟩
theorem rule_8932e57a0540_10 (l : Ledger) :
    covered check_8932e57a0540_10 l = true ↔ l.applies check_8932e57a0540_10.expense = true ∧
      l.identified check_8932e57a0540_10.budget .local = true ∧ l.listComplete = true ∧ l.required ≠ [] ∧
      ∀ key ∈ l.required, (key, check_8932e57a0540_10.expense) ∈ l.records :=
  covered_iff check_8932e57a0540_10 l
example : tests check_8932e57a0540_10 =
    [true, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
