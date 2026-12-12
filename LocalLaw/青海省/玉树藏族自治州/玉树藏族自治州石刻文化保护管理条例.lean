import Std

/- 《玉树藏族自治州石刻文化保护管理条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2019-10-28，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州石刻文化保护管理条例»

/- 原文
第六条　州、县（市）人民政府应当建立石刻文化保护管理责任检查评估机制，定期对保护管理责任落实情况进行检查评估，发现问题应当限期治理。
-/

/- 州、县（市）人民政府的检查评估和限期治理。应建立责任检查评估机制并开展定期检查评估，发现问题时还应限期治理。 -/
def assessmentCompliant (mechanism periodic foundProblem deadlineRemedy : Bool) : Bool :=
  mechanism && periodic && (!foundProblem || deadlineRemedy)

theorem assessmentAfterFinding (mechanism periodic deadlineRemedy : Bool) :
    assessmentCompliant mechanism periodic true deadlineRemedy =
      (mechanism && periodic && deadlineRemedy) := by
  rfl

example : assessmentCompliant true true false false = true := by decide
example : assessmentCompliant true true true false = false := by decide

/- 原文
第十四条　州、县（市）人民政府对纳入旅游发展规划或者辟为参观游览场所的石刻类文物保护单位，应当加强基础设施建设和环境卫生管理服务，统一规划石刻文物保护范围和建设控制地带内的商业业态、经营服务网点，使店铺招牌、门面装修等与石刻文物整体风貌相协调。
-/

/- 纳入旅游发展规划或者辟为参观游览场所的石刻类文物保护单位。两类情形任有其一即触发政府管理要求，涵盖基础设施、环境卫生管理服务、商业与服务网点规划以及风貌协调。 -/
def tourismManagementCompliant
    (inTourismPlan visitorSite infrastructure sanitation businessPlan consistentAppearance : Bool) :
    Bool :=
  (!(inTourismPlan || visitorSite)) ||
    (infrastructure && sanitation && businessPlan && consistentAppearance)

theorem visitorSiteRequirements
    (inTourismPlan infrastructure sanitation businessPlan consistentAppearance : Bool) :
    tourismManagementCompliant inTourismPlan true infrastructure sanitation
        businessPlan consistentAppearance =
      (infrastructure && sanitation && businessPlan && consistentAppearance) := by
  cases inTourismPlan <;> rfl

example : tourismManagementCompliant false true true true true true = true := by decide
example : tourismManagementCompliant true false true true false true = false := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州石刻文化保护管理条例»
