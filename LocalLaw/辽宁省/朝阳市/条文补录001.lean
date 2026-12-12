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

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文
第十五条　任何单位和个人应当自觉维护乡村环境卫生，禁止下列行为：
（一）随意堆放、弃置、倾倒或者焚烧生活垃圾；
（二）随意弃置农药和化肥包装物、农用薄膜、育苗器具等农业生产废弃物；
（三）随意弃置病死畜禽和病害畜禽产品；
（四）乱堆秸秆、柴草、粪便和其他杂物，破坏乡村环境卫生；
（五）向河流、沟渠、池塘等环境直接排放未经处理的生活污水、人畜粪便等污染物；
（六）其他破坏乡村清洁的行为。
禁止行为 · 「任何单位和个人应当自觉维护乡村环境卫生，禁止下列行为：」
-/
def check_2d3b9e49639d_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2d3b9e49639d_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2d3b9e49639d_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2d3b9e49639d_15, and_assoc]
example : (check_2d3b9e49639d_15 false false false false false false, check_2d3b9e49639d_15 false false false false false true, check_2d3b9e49639d_15 true false false false false false) =
    (false, true, true) := by decide

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文
第十七条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_2d3b9e49639d_17 := reached 20240301
theorem rule_2d3b9e49639d_17 (d : Nat) (h : check_2d3b9e49639d_17 d) (later : Nat) (le : d ≤ later) :
    check_2d3b9e49639d_17 later := reached_later h le
example : ¬ check_2d3b9e49639d_17 20240229 ∧ check_2d3b9e49639d_17 20240301 := by
  unfold check_2d3b9e49639d_17 reached
  decide

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文
第六十三条　市人民政府制定的规章有下列情形之一的，常务委员会可以依法予以改变或撤销：
（一）超越法定权限范围的；
（二）同宪法、法律、行政法规和本省、市地方性法规相抵触的；
（三）不同规章之间对同一事项的规定不一致的；
（四）违反法定程序的；
（五）其他不适当的情形，应当予以改变或撤销的。
任一情形 · 「市人民政府制定的规章有下列情形之一的，常务委员会可以依法予以改变或撤销：」
-/
def check_a4c7a87c16d3_63 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a4c7a87c16d3_63 (x1 x2 x3 x4 x5 : Bool) :
    check_a4c7a87c16d3_63 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a4c7a87c16d3_63, and_assoc]
example : (check_a4c7a87c16d3_63 false false false false false, check_a4c7a87c16d3_63 false false false false true, check_a4c7a87c16d3_63 true false false false false) =
    (false, true, true) := by decide

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文
第六十六条　市人民政府在收到书面审查意见后，应当在六十日内研究提出是否修改或者废止的意见，并向有关专门委员会和常务委员会法制工作机构书面反馈。
市人民政府按照所提意见对规章进行修改或者废止的，审查终止。市人民政府不予修改或者废止的，有关专门委员会和常务委员会法制工作机构应当向常务委员会提出书面审查意见和予以撤销的议案，由主任会议决定提请常务委员会会议审议决定。
日数余量 · 「六十日内」
-/
def check_a4c7a87c16d3_66 := remaining .day 60
theorem rule_a4c7a87c16d3_66 (used : Nat) :
    (∃ r : Int, check_a4c7a87c16d3_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a4c7a87c16d3_66 .day 59, check_a4c7a87c16d3_66 .day 60, check_a4c7a87c16d3_66 .day 61, check_a4c7a87c16d3_66 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文
第三十九条　本条例自2025年4月15日起施行。
施行日 · 「本条例自2025年4月15日起施行。」
-/
def check_5a7a2972cd09_39 := reached 20250415
theorem rule_5a7a2972cd09_39 (d : Nat) (h : check_5a7a2972cd09_39 d) (later : Nat) (le : d ≤ later) :
    check_5a7a2972cd09_39 later := reached_later h le
example : ¬ check_5a7a2972cd09_39 20250414 ∧ check_5a7a2972cd09_39 20250415 := by
  unfold check_5a7a2972cd09_39 reached
  decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文
第四十七条　本条例自2024年12月7日起施行。
施行日 · 「本条例自2024年12月7日起施行。」
-/
def check_61d3247671f5_47 := reached 20241207
theorem rule_61d3247671f5_47 (d : Nat) (h : check_61d3247671f5_47 d) (later : Nat) (le : d ≤ later) :
    check_61d3247671f5_47 later := reached_later h le
example : ¬ check_61d3247671f5_47 20241206 ∧ check_61d3247671f5_47 20241207 := by
  unfold check_61d3247671f5_47 reached
  decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文
第十六条　有下列情形之一的，应当依法对道路停车泊位予以调整：
（一）道路交通状况发生变化，已经影响车辆、行人正常通行的；
（二）道路周边公共停车场能够满足停车需求的；
（三）因城市基础设施建设或者其他公共项目建设需要的；
（四）其他需要调整的情形。
任一情形 · 「有下列情形之一的，应当依法对道路停车泊位予以调整：」
-/
def check_5464e99e9e12_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5464e99e9e12_16 (x1 x2 x3 x4 : Bool) :
    check_5464e99e9e12_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5464e99e9e12_16, and_assoc]
