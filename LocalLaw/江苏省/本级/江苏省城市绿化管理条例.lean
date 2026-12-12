import Std

/- 《江苏省城市绿化管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
-/

namespace LocalLaw.«江苏省».«本级».«江苏省城市绿化管理条例»

/- 原文
第十四条　城市新建、扩建、改建工程项目和住宅区开发项目，需要绿化的，其基本建设投资中应当包括配套的绿化建设投资，并统一安排绿化工程施工，在不迟于主体工程建成后的第一个绿化季节完成绿化任务。
-/

/- 配套绿化投资和工期。新建、扩建、改建工程及住宅区开发项目需要绿化的，应在基本建设投资中包含配套绿化投资，统一安排施工，并至迟在主体工程建成后的第一个绿化季节完成。 -/
def article14Compliance
    (coveredProject needsGreening includesInvestment coordinated meetsDeadline : Bool) : Bool :=
  !(coveredProject && needsGreening) || (includesInvestment && coordinated && meetsDeadline)

theorem missing_investment_fails (coordinated meetsDeadline : Bool) :
    article14Compliance true true false coordinated meetsDeadline = false := rfl

example : article14Compliance true true true true true = true := by decide
example : article14Compliance true true true true false = false := by decide
example : article14Compliance true false false false false = true := by decide

/- 原文
第十九条　在城市公共绿地内开设商业服务摊点的，必须持市场监督管理部门核发的营业执照，在公共绿地管理单位指定地点从事经营活动，并遵守公共绿地和市场监督管理的规定。
-/

/- 公共绿地商业服务摊点。持市场监督管理部门核发的营业执照，在公共绿地管理单位指定地点经营，并遵守公共绿地与市场监督管理规定。 -/
def stallCompliance (licensed designatedSite followsGreenSpaceRules followsMarketRules : Bool) :
    Bool :=
  licensed && designatedSite && followsGreenSpaceRules && followsMarketRules

theorem designated_site_required (designatedSite : Bool) :
    stallCompliance true designatedSite true true = designatedSite := by
  cases designatedSite <;> rfl

example : stallCompliance true true true true = true := by decide
example : stallCompliance true false true true = false := by decide
example : stallCompliance true true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省城市绿化管理条例»
