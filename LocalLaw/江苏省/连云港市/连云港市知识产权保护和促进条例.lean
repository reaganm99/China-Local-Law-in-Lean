import Std

/- 《连云港市知识产权保护和促进条例》
连云港市人民代表大会常务委员会 · 索引公布日 2026-10-16，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市知识产权保护和促进条例»

/- 原文
第十四条　负有知识产权管理职责的部门与人民法院、人民检察院、公安机关按照有关规定落实技术调查员制度，建立相应保障机制。
技术调查员负责为专业技术性较强的知识产权案件中技术事实和专业问题的调查、分析、判断提供技术协助。技术调查员应当保守知悉的涉案信息秘密，独立、客观、中立、公正出具技术调查意见，与案件有利害关系的，应当回避。
-/

/- 知识产权案件技术调查员回避。技术调查员与案件有利害关系的，应当回避。 -/
def technicalInvestigatorMustRecuse (technicalInvestigator hasCaseInterest : Bool) : Bool :=
  technicalInvestigator && hasCaseInterest

theorem technicalInvestigatorConflictRequiresRecusal (technicalInvestigator : Bool)
    (assigned : technicalInvestigator = true) :
    technicalInvestigatorMustRecuse technicalInvestigator true = true := by
  simp [technicalInvestigatorMustRecuse, assigned]

example : technicalInvestigatorMustRecuse true true = true := by decide
example : technicalInvestigatorMustRecuse true false = false := by decide

/- 原文
第二十一条　市场监督管理（知识产权）部门会同有关部门，推进企业商业秘密保护的体系化建设，加强对技术密集型、创新型等企业的商业秘密保护指导，推动设立商业秘密维权联系点，培育标杆示范企业。
权利人认为其商业秘密受到侵害，向市场监督管理（知识产权）部门举报侵权行为时，依法提供初步证据，证明其已经对所主张的商业秘密采取保密措施，且合理表明其商业秘密被侵犯的，市场监督管理部门应当受理并依法核查。
-/

/- 商业秘密侵权举报的受理和核查。权利人向市场监督管理（知识产权）部门举报其商业秘密侵权，并依法提供初步证据证明已采取保密措施且合理表明商业秘密受到侵犯的，市场监督管理部门应当受理并依法核查。 -/
def tradeSecretComplaintMustBeAcceptedAndChecked
    (holderFiledWithDepartment lawfulPreliminaryEvidence showsSecretMeasures plausiblyShowsInfringement : Bool) : Bool :=
  holderFiledWithDepartment && lawfulPreliminaryEvidence && showsSecretMeasures && plausiblyShowsInfringement

theorem tradeSecretComplaintNeedsPlausibleInfringement
    (holderFiledWithDepartment lawfulPreliminaryEvidence showsSecretMeasures : Bool) :
    tradeSecretComplaintMustBeAcceptedAndChecked holderFiledWithDepartment lawfulPreliminaryEvidence showsSecretMeasures false = false := by
  simp [tradeSecretComplaintMustBeAcceptedAndChecked]

example : tradeSecretComplaintMustBeAcceptedAndChecked true true true true = true := by decide
example : tradeSecretComplaintMustBeAcceptedAndChecked true true false true = false := by decide
example : tradeSecretComplaintMustBeAcceptedAndChecked true true true false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市知识产权保护和促进条例»


/- 《连云港市知识产权保护和促进条例》
连云港市人民代表大会常务委员会 · 索引公布日 2026-10-16，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市知识产权保护和促进条例».Extra47

/- 原文
第四十七条　在推动知识产权保护和促进改革创新中出现失误，但符合国家确定的改革方向，决策程序符合法律、法规规定，未牟取不正当利益，未恶意串通损害国家利益、社会公共利益的，对有关单位和个人不作负面评价，免除相关责任或者从轻、减轻处理。
-/

/- 知识产权改革创新失误的责任处理。符合国家改革方向和法定程序且无不正当获利或恶意串通损害条列利益时，不作负面评价，并免除责任或从轻减轻处理 -/
def innovationErrorRelief (ipReformError nationalDirection lawfulDecisionProcedure improperGain maliciousCollusionHarmingProtectedInterest : Bool) : Bool :=
  ipReformError && nationalDirection && lawfulDecisionProcedure && !improperGain && !maliciousCollusionHarmingProtectedInterest

theorem innovationErrorReliefBoundary :
    innovationErrorRelief true true true false false = true ∧ innovationErrorRelief true true true true false = false := by decide

example : innovationErrorRelief true true true false false = true := by decide
example : innovationErrorRelief true true true true false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市知识产权保护和促进条例».Extra47
