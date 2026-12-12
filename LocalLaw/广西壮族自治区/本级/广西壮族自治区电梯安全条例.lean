import Std

/- 《广西壮族自治区电梯安全条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-03-29，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区电梯安全条例»

/- 原文
第十七条　鼓励具备条件并且符合建筑物结构和消防安全等标准规范要求的既有住宅加装电梯。
既有住宅业主可以通过提取住宅专项维修资金、住房公积金等多渠道筹措资金加装电梯。
县级以上人民政府应当制定政策，通过财政补贴、简化审批程序等措施，支持既有住宅加装电梯。
本条所称既有住宅，是指国有土地上依法建成并投入使用的四层以上（不含地下室）、九层以下的无电梯住宅。
-/

/- 第四款既有住宅定义。国有土地、依法建成投入使用且无电梯，地上四至九层。 -/
def existingResidence (stateOwned lawful inUse noLift : Bool) (floors : Nat) : Prop :=
  stateOwned = true ∧ lawful = true ∧ inUse = true ∧ noLift = true ∧
    4 ≤ floors ∧ floors ≤ 9

theorem existingResidenceMaxFloors {stateOwned lawful inUse noLift : Bool}
    {floors : Nat} (h : existingResidence stateOwned lawful inUse noLift floors) :
    floors ≤ 9 :=
  h.2.2.2.2.2

example : existingResidence true true true true 9 := by unfold existingResidence; decide
example : ¬ existingResidence true true true true 10 := by unfold existingResidence; decide

/- 原文
第二十二条　电梯使用管理单位应当委托有相应资质的单位进行维护保养，签订维护保养合同。
使用管理单位变更在用维护保养单位的，应当自变更之日起十个工作日内，到检验机构变更电梯使用标志相关内容。检验机构应当及时出具新的使用标志，并自出具新的使用标志之日起五个工作日内，向负责登记的特种设备安全监督管理部门提交更新后的维护保养单位信息。
-/

/- 第二款单位变更管理。使用管理单位变更标志和检验机构提交更新信息分别以变更、出具新标志为起点计算十、五个工作日。 -/
def changeDeadlinesMet (markChangeDays reportDays : Nat) : Prop :=
  markChangeDays ≤ 10 ∧ reportDays ≤ 5

theorem updatedInfoDeadline {markChangeDays reportDays : Nat}
    (h : changeDeadlinesMet markChangeDays reportDays) : reportDays ≤ 5 :=
  h.2

example : changeDeadlinesMet 10 5 := by unfold changeDeadlinesMet; decide
example : ¬ changeDeadlinesMet 9 6 := by unfold changeDeadlinesMet; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区电梯安全条例»
