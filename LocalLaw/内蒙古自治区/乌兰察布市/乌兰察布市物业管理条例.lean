import Std

/- 《乌兰察布市物业管理条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市物业管理条例»

/- 原文
第十二条　不具备成立业主大会条件，或者具备成立业主大会条件但未成立业主大会、业主大会成立后未能选举产生业主委员会的住宅小区，经物业项目所在地苏木乡镇人民政府、街道办事处指导后仍不能成立业主大会和选举产生业主委员会的，苏木乡镇人民政府、街道办事处应当组织嘎查村民委员会、社区居民委员会、业主组建物业管理委员会，临时履行业主委员会职责，推动符合条件的住宅小区成立业主大会，选举产生业主委员会。
-/

/- 住宅小区临时物业治理。业主大会和业主委员会组建障碍经属地指导仍未解决时，属地政府或街道办应组织组建物业管理委员会。 -/
def temporaryOrganizingDuty (lacksConditions assemblyMissing committeeElectionFailed
    guided remainsUnresolved : Bool) : Bool :=
  (lacksConditions || assemblyMissing || committeeElectionFailed) && guided && remainsUnresolved

theorem temporaryOrganizingDuty_iff (a b c d e : Bool) :
    temporaryOrganizingDuty a b c d e = true ↔
      (a = true ∨ b = true ∨ c = true) ∧ d = true ∧ e = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

example : temporaryOrganizingDuty false false true true true = true := by decide
example : temporaryOrganizingDuty true false false true false = false := by decide

/- 原文
第三十六条　单体楼或者未列入改造计划以及未推行物业管理的老旧住宅小区，由嘎查村民委员会、社区居民委员会组织实施物业管理，也可以由物业服务人在承接非住宅物业项目或者新建住宅物业项目时同时接管。
-/

/- 单体楼和特定老旧住宅小区的物业管理。单体楼或未纳入改造计划且未推行物业管理的老旧住宅小区适用所在村居组织实施物业管理的规定。 -/
def communityOrganizationScope (standalone oldCompound onRenovationPlan hasManagement : Bool) :
    Bool :=
  standalone || (oldCompound && !onRenovationPlan && !hasManagement)

theorem communityOrganizationScope_iff (a b c d : Bool) :
    communityOrganizationScope a b c d = true ↔
      a = true ∨ (b = true ∧ c = false ∧ d = false) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : communityOrganizationScope false true false false = true := by decide
example : communityOrganizationScope false true true false = false := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市物业管理条例»


/- 《乌兰察布市物业管理条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市物业管理条例».Extra8

/- 原文
第八条　同一个物业管理区域内的业主大会会议筹备组，由业主、建设单位、苏木乡镇人民政府、街道办事处和嘎查村民委员会、社区居民委员会的代表组成，筹备组成员人数应为单数，其中业主代表人数不低于总人数的一半，筹备组组长由苏木乡镇人民政府、街道办事处代表担任。
-/

/- 业主大会会议筹备组组成。组员涵盖所列来源，人数为奇数，业主不少于一半，组长来自苏木乡镇政府或街道办事处 -/
inductive PreparatoryRepresentative where
  | owner | developer | township | subdistrict | village | community
  deriving DecidableEq

def compliantPreparatoryGroup (members : List PreparatoryRepresentative)
    (leader : PreparatoryRepresentative) : Prop :=
  let owners := (members.filter (· == .owner)).length
  2 * owners ≥ members.length ∧ members.length % 2 = 1 ∧
  .owner ∈ members ∧ .developer ∈ members ∧
  (.township ∈ members ∨ .subdistrict ∈ members) ∧
  (.village ∈ members ∨ .community ∈ members) ∧
  leader ∈ members ∧ (leader = .township ∨ leader = .subdistrict)

theorem ownersStrictMajority {members : List PreparatoryRepresentative}
    {leader : PreparatoryRepresentative} (h : compliantPreparatoryGroup members leader) :
    members.length < 2 * (members.filter (· == .owner)).length := by
  have half := h.1
  have odd := h.2.1
  omega

example : compliantPreparatoryGroup
    [.owner,.owner,.owner,.developer,.township,.village,.owner] .township := by
  unfold compliantPreparatoryGroup
  decide
example : ¬ compliantPreparatoryGroup
    [.owner,.owner,.owner,.developer,.township,.village,.owner] .developer := by
  unfold compliantPreparatoryGroup
  decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市物业管理条例».Extra8
