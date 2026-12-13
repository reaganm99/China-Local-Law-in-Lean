import Std

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国农村土地承包法》办法»

/- 原文
第五条　本办法第四条所列土地用于承包给新增人口或者个别调整承包的承包方案，应当经本集体经济组织成员的村民会议2/3以上成员或者2/3以上村民代表同意。
-/

/- 第四条所列土地用于新增人口承包或个别调整的方案。村民会议成员或村民代表中任一群体达到三分之二同意即可满足表决条件 -/
def meetsApprovalThreshold (agree total : Nat) : Prop :=
  0 < total ∧ agree ≤ total ∧ 2 * total ≤ 3 * agree

def planVoteApproved (memberYes memberTotal representativeYes representativeTotal : Nat) : Prop :=
  meetsApprovalThreshold memberYes memberTotal ∨
    meetsApprovalThreshold representativeYes representativeTotal

theorem exactTwoThirdsSuffice (memberYes memberTotal representativeYes representativeTotal : Nat)
    (h : (0 < memberTotal ∧ memberYes ≤ memberTotal ∧ 3 * memberYes = 2 * memberTotal) ∨
         (0 < representativeTotal ∧ representativeYes ≤ representativeTotal ∧
           3 * representativeYes = 2 * representativeTotal)) :
    planVoteApproved memberYes memberTotal representativeYes representativeTotal := by
  rcases h with ⟨positive, bounded, exactVotes⟩ | ⟨positive, bounded, exactVotes⟩
  · exact Or.inl ⟨positive, bounded, Nat.le_of_eq exactVotes.symm⟩
  · exact Or.inr ⟨positive, bounded, Nat.le_of_eq exactVotes.symm⟩

example : planVoteApproved 2 3 1 3 := by
  unfold planVoteApproved meetsApprovalThreshold
  decide

example : ¬ planVoteApproved 1 3 2 4 := by
  unfold planVoteApproved meetsApprovalThreshold
  decide

/- 原文
第十五条　承包方或者第三方可以委托土地流转中介服务机构办理土地承包经营权流转事项。
承包方或者第三方要求发包方在农村土地承包经营权流转过程中提供协助的，发包方应当提供协助。
-/

/- 发包方在土地承包经营权流转中的协助。流转过程中承包方或第三方请求协助时，发包方应提供协助 -/
def assistanceRequired (transferUnderway contractorRequest thirdPartyRequest : Bool) : Bool :=
  transferUnderway && (contractorRequest || thirdPartyRequest)

theorem eitherRequestTriggersAssistance (contractorRequest thirdPartyRequest : Bool) :
    assistanceRequired true contractorRequest thirdPartyRequest = true ↔
      contractorRequest = true ∨ thirdPartyRequest = true := by
  cases contractorRequest <;> cases thirdPartyRequest <;> decide

example : assistanceRequired true false true = true := by decide
example : assistanceRequired false true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国农村土地承包法》办法»
