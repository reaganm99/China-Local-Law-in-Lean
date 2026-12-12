import Std

/-
《北京市实施《中华人民共和国档案法》办法》 · 1997年10月16日通过，2001年8月3日第一次修正，2016年11月25日第二次修正
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
-/

namespace LocalLaw.«北京市».«档案法实施办法»

/- 原文
第九条　综合档案馆的设立、变更和撤销，由同级人民政府批准；专门档案馆的设立、变更和撤销，经市档案行政管理部门审核后，由市人民政府批准；单位档案机构的设立、变更和撤销，应当分别向市或者区档案行政管理部门申报登记。
-/

inductive ArchiveKind where
  | comprehensive | specialized | unit

-- 限于设立、变更或撤销。申报登记的管辖机关由调用方核实。
@[reducible]
def organizationProcedureMet (kind : ArchiveKind)
    (sameLevelApproval priorMunicipalReview municipalApproval filedWithCompetentOffice : Bool) :
    Prop :=
  match kind with
  | .comprehensive => sameLevelApproval = true
  | .specialized => priorMunicipalReview = true ∧ municipalApproval = true
  | .unit => filedWithCompetentOffice = true

theorem specializedArchiveRequiresPriorReview (localApproval review cityApproval filed : Bool) :
    organizationProcedureMet .specialized localApproval review cityApproval filed ↔
      review = true ∧ cityApproval = true := by
  rfl

example : organizationProcedureMet .specialized false true true false := by decide
example : ¬ organizationProcedureMet .specialized true false true true := by decide
example : organizationProcedureMet .unit false false false true := by decide

/- 原文
第三十二条　单位或者个人可以无偿利用其移交、捐赠、寄存在档案馆的档案；利用其他档案的，应当按照国家和本市的有关规定缴纳费用。
-/

-- 限于单位或个人利用档案馆档案。三个参数均指该利用者本人的行为。
@[reducible]
def eligibleForFreeUse (transferred donated deposited : Bool) : Prop :=
  transferred = true ∨ donated = true ∨ deposited = true

theorem ownContributionsQualifyForFreeUse (transferred donated deposited : Bool) :
    eligibleForFreeUse transferred donated deposited ↔
      transferred = true ∨ donated = true ∨ deposited = true := by
  rfl

example : eligibleForFreeUse false true false := by decide
example : eligibleForFreeUse false false true := by decide
example : ¬ eligibleForFreeUse false false false := by decide

end LocalLaw.«北京市».«档案法实施办法»
