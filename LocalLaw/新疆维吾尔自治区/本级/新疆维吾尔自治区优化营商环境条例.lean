import Std

/- 《新疆维吾尔自治区优化营商环境条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区优化营商环境条例»

/- 原文
第十七条　自治区人民政府应当建立健全统一规范、信息共享的公共资源交易平台体系，制定公共资源交易目录，并向社会公布。除法律、行政法规另有规定外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。
-/

/- 第二句的目录内公共资源交易及法定例外。列入目录且无法律、行政法规另行规定时，依法采用竞争性方式并在公共资源交易平台交易。 -/
def meetsArticle17 (listed legalException competitive onPlatform : Bool) : Bool :=
  !(listed && !legalException) || (competitive && onPlatform)

theorem listed_transaction_requires_both (competitive onPlatform : Bool) :
    meetsArticle17 true false competitive onPlatform = true ↔
      competitive = true ∧ onPlatform = true := by
  cases competitive <;> cases onPlatform <;> decide

example : meetsArticle17 true false true true = true := by decide
example : meetsArticle17 true false true false = false := by decide
example : meetsArticle17 true true false false = true := by decide

/- 原文
第三十一条　各级人民政府及有关部门应当按照法定权限加强政府投资项目、政府采购项目审批管理和政府投资资金预算管理。工程建设和货物、服务采购未纳入预算或者未落实资金来源的，不得开工、采购，不得违法违规举借债务，不得以任何方式要求企业垫资建设或者服务。
-/

/- 第二句的工程开工和货物、服务采购资金条件。工程建设和货物、服务采购有一项资金条件欠缺时，即触发开工或采购禁止。 -/
def fundingBlocksStart (budgeted fundsSecured : Bool) : Bool :=
  !budgeted || !fundsSecured

theorem budget_and_funding_required (budgeted fundsSecured : Bool) :
    fundingBlocksStart budgeted fundsSecured = false ↔
      budgeted = true ∧ fundsSecured = true := by
  cases budgeted <;> cases fundsSecured <;> decide

example : fundingBlocksStart true true = false := by decide
example : fundingBlocksStart true false = true := by decide
example : fundingBlocksStart false true = true := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区优化营商环境条例»
