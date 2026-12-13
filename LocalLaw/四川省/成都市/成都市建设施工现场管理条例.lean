import Std

/- 《成都市建设施工现场管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2020-08-03，施行日 2020-08-03
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
-/

namespace LocalLaw.«四川省».«成都市».«成都市建设施工现场管理条例»

/- 原文
第五条　建设施工现场实行施工组织管理、工程质量管理、施工安全管理、绿色施工管理和文明施工管理业绩综合考评，综合考评结果纳入建筑市场主体信用评价体系定期公布，并依法作为企业资质吊销、等级升降级的条件和依据之一。
-/

/- 综合考评维度和结果用途。将条文所列管理业绩类别作为抽象枚举。考评结果纳入信用评价体系、定期公布，并依法作为三类资质决定可考虑的依据之一。 -/
inductive AssessmentArea where
  | constructionOrganization | engineeringQuality | constructionSafety | greenConstruction | civilizedConstruction
  deriving DecidableEq

inductive QualificationDecision where
  | revocation | upgrade | downgrade
  deriving DecidableEq

def isRequiredAssessmentArea : AssessmentArea → Bool
  | .constructionOrganization | .engineeringQuality | .constructionSafety
  | .greenConstruction | .civilizedConstruction => true

def assessmentPublication (includedInMarketCredit periodicallyPublished : Bool) : Bool :=
  includedInMarketCredit && periodicallyPublished

def mayServeAsOneBasis (lawfulUse : Bool) : QualificationDecision → Bool
  | .revocation | .upgrade | .downgrade => lawfulUse

theorem assessmentPublication_iff (included published : Bool) :
    assessmentPublication included published = true ↔ included = true ∧ published = true := by
  simp [assessmentPublication, Bool.and_eq_true]

example : isRequiredAssessmentArea .greenConstruction = true := rfl
example : assessmentPublication true false = false := rfl
example : mayServeAsOneBasis true .upgrade = true := rfl
example : mayServeAsOneBasis false .revocation = false := rfl

end LocalLaw.«四川省».«成都市».«成都市建设施工现场管理条例»
