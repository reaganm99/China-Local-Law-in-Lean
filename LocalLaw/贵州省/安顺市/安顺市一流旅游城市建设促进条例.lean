import Std

/- 《安顺市一流旅游城市建设促进条例》
安顺市人民代表大会常务委员会 · 索引公布日 2025-08-14，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
-/

namespace LocalLaw.«贵州省».«安顺市».«安顺市一流旅游城市建设促进条例»

/- 原文
第十条　市人民政府应当推动重点旅游资源整合，优化旅游空间布局，打造特色旅游带：
（一）以黄果树旅游景区为重点，龙宫、格凸河、花江大峡谷风景名胜区等为依托的喀斯特风光旅游带；
（二）以屯堡文化为代表，以民族文化、非物质文化遗产、古人类文化遗址等为依托的地方特色文化体验旅游带；
（三）以王若飞故居、弄染结盟遗址、杨武红军桥、红三军团渡江作战旧址、三线建设工业遗产等为依托的红色文化旅游带；
（四）以21℃城市气候、安顺美食为依托的避暑康养旅居带；
（五）以特色小镇、传统村落、民族村寨、特色民俗、现代农业、古茶树等资源为依托的乡村旅游带；
（六）其他具有安顺特色的文旅体新型旅游带。
-/

/- 重点旅游资源整合。市政府推动重点资源整合、优化空间布局，打造喀斯特风光、地方文化体验、红色文化、避暑康养、乡村等各类旅游带。 -/
def article10 (cityGovernment resourceIntegration spatialOptimization karstBelt culturalBelt redCultureBelt summerWellnessBelt ruralBelt : Bool) : Bool :=
  cityGovernment && resourceIntegration && spatialOptimization && karstBelt && culturalBelt && redCultureBelt && summerWellnessBelt && ruralBelt

theorem cityTourismPlanIncludesRuralBelt (cityGovernment resourceIntegration spatialOptimization karstBelt culturalBelt redCultureBelt summerWellnessBelt ruralBelt : Bool)
    (h : article10 cityGovernment resourceIntegration spatialOptimization karstBelt culturalBelt redCultureBelt summerWellnessBelt ruralBelt = true) : ruralBelt = true := by
  simp [article10, Bool.and_eq_true] at h
  exact h.2

example : article10 true true true true true true true true = true := by decide
example : article10 true true true true true true true false = false := by decide

end LocalLaw.«贵州省».«安顺市».«安顺市一流旅游城市建设促进条例»
