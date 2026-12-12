import Std

/- 《江苏省养老服务条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省养老服务条例»

/- 原文
第八条　赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务，关心老年人健康，照顾老年人的特殊需要。扶养人应当依法对老年人履行扶养义务。
家庭应当树立优良家风，弘扬孝亲敬老传统美德。家庭成员应当尊重、照料和关心老年人。
-/

/- 赡养义务。赡养人应当履行经济供养、生活照料和精神慰藉义务。 -/
def supportDutiesMet (economic daily emotional : Bool) : Bool :=
  economic && daily && emotional

theorem supportIncludesAllThree (economic daily emotional : Bool) :
    supportDutiesMet economic daily emotional = true ↔
      economic = true ∧ daily = true ∧ emotional = true := by
  cases economic <;> cases daily <;> cases emotional <;> decide

example : supportDutiesMet true true true = true := by decide
example : supportDutiesMet true true false = false := by decide

/- 原文
第三十四条　县级以上地方人民政府应当采取措施，引导社会力量利用自身资源、发挥自身优势开展居家社区养老服务：
（一）鼓励社会力量利用居住区附近闲置设施开展养老服务；
（二）鼓励从事家政、物业等服务的市场主体发挥自身贴近居民生活的优势，为老年人提供多样化养老服务；
（三）鼓励国家机关、人民团体、企业事业单位和社会组织开放所属就餐、文化、娱乐、健身等场所，为老年人提供相应服务。
-/

/- 开放所属场所。县级以上地方人民政府应当引导社会力量开展居家社区养老服务，其中包括鼓励所列主体开放所属场所并为老年人提供相应服务。 -/
def venueMeasure (listedEntity ownVenueOpened correspondingServiceForOlderPeople : Bool) : Bool :=
  listedEntity && ownVenueOpened && correspondingServiceForOlderPeople

theorem venueMeasureRequiresAllConditions (listedEntity ownVenueOpened correspondingServiceForOlderPeople : Bool) :
    venueMeasure listedEntity ownVenueOpened correspondingServiceForOlderPeople = true ↔
      listedEntity = true ∧ ownVenueOpened = true ∧ correspondingServiceForOlderPeople = true := by
  cases listedEntity <;> cases ownVenueOpened <;> cases correspondingServiceForOlderPeople <;> decide

example : venueMeasure true true true = true := by decide
example : venueMeasure true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省养老服务条例»
