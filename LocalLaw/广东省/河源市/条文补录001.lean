import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文
第四十七条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_f33efc3ecf96_47 := reached 20241201
theorem rule_f33efc3ecf96_47 (d : Nat) (h : check_f33efc3ecf96_47 d) (later : Nat) (le : d ≤ later) :
    check_f33efc3ecf96_47 later := reached_later h le
example : ¬ check_f33efc3ecf96_47 20241130 ∧ check_f33efc3ecf96_47 20241201 := by
  unfold check_f33efc3ecf96_47 reached
  decide

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文
第二十七条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_efb98bcf45d6_27 := reached 20251201
theorem rule_efb98bcf45d6_27 (d : Nat) (h : check_efb98bcf45d6_27 d) (later : Nat) (le : d ≤ later) :
    check_efb98bcf45d6_27 later := reached_later h le
example : ¬ check_efb98bcf45d6_27 20251130 ∧ check_efb98bcf45d6_27 20251201 := by
  unfold check_efb98bcf45d6_27 reached
  decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文
第六十一条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内按照地方性法规备案要求，将常务委员会发布的公告、法规文本及其说明的纸质文本和电子文本报送省人民代表大会常务委员会。地方性法规被修改的，应当同时报送新的法规文本。
日数余量 · 「十五日内」
-/
def check_e7f25b64f67b_61 := remaining .day 15
theorem rule_e7f25b64f67b_61 (used : Nat) :
    (∃ r : Int, check_e7f25b64f67b_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e7f25b64f67b_61 .day 14, check_e7f25b64f67b_61 .day 15, check_e7f25b64f67b_61 .day 16, check_e7f25b64f67b_61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文
第六十七条　地方性法规解释应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_e7f25b64f67b_67 := remaining .day 15
theorem rule_e7f25b64f67b_67 (used : Nat) :
    (∃ r : Int, check_e7f25b64f67b_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e7f25b64f67b_67 .day 14, check_e7f25b64f67b_67 .day 15, check_e7f25b64f67b_67 .day 16, check_e7f25b64f67b_67 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文
第十五条　单位和个人在生产、建设等活动中发现恐龙化石的，应当保护好现场，并立即向所在地自然资源主管部门报告。
自然资源主管部门接到报告后，应当在十二小时内赶赴现场，采取有效的保护措施，确有必要的，可以报请当地人民政府通知公安机关协助保护现场；在五日内组织市恐龙地质遗迹保护专家委员会专家到现场进行初步评估，并提出处理意见；经初步评估为重点保护恐龙化石的，应当在市恐龙地质遗迹保护专家委员会出具初步评估意见后十五日内上报至省自然资源主管部门。
日数余量 · 「十五日内」
-/
def check_ba3344b437b2_15 := remaining .day 15
theorem rule_ba3344b437b2_15 (used : Nat) :
    (∃ r : Int, check_ba3344b437b2_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ba3344b437b2_15 .day 14, check_ba3344b437b2_15 .day 15, check_ba3344b437b2_15 .day 16, check_ba3344b437b2_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文
第十六条　生产、建设等活动中发现的恐龙化石需要进行抢救性发掘的，所在地自然资源主管部门应当在七日内提出处理意见，并组织符合条件的单位发掘；发现重点保护恐龙化石的，应当逐级上报至省自然资源主管部门。
日数余量 · 「七日内」
-/
def check_ba3344b437b2_16 := remaining .day 7
theorem rule_ba3344b437b2_16 (used : Nat) :
    (∃ r : Int, check_ba3344b437b2_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ba3344b437b2_16 .day 6, check_ba3344b437b2_16 .day 7, check_ba3344b437b2_16 .day 8, check_ba3344b437b2_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文
第三十三条　违反本条例第十九条第一款规定，收藏单位不符合收藏条件收藏恐龙化石的，由自然资源主管部门责令限期改正；逾期不改正的，处六万元以上十万元以下罚款。已经严重影响其收藏的重点保护恐龙化石安全的，应当按照相关法律法规规定的程序指定符合条件的收藏单位代为收藏，代为收藏的费用由原收藏单位承担。
罚款区间 · 「六万元以上十万元以下罚款」
-/
def check_ba3344b437b2_33 := inBand 6000000 10000000
theorem rule_ba3344b437b2_33 (fen : Nat) :
    check_ba3344b437b2_33 fen = true ↔ 6000000 ≤ fen ∧ fen - 6000000 ≤ 4000000 :=
  offset_iff 6000000 10000000 fen (by decide)
example : (check_ba3344b437b2_33 5999999, check_ba3344b437b2_33 6000000, check_ba3344b437b2_33 10000000, check_ba3344b437b2_33 10000001) =
    (false, true, true, false) := by decide

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文
第三十四条　违反本条例第二十三条第三款规定，单位或者个人擅自移动或者破坏自然保护区界标，由自然保护区管理机构责令其改正，没有导致恐龙地质遗迹遭到破坏且没有产生不良影响的，处一百元以上二千元以下罚款；因界标移动或者破坏导致恐龙地质遗迹遭到破坏或者产生不良影响的，处二千元以上五千元以下罚款。
罚款区间 · 「一百元以上二千元以下罚款」
-/
def check_ba3344b437b2_34 := inBand 10000 200000
theorem rule_ba3344b437b2_34 (fen : Nat) :
    check_ba3344b437b2_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (check_ba3344b437b2_34 9999, check_ba3344b437b2_34 10000, check_ba3344b437b2_34 200000, check_ba3344b437b2_34 200001) =
    (false, true, true, false) := by decide

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文
第三十七条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_ba3344b437b2_37 := reached 20240801
theorem rule_ba3344b437b2_37 (d : Nat) (h : check_ba3344b437b2_37 d) (later : Nat) (le : d ≤ later) :
    check_ba3344b437b2_37 later := reached_later h le
example : ¬ check_ba3344b437b2_37 20240731 ∧ check_ba3344b437b2_37 20240801 := by
  unfold check_ba3344b437b2_37 reached
  decide

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文
第二十八条　违反本条例规定，建设工程施工单位有下列行为的，由住房和城乡建设、城市管理和综合执法、交通运输、水行政、自然资源等主管部门按照职责责令限期改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）违反本条例第十三条第一款第二项规定，施工工地未设置硬质密闭围挡等的；
（二）违反本条例第十三条第一款第三项规定，未采取相关措施冲洗车辆的；
（三）违反本条例第十三条第一款第四项规定，未按照要求安装视频监控设备、颗粒物在线监测系统，并保证其正常运行和数据真实有效，实时传输的；
（四）违反本条例第十三条第一款第五项规定，未在相关区域采取硬底化或者覆盖、洒水等措施的；
（五）违反本条例第十三条第一款第六项规定，未按照要求对裸露地面采取相应洒水、覆盖、绿化或者铺装等措施的；
（六）违反本条例第十三条第一款第七项规定，施工工地内的建筑土方、建筑垃圾、渣土和散装物料未及时清运或者未采取密闭式防尘网遮盖的，以及使用袋装水泥或者现场搅拌混凝土未采取封闭、降尘等措施的；
（七）违反本条例第十三条第一款第八项规定，建筑施工脚手架外侧未设置符合标准防尘设施，拆除时未采取洒水、喷雾等措施的；
（八）违反本条例第十三条第一款第九项规定，在开展有关工程作业未按照要求采取洒水抑尘、湿法施工等措施的；
（九）违反本条例第十四条规定，道路和管线铺设以及水利工程施工未按照要求采取相应洒水、喷雾、覆盖、回填和硬化、遮盖等措施的；
（十）违反本条例第十五条第二款规定，建（构）筑物拆除后待建工地未按照要求采取覆盖等措施的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_e5f345f5d0d8_28 := inBand 5000000 10000000
theorem rule_e5f345f5d0d8_28 (fen : Nat) :
    check_e5f345f5d0d8_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e5f345f5d0d8_28 4999999, check_e5f345f5d0d8_28 5000000, check_e5f345f5d0d8_28 10000000, check_e5f345f5d0d8_28 10000001) =
    (false, true, true, false) := by decide

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文
第三十条　违反本条例第十七条第一款、第二十条规定，未按要求采取扬尘污染防治措施的，由生态环境、住房和城乡建设、城市管理和综合执法、交通运输、水行政、自然资源、农业农村等主管部门按照职责责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e5f345f5d0d8_30 := inBand 2000000 10000000
theorem rule_e5f345f5d0d8_30 (fen : Nat) :
    check_e5f345f5d0d8_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e5f345f5d0d8_30 1999999, check_e5f345f5d0d8_30 2000000, check_e5f345f5d0d8_30 10000000, check_e5f345f5d0d8_30 10000001) =
    (false, true, true, false) := by decide

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文
第三十六条　违反本条例第十六条第三款关于畜禽养殖管理规定的，按照以下规定处罚：
（一）畜禽养殖专业户未采取有效措施，导致畜禽粪污渗漏、溢流、散落的，由生态环境主管部门责令限期改正，并处一千元以上一万元以下罚款。
（二）畜禽散养户未采取有效措施，导致畜禽粪污渗漏、溢流、散落的，由生态环境主管部门责令限期改正，并处一百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_55b6f8f85cc9_36 := inBand 100000 1000000
theorem rule_55b6f8f85cc9_36 (fen : Nat) :
    check_55b6f8f85cc9_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_55b6f8f85cc9_36 99999, check_55b6f8f85cc9_36 100000, check_55b6f8f85cc9_36 1000000, check_55b6f8f85cc9_36 1000001) =
    (false, true, true, false) := by decide

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文
第三十七条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_6d983bd94006_37 := reached 20230101
theorem rule_6d983bd94006_37 (d : Nat) (h : check_6d983bd94006_37 d) (later : Nat) (le : d ≤ later) :
    check_6d983bd94006_37 later := reached_later h le
example : ¬ check_6d983bd94006_37 20221231 ∧ check_6d983bd94006_37 20230101 := by
  unfold check_6d983bd94006_37 reached
  decide

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文
第十八条　在依法划定的电力线路保护区内违法种植或者自然生长的桉树、樟树、板栗树、杉树、松树、竹子等高杆植物可能危及电力设施安全的，电力设施产权人应当书面通知高杆植物产权人或者管理人排除妨碍，自通知送达之日起十日内拒不排除的，电力设施产权人可以依法予以修剪或者砍伐，并且不予补偿。
发生下列紧急情形，电力设施产权人可以先行修剪、砍伐高杆植物或者采取其他必要的安全处理措施，自采取措施之日起十日内告知高杆植物产权人或者管理人，并依法向有关主管部门补办手续：
（一）生产作业、交通等事故致使高杆植物倾斜或者倒伏，危及电力设施安全；
（二）高杆植物与架空电力线路安全距离不足，即将或者已经造成放电、碰线、大面积停电等安全事故；
（三）火灾等事故灾难、自然灾害或者其他突发事件造成高杆植物危及电力设施安全；
（四）其他紧急抢险救灾需要。
前两款涉及古树名木、重点保护野生植物的，按照有关法律法规办理。
日数余量 · 「自通知送达之日起十日内」
-/
def check_b7c49c099cb0_18 := remaining .day 10
theorem rule_b7c49c099cb0_18 (used : Nat) :
    (∃ r : Int, check_b7c49c099cb0_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b7c49c099cb0_18 .day 9, check_b7c49c099cb0_18 .day 10, check_b7c49c099cb0_18 .day 11, check_b7c49c099cb0_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文
第二十条　供电企业应当优化电动汽车充电桩用电报装服务流程，提高电动汽车充电桩用电报装服务效率，满足电力用户绿色出行充电需要。
物业小区电力用户申请电动汽车自用充电桩用电报装的，应当符合车位管理规划要求和消防救援场地设置要求，不得影响公共安全或者妨碍他人正常生产生活。
物业服务人应当在电力用户申请电动汽车充电桩用电报装后五日内，配合开展充电桩用电报装所必须的现场勘查、用电安装、施工建设等工作，协助提供相关图纸资料和接入条件，不得阻挠或者妨碍正常的充电桩用电。
日数余量 · 「五日内」
-/
def check_b7c49c099cb0_20 := remaining .day 5
theorem rule_b7c49c099cb0_20 (used : Nat) :
    (∃ r : Int, check_b7c49c099cb0_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b7c49c099cb0_20 .day 4, check_b7c49c099cb0_20 .day 5, check_b7c49c099cb0_20 .day 6, check_b7c49c099cb0_20 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文
第二十条　对纳入保护名录的革命旧址，县（区）人民政府应当在革命旧址保护名录公布之日起一百八十日内设置保护标志。保护标志内容应当包括革命旧址名称、史实说明、认定机关、认定日期、保护管理责任人等。保护标志制作标准由市文化行政主管部门会同有关部门统一确定。
任何单位和个人不得擅自设置、移动、涂改、损毁保护标志。
日数余量 · 「一百八十日内」
-/
def check_3639ae57cd04_20 := remaining .day 180
theorem rule_3639ae57cd04_20 (used : Nat) :
    (∃ r : Int, check_3639ae57cd04_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (check_3639ae57cd04_20 .day 179, check_3639ae57cd04_20 .day 180, check_3639ae57cd04_20 .day 181, check_3639ae57cd04_20 .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文
第三十三条　在革命旧址及其保护范围内，禁止下列行为：
（一）建设污染革命旧址及其环境的设施或者进行相关活动；
（二）存放易燃、易爆、易腐蚀等危及革命旧址安全的物品；
（三）设置与革命旧址环境氛围不相适应的娱乐、商业等设施或从事相关活动；
（四）刻划、涂污、损坏革命旧址；
（五）刻划、涂污、损坏或者擅自移动、拆除革命旧址保护标志；
（六）损坏革命旧址保护设施；
（七）翻爬、骑坐等亵渎、损害革命旧址形象的行为；
（八）其他可能影响革命旧址安全及其环境的活动。
禁止行为 · 「在革命旧址及其保护范围内，禁止下列行为：」
-/
def check_3639ae57cd04_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3639ae57cd04_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3639ae57cd04_33 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3639ae57cd04_33, and_assoc]
example : (check_3639ae57cd04_33 false false false false false false false false, check_3639ae57cd04_33 false false false false false false false true, check_3639ae57cd04_33 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文
第四十七条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_3639ae57cd04_47 := reached 20210301
theorem rule_3639ae57cd04_47 (d : Nat) (h : check_3639ae57cd04_47 d) (later : Nat) (le : d ≤ later) :
    check_3639ae57cd04_47 later := reached_later h le
example : ¬ check_3639ae57cd04_47 20210228 ∧ check_3639ae57cd04_47 20210301 := by
  unfold check_3639ae57cd04_47 reached
  decide

end LocalLaw.Supplement
