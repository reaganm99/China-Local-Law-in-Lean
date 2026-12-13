import Std

/- 按地方文本的完整单句分别翻译。补选使用经核实的选区标识。志愿者注册按当事人的申请和相应批准核对。
   服务项目只核对列举项，未列项目仍可属于公益服务。经费只判别来源，不据此判断管理、支出和其他合法性。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第十九条（节选）　志愿者组织和志愿者与志愿服务对象之间是自愿、平等和互相尊重的服务与被服务关系。
志愿服务双方的关系及原则
-/
def voluntaryRelation_141abe6d9494_19 (provider : String) (recipient voluntary equal mutualRespect : Bool) : Bool :=
  decide (provider ∈ ["志愿者组织", "志愿者"] ∧ recipient = true ∧ voluntary = true ∧ equal = true ∧ mutualRespect = true)
theorem rule_141abe6d9494_19 (p : String) (r v e : Bool) :
    voluntaryRelation_141abe6d9494_19 p r v e false = false := by simp [voluntaryRelation_141abe6d9494_19]
example : voluntaryRelation_141abe6d9494_19 "志愿者" true true true true = true := by decide
example : voluntaryRelation_141abe6d9494_19 "志愿者组织" true false true true = false := by decide
example : voluntaryRelation_141abe6d9494_19 "志愿者" true true false true = false := by decide

end LocalLaw.Supplement
