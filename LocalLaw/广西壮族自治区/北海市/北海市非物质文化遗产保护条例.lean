import Std

/- 《北海市非物质文化遗产保护条例》
北海市人民代表大会常务委员会 · 索引公布日 2022-12-09，施行日 2022-12-20
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市非物质文化遗产保护条例»

/- 原文
第四条　非物质文化遗产保护和传承坚持以社会主义核心价值观为引领，铸牢中华民族共同体意识，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府负责、部门协同、社会参与的原则，注重非物质文化遗产的真实性、整体性和传承性。
-/

/- 政府负责、部门协同、社会参与原则。同时检查非物质文化遗产保护和传承的三项治理原则。 -/
def followsHeritageGovernance (governmentResponsibility departmentCoordination publicParticipation : Bool) : Bool :=
  governmentResponsibility && departmentCoordination && publicParticipation

theorem governmentCoordinationStillNeedsParticipation :
    followsHeritageGovernance true true false = false := by decide

example : followsHeritageGovernance true true true = true := by decide
example : followsHeritageGovernance true false true = false := by decide

/- 原文
第八条　文化和旅游主管部门依法对本行政区域内非物质文化遗产开展调查，建立非物质文化遗产档案和数据库，加强档案数字化建设，妥善保存相关实物和资料，除依法应当保密的外，档案及相关数据信息应当予以公开。
-/

/- 档案及相关数据信息公开例外。对档案及相关数据信息，依法应当保密时排除本条一般公开义务。 -/
def heritageDisclosureRequired (isArchiveOrRelatedData legallyConfidential : Bool) : Bool :=
  isArchiveOrRelatedData && !legallyConfidential

theorem legallyConfidentialArchivesExempt :
    heritageDisclosureRequired true true = false := by decide

example : heritageDisclosureRequired true false = true := by decide
example : heritageDisclosureRequired false false = false := by decide

/- 原文
第二十二条　市人民政府普及推广有地方特色的非物质文化遗产知识，指导、支持在中小学开设非物质文化遗产特色课程。
-/

/- 市政府两项推广职责。检查市政府是否普及推广地方特色非遗知识，并指导、支持中小学开设特色课程。 -/
def localHeritageEducationMet (promotesKnowledge guidesCourses supportsCourses : Bool) : Bool :=
  promotesKnowledge && guidesCourses && supportsCourses

theorem knowledgePromotionDoesNotReplaceCourseSupport :
    localHeritageEducationMet true true false = false := by decide

example : localHeritageEducationMet true true true = true := by decide
example : localHeritageEducationMet true false true = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市非物质文化遗产保护条例»
