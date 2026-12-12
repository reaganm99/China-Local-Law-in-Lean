import Std

/- 《南通市知识产权促进和保护条例》
南通市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-04-26
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
-/

namespace LocalLaw.«江苏省».«南通市».«南通市知识产权促进和保护条例»

/- 原文
第二十六条　市场监督管理（知识产权）部门、公安机关等可以依托高等学校、科研院所、知识产权鉴定机构等组织，组建商业秘密保护智库；指导和支持市场主体建立符合行业特点和自身技术要求的商业秘密保护管理制度。
-/

/- 商业秘密保护管理制度。就本条所称管理制度，分别考查行业特点和市场主体自身技术要求 -/
def secretManagementFit (industryFit ownTechnicalFit : Bool) : Bool :=
  industryFit && ownTechnicalFit

theorem secretSystemRequiresOwnTechnicalFit :
    secretManagementFit true false = false := by decide

example : secretManagementFit true true = true := by decide
example : secretManagementFit false true = false := by decide

/- 原文
第三十一条　负有知识产权管理职责的部门、人民法院、人民检察院、公安机关等可以选聘技术调查员，提出技术调查意见，为认定技术事实提供参考。
-/

/- 技术调查意见的参考用途。以本条列举机关选聘技术调查员并提出意见为背景，考查意见用于认定技术事实时的参考角色 -/
inductive TechnicalOpinionUse
  | technicalFactReference
  | substitutesForFactFinding
  deriving DecidableEq

def isArticle31Use (appointedTechnicalInvestigator : Bool) (use : TechnicalOpinionUse) : Bool :=
  appointedTechnicalInvestigator && decide (use = .technicalFactReference)

theorem courtTechnicalOpinionForReference :
    isArticle31Use true .technicalFactReference = true := by decide

example : isArticle31Use false .technicalFactReference = false := by decide
example : isArticle31Use true .substitutesForFactFinding = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市知识产权促进和保护条例»
