import Std

/- 《上海市黄浦江苏州河滨水公共空间条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
-/

namespace LocalLaw.«上海市».«本级».«上海市黄浦江苏州河滨水公共空间条例»

/- 原文
第一条　为了践行"人民城市人民建，人民城市为人民"重要理念，保障黄浦江、苏州河滨水公共空间的高起点规划、高标准建设、高品质开放和高水平管理，将黄浦江、苏州河沿岸地区建设成为世界级滨水区，根据有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。条文把规划、建设、开放与管理列为滨水公共空间的四项保障目标。 -/
inductive WaterfrontObjective where
  | planning | construction | opening | management
  deriving DecidableEq

def coversWaterfrontObjectives (goals : List WaterfrontObjective) : Bool :=
  [WaterfrontObjective.planning, .construction, .opening, .management].all
    (fun objective => decide (objective ∈ goals))

theorem article1OpeningRequired (goals : List WaterfrontObjective)
    (h : WaterfrontObjective.opening ∉ goals) :
    coversWaterfrontObjectives goals = false := by
  simp [coversWaterfrontObjectives, h]

example : coversWaterfrontObjectives [.planning, .construction, .opening, .management] = true := by decide
example : coversWaterfrontObjectives [.planning, .construction, .management] = false := by decide

/- 原文
第三条　本市按照"百年大计、世纪精品"要求，根据黄浦江沿岸地区现代化国际大都市发展能级和核心竞争力集中展示区和苏州河沿岸地区超大城市宜居生活典型示范区的规划定位，建设黄浦江、苏州河全方位贯通开放、要素齐全、景观优美、亲水舒适、文化深厚、生态绿色的公共空间系统，促进一江一河沿岸地区成为宜业、宜居、宜乐、宜游的"生活秀带"和"发展绣带"。
-/

/- 两岸规划定位。黄浦江沿岸定位为现代化国际大都市发展能级和核心竞争力集中展示区，苏州河沿岸定位为超大城市宜居生活典型示范区。 -/
inductive WaterfrontArea where
  | huangpu | suzhouCreek

inductive WaterfrontPlanningRole where
  | urbanCompetitivenessShowcase | livableMegacityDemonstration
  deriving DecidableEq

def waterfrontPlanningRole : WaterfrontArea → WaterfrontPlanningRole
  | .huangpu => .urbanCompetitivenessShowcase
  | .suzhouCreek => .livableMegacityDemonstration

theorem article3DifferentPlanningRoles :
    waterfrontPlanningRole .huangpu ≠ waterfrontPlanningRole .suzhouCreek := by decide

example : waterfrontPlanningRole .suzhouCreek = .livableMegacityDemonstration := rfl
example : waterfrontPlanningRole .huangpu ≠ .livableMegacityDemonstration := by decide

/- 原文
第十一条　本市推动滨水公共空间智慧建设，依托城市运行"一网统管"平台，利用视频监控、物联网监测等技术和网格化管理等方式，综合采集生态环境、安全运行、公共秩序、市容环境、防洪防涝等数据信息，实现集感知、分析、服务、指挥为一体的智慧管理。
-/

/- 智慧管理的行政目标。本市推动滨水公共空间智慧建设，管理目标包括感知、分析、服务与指挥一体化。 -/
def waterfrontIntegratedManagement (perception analysis service coordination : Bool) : Bool :=
  perception && analysis && service && coordination

theorem article11ServiceRequired (perception analysis coordination : Bool) :
    waterfrontIntegratedManagement perception analysis false coordination = false := by
  simp [waterfrontIntegratedManagement]

example : waterfrontIntegratedManagement true true true true = true := rfl
example : waterfrontIntegratedManagement true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市黄浦江苏州河滨水公共空间条例»
