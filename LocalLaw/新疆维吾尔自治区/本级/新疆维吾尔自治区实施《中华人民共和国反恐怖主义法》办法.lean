import Std

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-10-09，施行日 2018-10-09
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法»

/- 原文
第四十七条　县级以上人民政府应当建立健全反恐怖主义、反极端主义工作经费保障机制，将反恐怖主义、反极端主义工作经费列入同级财政预算。
自治区人民政府对反恐怖主义、反极端主义重点地区给予经费支持，对应对处置大规模恐怖事件给予经费保障。
-/

/- 第一款所列县级以上人民政府的同级财政保障。建立健全工作经费保障机制，并将工作经费列入同级财政预算 -/
def article47FundingMeasures (fundingMechanism includedInSameLevelBudget : Bool) : Bool :=
  fundingMechanism && includedInSameLevelBudget

theorem article47_budgetStillRequired (includedInSameLevelBudget : Bool) :
    article47FundingMeasures true includedInSameLevelBudget = includedInSameLevelBudget := by
  rfl

example : article47FundingMeasures true true = true := by decide
example : article47FundingMeasures true false = false := by decide

/- 原文
第五十条　各级人民政府对因恐怖主义、极端主义犯罪造成伤亡或者生活困难的人员，应当通过多种渠道给予救助。
-/

/- 各级人民政府通过多种渠道给予救助的事由。犯罪造成伤亡或者生活困难，满足任一项即属于本条救助事由 -/
def article50ReliefApplies (crimeCausedCasualties crimeCausedHardship : Bool) : Bool :=
  crimeCausedCasualties || crimeCausedHardship

theorem article50_hardshipSuffices (crimeCausedCasualties : Bool) :
    article50ReliefApplies crimeCausedCasualties true = true := by
  simp [article50ReliefApplies]

example : article50ReliefApplies false true = true := by decide
example : article50ReliefApplies false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法»
