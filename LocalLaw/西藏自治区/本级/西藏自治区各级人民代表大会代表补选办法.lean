import Std

/- 《西藏自治区各级人民代表大会代表补选办法》
西藏自治区人民代表大会常务委员会 · 索引公布日 1999-11-25
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
-/

namespace LocalLaw.«西藏自治区».«本级».«西藏自治区各级人民代表大会代表补选办法»

/- 原文
第五条　各选区选民补选县级和乡(镇)人民代表大会代表，可以由各政党、各人民团体联合提名或者单独提名，也可以由选民十人以上提名，向县级人民代表大会常务委员会推荐代表候选人。补选工作由县级人民代表大会常务委员会组织。乡级人民代表大会代表的补选工作，由乡级人民代表大会主席、副主席组织。
补选上一级人民代表大会代表，须征得上一级人民代表大会常务委员会的同意。
-/

/- 各选区补选县级、乡镇人大代表时向县级人大常委会推荐候选人。政党、人民团体可单独或联合提名，选民提名至少需要十人。 -/
def candidateNomination (partyOrGroupNomination : Bool) (voters : Nat) : Bool :=
  partyOrGroupNomination || decide (10 ≤ voters)

theorem nineVotersInsufficient : candidateNomination false 9 = false := by decide

example : candidateNomination false 10 = true := by decide
example : candidateNomination false 8 = false := by decide
example : candidateNomination true 0 = true := by decide

/- 原文
第九条　补选县级和乡(镇)人民代表大会代表时，原选区应当重新核对选民名单，对选民变动情况加以补正，并在选举日的十日前予以公布。
-/

/- 县级和乡镇人大代表补选的原选区选民名单程序。重新核对名单，补正选民变动，并至少提前十日公布。 -/
def voterListProcedure (rechecked changesCorrected : Bool) (daysBefore : Nat) : Bool :=
  rechecked && changesCorrected && decide (10 ≤ daysBefore)

theorem tenDaysMeetsDeadline : voterListProcedure true true 10 = true := by decide

example : voterListProcedure true true 11 = true := by decide
example : voterListProcedure true true 9 = false := by decide
example : voterListProcedure true false 10 = false := by decide

end LocalLaw.«西藏自治区».«本级».«西藏自治区各级人民代表大会代表补选办法»
