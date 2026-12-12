import Std

/-
《北京市街道办事处条例》 · 2019年11月27日通过，2020年1月1日起施行
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
-/

namespace LocalLaw.«北京市».«街道办事处»

/- 原文
第九条　街道办事处实行主任负责制。

本市按照精简、效能、便民的原则，整合相关职能，构建面向人民群众、符合基层事务特点、简约高效的基层治理体制。街道办事处根据本市规定设立民生保障、城市管理、平安建设、社区建设、综合行政执法等工作机构，并做好政务服务、市民活动、诉求处置等工作。

除法律、法规明确规定外，市、区人民政府工作部门不得要求街道办事处、居民委员会对口设立机构或者加挂牌子。
-/

-- 限于第三款。调用者传入市、区政府工作部门要求街道办事处或居民委员会对口设立机构、加挂牌子的事实。
@[reducible]
def requirementBarred (departmentRequires expresslyProvidedByLawOrRegulation : Bool) : Prop :=
  departmentRequires = true ∧ expresslyProvidedByLawOrRegulation = false

theorem requirementBarredWithoutExpressProvision (expressProvision : Bool) :
    requirementBarred true expressProvision ↔ expressProvision = false := by
  simp [requirementBarred]

example : requirementBarred true false := by decide
example : ¬ requirementBarred true true := by decide
example : ¬ requirementBarred false false := by decide

end LocalLaw.«北京市».«街道办事处»
