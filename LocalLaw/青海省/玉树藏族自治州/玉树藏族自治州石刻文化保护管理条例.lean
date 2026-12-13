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


/- 《玉树藏族自治州石刻文化保护管理条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2019-10-28，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州石刻文化保护管理条例».Extra3

/- 原文
第三条　石刻文化保护管理工作坚持政府主导、社会参与、保护为主、抢救第一、合理利用、加强管理的原则。
-/

/- 石刻文化保护的治理原则。政府主导、社会参与、保护为主、抢救第一、合理利用、加强管理 -/
def stoneHeritageGovernance (governmentLed socialParticipation protectionPriority rescuePriority reasonableUse strongerManagement : Bool) : Bool :=
  governmentLed && socialParticipation && protectionPriority && rescuePriority && reasonableUse && strongerManagement

theorem stoneHeritageGovernanceBoundary :
    stoneHeritageGovernance true true true true true true = true ∧ stoneHeritageGovernance true true true true true false = false := by decide

example : stoneHeritageGovernance true true true true true true = true := by decide
example : stoneHeritageGovernance true true true true true false = false := by decide

/- 原文
第九条　在石刻文物保护范围和建设控制地带内，禁止从事下列行为：
（一）擅自在保护范围内进行与石刻文物保护无关的建设工程或者爆破、钻探、挖掘等作业；
（二）擅自采砂、采石、取土以及可能改变地形地貌的活动；
（三）擅自对石刻文物进行妆修、增修、增刻或者重塑，擅自拓印石刻文物或在禁止闪光标志区域内进行扫描、拍摄，擅自刻划、涂抹、污损石刻文物；
（四）擅自移动、损毁、拆除保护标志和界桩；
（五）倾倒、堆放、焚烧垃圾等污染物；
（六）其他危害石刻文物安全或环境的行为。
-/

/- 石刻保护范围和建设控制地带的污染禁令。保护范围和建设控制地带禁止倾倒、堆放或焚烧垃圾等污染物 -/
def stoneHeritagePollutingActivityBan (protectedArea constructionControlArea listedPollutant dumping piling burning : Bool) : Bool :=
  (protectedArea || constructionControlArea) && listedPollutant && (dumping || piling || burning)

theorem stoneHeritagePollutingActivityBanBoundary :
    stoneHeritagePollutingActivityBan true true true true true true = true ∧ stoneHeritagePollutingActivityBan true true false true true true = false := by decide

example : stoneHeritagePollutingActivityBan true true true true true true = true := by decide
example : stoneHeritagePollutingActivityBan true true false true true true = false := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州石刻文化保护管理条例».Extra3
