import Std

/- 《巴中市扬尘污染防治条例》
巴中市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市扬尘污染防治条例»

/- 原文
第十二条　市、县级人民政府应当建立扬尘污染巡查制度，组织生态环境、城市管理行政执法、住房和城乡建设、交通运输、公安、自然资源和规划等负有扬尘污染防治监督管理职责的部门，分别或者联合开展扬尘污染的日常巡查，及时发现并制止扬尘污染违法行为。
对重点区域、重点时段以及投诉举报反映较多的企业事业单位和其他生产经营者可以加强现场检查。
-/

/- 加强现场检查。重点区域、重点时段或投诉举报较多的经营主体，可以加强现场检查。 -/
def enhancedInspectionAllowedRule (priorityArea priorityPeriod frequentReports : Bool) : Bool := priorityArea || priorityPeriod || frequentReports

theorem enhancedInspectionAllowed : enhancedInspectionAllowedRule false false true = true := by decide
example : enhancedInspectionAllowedRule false false true = true := by decide
example : enhancedInspectionAllowedRule false false false = false := by decide

/- 原文
第十三条　市、县级人民政府应当将扬尘污染防治应急响应措施纳入重污染天气应急预案，根据重污染天气的预警等级，可以责令有关施工单位或者个人停止爆破、土石方作业、建筑（构）物拆除施工和有关企业停产、限产以及采取其他减少扬尘排放的必要措施。
有关施工单位和个人应当根据所在地人民政府发布的重污染天气预警等级和应急预案，执行相应的扬尘管理和控制措施。
-/

/- 应急预案。市、县级人民政府须将扬尘防治应急响应措施纳入重污染天气应急预案。 -/
def planIncludesResponseRule (municipal county incorporatesResponse : Bool) : Bool := (municipal || county) && incorporatesResponse

theorem planIncludesResponse : planIncludesResponseRule false true true = true := by decide
example : planIncludesResponseRule false true true = true := by decide
example : planIncludesResponseRule true false false = false := by decide

/- 原文
第十九条　城镇规划区内的房屋建筑、市政基础设施、道路交通、水利水运、地下管线、园林绿化等建设工程，应当符合下列防尘规定：
（一）在施工工地周边按照规范要求设置硬质密闭围挡或者围墙，并在顶端设置喷淋设施。位于城市、县城主要路段的，围挡或者围墙高度不低于2.5米；位于其他路段的，围挡或者围墙高度不低于1.8米；
（二）对施工现场出入口通道、场内道路和材料存放区、加工区以及生活区等地坪硬化并保持地面整洁，其他裸露地面覆盖或者临时绿化；
（三）在施工工地车辆出入口安装或者设置车辆冲洗设施、设备，配套设置排水、泥浆沉淀设施。车辆经除泥、冲洗干净后方可驶出施工工地；
（四）在施工工地露天堆放砂石、水泥、土方等易产生扬尘的物料的，设置不低于堆放高度的密闭围栏，并对堆放物料覆盖防尘布或者符合标准的密目防尘网；
（五）土方施工、主体施工、总坪施工以及爆破、拆除、切割作业时，采取洒水、喷淋、冲洗、湿法工艺等降尘措施；
（六）建筑土方、工程渣土、建筑垃圾在四十八小时内清运完毕。不能及时清运的，实行集中堆放并完全覆盖；
（七）确需现场搅拌混凝土（砂浆）等建筑材料的，采取密闭搅拌方式；
（八）法律法规的其他规定。
城镇规划区外的建设工程施工应当依照有关规定因地制宜采取扬尘污染防治措施，严格控制材料、渣土运输和施工活动产生的扬尘，加强绿化修复。
-/

/- 工地围挡和清运。城镇规划区内工程按路段确定围挡高度，逾四十八小时须集中堆放并完全覆盖。 -/
def meetsDustLimits (majorRoad : Bool) (heightCm elapsedHours : Nat)
    (centralized covered : Bool) : Bool :=
  decide ((if majorRoad then 250 else 180) ≤ heightCm) &&
    (decide (elapsedHours ≤ 48) || (centralized && covered))

theorem meetsMajorRoadLimits : meetsDustLimits true 250 48 false false = true := by decide
example : meetsDustLimits false 180 49 true true = true := by decide
example : meetsDustLimits true 249 48 false false = false := by decide
example : meetsDustLimits false 180 49 true false = false := by decide

end LocalLaw.«四川省».«巴中市».«巴中市扬尘污染防治条例»
