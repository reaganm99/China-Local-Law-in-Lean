import Std

/- 《广安市城市绿化条例》
广安市人民代表大会常务委员会 · 索引公布日 2019-12-03，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
-/

namespace LocalLaw.«四川省».«广安市».«广安市城市绿化条例»

/- 原文
第三条　城市绿化坚持以人为本、生态优先、科学规划、适生适绿、严格保护、节约资源的原则，注重植物景观营造、生物多样性保护和乡土植物应用。
-/

/- 原则。列明以人为本、生态优先、科学规划、适生适绿、严格保护及节约资源。 -/
def art3 (peopleCentered ecologyFirst scientificPlanning suitableGreening strictProtection resourceConservation : Bool) : Bool :=
  peopleCentered && ecologyFirst && scientificPlanning && suitableGreening && strictProtection && resourceConservation
theorem art3AllConditions : art3 true true true true true true = true := by decide
example : art3 true true true true true true = true := by decide
example : art3 false true true true true true = false := by decide

/- 原文
第六条　本市市树为香樟，市花为桂花。
支持、鼓励推广种植市树、市花，合理配置经济实用、四季美化的乔木、灌木、地被植物和花卉，增加观赏性，体现生态景观要求和地方特色。
限制种植易产生飞絮的林木、花草。引进外来植物时，城市绿化主管部门负责组织可行性论证，防止有害物种入侵。
-/

/- 引进论证职责。引进外来植物时由绿化主管部门组织可行性论证。 -/
def art6 (introducesNonNativePlant feasibilityReviewOrganized : Bool) : Bool :=
  !introducesNonNativePlant || feasibilityReviewOrganized
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide

/- 原文
第九条　市、县级城市绿化主管部门负责组织开展城市绿地绿化科学知识普及，增强全社会参与绿化活动、爱护绿化成果、维护绿化设施的意识。
鼓励单位和个人以捐资助绿、认建、认养、植树、建林等方式参与城市绿化活动。捐资助绿、认建、认养、种植纪念树、建设纪念林的单位或者个人，可以享有绿地、林木、设施冠名权，实施办法由市、县级人民政府制定。
鼓励本市机关、团体、企业、事业单位因地制宜，做好内部绿化，创建园林式单位。
市、县级人民政府对于城市绿化工作中做出显著成绩的单位和个人按照国家有关规定给予表彰、奖励。
第2章 绿地绿化指标
-/

/- 奖励表彰。市县政府依国家规定对显著成绩给予表彰奖励。 -/
def art9 (outstandingAchievement recognitionUnderNationalRules : Bool) : Bool :=
  !outstandingAchievement || recognitionUnderNationalRules
theorem art9TriggeredDuty : art9 true false = false := by decide
example : art9 true true = true := by decide
example : art9 true false = false := by decide

/- 原文
第十八条　城市新建、改建、扩建工程配套绿地绿化执行下列指标：
（一）工业、物流仓储单位，绿地率不低于百分之十，绿化覆盖率不低于百分之十五；
（二）大中型商业、服务业设施，绿地率不低于百分之二十，绿化覆盖率不低于百分之二十五；
（三）公共建筑、公共设施，绿地率不低于百分之三十，绿化覆盖率不低于百分之三十五，法律法规有特殊规定的，从其规定；
（四）居住区，绿地率不低于百分之三十五，绿化覆盖率不低于百分之四十；
（五）医院、疗养院，绿地率不低于百分之三十五，绿化覆盖率不低于百分之四十；
（六）污染严重的企业、事业单位，绿地率不低于百分之四十，绿化覆盖率不低于百分之四十五。
前款各项规定之外的其它建设工程，地处城市建成区内的，绿地率不低于百分之二十五，绿化覆盖率不低于百分之三十；地处城市建成区外的，绿地率不低于百分之三十，绿化覆盖率不低于百分之三十五。
第3章 城市公园绿地绿化
-/

/- 工业与物流仓储配套。绿地率不得低于百分之十，绿化覆盖率不得低于百分之十五。 -/
def art18 (greenSpace coverage : Nat) : Bool :=
  decide (10 ≤ greenSpace ∧ 15 ≤ coverage)
theorem industryRequiresBothThresholds : art18 10 15 = true := by decide
example : art18 11 18 = true := by decide
example : art18 10 14 = false := by decide

/- 原文
第二十六条　任何单位和个人非经法定程序，不得改变公园用地性质，不得占用公园用地，不得开挖公园地下空间。
国家重点工程建设、城市重要基础设施建设、城市重大防灾减灾项目建设确需占用公园用地、改变公园用地性质的，由建设单位按行政程序报请同级人民政府审查批准。
第4章 其他绿地绿化
-/

/- 公园用地。改变用地性质、占用或开挖地下空间须经过法定程序。 -/
def art26 (parkLandInterference statutoryProcedure : Bool) : Bool :=
  !parkLandInterference || statutoryProcedure
theorem art26TriggeredDuty : art26 true false = false := by decide
example : art26 true true = true := by decide
example : art26 true false = false := by decide

/- 原文
第三十四条　禁止下列危害城市绿化及其设施的行为：
（一）损坏、践踏、随意攀爬树木花草，采摘花、果，折损枝、叶；
（二）剥损树皮、树根，在树皮上刻划、钉钉、捆绑铁丝或绳索等；
（三）在树池或者绿地内停放车辆、倾倒垃圾、堆放杂物、挖坑取土、散养家犬、种植农作物、饲养家禽家畜等；
（四）擅自拆除或损毁绿化带、绿篱、草坪、花坛、栏杆、树木支架、园林小品、冠名标识等；
（五）擅自在树木上架设、缠绕电线、电缆、照明设施等；
（六）擅自在绿地内搭建、修建建（构）筑物；
（七）其他损坏城市绿化及其设施的行为。
第5章 名木古树大树特别保护
-/

/- 禁止毁损。擅自拆除或损毁列明的绿化设施属于禁止行为。 -/
def art34 (unauthorizedRemovalOrDamage prohibited : Bool) : Bool :=
  !unauthorizedRemovalOrDamage || prohibited
theorem art34TriggeredDuty : art34 true false = false := by decide
example : art34 true true = true := by decide
example : art34 true false = false := by decide

/- 原文
第三十六条　古树实行分级保护：
（一）树龄五百年以上的树木为一级古树，实行一级保护；
（二）树龄三百年以上不满五百年的树木为二级古树，实行二级保护；
（三）树龄一百年以上不满三百年的树木为三级古树，实行三级保护。
树龄在五十年以上一百年以下或者胸径大于五十厘米的树木为大树，参照三级古树实施保护。
-/

/- 古树等级。树龄满五百年为一级，满三百年未满五百年为二级，满一百年未满三百年为三级。 -/
def art36 (age : Nat) : Option Nat :=
  if age ≥ 500 then some 1 else if age ≥ 300 then some 2 else if age ≥ 100 then some 3 else none
theorem oldTreeGradeBoundaries : art36 500 = some 1 ∧ art36 300 = some 2 ∧ art36 100 = some 3 := by decide
example : art36 499 = some 2 := by decide
example : art36 99 = none := by decide

/- 原文
第四十九条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
第7章 附  则
-/

/- 既有法律责任。法律法规已有法律责任规定的，从其规定。 -/
def art49 (existingLegalLiability appliesExistingLiability : Bool) : Bool :=
  !existingLegalLiability || appliesExistingLiability
theorem art49TriggeredDuty : art49 true false = false := by decide
example : art49 true true = true := by decide
example : art49 true false = false := by decide

end LocalLaw.«四川省».«广安市».«广安市城市绿化条例»
