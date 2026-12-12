import Std

/- 《宿迁市海绵城市条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2022-10-30
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市海绵城市条例»

/- 原文
第十三条　政府投资建设项目的项目建议书、可行性研究报告、初步设计应当包括海绵城市建设要求。
社会投资建设项目的项目申请报告应当包括海绵城市建设要求。
本条例所称建设项目，是指按照海绵城市专项规划要求应当进行海绵城市设施建设的建设工程项目，包括新建、改建、扩建项目。
-/

/- 建设项目文件。按专项规划适用性、投资类别和文件种类识别须载明海绵城市建设要求的文件 -/
inductive Investment where
  | government | privateSector
  deriving DecidableEq

inductive ProjectDocument where
  | proposal | feasibilityReport | preliminaryDesign | applicationReport
  deriving DecidableEq

def requiresSpongeCriteria (facilitiesRequired : Bool)
    (investment : Investment) (document : ProjectDocument) : Bool :=
  facilitiesRequired && (match investment, document with
    | .government, .proposal | .government, .feasibilityReport
    | .government, .preliminaryDesign | .privateSector, .applicationReport => true
    | _, _ => false)

theorem governmentPreliminaryDesignRequiresSpongeCriteria :
    requiresSpongeCriteria true .government .preliminaryDesign = true := rfl

example : requiresSpongeCriteria true .privateSector .applicationReport = true := rfl
example : requiresSpongeCriteria true .privateSector .preliminaryDesign = false := rfl
example : requiresSpongeCriteria false .government .proposal = false := rfl

/- 原文
第三十二条　违反本条例第十七条第二款规定，施工单位不按照工程设计文件或者施工技术标准进行施工的，由住房和城乡建设部门处工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
-/

/- 施工单位违反设计文件或者施工技术标准。按工程合同价款核验条文规定的百分之二至百分之四闭区间 -/
def constructionFineWithinRange (noncompliantConstruction : Bool)
    (contractPrice fine : Nat) : Prop :=
  noncompliantConstruction = true ∧ 2 * contractPrice ≤ 100 * fine ∧
    100 * fine ≤ 4 * contractPrice

theorem upperFineBoundaryIncluded (contractPrice fine : Nat)
    (upperBoundary : 100 * fine = 4 * contractPrice) :
    constructionFineWithinRange true contractPrice fine := by
  refine ⟨rfl, ?_, Nat.le_of_eq upperBoundary⟩
  rw [upperBoundary]
  omega

example : constructionFineWithinRange true 10000 200 := by
  unfold constructionFineWithinRange
  decide
example : ¬ constructionFineWithinRange true 10000 401 := by
  unfold constructionFineWithinRange
  decide
example : ¬ constructionFineWithinRange false 10000 200 := by
  unfold constructionFineWithinRange
  decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市海绵城市条例»
