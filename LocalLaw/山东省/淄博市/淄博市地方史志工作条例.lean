import Std

/- 《淄博市地方史志工作条例》
淄博市人民代表大会常务委员会 · 索引公布日 2009-11-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市地方史志工作条例»

/- 原文
第十二条　市、区县人民政府地方史志工作机构依法向本行政区域内机关、社会团体、企业事业单位及个人征集地方史志资料。有关单位和个人应当在规定时限内提供真实、准确的资料。地方史志工作机构可以对所需资料进行阅读、摘抄和复制，但涉及国家秘密、商业秘密和个人隐私以及不符合档案开放条件的除外。
地方史志资料所有者或者持有者提供有关资料，可以获得适当报酬。地方史志资料所有者或者持有者不得故意提供虚假资料。
-/

/- 地方史志工作机构对所需资料的阅读、摘抄和复制。涉及国家秘密、商业秘密、个人隐私或者不符合档案开放条件时，排除本款所列资料利用权限。 -/
def canUseRequiredMaterial
    (stateSecret tradeSecret privateInfo archiveOpen : Bool) : Bool :=
  archiveOpen && !stateSecret && !tradeSecret && !privateInfo

theorem canUseRequiredMaterial_iff
    (stateSecret tradeSecret privateInfo archiveOpen : Bool) :
    canUseRequiredMaterial stateSecret tradeSecret privateInfo archiveOpen = true ↔
      archiveOpen = true ∧ stateSecret = false ∧ tradeSecret = false ∧ privateInfo = false := by
  cases stateSecret <;> cases tradeSecret <;> cases privateInfo <;>
    cases archiveOpen <;> decide

example : canUseRequiredMaterial false false false true = true := rfl
example : canUseRequiredMaterial false true false true = false := rfl
example : canUseRequiredMaterial false false false false = false := rfl

/- 原文
第十六条　地方志书、地方综合年鉴文稿上报后，审查机构应当认真审查，及时出具审查意见；审查未通过的，不得公开出版；在审查过程中发现存在重大质量问题的，应当退回重修；已经通过审查，需要作重大调整和修改的，应当重新报审。
-/

/- 地方志书、地方综合年鉴稿件审查中的重修和重新报审。审查中发现重大质量问题应退回重修；通过审查后需要作重大调整和修改，应重新报审。 -/
inductive ReviewStage where
  | underReview
  | notPassed
  | passed
  deriving DecidableEq

def reviewRevisionDuties
    (stage : ReviewStage) (majorQualityIssue majorRevisionNeeded : Bool) : Bool × Bool :=
  (decide (stage = .underReview) && majorQualityIssue,
    decide (stage = .passed) && majorRevisionNeeded)

theorem reviewRevisionDuties_iff
    (stage : ReviewStage) (majorQualityIssue majorRevisionNeeded : Bool) :
    ((reviewRevisionDuties stage majorQualityIssue majorRevisionNeeded).1 = true ↔
      stage = .underReview ∧ majorQualityIssue = true) ∧
    ((reviewRevisionDuties stage majorQualityIssue majorRevisionNeeded).2 = true ↔
      stage = .passed ∧ majorRevisionNeeded = true) := by
  cases stage <;> cases majorQualityIssue <;> cases majorRevisionNeeded <;> decide

example : reviewRevisionDuties .underReview true false = (true, false) := rfl
example : reviewRevisionDuties .passed false true = (false, true) := rfl
example : reviewRevisionDuties .passed false false = (false, false) := rfl

end LocalLaw.«山东省».«淄博市».«淄博市地方史志工作条例»


/- 《淄博市地方史志工作条例》
淄博市人民代表大会常务委员会 · 索引公布日 2009-11-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市地方史志工作条例».Extra17

/- 原文
第十七条　地方志书、地方综合年鉴和相关地情文献为职务作品，其著作权由组织编纂的机构享有，参与编纂的人员依法享有署名权。
-/

/- 史志著作权及署名权主体。地方志年鉴及地情文献属职务作品，组织编纂机构有著作权，参与编者有署名权 -/
def localHistoryCompilationCopyright (listedLocalHistoryWork copyrightClaim institutionOrganizedCompilation attributionClaim participatedInCompilation : Bool) : Bool :=
  listedLocalHistoryWork && ((copyrightClaim && institutionOrganizedCompilation) || (attributionClaim && participatedInCompilation))

theorem localHistoryCompilationCopyrightBoundary :
    localHistoryCompilationCopyright true true true true true = true ∧ localHistoryCompilationCopyright false true true true true = false := by decide

example : localHistoryCompilationCopyright true true true true true = true := by decide
example : localHistoryCompilationCopyright false true true true true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市地方史志工作条例».Extra17
