import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第十五条（节选）　职工具备下列条件，购买、建造、翻建、大修自住住房，可以申请住房公积金贷款：（一）连续正常缴存住房公积金六个月以上；（二）有较稳定的经济收入，能按时偿还贷款本息，无还贷方面的不良信用记录；（三）无住房公积金还贷债务，并且无影响住房公积金贷款偿还的其他债务；（四）法律、法规规定的其他条件。
列举事项的分项归属
-/
def check_e181b4e11718_15 : Rule :=
  ⟨"职工具备下列条件，购买、建造、翻建、大修自住住房，可以申请住房公积金贷款：", .candidate, ["连续正常缴存住房公积金六个月以上", "有较稳定的经济收入，能按时偿还贷款本息，无还贷方面的不良信用记录", "无住房公积金还贷债务，并且无影响住房公积金贷款偿还的其他债务", "法律、法规规定的其他条件"]⟩
theorem rule_e181b4e11718_15 (e : Evidence) :
    confirmed check_e181b4e11718_15 e = true ↔ e.sameCase = true ∧ e.common check_e181b4e11718_15.head = .yes ∧
      (∃ s ∈ check_e181b4e11718_15.items, matched check_e181b4e11718_15 e s = true) ∧
      (requiresAll check_e181b4e11718_15.mode = true → ∀ s ∈ check_e181b4e11718_15.items, accounted check_e181b4e11718_15 e s = true) :=
  confirmed_iff check_e181b4e11718_15 e
set_option maxRecDepth 4096 in
example : tests check_e181b4e11718_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第十三条（节选）　建成五十年以上并具备下列条件之一的建（构）筑物，可以确定为优秀历史建筑：（一）反映本市历史文化和民俗传统，具有时代特色和地域特色；（二）在近现代发展史上具有代表性或者纪念意义；（三）在产业发展史上具有代表性的作坊、商铺、厂房和仓库等；（四）建筑样式、结构、材料、施工工艺和工程技术具有建筑艺术特色和科学价值；（五）著名建筑师的代表作品；（六）历史名人故居；（七）其他具有历史文化意义的建（构）筑物。
择一事由的触发
-/
def check_a8199ea501d2_13 : Rule :=
  ⟨"建成五十年以上并具备下列条件之一的建（构）筑物，可以确定为优秀历史建筑：", .reason, ["反映本市历史文化和民俗传统，具有时代特色和地域特色", "在近现代发展史上具有代表性或者纪念意义", "在产业发展史上具有代表性的作坊、商铺、厂房和仓库等", "建筑样式、结构、材料、施工工艺和工程技术具有建筑艺术特色和科学价值", "著名建筑师的代表作品", "历史名人故居", "其他具有历史文化意义的建（构）筑物"]⟩
theorem rule_a8199ea501d2_13 (e : Evidence) :
    confirmed check_a8199ea501d2_13 e = true ↔ e.sameCase = true ∧ e.common check_a8199ea501d2_13.head = .yes ∧
      (∃ s ∈ check_a8199ea501d2_13.items, matched check_a8199ea501d2_13 e s = true) ∧
      (requiresAll check_a8199ea501d2_13.mode = true → ∀ s ∈ check_a8199ea501d2_13.items, accounted check_a8199ea501d2_13 e s = true) :=
  confirmed_iff check_a8199ea501d2_13 e
set_option maxRecDepth 4096 in
example : tests check_a8199ea501d2_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十条（节选）　城市管线管理应当达到下列要求：（一）新建、改建、扩建城市快速路、主次干道、景观路以及风景名胜区、重点功能区内部道路，实行管线入地，其附属设施箱，采取入室等隐蔽方式设置；按照设计施工规范不能入地或者现场不具备入地条件的，按照规划要求设置；（二）管线设置规范、整齐有序，标识清晰、明显；不妨碍城市道路交通，不影响城市道路整体景观；（三）管线出现脱落、断裂、倾斜等现象时，及时养护维修。
逐项要求的履行记录
-/
def check_3af3303b7a9b_20 : Rule :=
  ⟨"城市管线管理应当达到下列要求：", .duty, ["新建、改建、扩建城市快速路、主次干道、景观路以及风景名胜区、重点功能区内部道路，实行管线入地，其附属设施箱，采取入室等隐蔽方式设置；按照设计施工规范不能入地或者现场不具备入地条件的，按照规划要求设置", "管线设置规范、整齐有序，标识清晰、明显；不妨碍城市道路交通，不影响城市道路整体景观", "管线出现脱落、断裂、倾斜等现象时，及时养护维修"]⟩
