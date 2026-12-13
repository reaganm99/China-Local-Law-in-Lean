import Std

/- 《大连市基层社会治理促进条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市基层社会治理促进条例»

/- 原文
第十二条　本市建立市、区（市）县、乡镇（街道）、城乡社区四级社会治安综合治理中心，负责整合社会治理资源，加强社会基础信息收集，分析研判社会稳定形势，协调推动矛盾纠纷多元化解，组织开展社会安全隐患排查处置以及法治宣传教育等工作。
各级社会治安综合治理中心应当加强标准化、实体化建设，健全调度、分办、协同、督办和考评等工作机制。
-/

/- 第二款列举的五项工作机制。逐项核对调度、分办、协同、督办和考评机制 -/
def governanceMechanisms (dispatch assignment collaboration supervision review : Prop) : Prop :=
  dispatch ∧ assignment ∧ collaboration ∧ supervision ∧ review

theorem governanceMechanismsRequireReview {d a c s r : Prop}
    (h : governanceMechanisms d a c s r) : r :=
  h.2.2.2.2

example : governanceMechanisms True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : ¬ governanceMechanisms True True True True False :=
  governanceMechanismsRequireReview

/- 原文
第二十五条　市、区（市）县人民政府及其有关部门、人民法院、人民检察院应当坚持和发展新时代“枫桥经验”，将矛盾纠纷预防贯穿重大决策、行政执法、司法诉讼等全过程，减少矛盾纠纷的产生。
-/

/- 矛盾纠纷预防的三个列举环节。分别记录重大决策、行政执法和司法诉讼各自是否全程贯穿纠纷预防 -/
def listedDisputePreventionCoverage (majorDecisions enforcement litigation : Prop) : Prop :=
  majorDecisions ∧ enforcement ∧ litigation

theorem disputePreventionIncludesEnforcementAndLitigation {d e l : Prop}
    (h : listedDisputePreventionCoverage d e l) : e ∧ l :=
  h.2

example : listedDisputePreventionCoverage True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ listedDisputePreventionCoverage True False True :=
  fun h => (disputePreventionIncludesEnforcementAndLitigation h).1

end LocalLaw.«辽宁省».«大连市».«大连市基层社会治理促进条例»
