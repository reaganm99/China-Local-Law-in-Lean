import Std

/- 《辽宁省地方储备粮管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省地方储备粮管理条例»

/- 原文
第六条　地方储备粮运营管理企业（以下简称运营管理企业）根据本级人民政府委托，对本级地方储备粮的收购、储存、轮换、销售实施日常管理并执行地方储备粮的动用计划，对地方储备粮的数量、质量和储存安全负责。
依法承担地方储备粮储备任务的企业（以下简称承储企业）应当确保负责储存的地方储备粮数量真实、质量良好、储存安全。
-/

/- 运营管理企业的委托及层级。运营管理企业根据本级人民政府委托，实施本级地方储备粮日常管理。 -/
def operatesLocalReserve (delegatedBySameLevel managesSameLevelReserve : Bool) : Bool :=
  delegatedBySameLevel && managesSameLevelReserve

theorem dailyManagementNeedsLocalMandate
    (delegatedBySameLevel managesSameLevelReserve : Bool)
    (covered : operatesLocalReserve delegatedBySameLevel managesSameLevelReserve = true) :
    delegatedBySameLevel = true ∧ managesSameLevelReserve = true := by
  cases delegatedBySameLevel <;> cases managesSameLevelReserve <;>
    simp_all [operatesLocalReserve]

example : operatesLocalReserve true true = true := rfl
example : operatesLocalReserve true false = false := rfl
example : operatesLocalReserve false true = false := rfl

/- 原文
第十三条　粮食和储备行政管理部门、财政部门对本行政区域内的运营管理企业、承储企业可以行使下列监督检查职权：
（一）进入承储企业检查地方储备粮的数量、质量、品种和储存安全情况，检查粮食仓储设施、仓储条件是否符合国家标准和技术规范以及安全生产法律、法规的要求。
（二）向有关单位和人员了解地方储备粮收储、轮换计划以及动用命令和有关财务的执行情况；
（三）调阅、复制地方储备粮管理的有关资料、凭证；
（四）对承储企业报送的购销数量、轮换进度、库存规模、质量安全等信息统计执行情况进行监督检查；
（五）法律、法规规定的其他职权。
-/

/- 调阅储备粮管理资料的部门和企业。粮食和储备行政管理部门、财政部门可对本行政区域内运营管理企业和承储企业调阅相关资料。 -/
inductive ReviewingDepartment where
  | grainAndReserve | finance | other

def mayReviewReserveRecords (department : ReviewingDepartment)
    (insideJurisdiction coveredEnterprise : Bool) : Bool :=
  match department with
  | .grainAndReserve | .finance => insideJurisdiction && coveredEnterprise
  | .other => false

theorem reviewRequiresLocalEnterprise (department : ReviewingDepartment)
    (coveredEnterprise : Bool) :
    mayReviewReserveRecords department false coveredEnterprise = false := by
  cases department <;> rfl

example : mayReviewReserveRecords .finance true true = true := rfl
example : mayReviewReserveRecords .grainAndReserve true false = false := rfl
example : mayReviewReserveRecords .other true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省地方储备粮管理条例»
