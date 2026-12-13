import Std

/- 《拉萨市全域旅游发展促进条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2025-05-28，施行日 2025-06-15
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市全域旅游发展促进条例»

/- 原文
第二十条　市、县（区）人民政府发掘红色文化资源，依托当地革命文物、博物馆（纪念馆、陈列馆）、纪念设施和爱国主义教育基地，建设红色旅游景区（点），推出红色旅游线路。
-/

/- 市、县（区）人民政府的红色旅游开发。将资源发掘、景区建设和线路推出作为并列任务。 -/
def redTourismTasks (resourcesExplored sitesBuilt routesLaunched : Bool) : Bool :=
  resourcesExplored && sitesBuilt && routesLaunched

theorem redTourismNeedsSites (resourcesExplored routesLaunched : Bool) :
    redTourismTasks resourcesExplored false routesLaunched = false := by
  cases resourcesExplored <;> rfl

example : redTourismTasks true true true = true := by decide
example : redTourismTasks true false true = false := by decide

/- 原文
第二十五条　市、县（区）人民政府依托自然地理优势建设极限运动公园、高海拔登山营地等高原体育旅游基地；挖掘藏式传统赛马、赛牦牛、射箭等民族体育项目，开发山地越野、登山、攀岩、漂流、骑行、高原徒步等特色体育旅游产品。
-/

/- 高原体育旅游基地及特色体育旅游产品开发。记录依托自然地理条件建设基地、发掘传统体育项目和开发特色产品三类行政任务。 -/
def plateauTourismTasks (basesBuilt traditionsExplored productsDeveloped : Bool) : Bool :=
  basesBuilt && traditionsExplored && productsDeveloped

theorem plateauTourismNeedsProducts (basesBuilt traditionsExplored : Bool) :
    plateauTourismTasks basesBuilt traditionsExplored false = false := by
  cases basesBuilt <;> cases traditionsExplored <;> rfl

example : plateauTourismTasks true true true = true := by decide
example : plateauTourismTasks true true false = false := by decide

/- 原文
第二十九条　市人民政府和有关县（区）人民政府依托拉萨南北山绿化成果，科学确定绿化区域旅游开发的规模体量、空间布局及功能分区，合理规划建设旅游设施，打造集旅游、休闲、娱乐、观光于一体的公园景区。
-/

/- 拉萨南北山绿化区域旅游开发规划。将开发规模、空间布局、功能分区和旅游设施规划建设作为并列要素。 -/
def greeningTourismPlan (scale layout zoning facilities : Bool) : Bool :=
  scale && layout && zoning && facilities

theorem greeningTourismNeedsZoning (scale layout facilities : Bool) :
    greeningTourismPlan scale layout false facilities = false := by
  cases scale <;> cases layout <;> rfl

example : greeningTourismPlan true true true true = true := by decide
example : greeningTourismPlan true true false true = false := by decide

/- 原文
第三十条　市、县（区）人民政府整合多元化载体，利用中国西藏旅游文化国际博览会、雪顿节、藏历新年等大型会议博览、商贸交易、文艺展演、科技研讨及文化庆典等活动，开发培育具有地域文化特色的会展、节庆旅游产品。
-/

/- 市、县（区）人民政府的会展和节庆旅游培育。将载体整合、利用有关活动和培育地域文化特色产品作为并列要素。 -/
def eventTourismTasks (venuesIntegrated eventsUsed regionalProductsDeveloped : Bool) : Bool :=
  venuesIntegrated && eventsUsed && regionalProductsDeveloped

theorem eventTourismNeedsRegionalProducts :
    eventTourismTasks true true false = false := rfl

example : eventTourismTasks true true true = true := by decide
example : eventTourismTasks false true true = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市全域旅游发展促进条例»
