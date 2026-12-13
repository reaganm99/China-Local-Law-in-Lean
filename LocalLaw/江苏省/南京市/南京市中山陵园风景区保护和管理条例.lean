import Std

/- 《南京市中山陵园风景区保护和管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2010-11-19
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
-/

namespace LocalLaw.«江苏省».«南京市».«南京市中山陵园风景区保护和管理条例»

/- 原文
第七条　编制风景区详细规划和制定各景区设计必须遵循以下原则:
（一）坚持科学规划和统一管理，符合有关保护、利用和管理风景名胜资源的法律、法规的规定；
（二）符合城市总体规划和钟山风景名胜区总体规划；
（三）保持自然景观和人文景观的原有风貌，维护风景区的生态平衡，各项建设项目应当与风景区环境相协调。
-/

/- 风景区详细规划和各景区设计。同时满足法定规划原则、相关总体规划、景观生态保护和建设协调要求 -/
def planningPrinciplesMet (scientificUnified lawful cityPlan zhongshanPlan
    preservesCharacter ecologicalBalance projectHarmony : Bool) : Bool :=
  scientificUnified && lawful && cityPlan && zhongshanPlan &&
    preservesCharacter && ecologicalBalance && projectHarmony

theorem planningRequiresEcologicalBalance (a b c d e f : Bool) :
    planningPrinciplesMet a b c d e false f = false := by
  simp [planningPrinciplesMet]

example : planningPrinciplesMet true true true true true true true = true := by decide
example : planningPrinciplesMet true true false true true true true = false := by decide

/- 原文
第十六条　核心景区内的林木，任何单位和个人不得擅自砍伐、移植。确需采伐、移植、更新林木的，由风景区管理机构报市人民政府批准后方可实施。
核心景区外围地带内，因风景区的保护性建设确需砍伐、移植少量非珍贵树木的，必须报风景区管理机构审批；砍伐、移植树木十棵以上的，经风景区管理机构审核，报市人民政府审批。
-/

/- 核心景区外围树木砍伐或移植的十棵门槛。外围地带砍伐或移植树木达到十棵的，适用管理机构审核并报市人民政府审批 -/
def requiresOuterZoneMunicipalReview (outsideCore fellingOrTransplanting : Bool)
    (treeCount : Nat) : Bool :=
  outsideCore && fellingOrTransplanting && decide (10 ≤ treeCount)

theorem tenTreesReachMunicipalReviewThreshold :
    requiresOuterZoneMunicipalReview true true 10 = true := by decide

example : requiresOuterZoneMunicipalReview true true 11 = true := by decide
example : requiresOuterZoneMunicipalReview true true 9 = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市中山陵园风景区保护和管理条例»


/- 《南京市中山陵园风景区保护和管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2010-11-19
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
-/

namespace LocalLaw.«江苏省».«南京市».«南京市中山陵园风景区保护和管理条例».Extra2

/- 原文
第二条　中山陵园风景区（以下简称风景区）是国家重点风景名胜区钟山风景名胜区的主体部分，是民主革命先行者孙中山先生的陵寝及世界文化遗产明孝陵所在地，拥有独特的历史文化、自然景观和生态资源。其范围包括:中山门、宁杭公路、孝陵卫至马群以北；环陵路至岔路口以西；岔路口、王家湾、蒋王庙、太平门沿城墙至中山门以东围合的区域。
风景区分核心景区和核心景区外围地带，其范围按照依法批准的钟山风景名胜区中山陵园风景区详细规划确定的界线划定，并向社会公告。
-/

/- 分区界线依据依法批准的详细规划划定，且向社会公告。。分区界线依据依法批准的详细规划划定，且向社会公告。 -/
def scenicDivision (planApproved followsPlan announced : Bool) : Bool := planApproved && followsPlan && announced
theorem scenicDivision_criteria (planApproved followsPlan announced : Bool) : scenicDivision planApproved followsPlan announced = (planApproved && followsPlan && announced) := rfl
example : scenicDivision true true true = true := by decide
example : scenicDivision true true false = false := by decide

/- 原文
第十七条　进入风景区采集物种标本的，应当报经风景区管理机构同意后，在指定地点限量采集。
-/

/- 标本采集需经管理机构同意，在指定地点并遵守限量。。标本采集需经管理机构同意，在指定地点并遵守限量。 -/
def specimenAuthorization (assent designated withinLimit : Bool) : Bool := assent && designated && withinLimit
theorem specimenAuthorization_criteria (assent designated withinLimit : Bool) : specimenAuthorization assent designated withinLimit = (assent && designated && withinLimit) := rfl
example : specimenAuthorization true true true = true := by decide
example : specimenAuthorization true false true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市中山陵园风景区保护和管理条例».Extra2
