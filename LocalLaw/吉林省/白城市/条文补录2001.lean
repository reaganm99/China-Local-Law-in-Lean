import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十三条（节选）　市、县（市、区）、乡（镇）人民政府应当加强下列与农村人居环境治理有关的基础设施建设：（一）生活饮用水、供电、燃气、供热、排水、照明设施；（二）公共厕所和生活垃圾、建筑垃圾、污水处理设施；（三）道路、绿地、园林绿化等设施；（四）畜禽粪污、病死畜禽、农作物秸秆、农业投入品包装等废弃物处理设施；（五）集贸市场、文化广场、公共停车场（位）设施；（六）其他与农村人居环境治理有关的基础设施。
清单义务适用
-/
def check_b649b4c03e2e_13 : Rule := ⟨.duty, "市、县（市、区）、乡（镇）人民政府应当加强下列与农村人居环境治理有关的基础设施建设：", ["生活饮用水、供电、燃气、供热、排水、照明设施", "公共厕所和生活垃圾、建筑垃圾、污水处理设施", "道路、绿地、园林绿化等设施", "畜禽粪污、病死畜禽、农作物秸秆、农业投入品包装等废弃物处理设施", "集贸市场、文化广场、公共停车场（位）设施", "其他与农村人居环境治理有关的基础设施"]⟩
theorem rule_b649b4c03e2e_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_b649b4c03e2e_13.items[k]? = some s) (a : eligible e s) :
    review check_b649b4c03e2e_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b649b4c03e2e_13 e k s h a
example : tests check_b649b4c03e2e_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第三十五条（节选）　禁止实施下列影响垃圾治理的行为：（一）在非指定地点堆放、弃置、倾倒、掩埋、焚烧生活垃圾；（二）将城市生活垃圾、建筑垃圾、医疗废物、工业废弃物、危险废弃物等向指定场所以外的农村转移、倾倒、填埋；（三）侵占、损坏、擅自迁移生活垃圾收集、转运、处置设施、场所，或者擅自改变其用途；（四）其他影响垃圾治理的行为。
清单禁止适用
-/
def check_b649b4c03e2e_35 : Rule := ⟨.prohibition, "禁止实施下列影响垃圾治理的行为：", ["在非指定地点堆放、弃置、倾倒、掩埋、焚烧生活垃圾", "将城市生活垃圾、建筑垃圾、医疗废物、工业废弃物、危险废弃物等向指定场所以外的农村转移、倾倒、填埋", "侵占、损坏、擅自迁移生活垃圾收集、转运、处置设施、场所，或者擅自改变其用途", "其他影响垃圾治理的行为"]⟩
theorem rule_b649b4c03e2e_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_b649b4c03e2e_35.items[k]? = some s) (a : eligible e s) :
    review check_b649b4c03e2e_35 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b649b4c03e2e_35 e k s h a
example : tests check_b649b4c03e2e_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第四十二条（节选）　禁止实施下列影响生活污水治理的行为：（一）向河道、湖泊、湿地、水库、沟渠等直接排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；（二）向公共场所、村庄街道倾倒生活污水；（三）损毁污水管网或者处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；（四）其他影响生活污水治理的行为。
清单禁止适用
-/
def check_b649b4c03e2e_42 : Rule := ⟨.prohibition, "禁止实施下列影响生活污水治理的行为：", ["向河道、湖泊、湿地、水库、沟渠等直接排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物", "向公共场所、村庄街道倾倒生活污水", "损毁污水管网或者处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物", "其他影响生活污水治理的行为"]⟩
theorem rule_b649b4c03e2e_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_b649b4c03e2e_42.items[k]? = some s) (a : eligible e s) :
    review check_b649b4c03e2e_42 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b649b4c03e2e_42 e k s h a
example : tests check_b649b4c03e2e_42 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第十六条（节选）　在城址的保护范围和建设控制地带内，不得从事下列活动：（一）擅自设立高压线塔、通讯铁塔或者其他影响城址历史风貌的设施；（二）擅自新建、扩建居民住宅和其他影响城址历史风貌的建筑；（三）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_ad708deb756c_16 : Rule := ⟨.prohibition, "在城址的保护范围和建设控制地带内，不得从事下列活动：", ["擅自设立高压线塔、通讯铁塔或者其他影响城址历史风貌的设施", "擅自新建、扩建居民住宅和其他影响城址历史风貌的建筑", "法律、法规禁止的其他行为"]⟩
theorem rule_ad708deb756c_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad708deb756c_16.items[k]? = some s) (a : eligible e s) :
    review check_ad708deb756c_16 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_ad708deb756c_16 e k s h a
example : tests check_ad708deb756c_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十三条（节选）　城市道路、桥梁的管理应当达到下列标准和要求：（一）路面、桥面平整，附属设施完好、整洁，无塌陷、损毁等情况；（二）设置交通信号灯、标志、标线、护栏、隔离墩、技术监控设备等，符合国家标准和道路交通安全的相关规定；（三）各类管线的检查井、阀门井、下水井等设施完整、牢固、无隐患。
清单义务适用
-/
def check_3bc1c66bd82d_13 : Rule := ⟨.duty, "城市道路、桥梁的管理应当达到下列标准和要求：", ["路面、桥面平整，附属设施完好、整洁，无塌陷、损毁等情况", "设置交通信号灯、标志、标线、护栏、隔离墩、技术监控设备等，符合国家标准和道路交通安全的相关规定", "各类管线的检查井、阀门井、下水井等设施完整、牢固、无隐患"]⟩
theorem rule_3bc1c66bd82d_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_3bc1c66bd82d_13.items[k]? = some s) (a : eligible e s) :
    review check_3bc1c66bd82d_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3bc1c66bd82d_13 e k s h a
