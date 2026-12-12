import Std

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
-/

namespace LocalLaw.«江苏省».«本级».«江苏省交通建设工程质量和安全生产监督管理条例»

/- 原文
第十条　交通建设工程项目依法实行法人负责制。项目法人或者项目投资主体应当组建或者明确项目建设单位，也可以委托具备条件的单位代建并按照委托合同实施建设管理。
-/

/- 项目建设管理组织。项目法人或项目投资主体组建或明确项目建设单位，也可以委托具备条件的单位并按合同实施建设管理。 -/
def constructionManagementRoute
    (formed designated delegated eligible contractManagement : Bool) : Bool :=
  formed || designated || (delegated && eligible && contractManagement)

theorem delegatedConstructionRequiresBoth (eligible contractManagement : Bool) :
    constructionManagementRoute false false true eligible contractManagement =
      (eligible && contractManagement) := by
  rfl

example : constructionManagementRoute false true false false false = true := by decide
example : constructionManagementRoute false false true true true = true := by decide
example : constructionManagementRoute false false true false true = false := by decide

/- 原文
第三十七条　交通建设工程交工验收前，交通建设工程监督机构应当对建设单位提交的交工验收质量检测报告、设计单位出具的工程设计符合性评价意见、监理单位提交的工程质量评定或者评估报告进行审核，并对工程质量进行验证性检测，出具工程交工质量核验意见。
-/

/- 交工验收前三类文件审核。监督机构应审核建设单位提交的检测报告、设计单位出具的设计符合性评价意见和监理单位提交的评定或评估报告。 -/
def handoverDocumentsReviewed
    (testReport designOpinion ratingReport assessmentReport : Bool) : Bool :=
  testReport && designOpinion && (ratingReport || assessmentReport)

theorem eitherSupervisionReportSufficesForDocumentReview (rating assessment : Bool) :
    handoverDocumentsReviewed true true rating assessment = (rating || assessment) := by
  rfl

example : handoverDocumentsReviewed true true false true = true := by decide
example : handoverDocumentsReviewed true false true true = false := by decide
example : handoverDocumentsReviewed true true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省交通建设工程质量和安全生产监督管理条例»