example : (check_5464e99e9e12_16 false false false false, check_5464e99e9e12_16 false false false true, check_5464e99e9e12_16 true false false false) =
    (false, true, true) := by decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文
第二十条　向社会公众提供有偿服务的经营性公共停车场，其经营者应当依法办理营业执照、税务登记等相关手续，并在取得证照之日起十日内，持下列资料向相关停车管理部门备案：
停车场平面图；
土地产权使用证明；
税务登记证明；
中标通知书或委托经营协议；
停车场管理制度；
法律、法规规定的其他材料。
开办经营性公共停车场使用市政公共资源的，应当提供市政公共资源有偿使用收入缴费证明。
本条例施行前已取得合法经营手续的经营服务单位，应当在本条例施行之日起三十日内办理备案。
日数余量 · 「三十日内」
-/
def check_5464e99e9e12_20 := remaining .day 30
theorem rule_5464e99e9e12_20 (used : Nat) :
    (∃ r : Int, check_5464e99e9e12_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5464e99e9e12_20 .day 29, check_5464e99e9e12_20 .day 30, check_5464e99e9e12_20 .day 31, check_5464e99e9e12_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文
第三十九条　本条例自2022年6月15日起施行。
施行日 · 「本条例自2022年6月15日起施行。」
-/
def check_5464e99e9e12_39 := reached 20220615
theorem rule_5464e99e9e12_39 (d : Nat) (h : check_5464e99e9e12_39 d) (later : Nat) (le : d ≤ later) :
    check_5464e99e9e12_39 later := reached_later h le
example : ¬ check_5464e99e9e12_39 20220614 ∧ check_5464e99e9e12_39 20220615 := by
  unfold check_5464e99e9e12_39 reached
  decide

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文
第十八条　禁止下列损害城市绿化和绿化设施的行为：
（一）在树木上搭棚、架设电线、天线，在树木上钉、剥、刮、刻、划、拴物或者牲畜，随意摘采果实、种子及损害花草、根系；
（二）在城市绿地（含绿地内的硬化路面）上随意停放车辆、设置临时商亭、摆放摊点、放置物品；
（三）在施工等作业时借用树木作为支撑物或者固定物；
（四）在树木旁或者绿地内排放、堆放污物垃圾、含有融雪剂的残雪，以及喷撒、倾倒、排放热水、有害污水、污油、融雪剂等影响植物生长的物质；
（五）在绿地内擅自设置广告牌或者搭建建筑物、构筑物，以及在绿地内采石、挖砂、取土、建坟、养殖放牧、擅自种植农作物，或者在绿地内、树旁用火；
（六）损坏绿化设施；
（七）擅自移植、砍伐树木；
（八）其他损害城市绿化和绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿化和绿化设施的行为：」
-/
def check_b64c880e607e_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b64c880e607e_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b64c880e607e_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b64c880e607e_18, and_assoc]
example : (check_b64c880e607e_18 false false false false false false false false, check_b64c880e607e_18 false false false false false false false true, check_b64c880e607e_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文
第二十一条　违反本规定第十八条规定，由市行政综合执法部门或者县人民政府绿化行政主管部门责令停止违法行为、恢复原状，限期整改，并可以按照下列规定处以罚款：
（一）违反第一项的，处一百元以上五百元以下的罚款；
（二）违反第二项的，处一百元以上五百元以下的罚款；
（三）违反第三项的，处五百元以上一千元以下的罚款；
（四）违反第四项的，处一千元以上二千元以下的罚款；
（五）违反第五项的，处二千元以上五千元以下的罚款；
（六）违反第六项的，处该设施价值三倍的罚款；
（七）违反第七项的，处所砍伐、移植树木价值三倍以上五倍以下的罚款。
违反本规定第十八条规定，造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_b64c880e607e_21 := inBand 50000 100000
theorem rule_b64c880e607e_21 (fen : Nat) :
    check_b64c880e607e_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b64c880e607e_21 49999, check_b64c880e607e_21 50000, check_b64c880e607e_21 100000, check_b64c880e607e_21 100001) =
    (false, true, true, false) := by decide

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文
第二十六条　本规定自2020年4月1日起施行。
施行日 · 「本规定自2020年4月1日起施行。」
-/
def check_b64c880e607e_26 := reached 20200401
theorem rule_b64c880e607e_26 (d : Nat) (h : check_b64c880e607e_26 d) (later : Nat) (le : d ≤ later) :
    check_b64c880e607e_26 later := reached_later h le
