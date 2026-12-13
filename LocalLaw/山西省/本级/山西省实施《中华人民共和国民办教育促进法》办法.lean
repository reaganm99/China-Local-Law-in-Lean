import Std

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2006-05-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国民办教育促进法》办法»

/- 原文
第二十二条　民办学校对接受学历教育的受教育者收取费用的项目和标准，应当报人民政府价格主管部门批准并公示;对其他受教育者收取费用的项目和标准，应当报人民政府价格主管部门备案并公示。
-/

/- 民办学校收费项目和标准的报批备案与公示。学历教育收费须由价格主管部门批准并公示，其他受教育者收费须报该部门备案并公示 -/
structure FeeProcedure where
  approvedByPriceAuthority : Bool
  filedWithPriceAuthority : Bool
  publiclyDisclosed : Bool

def meetsFeeProcedure (academicEducation : Bool) (steps : FeeProcedure) : Bool :=
  steps.publiclyDisclosed &&
    (if academicEducation then steps.approvedByPriceAuthority else steps.filedWithPriceAuthority)

theorem publicationRequiredForEveryFeeCategory (academicEducation : Bool) (steps : FeeProcedure)
    (h : steps.publiclyDisclosed = false) : meetsFeeProcedure academicEducation steps = false := by
  simp [meetsFeeProcedure, h]

example : meetsFeeProcedure true ⟨true, false, true⟩ = true := by decide
example : meetsFeeProcedure true ⟨false, true, true⟩ = false := by decide
example : meetsFeeProcedure false ⟨false, true, true⟩ = true := by decide
example : meetsFeeProcedure false ⟨true, false, true⟩ = false := by decide

/- 原文
第三十二条　人民政府教育行政部门或者劳动和社会保障行政部门对擅自举办但符合法律、法规规定条件的民办学校，可以责令其限期补办审批手续;对擅自举办且不符合法律、法规规定条件的民办学校，应当责令其限期整改，对逾期仍达不到法律、法规规定条件的，应当责令其停止办学。
-/

/- 擅自举办民办学校的后续行政处置。符合条件的可责令限期补办审批；不符合条件的应责令限期整改，逾期仍不符合的应责令停止办学 -/
inductive SchoolDisposition where
  | outsideArticle
  | mayOrderApprovalApplication
  | mustOrderRectification
  | mustOrderCessation
  deriving DecidableEq

def schoolDisposition (unauthorized meetsLegalConditions rectificationPeriodElapsed : Bool) :
    SchoolDisposition :=
  if !unauthorized then .outsideArticle
  else if meetsLegalConditions then .mayOrderApprovalApplication
  else if rectificationPeriodElapsed then .mustOrderCessation
  else .mustOrderRectification

theorem continuedNoncomplianceAfterDeadlineRequiresCessation :
    schoolDisposition true false true = .mustOrderCessation := by decide

example : schoolDisposition true false false = .mustOrderRectification := by decide
example : schoolDisposition true true false = .mayOrderApprovalApplication := by decide
example : schoolDisposition false false true = .outsideArticle := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国民办教育促进法》办法»
