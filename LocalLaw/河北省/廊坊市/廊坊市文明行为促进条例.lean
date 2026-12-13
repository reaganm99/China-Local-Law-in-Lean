import Std

/- 《廊坊市文明行为促进条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市文明行为促进条例»

/- 原文
第十条　公民应当自觉践行下列文明行为：
（一）在公共场所着装整洁得体，言行举止文明；
（二）等候服务依次排队，乘坐电梯先出后进，上下楼梯靠右行走；
（三）文明开展文体娱乐活动，合理使用场地及设施设备；
（四）参加集会、观看演出和赛事，服从现场管理，保持现场整洁；
（五）履行环境保护义务，参与生态文明建设，保护大气、水、土壤等环境；
（六）维护公共环境卫生，爱护公共设施，保护绿地和花草树木；
（七）践行低碳、环保、绿色生活方式，合理消费，优先选择公共交通工具、自行车、步行等低碳方式出行，分类投放生活垃圾，节约水、电、油、气等资源；
（八）树立新风，破除陋习，文明节俭办理婚丧喜庆事宜；
（九）遵守交通规则，机动车、非机动车、行人应当按照交通信号或者交通警察的指挥通行；
（十）乘坐公共交通工具文明等候，主动为老、幼、病、残、孕及携带婴儿的乘客让座；
（十一）遵守旅游管理规范，尊重当地民俗习惯，爱护文物古迹和旅游设施；
（十二）培育良好家风，尊老爱幼，家庭和睦，邻里团结，重礼谦让；
（十三）遵守网络文明公约，文明上网，培育积极健康、向上向善的网络文化，营造健康的网络空间；
（十四）其他有益于社会文明和进步的行为。
-/

/- 第（二）项等候服务和电梯通行。等候服务须依次排队，乘坐电梯须先出后进。 -/
def QueueAndElevatorCompliance (waiting queued riding exitFirst : Bool) : Prop :=
  (waiting = true → queued = true) ∧ (riding = true → exitFirst = true)

theorem queueAndElevatorTogether (queued exitFirst : Bool) :
    QueueAndElevatorCompliance true queued true exitFirst ↔
      queued = true ∧ exitFirst = true := by
  simp [QueueAndElevatorCompliance]

example : QueueAndElevatorCompliance true true true true :=
  ⟨fun _ => rfl, fun _ => rfl⟩

example : ¬ QueueAndElevatorCompliance true true true false := by
  intro h
  cases h.2 rfl

/- 原文
第二十一条　市、县（市、区）人民政府应当科学规划、合理布局，建设完善下列设施：
（一）公共交通工具、交通标志标线、电子监控等交通设施；
（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；
（三）盲道、坡道、电梯等无障碍设施；
（四）商场、超市、集贸市场等生活设施；
（五）公共厕所，垃圾、污水处理等环卫设施；
（六）图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、妇女儿童活动中心等公共文化设施；
（七）公园、广场等休闲娱乐设施；
（八）行政区划、自然地理、居住小区、应急避难场所、街道、楼宇、门牌等地名标志设施；
（九）广告栏、宣传栏等广告宣传设施；
（十）志愿服务站等志愿服务设施；
（十一）其他与文明行为促进有关的设施。
前款规定的设施，管理单位应当加强日常检查，保证设施完好、运行正常、整洁有序。
-/

/- 第二款适用于第（三）项无障碍设施的管理职责。无障碍设施的管理单位须加强日常检查并保证设施完好、运行正常和整洁有序。 -/
def AccessibilityUpkeep (checked intact working tidy : Bool) : Prop :=
  checked = true ∧ intact = true ∧ working = true ∧ tidy = true

theorem accessibilityUpkeepRequiresOrder (tidy : Bool) :
    AccessibilityUpkeep true true true tidy ↔ tidy = true := by
  simp [AccessibilityUpkeep]

example : AccessibilityUpkeep true true true true := by
  simp [AccessibilityUpkeep]

example : ¬ AccessibilityUpkeep true true true false := by
  simp [AccessibilityUpkeep]

end LocalLaw.«河北省».«廊坊市».«廊坊市文明行为促进条例»


/- 《廊坊市文明行为促进条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市文明行为促进条例».Extra33

/- 原文
第三十三条　在禁止燃放烟花爆竹的时间、地点燃放烟花爆竹的，由公安机关按照相关法律法规的规定处罚。
-/

/- 禁放情形的行政处罚归属。在禁放时间、地点燃放烟花爆竹，由公安机关依相关法律法规处理。使用已判定属于禁放时间地点的输入。 -/
inductive FireworksDisposition where
  | noArticle33Penalty | publicSecurityUnderApplicableLaw
def article33Disposition (litFireworks atProhibitedTimeAndPlace : Bool) : FireworksDisposition :=
  if litFireworks && atProhibitedTimeAndPlace then .publicSecurityUnderApplicableLaw
  else .noArticle33Penalty
theorem publicSecurityHandlesProhibitedFireworks :
    article33Disposition true true = .publicSecurityUnderApplicableLaw := rfl
example : article33Disposition true false = .noArticle33Penalty := rfl
example : article33Disposition false true = .noArticle33Penalty := rfl

end LocalLaw.«河北省».«廊坊市».«廊坊市文明行为促进条例».Extra33