theorem rule_3af3303b7a9b_20 (e : Evidence) :
    confirmed check_3af3303b7a9b_20 e = true ↔ e.sameCase = true ∧ e.common check_3af3303b7a9b_20.head = .yes ∧
      (∃ s ∈ check_3af3303b7a9b_20.items, matched check_3af3303b7a9b_20 e s = true) ∧
      (requiresAll check_3af3303b7a9b_20.mode = true → ∀ s ∈ check_3af3303b7a9b_20.items, accounted check_3af3303b7a9b_20 e s = true) :=
  confirmed_iff check_3af3303b7a9b_20 e
set_option maxRecDepth 4096 in
example : tests check_3af3303b7a9b_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十四条（节选）　户外广告和门面招牌管理应当达到下列要求：（一）户外广告设置符合本市户外广告设施的专项规划、控制性详细规划和设置技术规范，门面招牌设置符合本市设置技术规范；（二）户外广告和门面招牌标志使用的文字、商标、图案准确、规范；广告内容合法，符合公共道德规范；（三）户外广告和门面招牌夜间亮化光源色彩与临近交通灯的灯光有明显区别，不影响路灯照明和交通信号灯、交通标志等设施的使用；（四）车身广告保持完好、整洁，不使用反光等影响交通视线的材料。
逐项要求的履行记录
-/
def check_3af3303b7a9b_24 : Rule :=
  ⟨"户外广告和门面招牌管理应当达到下列要求：", .duty, ["户外广告设置符合本市户外广告设施的专项规划、控制性详细规划和设置技术规范，门面招牌设置符合本市设置技术规范", "户外广告和门面招牌标志使用的文字、商标、图案准确、规范；广告内容合法，符合公共道德规范", "户外广告和门面招牌夜间亮化光源色彩与临近交通灯的灯光有明显区别，不影响路灯照明和交通信号灯、交通标志等设施的使用", "车身广告保持完好、整洁，不使用反光等影响交通视线的材料"]⟩
theorem rule_3af3303b7a9b_24 (e : Evidence) :
    confirmed check_3af3303b7a9b_24 e = true ↔ e.sameCase = true ∧ e.common check_3af3303b7a9b_24.head = .yes ∧
      (∃ s ∈ check_3af3303b7a9b_24.items, matched check_3af3303b7a9b_24 e s = true) ∧
      (requiresAll check_3af3303b7a9b_24.mode = true → ∀ s ∈ check_3af3303b7a9b_24.items, accounted check_3af3303b7a9b_24 e s = true) :=
  confirmed_iff check_3af3303b7a9b_24 e
set_option maxRecDepth 4096 in
example : tests check_3af3303b7a9b_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十一条（节选）　湖泊保护和管理应当达到下列要求：（一）湖泊水域线、绿化用地、外围控制范围明确并按照规定形成环湖路和环湖绿化带，违法填占湖泊行为得到及时查处；（二）湖泊周边实施旧城改造、新区开发及新建、改建、扩建项目，按照雨污分流的要求建设排水设施；在尚未实行雨污分流的地区，实行污水截流，并逐步向雨污分流过渡；（三）湖泊外围控制范围内土地的开发利用，符合国土空间规划和湖泊保护要求，与湖泊的社会公共使用功能相协调，预留公共进出通道和视线通廊；（四）湖泊水质达到国家规定的功能类别标准。
逐项要求的履行记录
-/
def check_3af3303b7a9b_31 : Rule :=
  ⟨"湖泊保护和管理应当达到下列要求：", .duty, ["湖泊水域线、绿化用地、外围控制范围明确并按照规定形成环湖路和环湖绿化带，违法填占湖泊行为得到及时查处", "湖泊周边实施旧城改造、新区开发及新建、改建、扩建项目，按照雨污分流的要求建设排水设施；在尚未实行雨污分流的地区，实行污水截流，并逐步向雨污分流过渡", "湖泊外围控制范围内土地的开发利用，符合国土空间规划和湖泊保护要求，与湖泊的社会公共使用功能相协调，预留公共进出通道和视线通廊", "湖泊水质达到国家规定的功能类别标准"]⟩
