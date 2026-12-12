import Std

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国水法》办法»

/- 原文
第二十一条　农村集体经济组织或者其成员依法在其本集体所有土地上修建小型水库，应当符合所在流域、区域的水资源综合规划，按照以下规定，经审查同意后方可开工建设：
（一）水库库容在一百万立方米以下的，由设区的市人民政府水行政主管部门批准，报自治区人民政府水行政主管部门备案；
（二）水库库容在一百万立方米以上（含一百万立方米），由设区的市人民政府水行政主管部门提出申请，报自治区人民政府水行政主管部门批准。
-/

/- 农村集体经济组织或其成员依法在本集体土地上修建小型水库。符合所在流域、区域综合规划，低于一百万立方米由设区的市水行政主管部门批准并报自治区水行政主管部门备案，达到该量由市级提出申请并报自治区批准 -/
def reservoirStartMeetsRequirements (capacityM3 : Nat)
    (planConforms cityApproval regionalFiling cityApplication regionalApproval : Bool) : Bool :=
  planConforms &&
    (if capacityM3 < 1000000 then cityApproval && regionalFiling
     else cityApplication && regionalApproval)

theorem millionAtRegionalApprovalThreshold :
    reservoirStartMeetsRequirements 1000000 true true true false false = false := by decide

example : reservoirStartMeetsRequirements 999999 true true true false false = true := by decide
example : reservoirStartMeetsRequirements 1000000 true false false true true = true := by decide
example : reservoirStartMeetsRequirements 999999 true true false false false = false := by decide

/- 原文
第四十七条　新建、改建、扩建建设工程项目，应当制订节水措施方案，配套建设节水设施。节水设施应当与主体工程同时设计、同时施工、同时投产使用。节水设施竣工后，未经验收或者验收不合格的，不得投入使用。
已建成的项目未安装、使用节水型用水器具的，应当逐步更换。
-/

/- 新建、改建、扩建工程的配套节水设施。制订节水措施方案并建设配套节水设施，与主体工程同时设计、施工、投产使用，竣工验收合格后才可投入使用 -/
def waterSavingUseMeetsRequirements (plan built designedTogether constructedTogether
    commissionedTogether acceptancePassed : Bool) : Bool :=
  plan && built && designedTogether && constructedTogether && commissionedTogether && acceptancePassed

theorem waterSavingUseRequiresPassedAcceptance :
    waterSavingUseMeetsRequirements true true true true true false = false := by decide

example : waterSavingUseMeetsRequirements true true true true true true = true := by decide
example : waterSavingUseMeetsRequirements true true true false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国水法》办法»
