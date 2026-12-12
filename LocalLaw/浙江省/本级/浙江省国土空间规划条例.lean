import Std

/- 《浙江省国土空间规划条例》
浙江省人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
-/

namespace LocalLaw.«浙江省».«本级».«浙江省国土空间规划条例»

/- 原文
第十五条　设区的市人民政府可以以全部或者部分市辖区为范围，组织编制市区国土空间总体规划，经设区的市人民代表大会常务委员会审议后，报省人民政府批准。
市辖区不单独编制总体规划；确需单独编制总体规划的，应当经省人民政府同意后，按照县（市）国土空间总体规划报经批准。
街道不单独编制总体规划；确需单独编制总体规划的，应当经设区的市人民政府同意后，按照乡镇国土空间总体规划报经批准。
-/

/- 市辖区或者街道确需单独编制国土空间总体规划。市辖区须经省政府同意并按县（市）总体规划报经批准，街道须经设区的市政府同意并按乡镇总体规划报经批准。 -/
inductive SeparatePlanArea where
  | district
  | subdistrict

inductive PlanApprovalRoute where
  | county
  | township

def meetsSeparatePlanRequirements (area : SeparatePlanArea) (route : PlanApprovalRoute)
    (genuineNeed provincialConsent municipalConsent approved : Bool) : Bool :=
  genuineNeed && approved && (match area, route with
    | .district, .county => provincialConsent
    | .subdistrict, .township => municipalConsent
    | _, _ => false)

theorem subdistrictRequiresTownshipRoute
    (genuineNeed provincialConsent municipalConsent approved : Bool) :
    meetsSeparatePlanRequirements .subdistrict .county genuineNeed
      provincialConsent municipalConsent approved = false := by
  cases genuineNeed <;> cases approved <;> rfl

example : meetsSeparatePlanRequirements .district .county true true false true = true := by decide
example : meetsSeparatePlanRequirements .subdistrict .township true false true true = true := by decide
example : meetsSeparatePlanRequirements .district .county true false true true = false := by decide

/- 原文
第五十条　在城镇建设用地范围内进行建筑物、构筑物、道路、管线以及其他工程建设的，建设单位或者个人应当依法向设区的市、县（市）自然资源主管部门申请核发建设工程规划许可证。
有相关主管部门实施管理、有统一建设标准和规范要求、不影响安全管理要求且不影响国土空间规划实施的老旧小区微改造、城市公共空间服务功能提升微更新等工程建设，不需要申请建设工程规划许可证。具体办法由设区的市人民政府制定。
-/

/- 城镇建设用地范围内可能适用微改造、微更新豁免的工程。符合规定类别，且同时有相关主管部门管理、有统一建设标准和规范要求、不影响安全管理要求、不影响规划实施的，可免申请建设工程规划许可证。 -/
def exemptMicroProject (eligibleProject managed uniformStandards safetyUnaffected
    planningUnaffected : Bool) : Bool :=
  eligibleProject && managed && uniformStandards && safetyUnaffected && planningUnaffected

theorem planningImpactPrecludesPermitExemption
    (eligibleProject managed uniformStandards safetyUnaffected : Bool) :
    exemptMicroProject eligibleProject managed uniformStandards safetyUnaffected false = false := by
  unfold exemptMicroProject
  exact Bool.and_false _

example : exemptMicroProject true true true true true = true := by decide
example : exemptMicroProject true true true true false = false := by decide
example : exemptMicroProject true false true true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省国土空间规划条例»