theorem rule_3af3303b7a9b_31 (e : Evidence) :
    confirmed check_3af3303b7a9b_31 e = true ↔ e.sameCase = true ∧ e.common check_3af3303b7a9b_31.head = .yes ∧
      (∃ s ∈ check_3af3303b7a9b_31.items, matched check_3af3303b7a9b_31 e s = true) ∧
      (requiresAll check_3af3303b7a9b_31.mode = true → ∀ s ∈ check_3af3303b7a9b_31.items, accounted check_3af3303b7a9b_31 e s = true) :=
  confirmed_iff check_3af3303b7a9b_31 e
set_option maxRecDepth 4096 in
example : tests check_3af3303b7a9b_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十二条（节选）　油烟污染和机动车排气污染防治管理应当达到下列要求：（一）住宅楼按照国家有关规定设置统一的厨房油烟排放通道；未设置统一的厨房油烟排放通道的已建临街住宅楼，根据本市建筑规划有关立面设计和建造的规定，采取统一、隐蔽、环保、美观的油烟排放措施，或者进行集中烟道排放油烟的改造；（二）排放油烟污染物的餐饮服务业经营者按照规定安装油烟净化等污染防治设施并保持正常使用；禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；（三）排放油烟污染物的餐饮服务业经营者采取有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染；（四）任何单位和个人不得在禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地；（五）机动车污染物排放符合本市执行的标准。
逐项要求的履行记录
-/
def check_3af3303b7a9b_32 : Rule :=
  ⟨"油烟污染和机动车排气污染防治管理应当达到下列要求：", .duty, ["住宅楼按照国家有关规定设置统一的厨房油烟排放通道；未设置统一的厨房油烟排放通道的已建临街住宅楼，根据本市建筑规划有关立面设计和建造的规定，采取统一、隐蔽、环保、美观的油烟排放措施，或者进行集中烟道排放油烟的改造", "排放油烟污染物的餐饮服务业经营者按照规定安装油烟净化等污染防治设施并保持正常使用；禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目", "排放油烟污染物的餐饮服务业经营者采取有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染", "任何单位和个人不得在禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地", "机动车污染物排放符合本市执行的标准"]⟩
theorem rule_3af3303b7a9b_32 (e : Evidence) :
    confirmed check_3af3303b7a9b_32 e = true ↔ e.sameCase = true ∧ e.common check_3af3303b7a9b_32.head = .yes ∧
      (∃ s ∈ check_3af3303b7a9b_32.items, matched check_3af3303b7a9b_32 e s = true) ∧
      (requiresAll check_3af3303b7a9b_32.mode = true → ∀ s ∈ check_3af3303b7a9b_32.items, accounted check_3af3303b7a9b_32 e s = true) :=
  confirmed_iff check_3af3303b7a9b_32 e
