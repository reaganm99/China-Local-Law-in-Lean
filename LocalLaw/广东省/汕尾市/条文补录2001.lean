import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十六条（节选）　生活垃圾产生者应当遵守下列分类投放规定：（一）按照生活垃圾分类投放管理责任人确定的时间、地点、方式分类投放生活垃圾，不得随意倾倒、抛撒、堆放或者焚烧生活垃圾；（二）可回收物投放前应当尽量保持清洁干燥，投放至可回收物收集容器或者投放点，也可以交售给再生资源回收经营者；（三）厨余垃圾投放前应当去除包装、沥干液体，投放至厨余垃圾收集容器；（四）有害垃圾投放时应当保持其完整性，已破碎物品应当包裹封装后投放至有害垃圾收集容器；（五）其他垃圾应当按照要求投放至其他垃圾收集容器。
清单义务适用
-/
def check_6bcbf1f710e4_16 : Rule := ⟨.duty, "生活垃圾产生者应当遵守下列分类投放规定：", ["按照生活垃圾分类投放管理责任人确定的时间、地点、方式分类投放生活垃圾，不得随意倾倒、抛撒、堆放或者焚烧生活垃圾", "可回收物投放前应当尽量保持清洁干燥，投放至可回收物收集容器或者投放点，也可以交售给再生资源回收经营者", "厨余垃圾投放前应当去除包装、沥干液体，投放至厨余垃圾收集容器", "有害垃圾投放时应当保持其完整性，已破碎物品应当包裹封装后投放至有害垃圾收集容器", "其他垃圾应当按照要求投放至其他垃圾收集容器"]⟩
theorem rule_6bcbf1f710e4_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_6bcbf1f710e4_16.items[k]? = some s) (a : eligible e s) :
    review check_6bcbf1f710e4_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6bcbf1f710e4_16 e k s h a
example : tests check_6bcbf1f710e4_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第十三条（节选）　山体保护规划应当明确以下内容：（一）山体保护名录；（二）山体保护范围及界线；（三）山体保护图则；（四）分级保护措施；（五）有关设施的规划建设要求。
清单义务适用
-/
def check_d1635d5953e7_13 : Rule := ⟨.duty, "山体保护规划应当明确以下内容：", ["山体保护名录", "山体保护范围及界线", "山体保护图则", "分级保护措施", "有关设施的规划建设要求"]⟩
theorem rule_d1635d5953e7_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_d1635d5953e7_13.items[k]? = some s) (a : eligible e s) :
    review check_d1635d5953e7_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d1635d5953e7_13 e k s h a
example : tests check_d1635d5953e7_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第二十四条（节选）　道路和管线工程施工，除符合本条例第十八条、第十九条规定外，还应当采取下列扬尘污染防治措施：（一）采取分段开挖、分段回填的方式施工的，回填后的沟槽应当采取覆盖、洒水等防尘措施；（二）实施路面切割、开挖、破碎等作业或者使用风钻挖掘地面时，应当采取洒水、喷淋等防尘措施；（三）施工场地和路面基层的清扫应当进行洒水防尘或者使用清洗车冲刷，道路基层养护期间采取覆盖、洒水等防尘措施；（四）道路和管线工程完工后，应当及时恢复路面或者绿化。
清单义务适用
-/
def check_6f3808e8ec6e_24 : Rule := ⟨.duty, "道路和管线工程施工，除符合本条例第十八条、第十九条规定外，还应当采取下列扬尘污染防治措施：", ["采取分段开挖、分段回填的方式施工的，回填后的沟槽应当采取覆盖、洒水等防尘措施", "实施路面切割、开挖、破碎等作业或者使用风钻挖掘地面时，应当采取洒水、喷淋等防尘措施", "施工场地和路面基层的清扫应当进行洒水防尘或者使用清洗车冲刷，道路基层养护期间采取覆盖、洒水等防尘措施", "道路和管线工程完工后，应当及时恢复路面或者绿化"]⟩
theorem rule_6f3808e8ec6e_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_6f3808e8ec6e_24.items[k]? = some s) (a : eligible e s) :
    review check_6f3808e8ec6e_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6f3808e8ec6e_24 e k s h a
