import Std

/- 《扬州市产教融合促进条例》
扬州市人民代表大会常务委员会 · 索引公布日 2026-01-28，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市产教融合促进条例»

/- 原文
第九条　教育、人力资源和社会保障部门应当按照各自职责，建立专业与产业需求匹配制度，把产教融合成效作为评价职业学校办学质量的重要内容。
支持职业学校围绕本市主导产业集群、新兴产业链条布局和行业发展、民生领域，加强高水平专业（群）和特色专业（群）建设，培养技术技能人才。
支持职业学校在核定的专业设置数、专业大类范围内按照规定自主设置、调整专业。
-/

/- 职业学校自主设置、调整专业。须符合核定的专业设置数与专业大类范围，并按照规定办理 -/
def supportedMajorChange (proposedCount approvedCount : Nat) (withinCategory followsRules : Bool) : Bool :=
  decide (proposedCount ≤ approvedCount) && withinCategory && followsRules

theorem outsideApprovedCategoryBlocksSupport (proposedCount approvedCount : Nat) (followsRules : Bool) :
    supportedMajorChange proposedCount approvedCount false followsRules = false := by
  simp [supportedMajorChange]

example : supportedMajorChange 6 6 true true = true := by decide
example : supportedMajorChange 7 6 true true = false := by decide
example : supportedMajorChange 5 6 true false = false := by decide

/- 原文
第十六条　教育、人力资源和社会保障部门应当支持、指导职业学校、行业组织、公共就业服务机构、实习实训基地和企业等主体开展职业技能培训。
职业学校应当坚持职业教育与职业培训并重，强化社会培训服务职能。
-/

/- 职业学校的职业培训职能。职业学校应坚持职业教育与职业培训并重，并强化社会培训服务职能 -/
def schoolTrainingRequirements (equalEmphasis strengthensSocialService : Bool) : Bool :=
  equalEmphasis && strengthensSocialService

theorem missingSocialTrainingFails (equalEmphasis : Bool) :
    schoolTrainingRequirements equalEmphasis false = false := by
  simp [schoolTrainingRequirements]

example : schoolTrainingRequirements true true = true := by decide
example : schoolTrainingRequirements false true = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市产教融合促进条例»
