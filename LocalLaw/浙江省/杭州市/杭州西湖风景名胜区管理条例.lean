import Std

/- 《杭州西湖风景名胜区管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2004-06-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州西湖风景名胜区管理条例»

/- 原文
第十八条　任何单位和个人不得在风景区内擅自进行砌石、填土、硬化土地等改变地形地貌的行为，确因风景区道路建设、设施维护等需要实施的，应当经有关行政主管部门和风景区管委会批准。
-/

/- 风景区内改变地形地貌。确因风景区相关建设维护等需要实施的地形地貌改变，须有行政主管部门和风景区管委会批准 -/
def terrainChangeAllowed (needed departmentApproved committeeApproved : Bool) : Bool :=
  needed && departmentApproved && committeeApproved

theorem terrainChangeNeedsCommitteeApproval (committeeApproved : Bool) :
    terrainChangeAllowed true true committeeApproved = committeeApproved := by
  simp [terrainChangeAllowed]

example : terrainChangeAllowed true true true = true := by decide
example : terrainChangeAllowed true true false = false := by decide

/- 原文
第三十二条　符合风景区规划要求，占地面积或建筑面积超过三千平方米的重大建设项目，其选址应当由风景区管委会会同规划行政主管部门共同提出意见，经市人民政府核准，向社会公示，并经市人大常委会审议通过，按规定程序报批后，方可办理立项等有关手续。
符合风景区规划要求的其他建设项目的选址，应当由风景区管委会会同规划行政主管部门共同提出意见，经市人民政府核准，向社会公示，按规定程序报批后，方可办理立项等有关手续。
-/

/- 符合风景区规划要求的建设项目选址。共同提出意见、市政府核准、社会公示及按程序报批均为办理立项等手续的条件，重大项目任一面积超过三千平方米时还须市人大常委会审议通过 -/
def needsStandingCommitteeReview (major : Bool) (landArea floorArea : Nat) : Bool :=
  major && (decide (3000 < landArea) || decide (3000 < floorArea))

def siteProceduresComplete (major : Bool) (landArea floorArea : Nat)
    (jointOpinion cityApproval publicNotice filedForApproval standingCommitteeApproval : Bool) : Bool :=
  jointOpinion && cityApproval && publicNotice && filedForApproval &&
    (!needsStandingCommitteeReview major landArea floorArea || standingCommitteeApproval)

theorem exactAreaThresholdNeedsNoExtraReview :
    siteProceduresComplete true 3000 3000 true true true true false = true := by decide

example : siteProceduresComplete true 3000 3001 true true true true true = true := by decide
example : siteProceduresComplete true 3000 3001 true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州西湖风景名胜区管理条例»


/- 《杭州西湖风景名胜区管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2004-06-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州西湖风景名胜区管理条例».Extra20

/- 原文
第二十条　风景区管委会应当做好风景区的植树绿化、护林防火和森林病虫害防治工作，切实保护好林木植被和动、植物物种的生长、栖息条件。
-/

/- 风景区管委会林木及栖息条件保护。管委会开展绿化和护林，保护林木植被及动植物生长栖息条件 -/
def scenicCommitteeForestProtection (scenicManagementCommittee withinScenicArea forestProtection habitatProtection : Bool) : Bool :=
  scenicManagementCommittee && withinScenicArea && forestProtection && habitatProtection

theorem scenicCommitteeForestProtectionBoundary :
    scenicCommitteeForestProtection true true true true = true ∧ scenicCommitteeForestProtection true true true false = false := by decide

example : scenicCommitteeForestProtection true true true true = true := by decide
example : scenicCommitteeForestProtection true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州西湖风景名胜区管理条例».Extra20
