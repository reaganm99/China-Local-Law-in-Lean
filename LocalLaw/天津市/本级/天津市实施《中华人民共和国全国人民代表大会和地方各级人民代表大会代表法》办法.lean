import Std

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-07-30
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第三十条　市、区和乡、民族乡、镇的人民代表大会五分之一以上的代表，有权提议临时召集本级人民代表大会会议。
-/

/- 代表提议临时召集本级会议的比例门槛。各级人大代表达到本级代表总数五分之一即满足联名人数要求 -/
def canProposeSpecialSession (total sponsors : Nat) : Prop :=
  total ≤ 5 * sponsors

theorem exactFifthQualifies (sponsors : Nat) :
    canProposeSpecialSession (5 * sponsors) sponsors := Nat.le_refl _

example : canProposeSpecialSession 101 21 := by unfold canProposeSpecialSession; decide
example : ¬ canProposeSpecialSession 101 20 := by unfold canProposeSpecialSession; decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»