example : ¬ check_b64c880e607e_26 20200331 ∧ check_b64c880e607e_26 20200401 := by
  unfold check_b64c880e607e_26 reached
  decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第十条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）妨碍居民正常生活，损害城市容貌或者建筑物形象的；
（四）利用行道树或损毁绿地的；
（五）在国家机关、文物保护单位、风景名胜区、学校、幼儿园等建筑控制地带内设置的；
（六）在市人民政府禁止设置户外广告的区域设置的；
（七）其他违反法律、法规规定设置的。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_7f7d1a29a307_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7f7d1a29a307_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7f7d1a29a307_10 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7f7d1a29a307_10, and_assoc]
example : (check_7f7d1a29a307_10 false false false false false false false, check_7f7d1a29a307_10 false false false false false false true, check_7f7d1a29a307_10 true false false false false false false) =
    (false, true, true) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第十九条　设置非大型户外广告设施前，设置人应当到市城市管理综合行政执法部门接受设置指导，市城市管理综合行政执法部门依据户外广告设置专项规划和技术规范，书面告知规划条件和设置要求。
设置人应当于户外广告设置之日起三日内，持下列资料到市城市管理综合行政执法部门办理备案登记：
（一）设置备案表；
（二）营业执照或者其他主体资格证明文件；
（三）载体权属证明、载体的所有权人或者管理人书面同意证明；
（四）设置位置示意图及整体效果图；
（五）设施建造、制作说明和安全措施方案；
（六）法律、法规规定的其他材料。
日数余量 · 「三日内」
-/
def check_7f7d1a29a307_19 := remaining .day 3
theorem rule_7f7d1a29a307_19 (used : Nat) :
    (∃ r : Int, check_7f7d1a29a307_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7f7d1a29a307_19 .day 2, check_7f7d1a29a307_19 .day 3, check_7f7d1a29a307_19 .day 4, check_7f7d1a29a307_19 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第二十条　设置招牌前，设置人应当到市城市管理综合行政执法部门接受设置指导，市城市管理综合行政执法部门应当依据招牌设置技术规范，书面告知设置要求。
设置人应当于招牌设置之日起三日内，持下列资料到市城市管理综合行政执法部门办理备案登记：
（一）房屋所有权或者使用权证明；
（二）招牌效果图和位置平面图；
（三）现场照片；
（四）安全承诺书；
（五）法律、法规规定的其他材料。
日数余量 · 「三日内」
-/
def check_7f7d1a29a307_20 := remaining .day 3
theorem rule_7f7d1a29a307_20 (used : Nat) :
    (∃ r : Int, check_7f7d1a29a307_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7f7d1a29a307_20 .day 2, check_7f7d1a29a307_20 .day 3, check_7f7d1a29a307_20 .day 4, check_7f7d1a29a307_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第二十四条　违反本条例第十三条规定，在建（构）筑物外墙、桥梁、路面、线杆等市政公共设施以及树木、楼道等处涂写、刻画广告，或者擅自利用建（构）筑物玻璃幕墙、临街门窗等内外侧，以张挂、张贴等形式设置户外广告的，由市城市管理综合行政执法部门责令改正，对有违法所得的，处违法所得一倍以上三倍以下罚款，最高不得超过三万元，对无违法所得的，处一百元以上一千元以下罚款。违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7f7d1a29a307_24 := inBand 10000 100000
theorem rule_7f7d1a29a307_24 (fen : Nat) :
    check_7f7d1a29a307_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7f7d1a29a307_24 9999, check_7f7d1a29a307_24 10000, check_7f7d1a29a307_24 100000, check_7f7d1a29a307_24 100001) =
    (false, true, true, false) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第二十五条　违反本条例第十六条、第十七条规定，未经许可擅自设置大型户外广告设施或者临时性大型户外广告设施的，由市城市管理综合行政执法部门责令停止违法行为，限期拆除违法设施，对有违法所得的，处违法所得一倍以上三倍以下罚款，最高不得超过三万元；对无违法所得的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7f7d1a29a307_25 := inBand 10000 100000
theorem rule_7f7d1a29a307_25 (fen : Nat) :
    check_7f7d1a29a307_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7f7d1a29a307_25 9999, check_7f7d1a29a307_25 10000, check_7f7d1a29a307_25 100000, check_7f7d1a29a307_25 100001) =
    (false, true, true, false) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第二十六条　违反本条例第十八条规定，大型户外广告设施、临时性大型户外广告设施有效期届满未按照规定拆除的，由市城市管理综合行政执法部门责令限期拆除，对有违法所得的，处违法所得一倍以上三倍以下罚款，最高不得超过三万元；对无违法所得的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7f7d1a29a307_26 := inBand 10000 100000
