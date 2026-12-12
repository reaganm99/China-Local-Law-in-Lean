import Std

/- 《浙江省实施《中华人民共和国节约能源法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国节约能源法》办法»

/- 原文
第十四条　实行固定资产投资项目节能评估和审查制度。政府投资项目应当在报送可行性研究报告前通过节能审查；企业投资项目应当在开工建设前通过节能审查。但是，国家规定不单独进行节能审查的项目除外。
-/

/- 固定资产投资项目节能审查。国家规定不单独审查的项目除外；政府投资项目以报送可行性研究报告为节点，企业投资项目以开工建设为节点。 -/
def energyReviewCompliant (governmentInvestment exempt reachedSubmission reachedConstruction passedBeforeDeadline : Bool) : Bool :=
  exempt || !(if governmentInvestment then reachedSubmission else reachedConstruction) || passedBeforeDeadline

theorem governmentSubmissionRequiresReview (construction : Bool) :
    energyReviewCompliant true false true construction false = false := by
  cases construction <;> decide

example : energyReviewCompliant false false true false false = true := by decide
example : energyReviewCompliant false false false true false = false := by decide
example : energyReviewCompliant true true true false false = true := by decide

/- 原文
第四十四条　对生产、使用列入国家节能技术、节能产品推广目录的技术和产品的，按照规定实行税收优惠等扶持政策。
除国家节能技术、节能产品推广目录外，省节能主管部门可以会同省有关部门制定并公布本省的节能技术、节能产品推广导向目录。
县级以上人民政府应当采用财政补贴等方式，支持生产、使用列入推广目录或者推广导向目录的节能技术和节能产品。
-/

/- 节能技术和产品推广扶持。生产或者使用国家推广目录项目进入国家目录扶持范围；生产或者使用任一目录项目进入县级以上政府支持范围。 -/
def nationalCatalogSupport (produces uses listedNationally : Bool) : Bool :=
  (produces || uses) && listedNationally

def localCatalogSupport (produces uses listedNationally listedProvincially : Bool) : Bool :=
  (produces || uses) && (listedNationally || listedProvincially)

theorem provincialListingQualifiesForLocalSupport (produces uses : Bool)
    (active : (produces || uses) = true) :
    localCatalogSupport produces uses false true = true ∧
    nationalCatalogSupport produces uses false = false := by
  simp [localCatalogSupport, nationalCatalogSupport, active]

example : nationalCatalogSupport true false true = true := by decide
example : localCatalogSupport false false true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国节约能源法》办法»