example : tests check_6f3808e8ec6e_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第二十五条（节选）　建筑垃圾、建筑土方、预拌混凝土等易产生扬尘污染的运输应当符合下列扬尘污染防治要求：（一）施工场地应当配备车辆冲洗设施，场地与道路搭接段应当进行硬化；（二）运输车辆驶出施工场地前应当进行清洗，运输过程应当采取密闭防尘遮盖，防止物料遗撒；（三）运输车辆按照规定配备卫星定位装置，并且按照规定的时间、路线行驶，装载物不得超过核定载质量。
清单义务适用
-/
def check_6f3808e8ec6e_25 : Rule := ⟨.duty, "建筑垃圾、建筑土方、预拌混凝土等易产生扬尘污染的运输应当符合下列扬尘污染防治要求：", ["施工场地应当配备车辆冲洗设施，场地与道路搭接段应当进行硬化", "运输车辆驶出施工场地前应当进行清洗，运输过程应当采取密闭防尘遮盖，防止物料遗撒", "运输车辆按照规定配备卫星定位装置，并且按照规定的时间、路线行驶，装载物不得超过核定载质量"]⟩
theorem rule_6f3808e8ec6e_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_6f3808e8ec6e_25.items[k]? = some s) (a : eligible e s) :
    review check_6f3808e8ec6e_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6f3808e8ec6e_25 e k s h a
example : tests check_6f3808e8ec6e_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第三十二条（节选）　堆放易产生扬尘污染物料的干散货码头、堆场、露天仓库等场所，应当采取下列防治措施：（一）划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁；（二）对生产、运输和堆放物料的地面进行硬化处理；（三）堆场物料应当采取密闭方式贮存，不能密闭的，堆场周边应当配备高于堆存物料的围挡、防风抑尘网等设施，料堆采取相应的覆盖、喷淋等防风抑尘措施；（四）装卸物料应当采取密闭方式，露天装卸物料应当配备洒水、喷淋等抑尘措施；（五）采用密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设施；（六）长期性的废弃物堆，在表面、四周种植植物或者砌筑围墙，加以覆盖；（七）在出口处设置运输车辆冲洗保洁设施。
清单义务适用
-/
def check_6f3808e8ec6e_32 : Rule := ⟨.duty, "堆放易产生扬尘污染物料的干散货码头、堆场、露天仓库等场所，应当采取下列防治措施：", ["划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁", "对生产、运输和堆放物料的地面进行硬化处理", "堆场物料应当采取密闭方式贮存，不能密闭的，堆场周边应当配备高于堆存物料的围挡、防风抑尘网等设施，料堆采取相应的覆盖、喷淋等防风抑尘措施", "装卸物料应当采取密闭方式，露天装卸物料应当配备洒水、喷淋等抑尘措施", "采用密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设施", "长期性的废弃物堆，在表面、四周种植植物或者砌筑围墙，加以覆盖", "在出口处设置运输车辆冲洗保洁设施"]⟩
theorem rule_6f3808e8ec6e_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_6f3808e8ec6e_32.items[k]? = some s) (a : eligible e s) :
    review check_6f3808e8ec6e_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6f3808e8ec6e_32 e k s h a
example : tests check_6f3808e8ec6e_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第三十三条（节选）　预拌混凝土和预拌砂浆生产企业，除采取第二十一条规定的相应措施外，还应当采取下列防治措施：（一）对产生粉尘排放的设备设施、场所进行封闭处理或者安装除尘装置；（二）采用低粉尘排放量的生产、运输和检测设备；（三）利用喷淋装置对砂石进行预湿处理；（四）密封式罐车应当安装防止砂浆撒漏的接料装置，保持车体整洁。
清单义务适用
-/
def check_6f3808e8ec6e_33 : Rule := ⟨.duty, "预拌混凝土和预拌砂浆生产企业，除采取第二十一条规定的相应措施外，还应当采取下列防治措施：", ["对产生粉尘排放的设备设施、场所进行封闭处理或者安装除尘装置", "采用低粉尘排放量的生产、运输和检测设备", "利用喷淋装置对砂石进行预湿处理", "密封式罐车应当安装防止砂浆撒漏的接料装置，保持车体整洁"]⟩
theorem rule_6f3808e8ec6e_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_6f3808e8ec6e_33.items[k]? = some s) (a : eligible e s) :
    review check_6f3808e8ec6e_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6f3808e8ec6e_33 e k s h a
