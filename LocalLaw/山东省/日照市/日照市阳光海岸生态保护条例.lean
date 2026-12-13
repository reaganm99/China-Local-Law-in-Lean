import Std

/- 《日照市阳光海岸生态保护条例》
日照市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
-/

namespace LocalLaw.«山东省».«日照市».«日照市阳光海岸生态保护条例»

/- 原文
第四条　阳光海岸生态保护坚持中国共产党的领导，实行政府主导、部门分工负责、社会共同参与的保护体制。
-/

/- 保护体制。生态保护坚持党的领导，实行政府主导、部门分工负责和社会共同参与。 -/
def a4System (party government departments society : Bool) : Bool :=
  party && government && departments && society

theorem a4_requires_government_lead (party departments society : Bool) :
    a4System party false departments society = false := by
  simp [a4System]

example : a4System true true true true = true := by decide
example : a4System true true false true = false := by decide

/- 原文
第七条　阳光海岸范围内拥有土地、海域使用权或者经合法授权管理并承担管理义务的事业单位、国有企业、村民委员会、居民委员会，是阳光海岸生态保护的管理单位，负责沿海防护林、沙滩、湿地、礁石、海域以及自然岸线、公共设施的日常管理维护。
-/

/- 管理单位认定。在范围内，列举的组织具有土地使用权或海域使用权，或者经合法授权管理且承担管理义务，即纳入管理单位。 -/
def a7Manager (inArea listedOrganization landRight seaRight authorization duty : Bool) : Bool :=
  inArea && listedOrganization && (landRight || seaRight || (authorization && duty))

theorem a7_authorization_requires_duty :
    a7Manager true true false false true false = false := by decide

example : a7Manager true true false true false false = true := by decide
example : a7Manager true false true false true true = false := by decide

/- 原文
第二十四条　东港区人民政府、山海天管委会负责其管理海域的海洋垃圾污染防治，建立健全海洋垃圾监测、清理制度，统筹规划、建设陆域接收、转运、处理海洋垃圾的设施，明确有关部门、街道、企业事业单位等的海洋垃圾管控区域，建立海洋垃圾监测、拦截、收集、打捞、运输、处理体系并组织实施，采取有效措施鼓励、支持公众参与上述活动。
-/

/- 管理海域污染防治。东港区人民政府和山海天管委会分别在所管海域承担污染防治责任，涵盖制度、设施、管控区域、实施体系和公众参与。 -/
def a24DutiesMet (monitoringCleanup landFacilities controlAreas implementedSystem publicSupport : Bool) : Bool :=
  monitoringCleanup && landFacilities && controlAreas && implementedSystem && publicSupport

theorem a24_requires_control_areas (monitoringCleanup landFacilities implementedSystem publicSupport : Bool) :
    a24DutiesMet monitoringCleanup landFacilities false implementedSystem publicSupport = false := by
  simp [a24DutiesMet]

example : a24DutiesMet true true true true true = true := by decide
example : a24DutiesMet true false true true true = false := by decide

end LocalLaw.«山东省».«日照市».«日照市阳光海岸生态保护条例»
