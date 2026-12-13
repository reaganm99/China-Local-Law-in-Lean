import Std

/- 《晋中市平遥牛肉保护和发展条例》
晋中市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市平遥牛肉保护和发展条例»

/- 原文
第九条　市、县人民政府市场监督管理、生态环境等主管部门应当鼓励和引导平遥牛肉生产者申请食品安全管理体系、质量管理体系和环境管理体系等认证，提高食品安全管理水平，确保产品质量安全。
-/

/- 列举认证的申请鼓励和引导。市县有关主管部门对平遥牛肉生产者负有申请列举认证的鼓励和引导职责 -/
inductive ListedManagementCertification where
  | foodSafety | quality | environment

def certificationGuidanceApplies (cityLevel countyLevel competent producer : Bool)
    (_certification : ListedManagementCertification) : Bool :=
  (cityLevel || countyLevel) && competent && producer

theorem cityDepartmentGuidesListedCertification (certification : ListedManagementCertification) :
    certificationGuidanceApplies true false true true certification = true := rfl

example : certificationGuidanceApplies false true true true .environment = true := rfl
example : certificationGuidanceApplies true false true false .quality = false := rfl

/- 原文
第十三条　鼓励平遥牛肉生产经营者申报“晋中老字号”、“三晋老字号”、“中华老字号”。
-/

/- 列举老字号申报的鼓励范围。平遥牛肉生产者或经营者申报条文列举的老字号受到鼓励 -/
inductive ListedTimeHonoredDesignation where
  | jinzhong | sanjin | national

def designationApplicationEncouraged (pingyaoBeef producer operator : Bool)
    (_designation : ListedTimeHonoredDesignation) : Bool :=
  pingyaoBeef && (producer || operator)

theorem operatorMaySeekListedDesignation (designation : ListedTimeHonoredDesignation) :
    designationApplicationEncouraged true false true designation = true := rfl

example : designationApplicationEncouraged true true false .jinzhong = true := rfl
example : designationApplicationEncouraged false true true .national = false := rfl

end LocalLaw.«山西省».«晋中市».«晋中市平遥牛肉保护和发展条例»