theorem rule_7f7d1a29a307_26 (fen : Nat) :
    check_7f7d1a29a307_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7f7d1a29a307_26 9999, check_7f7d1a29a307_26 10000, check_7f7d1a29a307_26 100000, check_7f7d1a29a307_26 100001) =
    (false, true, true, false) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第二十七条　违反本条例第二十一条规定，户外广告和招牌设置人未履行相关维护管理责任，设置的户外广告设施、招牌不牢固安全、不整洁美观，图案、文字、灯光显示不全或者破损、污浊、腐蚀等，未及时维修或者更换的，由市城市管理综合行政执法部门责令限期改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7f7d1a29a307_27 := inBand 10000 100000
theorem rule_7f7d1a29a307_27 (fen : Nat) :
    check_7f7d1a29a307_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7f7d1a29a307_27 9999, check_7f7d1a29a307_27 10000, check_7f7d1a29a307_27 100000, check_7f7d1a29a307_27 100001) =
    (false, true, true, false) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第二十八条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_7f7d1a29a307_28 := reached 20220201
theorem rule_7f7d1a29a307_28 (d : Nat) (h : check_7f7d1a29a307_28 d) (later : Nat) (le : d ≤ later) :
    check_7f7d1a29a307_28 later := reached_later h le
example : ¬ check_7f7d1a29a307_28 20220131 ∧ check_7f7d1a29a307_28 20220201 := by
  unfold check_7f7d1a29a307_28 reached
  decide

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文
第三十二条　违反本条例规定，有下列行为之一的，由公安机关依照下列规定给予处罚：
（一）在街道、广场、公园等公共场所组织或者开展娱乐健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量的，进行说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款；
（二）对已竣工交付使用的建筑物进行室内装修活动，未按照规定在限定的作业时间内进行，或者未采取有效措施造成噪声污染的，进行说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款；
（三）居家娱乐、体育锻炼、饲养宠物、聚会聚餐、使用家用电器和乐器或者进行其他家庭场所活动，产生社会生活噪声，经劝阻、调解和处理未能制止，持续干扰他人正常生活、工作和学习，或者有其他扰乱公共秩序、妨害社会管理等违反治安管理行为的，依法给予治安管理处罚。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关依照下列规定给予处罚：」
-/
def check_7584c1216666_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7584c1216666_32 (x1 x2 x3 : Bool) :
    check_7584c1216666_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7584c1216666_32, and_assoc]
example : (check_7584c1216666_32 false false false, check_7584c1216666_32 false false true, check_7584c1216666_32 true false false) =
    (false, true, true) := by decide

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文
第三十五条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_7584c1216666_35 := reached 20221101
theorem rule_7584c1216666_35 (d : Nat) (h : check_7584c1216666_35 d) (later : Nat) (le : d ≤ later) :
    check_7584c1216666_35 later := reached_later h le
example : ¬ check_7584c1216666_35 20221031 ∧ check_7584c1216666_35 20221101 := by
  unfold check_7584c1216666_35 reached
  decide

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文
第三十三条　在雷电防护装置检测中弄虚作假的，由气象主管机构责令停止违法行为，处五万元以上十万元以下的罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_5f9258328499_33 := inBand 5000000 10000000
theorem rule_5f9258328499_33 (fen : Nat) :
    check_5f9258328499_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5f9258328499_33 4999999, check_5f9258328499_33 5000000, check_5f9258328499_33 10000000, check_5f9258328499_33 10000001) =
    (false, true, true, false) := by decide

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文
第三十五条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_5f9258328499_35 := reached 20260201
theorem rule_5f9258328499_35 (d : Nat) (h : check_5f9258328499_35 d) (later : Nat) (le : d ≤ later) :
    check_5f9258328499_35 later := reached_later h le
example : ¬ check_5f9258328499_35 20260131 ∧ check_5f9258328499_35 20260201 := by
  unfold check_5f9258328499_35 reached
  decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文
