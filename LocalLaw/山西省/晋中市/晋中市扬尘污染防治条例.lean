import Std

/- 《晋中市扬尘污染防治条例》
晋中市人民代表大会常务委员会 · 索引公布日 2019-10-09，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市扬尘污染防治条例»

/- 原文
第十三条　建设工程施工应当遵守下列扬尘污染防治规定：
（一）施工工地周围设置连续、封闭围挡。城市主干道两侧项目围挡高度不得低于2.5米，其他路段两侧项目围挡高度不得低于1.8米，并安装喷淋设施；
（二）施工工地内裸露场地覆盖防尘布或者防尘网；
（三）土方工程开工前，施工工地车行道路、作业区、生活区采用混凝土、沥青或者细石等材料实施硬化处理，并定时洒水或者采取喷洒抑尘剂等措施；
（四）土方工程开工前，施工工地出入口内侧安装车辆冲洗设备，车辆冲洗干净后方可驶出；
（五）保持施工工地出入口通道及其周围一百米内道路的清洁；
（六）建筑垃圾和渣土应当及时清运，超过四十八小时不能及时清运的，采取覆盖防尘布、防尘网或者其他有效防尘抑尘措施；
（七）施工作业产生泥浆的，设置泥浆池、泥浆沟，确保泥浆不溢流，废弃泥浆采用密封式罐车清运；
（八）经批准允许在施工现场搅拌混凝土、砂浆的，采取降尘防尘措施；
（九）拆除、爆破等易产生扬尘的工程作业时，采取洒水、喷淋等降尘抑尘措施；
（十）水泥、粉煤灰、灰土、砂石等易产生扬尘的细颗粒建筑材料密闭存放或覆盖，使用过程中采取有效措施防止扬尘。
-/

/- 第六项逾期清运。超过四十八小时不能及时清运须采取有效防尘抑尘措施 -/
def debrisCompliant (hours : Nat) (effectiveControl : Bool) : Prop :=
  hours > 48 → effectiveControl = true

theorem uncoveredDelayViolates (hours : Nat) (late : hours > 48) :
    ¬ debrisCompliant hours false := by
  intro compliant
  have impossible := compliant late
  cases impossible

example : debrisCompliant 49 true := by unfold debrisCompliant; decide
example : ¬ debrisCompliant 49 false := by unfold debrisCompliant; decide
example : debrisCompliant 48 false := by unfold debrisCompliant; decide

/- 原文
第二十条　道路保洁作业，应当符合相关市容环境作业质量标准，并采取下列扬尘污染防治措施：
（一）城市主次道路实施无尘机扫，并根据气象条件和扬尘污染防治需要，对道路进行洒水冲洗；
（二）过境国、省道实施无尘机扫等有效的降尘抑尘措施；
（三）采用人工方式清扫的，采取有效的降尘抑尘措施。
旅游景区、广场、公园、停车场、车站、市场等露天公共场所，经营管理单位应当依照前款规定进行清扫保洁，防止扬尘污染。
-/

/- 第一款第一项。城市主次道路实行无尘机扫，并在气象及扬尘防治条件需要时洒水冲洗 -/
def urbanRoadMeasures (dustlessSweeping washingNeeded washed : Bool) : Prop :=
  dustlessSweeping = true ∧ (washingNeeded = true → washed = true)

theorem requiredWashingCannotBeOmitted (dustlessSweeping : Bool) :
    ¬ urbanRoadMeasures dustlessSweeping true false := by
  intro measures
  have impossible := measures.2 rfl
  cases impossible

example : urbanRoadMeasures true true true := by unfold urbanRoadMeasures; decide
example : ¬ urbanRoadMeasures true true false := by unfold urbanRoadMeasures; decide
example : urbanRoadMeasures true false false := by unfold urbanRoadMeasures; decide

end LocalLaw.«山西省».«晋中市».«晋中市扬尘污染防治条例»
