import Std

/- 《连城国家级自然保护区条例》
兰州市人民代表大会常务委员会 · 索引公布日 2018-05-07，施行日 2018-05-07
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
-/

namespace LocalLaw.«甘肃省».«兰州市».«连城国家级自然保护区条例»

/- 原文
第一条　为加强连城国家级自然保护区的建设和管理，保护自然资源和生物多样性，根据《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等法律、法规，结合实际，制定本条例。
-/

/- 立法目的包括保护区建设管理及自然资源和生物多样性保护。立法目的包括保护区建设管理及自然资源和生物多样性保护 -/
def coversReservePurposes (management resourceProtection biodiversityProtection : Bool) : Bool := management && resourceProtection && biodiversityProtection
theorem coversReservePurposesExamples : coversReservePurposes true true true = true ∧ coversReservePurposes true false true = false := by decide
example : coversReservePurposes true true true = true := by decide
example : coversReservePurposes true false true = false := by decide

/- 原文
第二条　连城国家级自然保护区（以下简称保护区）是以保护天然青杄和祁连圆柏为主的森林生态系统保护区。
保护区地处兰州市永登县境内，位于东经102°36′至102°55′，北纬36°33′至36°48′，总面积47930公顷。
-/

/- 以角分为单位核对保护区原文的经纬度范围。以角分为单位核对保护区原文的经纬度范围 -/
def inStatedCoordinateRange (longitude latitude : Nat) : Bool := decide (6156 ≤ longitude ∧ longitude ≤ 6175 ∧ 2193 ≤ latitude ∧ latitude ≤ 2208)
theorem inStatedCoordinateRangeExamples : inStatedCoordinateRange 6156 2208 = true ∧ inStatedCoordinateRange 6155 2208 = false := by decide
example : inStatedCoordinateRange 6156 2208 = true := by decide
example : inStatedCoordinateRange 6155 2208 = false := by decide

/- 原文
第七条　保护区管理机构的主要职责：
（一）贯彻执行有关保护区的法律、法规和具体政策；
（二）编制保护区建设规划，制定相关管理制度；
（三）负责保护区内自然环境和自然资源的保护；
（四）组织、协助开展科学研究和科普工作；
（五）依法开展森林防火和林业有害生物的防治工作；
（六）依法查处保护区内破坏自然环境和自然资源的违法行为；
（七）协助上级政府及其主管部门处理保护区与当地经济建设和居民生产生活的关系；
（八）在不影响保护区内的自然环境和自然资源的前提下，制定保护区内的旅游规划，并实施管理；
（九）法律法规赋予的其他职责。
-/

/- 保护区旅游规划与管理以前提不影响自然环境和自然资源为限。保护区旅游规划与管理以前提不影响自然环境和自然资源为限 -/
def tourismPlanningDutyApplies (managementBody affectsEnvironment affectsResources : Bool) : Bool := managementBody && !affectsEnvironment && !affectsResources
theorem tourismPlanningDutyAppliesExamples : tourismPlanningDutyApplies true false false = true ∧ tourismPlanningDutyApplies true false true = false := by decide
example : tourismPlanningDutyApplies true false false = true := by decide
example : tourismPlanningDutyApplies true false true = false := by decide

/- 原文
第十二条　保护区内禁止：
（一）盗伐、滥伐、毁坏林木或者破坏植被；
（二）采挖野生植物、药材、树脂、种子；
（三）狩猎、打捞、捕获、收购、贩运野生动物；
（四）开垦、放牧、开矿、采石、烧荒、挖沙、取土；
（五）野外用火、排放污水、废气、倾倒固体废弃物；
（六）擅自移动或者破坏保护设施；
（七）法律、法规禁止的其他行为。
-/

/- 保护区内禁止擅自移动或破坏保护设施。保护区内禁止擅自移动或破坏保护设施 -/
def prohibitedFacilityInterference (inReserve unauthorizedMove damage : Bool) : Bool := inReserve && (unauthorizedMove || damage)
theorem prohibitedFacilityInterferenceExamples : prohibitedFacilityInterference true true false = true ∧ prohibitedFacilityInterference false true false = false := by decide
example : prohibitedFacilityInterference true true false = true := by decide
example : prohibitedFacilityInterference false true false = false := by decide

/- 原文
第十九条　保护区的保护、建设和管理经费来源：
（一）国家和地方政府对保护区投入的资金；
（二）引进的资金；
（三）国内外组织和个人的捐赠；
（四）保护区管理机构组织开展参观旅游等活动的收益；
（五）其他收入。
-/

/- 保护区经费可来自政府资金、引进资金、捐赠、管理机构组织活动收益及其他收入。保护区经费可来自政府资金、引进资金、捐赠、管理机构组织活动收益及其他收入 -/
def recognizedFundingSource (government introduced donation managedActivity otherIncome : Bool) : Bool := government || introduced || donation || managedActivity || otherIncome
theorem recognizedFundingSourceExamples : recognizedFundingSource false false true false false = true ∧ recognizedFundingSource false false false false false = false := by decide
example : recognizedFundingSource false false true false false = true := by decide
example : recognizedFundingSource false false false false false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«连城国家级自然保护区条例»