example : tests check_6f3808e8ec6e_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第八条（节选）　海砂资源保护与利用规划应当包含以下内容：（一）本市行政区域内海砂资源基本情况、保护现状以及开发利用近远期目标；（二）海域海砂禁采区域范围、坐标以及图则；（三）海岸带的范围、坐标以及图则；（四）海域沙滩的范围、坐标以及图则；（五）其他需要明确的内容。
清单义务适用
-/
def check_6e496d53be81_8 : Rule := ⟨.duty, "海砂资源保护与利用规划应当包含以下内容：", ["本市行政区域内海砂资源基本情况、保护现状以及开发利用近远期目标", "海域海砂禁采区域范围、坐标以及图则", "海岸带的范围、坐标以及图则", "海域沙滩的范围、坐标以及图则", "其他需要明确的内容"]⟩
theorem rule_6e496d53be81_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_6e496d53be81_8.items[k]? = some s) (a : eligible e s) :
    review check_6e496d53be81_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6e496d53be81_8 e k s h a
example : tests check_6e496d53be81_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第二十条（节选）　任何单位和个人不得从事下列妨碍电力设施建设施工的行为：（一）非法侵占电力设施建设用地或者规划控制用地；（二）涂改、移动、损害、拔除电力设施建设的测量标桩或标记；（三）破坏、封堵用于电力设施建设的公路、水域、堤坝、桥梁、码头，截断用于电力设施建设的水源、电源、气源，破坏用于电力设施建设的车辆、机械设备和器材，或者阻碍用于电力设施建设的车辆、机械设备、器材进出施工现场；（四）干扰、阻挠、破坏经合法批准的电力设施工程建设；（五）法律、法规规定的其他阻扰、破坏电力设施建设的行为。
清单禁止适用
-/
def check_0a0db946e73b_20 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列妨碍电力设施建设施工的行为：", ["非法侵占电力设施建设用地或者规划控制用地", "涂改、移动、损害、拔除电力设施建设的测量标桩或标记", "破坏、封堵用于电力设施建设的公路、水域、堤坝、桥梁、码头，截断用于电力设施建设的水源、电源、气源，破坏用于电力设施建设的车辆、机械设备和器材，或者阻碍用于电力设施建设的车辆、机械设备、器材进出施工现场", "干扰、阻挠、破坏经合法批准的电力设施工程建设", "法律、法规规定的其他阻扰、破坏电力设施建设的行为"]⟩
theorem rule_0a0db946e73b_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_0a0db946e73b_20.items[k]? = some s) (a : eligible e s) :
    review check_0a0db946e73b_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_0a0db946e73b_20 e k s h a
example : tests check_0a0db946e73b_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第二十五条（节选）　在杆、塔、拉线基础保护范围外取土、堆物、打桩、钻探、开挖活动时，应当遵守下列规定：（一）不得妨碍巡视和检修人员通行或者检修，并应当为其预留出通往杆、塔、拉线基础的道路；（二）不得影响杆、塔、拉线基础稳定，对可能引起杆、塔、拉线基础周围泥土、砂石、岩体垮塌和滑坡的，应当修筑符合技术标准或者安全要求的加固护坡；（三）不得损坏电力设施接地装置或者改变其埋设深度。
清单义务适用
-/
def check_0a0db946e73b_25 : Rule := ⟨.duty, "在杆、塔、拉线基础保护范围外取土、堆物、打桩、钻探、开挖活动时，应当遵守下列规定：", ["不得妨碍巡视和检修人员通行或者检修，并应当为其预留出通往杆、塔、拉线基础的道路", "不得影响杆、塔、拉线基础稳定，对可能引起杆、塔、拉线基础周围泥土、砂石、岩体垮塌和滑坡的，应当修筑符合技术标准或者安全要求的加固护坡", "不得损坏电力设施接地装置或者改变其埋设深度"]⟩
theorem rule_0a0db946e73b_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_0a0db946e73b_25.items[k]? = some s) (a : eligible e s) :
    review check_0a0db946e73b_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0a0db946e73b_25 e k s h a
example : tests check_0a0db946e73b_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
