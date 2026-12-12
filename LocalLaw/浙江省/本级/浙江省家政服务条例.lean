import Std

/- 《浙江省家政服务条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
-/

namespace LocalLaw.«浙江省».«本级».«浙江省家政服务条例»

/- 原文
第十条　对家政服务机构的服务质量评价记录，“浙里家政”应当予以展示。
对家政服务人员的服务质量选项打分和综合评价等级，“浙里家政”应当予以展示；对其个性化评论，“浙里家政”不予展示，家政服务用户可以在选择确定家政服务人员前通过扫码方式查询；家政服务机构应当向家政服务用户提供相关服务人员的家政服务人员码。
-/

/- 服务质量评价的展示与查询。机构评价记录公开展示，人员打分和等级展示，人员个性化评论供选择确定前扫码查询 -/
def personalCommentLookup (beforeSelection byScan : Bool) : Bool :=
  beforeSelection && byScan

theorem personalCommentLookupConditions (beforeSelection byScan : Bool) :
    personalCommentLookup beforeSelection byScan = true ↔
      beforeSelection = true ∧ byScan = true := by
  cases beforeSelection <;> cases byScan <;> decide

example : personalCommentLookup true true = true := rfl
example : personalCommentLookup false true = false := rfl
example : personalCommentLookup true false = false := rfl

/- 原文
第二十条　家政服务合同、委托合同应当明确下列事项：
（一）各方身份信息；
（二）服务地点、内容、方式和期限；
（三）服务费用、材料费用及其支付形式；
（四）家政服务合同应当就家政服务人员意外伤害保险、职业责任保险等的投保责任、保险金额作出明确约定；委托合同应当明确提示家政服务合同双方就上述保险事项作出约定；
（五）违约责任与争议解决方式。
鼓励家政服务用户与其直接聘请的家政服务人员对前款规定事项事先作出约定。
-/

/- 家政服务合同与委托合同的保险条款。服务合同明确约定投保责任和保险金额，委托合同提示服务合同双方约定保险事项 -/
inductive ContractKind where
  | service
  | mandate

def satisfiesInsuranceClause (kind : ContractKind)
    (responsibilityStated amountStated noticeGiven : Bool) : Bool :=
  match kind with
  | .service => responsibilityStated && amountStated
  | .mandate => noticeGiven

theorem serviceAgreementNeedsInsuranceAmount (responsibilityStated noticeGiven : Bool) :
    satisfiesInsuranceClause .service responsibilityStated false noticeGiven = false := by
  cases responsibilityStated <;> rfl

example : satisfiesInsuranceClause .service true true false = true := rfl
example : satisfiesInsuranceClause .service true false true = false := rfl
example : satisfiesInsuranceClause .mandate false false true = true := rfl

end LocalLaw.«浙江省».«本级».«浙江省家政服务条例»
