import Std

/- 《南京市知识产权促进和保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2025-08-11，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
-/

namespace LocalLaw.«江苏省».«南京市».«南京市知识产权促进和保护条例»

/- 原文
第二十四条　市、区人民政府和江北新区管理机构应当综合运用法律、行政、经济、技术、社会治理等多种手段，推动建立行政、司法、仲裁、调解和行业自律、公民诚信等协同配合的知识产权保护体系。
市、区人民政府和江北新区管理机构及其有关部门加强知识产权快速协同保护机制建设，支持知识产权保护中心、维权援助中心等根据区域产业特色，面向重点产业、重点领域开展专利预审、专利分析、知识产权保护协作、知识产权维权援助等快速协同保护工作。
-/

/- 知识产权快速协同保护的支持方向。仅刻画保护中心、维权援助中心等依区域产业特色、面向重点产业或重点领域开展快速协同保护的方向。 -/
def article24FitsSupportDirection
    (fitsRegionalIndustry priorityIndustry priorityField : Bool) : Bool :=
  fitsRegionalIndustry && (priorityIndustry || priorityField)

theorem article24_priority_field_suffices :
    article24FitsSupportDirection true false true = true := by decide

example : article24FitsSupportDirection true true false = true := by decide
example : article24FitsSupportDirection false true true = false := by decide

/- 原文
第三十条　负有知识产权管理职责的部门按照各自职责加强知识产权检验鉴定专业化、规范化建设，推动南京都市圈、长三角区域知识产权检验鉴定结果互认、专家资源共享。
知识产权检验鉴定机构以及其他为知识产权技术事实和专业问题提供协助服务的机构，应当恪守独立、客观、中立、公正的职业操守，对其出具的结论负责。
-/

/- 知识产权技术事实和专业问题的协助服务机构。独立、客观、中立、公正及对结论负责均为条文列明的要求。 -/
def article30MeetsInstitutionDuties
    (independent objective neutral fair accountable : Bool) : Bool :=
  independent && objective && neutral && fair && accountable

theorem article30_conclusion_accountability_required :
    article30MeetsInstitutionDuties true true true true false = false := by decide

example : article30MeetsInstitutionDuties true true true true true = true := by decide
example : article30MeetsInstitutionDuties true false true true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市知识产权促进和保护条例»


/- 《南京市知识产权促进和保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2025-08-11，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
-/

namespace LocalLaw.«江苏省».«南京市».«南京市知识产权促进和保护条例».Extra52

/- 原文
第五十二条　对在知识产权促进和保护工作中出现失误或者偏差，但符合规定条件且勤勉尽责，未牟取私利的，依法予以免责或者减轻责任。
-/

/- 全文。知识产权工作失误符合规定、勤勉且未牟私利时依法免责或减轻。 -/
def intellectualPropertyErrorRelief52 (ipPromotionOrProtection errorOrDeviation eligibilityConditions diligent personalGain : Bool) : Bool := ipPromotionOrProtection && errorOrDeviation && eligibilityConditions && diligent && !personalGain
theorem intellectualPropertyErrorRelief52Positive : intellectualPropertyErrorRelief52 true true true true false = true := rfl
example : intellectualPropertyErrorRelief52 true true true true false = true := rfl
example : intellectualPropertyErrorRelief52 true true true true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市知识产权促进和保护条例».Extra52
