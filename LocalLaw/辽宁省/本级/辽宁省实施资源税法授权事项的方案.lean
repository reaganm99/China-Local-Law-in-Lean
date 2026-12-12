import Std

/- 《辽宁省实施资源税法授权事项的方案》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施资源税法授权事项的方案»

/- 原文
第二条　有下列特定情形之一的，给予免征或者减征资源税：
（一）开采或者生产应税产品过程中，因自然灾害或者意外事故等原因遭受重大损失的，自企业恢复生产次月起12个月内，按其应纳税额的50%减征资源税，且减税金额最高不超过3000万元。
（二）开采共生矿，共生矿与主矿产品销售额分开核算的，对共生矿按其应纳税额的20%减征资源税。
（三）开采伴生矿，伴生矿与主矿产品销售额分开核算的，对伴生矿按其应纳税额的20%减征资源税。
（四）开采低品位矿，不予减征或免征资源税。
（五）开采尾矿，从尾矿提取的矿产品与主矿产品销售额分开核算的，对具有矿山地质环境恢复治理能力并纳入国家级或省级绿色矿山名录的单个矿山开采尾矿提取的矿产品免征资源税。
-/

/- 第二条第五项。尾矿提取矿产品销售额分开核算，且单个矿山有治理能力并列入国家级或省级绿色矿山名录 -/
def meetsTailingsConditions (separateAccounts restoration nationalListed provincialListed : Bool) : Bool :=
  separateAccounts && restoration && (nationalListed || provincialListed)

theorem tailingsRuleWhenReady (nationalListed provincialListed : Bool) :
    meetsTailingsConditions true true nationalListed provincialListed =
      (nationalListed || provincialListed) := rfl

example : meetsTailingsConditions true true false true = true := rfl
example : meetsTailingsConditions true false true false = false := rfl

/- 原文
第五条　纳税人申报本办法第二条第（一）项规定减征项目的，应当同时符合以下两项条件：
（一）矿产开采或者生产企业由于地震，以及水旱灾害，台风、冰雹、雪、沙尘暴等气象灾害，山体崩塌、滑坡、泥石流等地质灾害，森林草原火灾和重大生物灾害等自然灾害遭受重大损失；或者生产经营单位自身原因以外，不能预见、不能避免、不能克服的其他意外原因遭受重大损失。对生产经营单位防范措施不落实或未按规定采取停产停工等安全生产措施，导致发生造成人员伤亡或者直接经济损失的生产安全事故除外。
（二）自然灾害或者意外事故给矿产企业带来的直接经济损失不低于3000万元。
-/

/- 第五条。符合重大损失原因、未落入指定生产安全事故例外，并达到三千万元直接经济损失 -/
def meetsLossConditions (qualifyingCause excludedSafetyAccident : Bool) (lossYuan : Nat) : Bool :=
  qualifyingCause && !excludedSafetyAccident && decide (30000000 ≤ lossYuan)

theorem lossAtThreshold : meetsLossConditions true false 30000000 = true := by decide

example : meetsLossConditions true false 30000001 = true := by decide
example : meetsLossConditions true false 29999999 = false := by decide
example : meetsLossConditions true true 30000000 = false := by decide

/- 原文
第六条　纳税人申报本办法第二条第（一）项规定减征项目的，应当留存以下资料：
（一）事故调查组或授权（委托）相关部门公布的自然灾害或者意外事故调查报告，以及有关部门出具的企业事故性质认定材料。
（二）经统计部门审批或备案的或依法设立第三方认定机构出具的，直接经济损失统计结果。
-/

/- 第六条。第二条第一项减征材料同时包含事故调查报告、事故性质认定材料和合格的直接经济损失统计结果 -/
def retainsDisasterRecords
    (report classification approvedStats filedStats independentStats : Bool) : Bool :=
  report && classification && (approvedStats || filedStats || independentStats)

theorem approvedStatisticsCompleteRecord (filedStats independentStats : Bool) :
    retainsDisasterRecords true true true filedStats independentStats = true := by
  cases filedStats <;> cases independentStats <;> rfl

example : retainsDisasterRecords true true false true false = true := rfl
example : retainsDisasterRecords true false true true true = false := rfl

/- 原文
第七条　纳税人申报本办法第二条第（二）项、第（三）项、第（五）项规定减免项目的，应当留存以下资料：
（一）采矿许可证；
（二）经自然资源主管部门备案的《矿产资源储量核实报告》评审意见书及相关备案文件;
（三）《矿产资源开发利用方案》及审查意见书；
（四）销售有关凭证；
（五）有开采配额限制的矿产品，开采配额审批资料；
（六）主管税务机关要求的其他资料。
-/

/- 第七条第五项。有开采配额限制的矿产品须留存开采配额审批资料 -/
def meetsQuotaRecordCondition (quotaRestricted approvalRetained : Bool) : Bool :=
  !quotaRestricted || approvalRetained

theorem quotaApprovalForRestrictedProduct (approvalRetained : Bool) :
    meetsQuotaRecordCondition true approvalRetained = approvalRetained := rfl

example : meetsQuotaRecordCondition false false = true := rfl
example : meetsQuotaRecordCondition true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省实施资源税法授权事项的方案»