第三十四条　违反本条例规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由市、县（市）区环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由市、县（市）区环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_56f412c2b1ac_34 := inBand 10000000 100000000
theorem rule_56f412c2b1ac_34 (fen : Nat) :
    check_56f412c2b1ac_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_56f412c2b1ac_34 9999999, check_56f412c2b1ac_34 10000000, check_56f412c2b1ac_34 100000000, check_56f412c2b1ac_34 100000001) =
    (false, true, true, false) := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文
第三十六条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_56f412c2b1ac_36 := reached 20260901
theorem rule_56f412c2b1ac_36 (d : Nat) (h : check_56f412c2b1ac_36 d) (later : Nat) (le : d ≤ later) :
    check_56f412c2b1ac_36 later := reached_later h le
example : ¬ check_56f412c2b1ac_36 20260831 ∧ check_56f412c2b1ac_36 20260901 := by
  unfold check_56f412c2b1ac_36 reached
  decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文
第二十八条　违反本条例规定，未按照批准的矿山地质环境保护与土地复垦方案进行矿山生态修复，或者在矿山被批准关闭、闭坑前未完成矿山生态修复的，责令限期改正，并列入矿业权人异常名录或严重违法名单；逾期拒不改正的或者整改不到位的，处一万元以上三万元以下的罚款，不受理其申请新的采矿权许可证或者申请采矿权许可证延续、变更、注销。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_727bdd820ceb_28 := inBand 1000000 3000000
theorem rule_727bdd820ceb_28 (fen : Nat) :
    check_727bdd820ceb_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_727bdd820ceb_28 999999, check_727bdd820ceb_28 1000000, check_727bdd820ceb_28 3000000, check_727bdd820ceb_28 3000001) =
    (false, true, true, false) := by decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文
第三十一条　违反本条例规定，采矿权人未依法履行矿山生态修复义务的，由市、县人民政府自然资源主管部门责令限期修复；逾期不修复的，由市、县人民政府自然资源主管部门组织修复，费用由采矿权人承担，并由市、县人民政府自然资源主管部门处一万元以上五万元以下罚款；情节严重的，依法吊销采矿许可证。
非法开采矿产资源造成矿山生态环境破坏的，除依法追究非法采矿人相关法律责任外，还应当依法追究其矿山生态修复责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_727bdd820ceb_31 := inBand 1000000 5000000
theorem rule_727bdd820ceb_31 (fen : Nat) :
    check_727bdd820ceb_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_727bdd820ceb_31 999999, check_727bdd820ceb_31 1000000, check_727bdd820ceb_31 5000000, check_727bdd820ceb_31 5000001) =
    (false, true, true, false) := by decide

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文
第三十三条　市公共信用信息工作机构收到异议申请后，应当在三个工作日内进行核查。因市公共信用信息工作机构原因造成错误的，应当立即更正，并将更正结果在两个工作日内告知申请人；对非因市公共信用信息工作机构原因造成的异议信息，应当及时通知有关部门和单位核查，有关部门和单位应当自收到核查通知之日起五个工作日内书面回复，市公共信用信息工作机构应当在收到核查回复后两个工作日内将核查结果书面告知申请人；申请人仍有异议的，由市公共信用信息工作机构及时移交有关部门和单位处理。
信用主体提出异议的，市公共信用信息工作机构应当作出异议标注。对无法核实真实性的异议信息，应当及时予以删除并记录删除原因。异议处理需要检验、检测、检疫、鉴定或者专家评审的，所需时间不计入异议申请办理时间。
工作日数余量 · 「三个工作日内」
-/
def check_a432044acb04_33 := remaining .workday 3
theorem rule_a432044acb04_33 (used : Nat) :
    (∃ r : Int, check_a432044acb04_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a432044acb04_33 .workday 2, check_a432044acb04_33 .workday 3, check_a432044acb04_33 .workday 4, check_a432044acb04_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文
第三十六条　影响信用主体信用状况的具有法律效力的文书被依法撤销、变更或者确认无效的，原信用信息提供单位应当自撤销、变更或者确认无效的法律文书生效之日起五个工作日内告知市公共信用信息工作机构，市公共信用信息工作机构应当在两个工作日内予以更正或者删除。
工作日数余量 · 「自撤销、变更或者确认无效的法律文书生效之日起五个工作日内」
-/
def check_a432044acb04_36 := remaining .workday 5
theorem rule_a432044acb04_36 (used : Nat) :
    (∃ r : Int, check_a432044acb04_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a432044acb04_36 .workday 4, check_a432044acb04_36 .workday 5, check_a432044acb04_36 .workday 6, check_a432044acb04_36 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
