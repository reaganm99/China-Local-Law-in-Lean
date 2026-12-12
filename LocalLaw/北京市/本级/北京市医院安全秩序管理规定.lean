import Std

/-
《北京市医院安全秩序管理规定》 · 2020年6月5日通过，2020年7月1日起施行
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
-/

namespace LocalLaw.«北京市».«医院安全秩序»

/- 原文
第十四条　医院应当建立健全投诉接待制度，规范投诉处理程序，做好宣传疏导工作，引导投诉人通过协商、调解、诉讼等合法途径解决纠纷。

发生医疗纠纷，医院医患关系调解部门应当立即派员与患者或者其近亲属沟通，积极化解纠纷；对可能引发治安或者刑事案件的，医院负责人应当及时介入处理。
-/

-- 只建模已发生医疗纠纷时的派员沟通与负责人介入义务。首个参数表示
-- 纠纷可能引发治安或者刑事案件，第二个参数表示已立即派员与患者或其近亲属沟通。
@[reducible]
def disputeResponse (caseRisk immediateCommunication timelyDirectorResponse : Bool) : Prop :=
  immediateCommunication = true ∧ (caseRisk = false ∨ timelyDirectorResponse = true)

theorem escalatedDisputeNeedsBothActions (communication directorResponse : Bool) :
    disputeResponse true communication directorResponse ↔
      communication = true ∧ directorResponse = true := by
  simp [disputeResponse]

example : disputeResponse true true true := by decide
example : disputeResponse false true false := by decide
example : ¬ disputeResponse true true false := by decide
example : ¬ disputeResponse false false true := by decide

end LocalLaw.«北京市».«医院安全秩序»