example : tests check_3bc1c66bd82d_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十四条（节选）　城市功能照明和景观亮化的管理，应当达到下列标准和要求：（一）设施设置符合有关规划、技术规范和节能环保要求，防止光污染和过度照明；（二）公共照明及景观亮化设施功能保持完好。
清单义务适用
-/
def check_3bc1c66bd82d_14 : Rule := ⟨.duty, "城市功能照明和景观亮化的管理，应当达到下列标准和要求：", ["设施设置符合有关规划、技术规范和节能环保要求，防止光污染和过度照明", "公共照明及景观亮化设施功能保持完好"]⟩
theorem rule_3bc1c66bd82d_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_3bc1c66bd82d_14.items[k]? = some s) (a : eligible e s) :
    review check_3bc1c66bd82d_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3bc1c66bd82d_14 e k s h a
example : tests check_3bc1c66bd82d_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十五条（节选）　建设工程施工的管理，应当达到下列标准和要求：（一）工程开工前，工（场）地周边按照规定设置硬质密闭围挡，高度不得低于2.5米，按照面积不低于50%的比例用于城市管理有关部门设置公益广告；（二）工（场）地出入口进行道路硬化，并配备车辆冲洗设施以及配套的排水、泥浆沉淀设施，对出场的运输车辆进行冲洗，保持车身清洁；（三）裸露的场地、集中堆放的建筑材料以及施工过程中产生扬尘的场所，采取防尘降尘措施；（四）建筑土方、工程渣土、建筑垃圾及时清运，在场地内堆存的，采用密闭式防尘网遮盖；（五）工程竣工后及时清理和平整场地，修复因施工损坏的周边市政公用设施、绿地等。
清单义务适用
-/
def check_3bc1c66bd82d_15 : Rule := ⟨.duty, "建设工程施工的管理，应当达到下列标准和要求：", ["工程开工前，工（场）地周边按照规定设置硬质密闭围挡，高度不得低于2.5米，按照面积不低于50%的比例用于城市管理有关部门设置公益广告", "工（场）地出入口进行道路硬化，并配备车辆冲洗设施以及配套的排水、泥浆沉淀设施，对出场的运输车辆进行冲洗，保持车身清洁", "裸露的场地、集中堆放的建筑材料以及施工过程中产生扬尘的场所，采取防尘降尘措施", "建筑土方、工程渣土、建筑垃圾及时清运，在场地内堆存的，采用密闭式防尘网遮盖", "工程竣工后及时清理和平整场地，修复因施工损坏的周边市政公用设施、绿地等"]⟩
theorem rule_3bc1c66bd82d_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_3bc1c66bd82d_15.items[k]? = some s) (a : eligible e s) :
    review check_3bc1c66bd82d_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3bc1c66bd82d_15 e k s h a
example : tests check_3bc1c66bd82d_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十六条（节选）　市政、公用、电力、通信等城市管线的建设和管理，应当达到下列标准和要求：（一）新建、改建、扩建市政公用设施，根据国土空间规划要求，同步敷设管线，并按照隐蔽方式设置管线附属设施；（二）现有架空线缆、杆架和控制箱柜等，根据规划逐步下地敷设或者采取隐蔽措施；（三）管线设置规范，标识保持清晰、明显；（四）产权人或管护人应当对管线进行日常巡查和维护，发现损坏的及时修复、更换，及时拆除废弃空置管线；（五）城市建设施工应当保证各类管线及其附属设施的安全。
清单义务适用
-/
def check_3bc1c66bd82d_16 : Rule := ⟨.duty, "市政、公用、电力、通信等城市管线的建设和管理，应当达到下列标准和要求：", ["新建、改建、扩建市政公用设施，根据国土空间规划要求，同步敷设管线，并按照隐蔽方式设置管线附属设施", "现有架空线缆、杆架和控制箱柜等，根据规划逐步下地敷设或者采取隐蔽措施", "管线设置规范，标识保持清晰、明显", "产权人或管护人应当对管线进行日常巡查和维护，发现损坏的及时修复、更换，及时拆除废弃空置管线", "城市建设施工应当保证各类管线及其附属设施的安全"]⟩
theorem rule_3bc1c66bd82d_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_3bc1c66bd82d_16.items[k]? = some s) (a : eligible e s) :
    review check_3bc1c66bd82d_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3bc1c66bd82d_16 e k s h a
example : tests check_3bc1c66bd82d_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第二十条（节选）　环境卫生管理，应当达到下列标准和要求：（一）公共场所和居民区按照规定配备保洁人员及设备，定时清扫、保洁，达到环境卫生质量标准；（二）果皮箱、公厕、垃圾转运站等环卫设施的选址和设置符合有关规划要求；（三）生活垃圾按照规定分类投放、收集、运输、处置；（四）建筑垃圾按照规定运输，并倾倒至指定消纳场所；（五）公厕保持整洁，设施完好，按时开放。
清单义务适用
-/
def check_3bc1c66bd82d_20 : Rule := ⟨.duty, "环境卫生管理，应当达到下列标准和要求：", ["公共场所和居民区按照规定配备保洁人员及设备，定时清扫、保洁，达到环境卫生质量标准", "果皮箱、公厕、垃圾转运站等环卫设施的选址和设置符合有关规划要求", "生活垃圾按照规定分类投放、收集、运输、处置", "建筑垃圾按照规定运输，并倾倒至指定消纳场所", "公厕保持整洁，设施完好，按时开放"]⟩
theorem rule_3bc1c66bd82d_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_3bc1c66bd82d_20.items[k]? = some s) (a : eligible e s) :
    review check_3bc1c66bd82d_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3bc1c66bd82d_20 e k s h a
example : tests check_3bc1c66bd82d_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
