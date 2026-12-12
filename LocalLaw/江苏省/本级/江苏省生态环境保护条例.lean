import Std

/- 《江苏省生态环境保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
-/

namespace LocalLaw.«江苏省».«本级».«江苏省生态环境保护条例»

/- 原文
第十七条　本省实施建设项目生态环境影响评价区域限批制度。对存在法律、法规和国家规定要求实施区域限批情形的区域，省生态环境主管部门应当暂停审批该区域新增重点污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。
-/

/- 第十七条区域限批暂停审批条件。规定要求区域限批且项目新增重点污染物排放总量时，省生态环境主管部门暂停审批环境影响报告书或报告表。 -/
inductive AssessmentDocument where
  | impactReport
  | impactForm
  | other

def regionalApprovalSuspended
    (regionalRestriction increasesKeyPollutants : Bool) (document : AssessmentDocument) : Bool :=
  regionalRestriction && increasesKeyPollutants &&
    (match document with
     | .impactReport | .impactForm => true
     | .other => false)

theorem regionalSuspensionTreatsReportAndFormAlike
    (regionalRestriction increasesKeyPollutants : Bool) :
    regionalApprovalSuspended regionalRestriction increasesKeyPollutants .impactReport =
      regionalApprovalSuspended regionalRestriction increasesKeyPollutants .impactForm := rfl

example : regionalApprovalSuspended true true .impactForm = true := by decide
example : regionalApprovalSuspended true false .impactReport = false := by decide
example : regionalApprovalSuspended true true .other = false := by decide

/- 原文
第二十六条　对突出生态环境问题查处不力和群众反映强烈的事项，省人民政府可以挂牌督办。对重大生态环境违法案件，上级生态环境主管部门可以挂牌督办。
挂牌督办情况按照规定向社会公开。
-/

/- 第二十六条第一款挂牌督办权限。省人民政府可以挂牌督办突出生态环境问题查处不力且群众反映强烈的事项，上级生态环境主管部门可以挂牌督办重大生态环境违法案件。 -/
inductive ListingAuthority where
  | provincialGovernment
  | higherEnvironmentalDepartment

def canListForSupervision (authority : ListingAuthority)
    (inadequateHandling strongPublicReaction majorViolation : Bool) : Bool :=
  match authority with
  | .provincialGovernment => inadequateHandling && strongPublicReaction
  | .higherEnvironmentalDepartment => majorViolation

theorem provincialListingRequiresBothFindings
    (inadequateHandling strongPublicReaction majorViolation : Bool) :
    canListForSupervision .provincialGovernment inadequateHandling strongPublicReaction majorViolation = true ↔
      inadequateHandling = true ∧ strongPublicReaction = true := by
  simp [canListForSupervision]

example : canListForSupervision .provincialGovernment true true false = true := by decide
example : canListForSupervision .provincialGovernment true false true = false := by decide
example : canListForSupervision .higherEnvironmentalDepartment false false true = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省生态环境保护条例»
