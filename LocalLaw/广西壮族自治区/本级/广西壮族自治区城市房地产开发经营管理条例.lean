import Std

/- 《广西壮族自治区城市房地产开发经营管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区城市房地产开发经营管理条例»

/- 原文
第九条　设立开发企业除符合有关法律、法规的规定以外，还应当具备4名以上持有资格证书的房地产专业、建筑工程专业的专职技术人员，2名以上持有资格证书的专职会计人员。
-/

/- 设立房地产开发企业的人员条件。持证的相关专业专职技术人员至少四名，持证专职会计人员至少两名。 -/
def meetsDeveloperQualifiedStaffCounts (technical accounting : Nat) : Bool :=
  decide (4 ≤ technical) && decide (2 ≤ accounting)

theorem minimumStaffCountsMeetArticleNine :
    meetsDeveloperQualifiedStaffCounts 4 2 = true := by decide

example : meetsDeveloperQualifiedStaffCounts 5 3 = true := by decide
example : meetsDeveloperQualifiedStaffCounts 3 2 = false := by decide
example : meetsDeveloperQualifiedStaffCounts 4 1 = false := by decide

/- 原文
第二十五条　申请办理《商品房预售许可证》，应当提交下列资料：
（一）开发企业的营业执照、资质证书、土地使用权证书、建设工程规划许可证、施工许可证、工程施工合同和房地产开发项目合同；
（二）投入资金达到工程建设总投资百分之二十五以上，并已确定施工进度和竣工交付日期的证明材料；
（三）开发项目的总平面图和预售商品房分层平面图；
（四）商品房预售方案。
-/

/- 商品房预售许可证申请资料第二项。证明材料须体现投入资金达到总投资百分之二十五以上，并已确定施工进度和竣工交付日期。 -/
def presaleInvestmentProofContent (invested total : Nat)
    (scheduleSet deliveryDateSet : Bool) : Bool :=
  decide (4 * invested ≥ total) && scheduleSet && deliveryDateSet

theorem exactQuarterWithScheduleAndDeliveryMeetsProofContent (invested : Nat) :
    presaleInvestmentProofContent invested (4 * invested) true true = true := by
  simp [presaleInvestmentProofContent]

example : presaleInvestmentProofContent 30 100 true true = true := by decide
example : presaleInvestmentProofContent 24 100 true true = false := by decide
example : presaleInvestmentProofContent 25 100 true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区城市房地产开发经营管理条例»