set_option maxRecDepth 4096 in
example : tests check_3af3303b7a9b_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第四十一条（节选）　市政设施维护、排水疏涝、园林绿化养护、公共信息标志设置、环境卫生等公共服务作业管理应当达到下列要求：（一）引入市场竞争机制，建立统一、开放的公共服务作业市场，通过招标等方式确定作业单位，通过责任书或者合同明确作业标准、权利义务和违约责任；（二）遵循国家和本市作业服务规范，质量符合国家、行业和地方标准，时间安排科学、合理，频率符合规定，作业时减少对道路通行的影响；（三）作业机具外观整洁，使用状况良好；作业结束，现场清理及时，不影响市容环境卫生和道路交通安全。
逐项要求的履行记录
-/
def check_3af3303b7a9b_41 : Rule :=
  ⟨"市政设施维护、排水疏涝、园林绿化养护、公共信息标志设置、环境卫生等公共服务作业管理应当达到下列要求：", .duty, ["引入市场竞争机制，建立统一、开放的公共服务作业市场，通过招标等方式确定作业单位，通过责任书或者合同明确作业标准、权利义务和违约责任", "遵循国家和本市作业服务规范，质量符合国家、行业和地方标准，时间安排科学、合理，频率符合规定，作业时减少对道路通行的影响", "作业机具外观整洁，使用状况良好；作业结束，现场清理及时，不影响市容环境卫生和道路交通安全"]⟩
theorem rule_3af3303b7a9b_41 (e : Evidence) :
    confirmed check_3af3303b7a9b_41 e = true ↔ e.sameCase = true ∧ e.common check_3af3303b7a9b_41.head = .yes ∧
      (∃ s ∈ check_3af3303b7a9b_41.items, matched check_3af3303b7a9b_41 e s = true) ∧
      (requiresAll check_3af3303b7a9b_41.mode = true → ∀ s ∈ check_3af3303b7a9b_41.items, accounted check_3af3303b7a9b_41 e s = true) :=
  confirmed_iff check_3af3303b7a9b_41 e
set_option maxRecDepth 4096 in
example : tests check_3af3303b7a9b_41 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第八条（节选）　公民同时具备下列条件可以申请法律援助：（一）申请法律援助的事项属于本市行政区域法律援助机构管辖的；（二）经济困难的。
列举事项的分项归属
-/
def check_f08b8d734dc0_8 : Rule :=
  ⟨"公民同时具备下列条件可以申请法律援助：", .candidate, ["申请法律援助的事项属于本市行政区域法律援助机构管辖的", "经济困难的"]⟩
theorem rule_f08b8d734dc0_8 (e : Evidence) :
    confirmed check_f08b8d734dc0_8 e = true ↔ e.sameCase = true ∧ e.common check_f08b8d734dc0_8.head = .yes ∧
      (∃ s ∈ check_f08b8d734dc0_8.items, matched check_f08b8d734dc0_8 e s = true) ∧
      (requiresAll check_f08b8d734dc0_8.mode = true → ∀ s ∈ check_f08b8d734dc0_8.items, accounted check_f08b8d734dc0_8 e s = true) :=
  confirmed_iff check_f08b8d734dc0_8 e
set_option maxRecDepth 4096 in
example : tests check_f08b8d734dc0_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十三条（节选）　开发区重点兴办下列产业和项目：（一）汽车产业及其相关产业；（二）高新技术产业及其他先进技术产业；（三）产品能出口创汇以及其他国内急需和效益显著的产业；（四）国家准许兴办的第三产业；（五）基础设施建设项目。
列举事项的分项归属
-/
def check_159c8e3f5e67_13 : Rule :=
  ⟨"开发区重点兴办下列产业和项目：", .candidate, ["汽车产业及其相关产业", "高新技术产业及其他先进技术产业", "产品能出口创汇以及其他国内急需和效益显著的产业", "国家准许兴办的第三产业", "基础设施建设项目"]⟩
theorem rule_159c8e3f5e67_13 (e : Evidence) :
    confirmed check_159c8e3f5e67_13 e = true ↔ e.sameCase = true ∧ e.common check_159c8e3f5e67_13.head = .yes ∧
      (∃ s ∈ check_159c8e3f5e67_13.items, matched check_159c8e3f5e67_13 e s = true) ∧
      (requiresAll check_159c8e3f5e67_13.mode = true → ∀ s ∈ check_159c8e3f5e67_13.items, accounted check_159c8e3f5e67_13 e s = true) :=
  confirmed_iff check_159c8e3f5e67_13 e
set_option maxRecDepth 4096 in
example : tests check_159c8e3f5e67_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
