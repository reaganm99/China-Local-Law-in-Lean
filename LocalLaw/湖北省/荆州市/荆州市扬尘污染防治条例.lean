import Std

/- 《荆州市扬尘污染防治条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市扬尘污染防治条例»

/- 原文
第十二条　工程施工应当符合下列扬尘污染防治一般要求：
（一）施工工地周围按照规范要求设置硬质、连续的封闭围挡，城区主要路段、景观区域、繁华区域的施工围挡高度不小于二百五十厘米，一般路段的施工围挡高度不小于一百八十厘米；
（二）施工工地主要道路、围挡、房屋建筑主体结构外围及其他产生扬尘污染的部位均匀安设喷雾、喷淋设施，喷雾能有效覆盖防尘区域；
（三）实施土方、基础施工、拆除、爆破、机械剔凿作业、材料切割以及装卸、搬移物料等易产生扬尘的作业时，采取持续加压喷淋或者其他措施抑制扬尘产生；
（四）在工地内堆放砂石、土方、建筑垃圾及其他易产生扬尘的物料，采取定期洒水等措施，四十八小时内不使用或者不清运的，采用防尘网、防尘布等措施完全覆盖；
（五）因施工作业裸露的地面按时洒水，超过四十八小时不作业的，采取覆盖等防尘措施，超过三个月不施工的，进行绿化、铺装或者遮盖；
（六）施工工地的出入口内侧，配备冲洗设备，有基坑开挖和土方外运的项目，设置车辆冲洗池，车辆冲洗干净后方可驶出施工工地；
（七）施工工地的出入口、车行道路、材料加工和堆放区的地面按照规定作硬化处理，并进行洒水和清扫；
（八）施工工地使用预拌混凝土、预拌级配碎石和预拌水稳混合料，不得在城市建成区内的施工工地现场搅拌砂浆；
（九）法律法规规定的其他措施。
-/

/- 第一项围挡高度。城区主要路段、景观区域和繁华区域至少二百五十厘米，一般路段至少一百八十厘米。 -/
def meetsFenceHeight (specialArea : Bool) (centimeters : Nat) : Bool :=
  decide ((if specialArea then 250 else 180) ≤ centimeters)

theorem special_area_accepts_250 : meetsFenceHeight true 250 = true := by decide

example : meetsFenceHeight false 180 = true := by decide
example : meetsFenceHeight true 249 = false := by decide
example : meetsFenceHeight false 179 = false := by decide

/- 原文
第十四条　城市道路、地下管线等市政基础设施工程施工除符合本条例第十二条规定外，还应当采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖或者洒水等防尘措施。
-/

/- 市政基础设施施工。市政基础设施施工须满足第十二条，并分段开挖和回填，对已回填沟槽采取防尘措施。 -/
def municipalDustControls (generalControls : Bool) (segmentedExcavation : Bool) (segmentedBackfill : Bool) (hasBackfilledTrench : Bool) (trenchDustControl : Bool) : Bool :=
  generalControls && segmentedExcavation && segmentedBackfill && (!hasBackfilledTrench || trenchDustControl)

theorem municipalDustControls_with_required_conditions : municipalDustControls true true true true true = true := by decide

example : municipalDustControls true true true true true = true := by decide
example : municipalDustControls true true true true false = false := by decide

/- 原文
第十五条　建（构）筑物拆除工程施工除符合本条例第十二条规定外，已拆除完工的待建工地暂时不能开工建设的，应当及时覆盖，并设置硬质围墙或者围挡及醒目警示标志。
-/

/- 拆除完工后暂不能开工的工地。拆除施工符合第十二条，拆除完工后暂不能开工的工地须及时覆盖并设置硬质围墙或围挡和醒目警示标志。 -/
def demolitionSiteControls (generalControls : Bool) (completedAndDelayed : Bool) (promptCover : Bool) (hardWallOrFence : Bool) (visibleWarning : Bool) : Bool :=
  generalControls && (!completedAndDelayed || (promptCover && hardWallOrFence && visibleWarning))

theorem demolitionSiteControls_with_required_conditions : demolitionSiteControls true true true true true = true := by decide

example : demolitionSiteControls true true true true true = true := by decide
example : demolitionSiteControls true true true true false = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市扬尘污染防治条例»
