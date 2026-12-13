import Std

/- 《东营市湿地保护条例》
东营市人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
-/

namespace LocalLaw.«山东省».«东营市».«东营市湿地保护条例»

/- 原文
第一条　为了加强湿地保护与管理，维护湿地生态功能和生物多样性，保障生态安全，促进黄河流域生态保护和高质量发展，根据《中华人民共和国湿地保护法》《山东省湿地保护条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的湿地保护管理与生态功能。加强湿地保护与管理并维护湿地生态功能属于立法目的 -/
def wetlandProtectionPurpose (protectionAndManagement preservesEcologicalFunctions : Bool) : Bool :=
  protectionAndManagement && preservesEcologicalFunctions

theorem wetlandProtectionPurposeExample : wetlandProtectionPurpose true true = true := by decide

example : wetlandProtectionPurpose true true ≠ false := by decide
example : wetlandProtectionPurpose false true = false := by decide

/- 原文
第十五条　市、县（区）自然资源和规划部门应当会同有关部门，按照国家有关规定定期开展本行政区域内湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查。
-/

/- 湿地资源定期调查评价。自然资源和规划部门会同有关部门，在本行政区域定期开展调查评价 -/
def regularWetlandSurvey (withinJurisdiction periodic jointlyWithRelevantDepartments : Bool) : Bool :=
  withinJurisdiction && periodic && jointlyWithRelevantDepartments

theorem regularWetlandSurveyExample : regularWetlandSurvey true true true = true := by decide

example : regularWetlandSurvey true true true ≠ false := by decide
example : regularWetlandSurvey true true false = false := by decide

/- 原文
第二十一条　市、县（区）人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，采取生态补水、栖息地营造、污染控制、植被恢复、生物防控等措施，加强湿地修复工作，恢复湿地面积，增强湿地生态功能和碳汇功能，提高湿地生态系统质量。
-/

/- 湿地修复原则。坚持自然恢复为主，并结合自然恢复和人工修复 -/
def wetlandRestorationPrinciples (naturalRecoveryPrimary combinesNaturalAndAssistedRestoration : Bool) : Bool :=
  naturalRecoveryPrimary && combinesNaturalAndAssistedRestoration

theorem wetlandRestorationPrinciplesExample : wetlandRestorationPrinciples true true = true := by decide

example : wetlandRestorationPrinciples true true ≠ false := by decide
example : wetlandRestorationPrinciples false true = false := by decide

/- 原文
第二十五条　禁止任何单位或者个人从事下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水以及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）非法引进和放生外来物种；
（六）破坏或者擅自移动标志、监测设备等湿地保护设施；
（七）其他破坏湿地及其生态功能的行为。
禁止破坏鸟类和水生生物的生存环境，不得破坏野生动物栖息地和迁徙通道、鱼类等水生生物洄游通道，禁止在以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动。
-/

/- 湿地保护设施禁止行为。禁止破坏或擅自移动湿地保护设施 -/
def wetlandFacilityActionProhibited (wetlandFacility damages movesWithoutAuthorisation : Bool) : Bool :=
  wetlandFacility && (damages || movesWithoutAuthorisation)

theorem wetlandFacilityActionProhibitedExample : wetlandFacilityActionProhibited true false true = true := by decide

example : wetlandFacilityActionProhibited true false true ≠ false := by decide
example : wetlandFacilityActionProhibited true false false = false := by decide

end LocalLaw.«山东省».«东营市».«东营市湿地保护条例»
