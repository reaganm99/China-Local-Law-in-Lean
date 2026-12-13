import Std

/- 《天津市促进天开高教科创园发展条例》
天津市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
-/

namespace LocalLaw.«天津市».«天津市促进天开高教科创园发展条例»

/- 原文
第二十六条　鼓励高等学校、科研院所将财政资金支持形成、超过三年无正当理由未实施的专利，依据国家规定在信息平台发布，支持向天开高教科创园等开放许可。
鼓励高等学校、科研院所将专利进行阶段性免费许可，探索先试用、后付费等方式，面向天开高教科创园企业转化，促进存量专利加快转化。
-/

/- 第一款信息平台发布的鼓励范围。以月为单位，超过三十六个月无正当理由未实施的财政资金支持专利，且由高等学校或科研院所依国家规定发布，符合该项鼓励条件 -/
def patentPublicationEncouraged (researchOrHigherEd fiscallySupported
    unjustifiedNonuse followsNationalRules : Bool) (monthsWithoutImplementation : Nat) : Bool :=
  researchOrHigherEd && fiscallySupported && unjustifiedNonuse && followsNationalRules &&
    decide (36 < monthsWithoutImplementation)

theorem exactlyThreeYearsInsufficient (institution funding nonuse rules : Bool) :
    patentPublicationEncouraged institution funding nonuse rules 36 = false := by
  simp [patentPublicationEncouraged]

example : patentPublicationEncouraged true true true true 37 = true := by decide
example : patentPublicationEncouraged true true false true 37 = false := by decide
example : patentPublicationEncouraged true true true true 36 = false := by decide

end LocalLaw.«天津市».«天津市促进天开高教科创园发展条例»


/- 《天津市促进天开高教科创园发展条例》
天津市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
-/

namespace LocalLaw.«天津市».«本级».«天津市促进天开高教科创园发展条例».Extra13

/- 原文
第十三条　本市支持企业、高等学校、科研院所以及实验室、创新中心、新型研究开发机构等各类创新主体在天开高教科创园开展创新活动，推动在基础研究和关键核心技术领域取得原创性、颠覆性创新成果。
-/

/- 天开园创新扶持主体及范围。支持所列企事业院校科研主体在园区开展创新活动 -/
def tiankaiInnovationSupportEligibility (tiankaiInnovationPark enterprise university researchEntity innovationActivity : Bool) : Bool :=
  tiankaiInnovationPark && (enterprise || university || researchEntity) && innovationActivity

theorem tiankaiInnovationSupportEligibilityBoundary :
    tiankaiInnovationSupportEligibility true true true true true = true ∧ tiankaiInnovationSupportEligibility true true true true false = false := by decide

example : tiankaiInnovationSupportEligibility true true true true true = true := by decide
example : tiankaiInnovationSupportEligibility true true true true false = false := by decide

/- 原文
第十八条　市人民政府及有关部门支持企业、高等学校、科研院所在天开高教科创园建设全国重点实验室、海河实验室和市级重点实验室等各类实验室，开展战略性、前瞻性、系统性基础研究和关键共性技术攻关，推动学科理论与前沿技术突破创新。
市人民政府支持天开高教科创园创新主体通过合作研发等方式积极参与国家实验室工作。
市科学技术部门推动天开实验室创新发展联盟建设，建立优势互补、要素互通、联合协作、共促发展的交流合作平台，赋能天开高教科创园发展，推动重大成果产出和落地转化。
-/

/- 实验室联盟和科研支持。市政府及有关部门支持园区实验室建设科研协作，市科技部门推动联盟平台 -/
def tiankaiResearchPlatformSupport (governmentOrScienceAuthority tiankaiInnovationPark laboratoryDevelopment collaborativeResearch laboratoryAlliance : Bool) : Bool :=
  governmentOrScienceAuthority && tiankaiInnovationPark && (laboratoryDevelopment || collaborativeResearch || laboratoryAlliance)

theorem tiankaiResearchPlatformSupportBoundary :
    tiankaiResearchPlatformSupport true true true true true = true ∧ tiankaiResearchPlatformSupport true false true true true = false := by decide

example : tiankaiResearchPlatformSupport true true true true true = true := by decide
example : tiankaiResearchPlatformSupport true false true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市促进天开高教科创园发展条例».Extra13
