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

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文
第四十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_97b272618250_44 := reached 20240501
theorem rule_97b272618250_44 (d : Nat) (h : check_97b272618250_44 d) (later : Nat) (le : d ≤ later) :
    check_97b272618250_44 later := reached_later h le
example : ¬ check_97b272618250_44 20240430 ∧ check_97b272618250_44 20240501 := by
  unfold check_97b272618250_44 reached
  decide

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文
第二十五条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_3d0e9796345c_25 := reached 20260601
theorem rule_3d0e9796345c_25 (d : Nat) (h : check_3d0e9796345c_25 d) (later : Nat) (le : d ≤ later) :
    check_3d0e9796345c_25 later := reached_later h le
example : ¬ check_3d0e9796345c_25 20260531 ∧ check_3d0e9796345c_25 20260601 := by
  unfold check_3d0e9796345c_25 reached
  decide

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文
第四十五条　违反本条例第二十四条规定，未按规定的线路、时间、站点、班次运营或者未对从业人员进行培训的，由交通运输主管部门责令限期改正，可以并处五百元以上三千元以下罚款。
违反本条例第二十四条规定，未执行规定票价的，由价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处五万元以上五十万元以下的罚款；情节较重的处五十万元以上二百万元以下的罚款；情节严重的，责令停业整顿。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_efc1c5e5ae5d_45 := inBand 50000 300000
theorem rule_efc1c5e5ae5d_45 (fen : Nat) :
    check_efc1c5e5ae5d_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_efc1c5e5ae5d_45 49999, check_efc1c5e5ae5d_45 50000, check_efc1c5e5ae5d_45 300000, check_efc1c5e5ae5d_45 300001) =
    (false, true, true, false) := by decide

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文
第六十三条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_63739f6a5d7f_63 := reached 20210501
theorem rule_63739f6a5d7f_63 (d : Nat) (h : check_63739f6a5d7f_63 d) (later : Nat) (le : d ≤ later) :
    check_63739f6a5d7f_63 later := reached_later h le
example : ¬ check_63739f6a5d7f_63 20210430 ∧ check_63739f6a5d7f_63 20210501 := by
  unfold check_63739f6a5d7f_63 reached
  decide

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文
第二十五条　房屋竣工后，建房人应当及时向乡（镇）人民政府、街道办事处申请验收。乡（镇）人民政府或者街道办事处应当在收到验收申请后十五日内组织实地验收。
属于建新退旧的，建房人应当将旧宅基地在九十日内退还本级农村集体经济组织后，方予验收。
日数余量 · 「十五日内」
-/
def check_f22978287496_25 := remaining .day 15
theorem rule_f22978287496_25 (used : Nat) :
    (∃ r : Int, check_f22978287496_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f22978287496_25 .day 14, check_f22978287496_25 .day 15, check_f22978287496_25 .day 16, check_f22978287496_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文
第四十条　建房人有下列行为之一的，由乡（镇）人民政府或者街道办事处所在地县（市、区）人民政府责令限期改正：
（一）未按规定进行开工登记，开展农村自建房建筑活动的；
（二）未按规定申请农村自建房竣工验收，或者未经竣工验收合格将农村自建房投入使用的；
（三）未按规定进行安全技术鉴定，改变房屋使用用途的。
任一情形 · 「建房人有下列行为之一的，由乡（镇）人民政府或者街道办事处所在地县（市、区）人民政府责令限期改正：」
-/
def check_f22978287496_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f22978287496_40 (x1 x2 x3 : Bool) :
    check_f22978287496_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f22978287496_40, and_assoc]
example : (check_f22978287496_40 false false false, check_f22978287496_40 false false true, check_f22978287496_40 true false false) =
    (false, true, true) := by decide

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文
第四十一条　违反本条例规定，建房人未经批准或者违反规划自建房，严重影响县（市、区）、乡（镇）国土空间规划或者村庄规划的，由乡（镇）人民政府或者街道办事处所在地县（市、区）人民政府责令停止建设，限期拆除或者没收违法建筑物、构筑物和其它设施;影响县（市、区）、乡（镇）国土空间规划或者村庄规划，尚可采取改正措施的，由乡（镇）人民政府或者街道办事处所在地县（市、区）人民政府责令限期改正，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f22978287496_41 := inBand 50000 100000
theorem rule_f22978287496_41 (fen : Nat) :
    check_f22978287496_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f22978287496_41 49999, check_f22978287496_41 50000, check_f22978287496_41 100000, check_f22978287496_41 100001) =
    (false, true, true, false) := by decide

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文
第四十二条　违反本条例规定，承建方有下列情形之一的，由县（市、区）人民政府住房和城乡建设主管部门责令限期改正，对个人并处五百元以上一千元以下罚款，对设计、施工、监理单位并处二千元以上五千元以下罚款;情节严重，构成犯罪的，依法追究刑事责任：
（一）未取得相应资质承揽农村自建房设计、施工、监理业务的；
（二）无设计图纸施工、未按设计图纸施工或者擅自修改设计图纸施工的；
（三）未按照有关技术标准和操作规程施工的；
（四）偷工减料或者使用不符合工程质量要求的建筑材料、建筑构（配）件的。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f22978287496_42 := inBand 50000 100000
theorem rule_f22978287496_42 (fen : Nat) :
    check_f22978287496_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f22978287496_42 49999, check_f22978287496_42 50000, check_f22978287496_42 100000, check_f22978287496_42 100001) =
    (false, true, true, false) := by decide

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文
第四十五条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_f22978287496_45 := reached 20220501
theorem rule_f22978287496_45 (d : Nat) (h : check_f22978287496_45 d) (later : Nat) (le : d ≤ later) :
    check_f22978287496_45 later := reached_later h le
example : ¬ check_f22978287496_45 20220430 ∧ check_f22978287496_45 20220501 := by
  unfold check_f22978287496_45 reached
  decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文
第六十六条　报请批准地方性法规，由市人民代表大会常务委员会法制工作委员会在表决后十五日内，将书面报告、法规文本及其说明报请省人民代表大会常务委员会批准。
日数余量 · 「十五日内」
-/
def check_a4984693d1e8_66 := remaining .day 15
theorem rule_a4984693d1e8_66 (used : Nat) :
    (∃ r : Int, check_a4984693d1e8_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a4984693d1e8_66 .day 14, check_a4984693d1e8_66 .day 15, check_a4984693d1e8_66 .day 16, check_a4984693d1e8_66 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文
第六十七条　报请批准的法规，省人民代表大会常务委员会予以批准的，市人民代表大会常务委员会应当在收到省人民代表大会常务委员会办公厅表决结果函告后十五日内，发布公告向社会予以公布。未经公布的，不具有法律效力。
日数余量 · 「十五日内」
-/
def check_a4984693d1e8_67 := remaining .day 15
theorem rule_a4984693d1e8_67 (used : Nat) :
    (∃ r : Int, check_a4984693d1e8_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a4984693d1e8_67 .day 14, check_a4984693d1e8_67 .day 15, check_a4984693d1e8_67 .day 16, check_a4984693d1e8_67 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第二十五条　公共供水单位应当与用户签订供水合同，明确双方权利义务。
公共供水单位应当按照同级价格行政主管部门制定的收费标准收取水费，并使用统一收费凭证。
用户应当按照合同约定按期交纳水费，逾期未交纳水费的，公共供水单位应当向用户发出欠费通知，用户在接到通知后三十日内仍未交纳水费的，公共供水单位可以依据合同约定追究欠费用户的违约责任。
日数余量 · 「三十日内」
-/
def check_5800c291cb21_25 := remaining .day 30
theorem rule_5800c291cb21_25 (used : Nat) :
    (∃ r : Int, check_5800c291cb21_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5800c291cb21_25 .day 29, check_5800c291cb21_25 .day 30, check_5800c291cb21_25 .day 31, check_5800c291cb21_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第三十一条　公共供水单位应当建立咨询、投诉处理机制，设置供水服务热线，二十四小时接受用户咨询、求助及投诉，并与政务服务热线联动；受理用户咨询与投诉后应当在两小时内作出答复，并在五个工作日内处理完毕；对处理期限内不能解决的，应当向用户说明原因，提出处理方案，并在承诺时限内处理完毕。
工作日数余量 · 「五个工作日内」
-/
def check_5800c291cb21_31 := remaining .workday 5
theorem rule_5800c291cb21_31 (used : Nat) :
    (∃ r : Int, check_5800c291cb21_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5800c291cb21_31 .workday 4, check_5800c291cb21_31 .workday 5, check_5800c291cb21_31 .workday 6, check_5800c291cb21_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第三十七条　在划定的城市公共供水设施的安全保护范围内，禁止实施下列行为：
（一）建造建筑物或者构筑物，堆放土方或者杂物；
（二）实施爆破、开沟挖渠、挖坑（砂）取土、水产养殖；
（三）埋设线杆、种植深根系植物；
（四）堆放易燃、易爆、有毒有害物质；
（五）其他危害城市公共供水设施安全的行为。
禁止行为 · 「在划定的城市公共供水设施的安全保护范围内，禁止实施下列行为：」
-/
def check_5800c291cb21_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5800c291cb21_37 (x1 x2 x3 x4 x5 : Bool) :
    check_5800c291cb21_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5800c291cb21_37, and_assoc]
example : (check_5800c291cb21_37 false false false false false, check_5800c291cb21_37 false false false false true, check_5800c291cb21_37 true false false false false) =
    (false, true, true) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第五十条　居民二次供水设施管理和维护单位有下列行为之一的，由城市供水行政主管部门给予警告，并处三万元的罚款：
（一）未按照规定进行水质检测的；
（二）未按照规定对供水设施进行清洗消毒的；
（三）缓报、隐瞒、谎报水质突发事件或者水质信息的。
任一情形 · 「居民二次供水设施管理和维护单位有下列行为之一的，由城市供水行政主管部门给予警告，并处三万元的罚款：」
-/
def check_5800c291cb21_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5800c291cb21_50 (x1 x2 x3 : Bool) :
    check_5800c291cb21_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5800c291cb21_50, and_assoc]
example : (check_5800c291cb21_50 false false false, check_5800c291cb21_50 false false true, check_5800c291cb21_50 true false false) =
    (false, true, true) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第五十一条　居民二次供水设施管理和维护单位违反本条例，有下列行为之一的，由城市供水行政主管部门责令限期改正，可以并处五千元以上三万元以下的罚款；情节严重的，报经县级以上人民政府批准，可以责令停业整顿；给用水单位和个人造成经济损失的，应当依法赔偿：
（一）居民二次供水设施未独立设置，与消防、非饮用水等设施混用的；
（二）供水水压不符合规定标准的；
（三）供水水质不符合国家规定标准的；
（四）擅自停止供水或者未履行停水通知义务的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_5800c291cb21_51 := inBand 500000 3000000
theorem rule_5800c291cb21_51 (fen : Nat) :
    check_5800c291cb21_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_5800c291cb21_51 499999, check_5800c291cb21_51 500000, check_5800c291cb21_51 3000000, check_5800c291cb21_51 3000001) =
    (false, true, true, false) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第五十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_5800c291cb21_54 := reached 20240501
theorem rule_5800c291cb21_54 (d : Nat) (h : check_5800c291cb21_54 d) (later : Nat) (le : d ≤ later) :
    check_5800c291cb21_54 later := reached_later h le
example : ¬ check_5800c291cb21_54 20240430 ∧ check_5800c291cb21_54 20240501 := by
  unfold check_5800c291cb21_54 reached
  decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第十九条　绿化工程和含有附属绿化工程的项目竣工后，城市绿化主管部门应当对绿化工程建设内容予以核实。
建设单位应当在园林绿化工程验收完成合格之日起三十日内，将绿化竣工验收资料报城市绿化主管部门备案。
日数余量 · 「三十日内」
-/
def check_2d6f0502d85c_19 := remaining .day 30
theorem rule_2d6f0502d85c_19 (used : Nat) :
    (∃ r : Int, check_2d6f0502d85c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2d6f0502d85c_19 .day 29, check_2d6f0502d85c_19 .day 30, check_2d6f0502d85c_19 .day 31, check_2d6f0502d85c_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第二十七条　禁止下列损害城市绿化及其设施的行为：
（一）损毁草坪、花坛、绿篱，攀折树枝，采摘花果；
（二）在树木上拴绑铁丝绳索、刻画钉钉、扯挂标语，包裹树木；
（三）在绿地内晾晒物品，停放车辆，摆摊设点，挖坑取土，堆放物料，燃烧废弃物；
（四）在景观水体内擅自放生鱼类等活体动物；
（五）攀登建筑和雕塑、攀爬树木；
（六）在河湖等景观水面钓鱼、网鱼、电鱼、游泳、滑冰等；
（七）在绿地内倾倒含有融雪剂的积雪等有害物质；
（八）在绿地、水面排放污水、倾倒垃圾；
（九）在绿地内擅自设立广告牌和标语牌；
（十）损坏绿化设施和水面救援设施；
（十一）其他损害城市绿化的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_2d6f0502d85c_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_2d6f0502d85c_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_2d6f0502d85c_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_2d6f0502d85c_27, and_assoc]
example : (check_2d6f0502d85c_27 false false false false false false false false false false false, check_2d6f0502d85c_27 false false false false false false false false false false true, check_2d6f0502d85c_27 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第三十二条　城市绿化主管部门应当依法加强城市绿化工作的监督检查和指导，及时处理城市绿化违法行为的投诉和举报；发现违反城市绿化管理的行为，应当将违法线索及时书面告知城市管理部门。
城市管理部门应当于五个工作日内将受理情况书面告知城市绿化主管部门，查处结束后及时将处理结果书面告知城市绿化主管部门。
工作日数余量 · 「五个工作日内」
-/
def check_2d6f0502d85c_32 := remaining .workday 5
theorem rule_2d6f0502d85c_32 (used : Nat) :
    (∃ r : Int, check_2d6f0502d85c_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2d6f0502d85c_32 .workday 4, check_2d6f0502d85c_32 .workday 5, check_2d6f0502d85c_32 .workday 6, check_2d6f0502d85c_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第三十五条　违反本条例第十二条第三项规定的，责令限期完成；逾期未完成的，处以未完成绿地面积每平方米五百元以上一千元以下的罚款。
违反本条例第十二条第四项规定的，责令限期完成；逾期未完成的，处以二千元以上五千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_2d6f0502d85c_35 := inBand 50000 100000
theorem rule_2d6f0502d85c_35 (fen : Nat) :
    check_2d6f0502d85c_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2d6f0502d85c_35 49999, check_2d6f0502d85c_35 50000, check_2d6f0502d85c_35 100000, check_2d6f0502d85c_35 100001) =
    (false, true, true, false) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第三十六条　违反本条例第十七条第一项、第十八条规定，未按照批准绿地率建设的，责令限期改正；拒不改正的，按照所缺绿地面积缴纳绿化补偿金，并处以缺建面积每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_2d6f0502d85c_36 := inBand 50000 100000
theorem rule_2d6f0502d85c_36 (fen : Nat) :
    check_2d6f0502d85c_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2d6f0502d85c_36 49999, check_2d6f0502d85c_36 50000, check_2d6f0502d85c_36 100000, check_2d6f0502d85c_36 100001) =
    (false, true, true, false) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第三十八条　违反本条例第二十三条规定，擅自砍伐、迁移、损害古树名木的，责令停止侵害，并处以每株五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2d6f0502d85c_38 := inBand 5000000 10000000
theorem rule_2d6f0502d85c_38 (fen : Nat) :
    check_2d6f0502d85c_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2d6f0502d85c_38 4999999, check_2d6f0502d85c_38 5000000, check_2d6f0502d85c_38 10000000, check_2d6f0502d85c_38 10000001) =
    (false, true, true, false) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第三十九条　违反本条例第二十四条规定，未经批准擅自砍伐、迁移、损害城市树木的，责令停止侵害，赔偿损失，并处每株五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_2d6f0502d85c_39 := inBand 50000 100000
theorem rule_2d6f0502d85c_39 (fen : Nat) :
    check_2d6f0502d85c_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2d6f0502d85c_39 49999, check_2d6f0502d85c_39 50000, check_2d6f0502d85c_39 100000, check_2d6f0502d85c_39 100001) =
    (false, true, true, false) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第四十条　违反本条例第二十七条规定，有下列行为之一的，按照以下规定予以处罚:
（一）违反第一项至第四项的，责令改正，并处五十元以上二百元以下的罚款；
（二）违反第五项的，责令停止活动，并予以警告；累计三次以上不予改正的，处五十元以上二百元以下的罚款；
（三）违反第六项、第七项、第八项的，责令停止侵害，并处二百元以上五百元以下的罚款；
（四）违反第九项的，责令停止侵害，采取补救措施和赔偿损失，并处二千元以上五千元以下罚款；
（五）违反第十项的，责令按价赔偿，并处绿化设施造价一倍以上三倍以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_2d6f0502d85c_40 := inBand 20000 50000
theorem rule_2d6f0502d85c_40 (fen : Nat) :
    check_2d6f0502d85c_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2d6f0502d85c_40 19999, check_2d6f0502d85c_40 20000, check_2d6f0502d85c_40 50000, check_2d6f0502d85c_40 50001) =
    (false, true, true, false) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第四十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_2d6f0502d85c_46 := reached 20200101
theorem rule_2d6f0502d85c_46 (d : Nat) (h : check_2d6f0502d85c_46 d) (later : Nat) (le : d ≤ later) :
    check_2d6f0502d85c_46 later := reached_later h le
example : ¬ check_2d6f0502d85c_46 20191231 ∧ check_2d6f0502d85c_46 20200101 := by
  unfold check_2d6f0502d85c_46 reached
  decide

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文
第四十四条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_e566fd6e885a_44 := reached 20250601
theorem rule_e566fd6e885a_44 (d : Nat) (h : check_e566fd6e885a_44 d) (later : Nat) (le : d ≤ later) :
    check_e566fd6e885a_44 later := reached_later h le
example : ¬ check_e566fd6e885a_44 20250531 ∧ check_e566fd6e885a_44 20250601 := by
  unfold check_e566fd6e885a_44 reached
  decide

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文
第三十四条　违反本条例第二十二条规定，运输物料的机动车辆，未采取密闭或者其他措施防止物料遗撒的，由公安机关交通管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
涉及农用车辆的，由公安机关交通管理部门移送农机管理部门处理。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_4a6dbf91c731_34 := inBand 200000 2000000
theorem rule_4a6dbf91c731_34 (fen : Nat) :
    check_4a6dbf91c731_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4a6dbf91c731_34 199999, check_4a6dbf91c731_34 200000, check_4a6dbf91c731_34 2000000, check_4a6dbf91c731_34 2000001) =
    (false, true, true, false) := by decide

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文
第三十五条　违反本条例第二十三条规定，对暂不开发的裸露地面未采取绿化、固化、硬化、透水铺装的，由环境保护主管部门责令改正，拒不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_4a6dbf91c731_35 := inBand 1000000 10000000
theorem rule_4a6dbf91c731_35 (fen : Nat) :
    check_4a6dbf91c731_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4a6dbf91c731_35 999999, check_4a6dbf91c731_35 1000000, check_4a6dbf91c731_35 10000000, check_4a6dbf91c731_35 10000001) =
    (false, true, true, false) := by decide

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文
第三十六条　违反本条例第二十八条规定，在市区、建成区范围内露天焚烧物品产生烟尘污染物质、有毒有害烟尘和恶臭气体的，由城市管理部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_4a6dbf91c731_36 := inBand 1000000 10000000
theorem rule_4a6dbf91c731_36 (fen : Nat) :
    check_4a6dbf91c731_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4a6dbf91c731_36 999999, check_4a6dbf91c731_36 1000000, check_4a6dbf91c731_36 10000000, check_4a6dbf91c731_36 10000001) =
    (false, true, true, false) := by decide

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文
第三十八条　违反本条例第三十一条规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由环境保护主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第三十一条规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由环境保护主管部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_4a6dbf91c731_38 := inBand 500000 5000000
theorem rule_4a6dbf91c731_38 (fen : Nat) :
    check_4a6dbf91c731_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4a6dbf91c731_38 499999, check_4a6dbf91c731_38 500000, check_4a6dbf91c731_38 5000000, check_4a6dbf91c731_38 5000001) =
    (false, true, true, false) := by decide

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文
第二十条　在古堡群核心保护区和建设控制地带内，禁止下列行为：
（一）在设有禁止烟火标志区域内吸烟、焚香化纸；
（二）违反规定倾倒垃圾、排放污水；
（三）野炊、燃放孔明灯；
（四）涂污、损毁古堡内建筑物、构筑物；
（五）破坏防火、防盗等保护设施；
（六）擅自存储易燃易爆、腐蚀性物品；
（七）擅自进行开山、采矿、采石、采砂、钻探，修建坟墓、垃圾处理场；
（八）擅自迁移、拆除、修缮古堡建筑物及其构筑物；
（九）擅自设置广告牌；
（十）擅自复制、拓印古堡内文物；
（十一）其他有损古堡安全的行为。
禁止行为 · 「在古堡群核心保护区和建设控制地带内，禁止下列行为：」
-/
def check_ac4325271650_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_ac4325271650_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_ac4325271650_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_ac4325271650_20, and_assoc]
example : (check_ac4325271650_20 false false false false false false false false false false false, check_ac4325271650_20 false false false false false false false false false false true, check_ac4325271650_20 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文
第二十八条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_ac4325271650_28 := reached 20190101
theorem rule_ac4325271650_28 (d : Nat) (h : check_ac4325271650_28 d) (later : Nat) (le : d ≤ later) :
    check_ac4325271650_28 later := reached_later h le
example : ¬ check_ac4325271650_28 20181231 ∧ check_ac4325271650_28 20190101 := by
  unfold check_ac4325271650_28 reached
  decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文
第十九条　有下列情形之一的，行政审批服务管理部门不予批准取水许可：
（一）在地下水禁采区取用地下水的；
（二）在已经达到取水许可控制总量的地区增加取水量的；
（三）可能对水功能区水域使用功能造成重大损害的；
（四）取水、退水布局不合理的；
（五）城市公共供水管网能够满足用水需要时，建设项目自备取水设施取用地下水的；
（六）可能对其他单位、个人或者社会公共利益产生重大损害的；
（七）属于备案项目，未报送备案的；
（八）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，行政审批服务管理部门不予批准取水许可：」
-/
def check_9391715c42a3_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9391715c42a3_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9391715c42a3_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9391715c42a3_19, and_assoc]
example : (check_9391715c42a3_19 false false false false false false false false, check_9391715c42a3_19 false false false false false false false true, check_9391715c42a3_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文
第二十条　市、县（市、区）人民政府水行政主管部门应当做好泉域内地下水水位、水量的动态监测工作。
有下列情形之一的，水行政主管部门应当向行政审批服务管理部门提出核减或者限制取水量的建议：
（一）因自然原因，水资源不能满足本地区正常供水的；
（二）地下水严重超采或者因地下水开采引起地面沉降等地质灾害的；
（三）有替代水源的；
（四）取水、退水对水功能区水域使用功能、生态与环境造成严重影响的；
（五）影响泉域水资源保护的其他情形。
任一情形 · 「有下列情形之一的，水行政主管部门应当向行政审批服务管理部门提出核减或者限制取水量的建议：」
-/
def check_9391715c42a3_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9391715c42a3_20 (x1 x2 x3 x4 x5 : Bool) :
    check_9391715c42a3_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9391715c42a3_20, and_assoc]
example : (check_9391715c42a3_20 false false false false false, check_9391715c42a3_20 false false false false true, check_9391715c42a3_20 true false false false false) =
    (false, true, true) := by decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文
第二十一条　生态环境部门应当做好泉域地下水水质动态监测工作。
有下列情形之一的，生态环境部门应当向行政审批服务管理部门提出停止审批该区域内的取水、排污许可等相关涉水申请的建议：
（一）重点污染物排放总量达到或者超过限制纳污总量控制指标的；
（二）水质未达到使用功能要求的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，生态环境部门应当向行政审批服务管理部门提出停止审批该区域内的取水、排污许可等相关涉水申请的建议：」
-/
def check_9391715c42a3_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9391715c42a3_21 (x1 x2 x3 : Bool) :
    check_9391715c42a3_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9391715c42a3_21, and_assoc]
example : (check_9391715c42a3_21 false false false, check_9391715c42a3_21 false false true, check_9391715c42a3_21 true false false) =
    (false, true, true) := by decide

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文
第三十一条　违反本条例规定，随意吐痰、便溺、扔烟蒂、倾倒污水或者丢弃垃圾，在建筑物的阳台外、窗外、屋顶、平台等空间堆放、吊挂危害安全物品的，由城市管理行政执法部门责令其纠正违法行为、采取补救措施，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e810d1c5a589_31 := inBand 5000 20000
theorem rule_e810d1c5a589_31 (fen : Nat) :
    check_e810d1c5a589_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e810d1c5a589_31 4999, check_e810d1c5a589_31 5000, check_e810d1c5a589_31 20000, check_e810d1c5a589_31 20001) =
    (false, true, true, false) := by decide

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文
第三十三条　违反本条例规定，观看文艺演出、体育比赛，影响他人或者影响演出、比赛正常进行的，由公安机关责令改正，可以并处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_e810d1c5a589_33 := inBand 5000 50000
theorem rule_e810d1c5a589_33 (fen : Nat) :
    check_e810d1c5a589_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_e810d1c5a589_33 4999, check_e810d1c5a589_33 5000, check_e810d1c5a589_33 50000, check_e810d1c5a589_33 50001) =
    (false, true, true, false) := by decide

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文
第三十七条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_e810d1c5a589_37 := reached 20181001
theorem rule_e810d1c5a589_37 (d : Nat) (h : check_e810d1c5a589_37 d) (later : Nat) (le : d ≤ later) :
    check_e810d1c5a589_37 later := reached_later h le
example : ¬ check_e810d1c5a589_37 20180930 ∧ check_e810d1c5a589_37 20181001 := by
  unfold check_e810d1c5a589_37 reached
  decide

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文
第三十条　有下列情形之一的，公安机关交通管理部门经过评估后，应当调整或者撤除道路临时停车泊位，并向社会公告：
（一）道路交通状况发生变化，道路临时停车泊位影响行人、车辆正常通行；
（二）道路周边停车场已经能够满足车辆停放需求；
（三）因城市基础设施或者其他公共设施建设需要；
（四）其他需要调整或者撤除的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门经过评估后，应当调整或者撤除道路临时停车泊位，并向社会公告：」
-/
def check_75f9b2eea2da_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_75f9b2eea2da_30 (x1 x2 x3 x4 : Bool) :
    check_75f9b2eea2da_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_75f9b2eea2da_30, and_assoc]
example : (check_75f9b2eea2da_30 false false false false, check_75f9b2eea2da_30 false false false true, check_75f9b2eea2da_30 true false false false) =
    (false, true, true) := by decide

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文
第四十一条　违反本条例第二十一条第二款规定，擅自设置或者撤除道路临时停车泊位的，由公安机关交通管理部门责令限期改正，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_75f9b2eea2da_41 := inBand 20000 200000
theorem rule_75f9b2eea2da_41 (fen : Nat) :
    check_75f9b2eea2da_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_75f9b2eea2da_41 19999, check_75f9b2eea2da_41 20000, check_75f9b2eea2da_41 200000, check_75f9b2eea2da_41 200001) =
    (false, true, true, false) := by decide

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文
第四十三条　违反本条例第二十七条规定，停车场经营管理者未按照规定向停车管理主管部门备案的，由停车管理主管部门责令限期改正；逾期未改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_75f9b2eea2da_43 := inBand 200000 500000
theorem rule_75f9b2eea2da_43 (fen : Nat) :
    check_75f9b2eea2da_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_75f9b2eea2da_43 199999, check_75f9b2eea2da_43 200000, check_75f9b2eea2da_43 500000, check_75f9b2eea2da_43 500001) =
    (false, true, true, false) := by decide

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文
第四十四条　违反本条例第三十九条规定，在道路临时停车泊位上设置地桩、地锁等障碍或者以其他方式阻碍、影响道路临时停车泊位使用的，由公安机关交通管理部门责令限期改正；逾期未改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_75f9b2eea2da_44 := inBand 50000 100000
theorem rule_75f9b2eea2da_44 (fen : Nat) :
    check_75f9b2eea2da_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_75f9b2eea2da_44 49999, check_75f9b2eea2da_44 50000, check_75f9b2eea2da_44 100000, check_75f9b2eea2da_44 100001) =
    (false, true, true, false) := by decide

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文
第十八条　农村村民申请宅基地时有下列情形之一的，不予批准：
（一）不符合国土空间规划和村庄规划；
（二）将原有宅基地上建筑物出卖、出租、赠与或者改为经营场所等非生活居住用途后，再申请宅基地建房；
（三）原有宅基地面积能够满足分户需要；
（四）原有宅基地已享受征地拆迁补偿或者安置；
（五）所申请的宅基地存在权属争议；
（六）其他依法不予批准的情形。
任一情形 · 「农村村民申请宅基地时有下列情形之一的，不予批准：」
-/
def check_f1fafba5e8d3_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f1fafba5e8d3_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f1fafba5e8d3_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f1fafba5e8d3_18, and_assoc]
example : (check_f1fafba5e8d3_18 false false false false false false, check_f1fafba5e8d3_18 false false false false false true, check_f1fafba5e8d3_18 true false false false false false) =
    (false, true, true) := by decide

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文
第四十条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_f1fafba5e8d3_40 := reached 20200101
theorem rule_f1fafba5e8d3_40 (d : Nat) (h : check_f1fafba5e8d3_40 d) (later : Nat) (le : d ≤ later) :
    check_f1fafba5e8d3_40 later := reached_later h le
example : ¬ check_f1fafba5e8d3_40 20191231 ∧ check_f1fafba5e8d3_40 20200101 := by
  unfold check_f1fafba5e8d3_40 reached
  decide

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文
第三十条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_2f93ba61a67d_30 := reached 20250501
theorem rule_2f93ba61a67d_30 (d : Nat) (h : check_2f93ba61a67d_30 d) (later : Nat) (le : d ≤ later) :
    check_2f93ba61a67d_30 later := reached_later h le
example : ¬ check_2f93ba61a67d_30 20250430 ∧ check_2f93ba61a67d_30 20250501 := by
  unfold check_2f93ba61a67d_30 reached
  decide

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文
第二十八条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_018d9e7c0ba6_28 := reached 20240501
theorem rule_018d9e7c0ba6_28 (d : Nat) (h : check_018d9e7c0ba6_28 d) (later : Nat) (le : d ≤ later) :
    check_018d9e7c0ba6_28 later := reached_later h le
example : ¬ check_018d9e7c0ba6_28 20240430 ∧ check_018d9e7c0ba6_28 20240501 := by
  unfold check_018d9e7c0ba6_28 reached
  decide

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文
第二十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_2b42f313ba9f_26 := reached 20240101
theorem rule_2b42f313ba9f_26 (d : Nat) (h : check_2b42f313ba9f_26 d) (later : Nat) (le : d ≤ later) :
    check_2b42f313ba9f_26 later := reached_later h le
example : ¬ check_2b42f313ba9f_26 20231231 ∧ check_2b42f313ba9f_26 20240101 := by
  unfold check_2b42f313ba9f_26 reached
  decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第十一条　符合业主大会成立条件的，该物业管理区域内的业主、建设单位、物业服务人可以依法向物业所在地街道办事处、乡（镇）人民政府提出成立业主大会的申请。
街道办事处、乡（镇）人民政府应当自收到申请之日起三十日内，组织、指导和协助业主成立首次业主大会会议筹备组。
筹备组由业主代表、建设单位、居（村）民委员会、街道办事处、乡（镇）人民政府等委派的代表组成。筹备组人数应当为七人以上单数，其中业主代表由街道办事处、乡（镇）人民政府组织业主推举产生，业主代表不得低于筹备组总人数的二分之一。筹备组组长由街道办事处、乡（镇）人民政府的代表担任。筹备组组成人员名单确定后，应当在物业管理区域内显著位置公告，公告时间不少于七日。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_c1de956f4ed7_11 := remaining .day 30
theorem rule_c1de956f4ed7_11 (used : Nat) :
    (∃ r : Int, check_c1de956f4ed7_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c1de956f4ed7_11 .day 29, check_c1de956f4ed7_11 .day 30, check_c1de956f4ed7_11 .day 31, check_c1de956f4ed7_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第十二条　筹备组应当自成立之日起三十日内完成下列筹备工作，并组织业主召开首次业主大会：
（一）确定首次业主大会会议召开的时间、地点、内容和形式；
（二）确认业主身份和投票权；
（三）拟定管理规约、业主大会议事规则等草案；
（四）拟定业主委员会委员及候补委员的候选人条件和选举办法；
（五）确定首次业主大会会议的召开方案、表决议案；
（六）召开首次业主大会会议的其他筹备工作。
前款规定应当在首次业主大会会议召开十五日前在物业管理区域内显著位置公告，公告时间不少于七日。业主对公告内容有异议的，应当在公告期内以书面形式向筹备组提出意见，筹备组应当在收到书面意见之日起七日内决定是否采纳并书面答复。
首次业主大会应当通过管理规约、业主大会议事规则、业主委员会选举办法，选举产生业主委员会委员及候补委员。业主委员会成立后，筹备组自动解散。
日数余量 · 「自成立之日起三十日内」
-/
def check_c1de956f4ed7_12 := remaining .day 30
theorem rule_c1de956f4ed7_12 (used : Nat) :
    (∃ r : Int, check_c1de956f4ed7_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c1de956f4ed7_12 .day 29, check_c1de956f4ed7_12 .day 30, check_c1de956f4ed7_12 .day 31, check_c1de956f4ed7_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第二十条　业主委员会委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理服务活动中形成的文件资料；
（三）拒绝、拖延提供物业管理服务有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（六）将业主共有财产出售、出租、出借给他人或者设定担保等侵害业主共有财产权利；
（七）索取、非法收受建设单位、物业服务人或者有利害关系业主提供的利益或者报酬；
（八）泄露业主资料或者将业主资料用于与物业管理服务无关的活动；
（九）组织、煽动业主进行违法活动；
（十）其他损害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会委员违反前款规定的，经业主委员会会议决定暂停其委员资格，同时提请业主大会会议决定终止其委员资格，并在物业管理服务区域内显著位置公告。
业主委员会委员资格在任期内提前终止的，应当在终止之日起三日内向本届业主委员会移交由其保管的印章、有关凭证、档案等资料及财物。
日数余量 · 「三日内」
-/
def check_c1de956f4ed7_20 := remaining .day 3
theorem rule_c1de956f4ed7_20 (used : Nat) :
    (∃ r : Int, check_c1de956f4ed7_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c1de956f4ed7_20 .day 2, check_c1de956f4ed7_20 .day 3, check_c1de956f4ed7_20 .day 4, check_c1de956f4ed7_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第二十一条　业主委员会任期届满九十日前，应当召开业主大会会议进行换届选举；未按照规定进行新一届业主委员会选举的，业主委员会应当书面报告街道办事处、乡（镇）人民政府。
街道办事处、乡（镇）人民政府应当在接到报告后三十日内组建换届小组，由换届小组组织召开业主大会会议，在换届小组成立之日起九十日内选举产生新一届业主委员会。
日数余量 · 「三十日内」
-/
def check_c1de956f4ed7_21 := remaining .day 30
theorem rule_c1de956f4ed7_21 (used : Nat) :
    (∃ r : Int, check_c1de956f4ed7_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c1de956f4ed7_21 .day 29, check_c1de956f4ed7_21 .day 30, check_c1de956f4ed7_21 .day 31, check_c1de956f4ed7_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第二十二条　物业管理区域有下列情形之一的，可以由物业管理委员会临时代替业主委员会开展工作：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件但未成立，经街道办事处、乡（镇）人民政府组织、指导两次仍不能成立；
（三）未能选举产生业主委员会或者业主委员会出现任期届满、集体辞职等情形，需要重新选举，经街道办事处、乡（镇）人民政府组织、指导两次仍不能选举产生新的业主委员会。
任一情形 · 「物业管理区域有下列情形之一的，可以由物业管理委员会临时代替业主委员会开展工作：」
-/
def check_c1de956f4ed7_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c1de956f4ed7_22 (x1 x2 x3 : Bool) :
    check_c1de956f4ed7_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c1de956f4ed7_22, and_assoc]
example : (check_c1de956f4ed7_22 false false false, check_c1de956f4ed7_22 false false true, check_c1de956f4ed7_22 true false false) =
    (false, true, true) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第二十六条　业主大会选举产生新一届业主委员会之日起十日内，上一届业主委员会应当将其保管的印章、有关凭证、档案等资料以及其他属于全体业主共有的财物，移交给新一届业主委员会，并完成交接工作。
物业管理委员会自业主委员会选举产生之日起停止行使业主大会、业主委员会职责，并应当在七日内向业主委员会移交相关资料和财物。
日数余量 · 「十日内」
-/
def check_c1de956f4ed7_26 := remaining .day 10
theorem rule_c1de956f4ed7_26 (used : Nat) :
    (∃ r : Int, check_c1de956f4ed7_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c1de956f4ed7_26 .day 9, check_c1de956f4ed7_26 .day 10, check_c1de956f4ed7_26 .day 11, check_c1de956f4ed7_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第二十九条　住宅物业的建设单位应当通过招投标的方式选聘前期物业服务人，签订前期物业服务合同。合同期限届满前，业主委员会或者业主与新物业服务人订立的物业服务合同生效的，前期物业服务合同终止。
投标人少于三个或者住宅规模小于三万平方米的，经物业所在地县（市、区）住房和城乡建设主管部门批准，可以采用协议方式选聘物业服务人。
住宅物业的建设单位应当自签订前期物业服务合同之日起三十日内，将前期物业服务合同、临时管理规约等资料向县（市、区）住房和城乡建设主管部门报备登记。
日数余量 · 「自签订前期物业服务合同之日起三十日内」
-/
def check_c1de956f4ed7_29 := remaining .day 30
theorem rule_c1de956f4ed7_29 (used : Nat) :
    (∃ r : Int, check_c1de956f4ed7_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c1de956f4ed7_29 .day 29, check_c1de956f4ed7_29 .day 30, check_c1de956f4ed7_29 .day 31, check_c1de956f4ed7_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第三十条　建设单位应当依法与前期物业服务人对住宅共用部位、共用设施设备进行查验，并向前期物业服务人移交物业管理所必需的材料。街道办事处、乡（镇）人民政府可以派代表参加承接查验。
承接查验后，建设单位应当与前期物业服务人签订承接查验协议，并向业主公布承接查验的结果。对于承接查验发现的问题，建设单位应当在签订承接查验协议之日起三十日内予以整改。
前期物业服务人应当自承接查验完成之日起三十日内，依法向县、（市、区）住房和城乡建设主管部门备案承接查验相关资料。
日数余量 · 「自承接查验完成之日起三十日内」
-/
def check_c1de956f4ed7_30 := remaining .day 30
theorem rule_c1de956f4ed7_30 (used : Nat) :
    (∃ r : Int, check_c1de956f4ed7_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c1de956f4ed7_30 .day 29, check_c1de956f4ed7_30 .day 30, check_c1de956f4ed7_30 .day 31, check_c1de956f4ed7_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第三十二条　选聘物业服务人前，业主委员会应当组织召开业主大会会议，对选聘方式、合同期限以及合同内容等进行表决。未经业主大会同意，业主委员会不得擅自选聘、解聘物业服务人。
业主委员会应当在物业服务合同期限届满九十日前组织召开业主大会会议，对是否续聘物业服务人进行表决。双方续约的，应当重新签订物业服务合同。
物业服务合同签订或者变更之日起三十日内，物业服务人应当将物业服务合同向街道办事处、乡（镇）人民政府、县（市、区）住房和城乡建设主管部门报备登记。
日数余量 · 「三十日内」
-/
def check_c1de956f4ed7_32 := remaining .day 30
theorem rule_c1de956f4ed7_32 (used : Nat) :
    (∃ r : Int, check_c1de956f4ed7_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c1de956f4ed7_32 .day 29, check_c1de956f4ed7_32 .day 30, check_c1de956f4ed7_32 .day 31, check_c1de956f4ed7_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第三十五条　物业服务人不得有下列行为：
（一）将物业管理服务区域内的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（二）擅自改变共用部位、共用设施设备用途或者利用其进行经营；
（三）擅自拆除、停用消防设施、器材；
（四）擅自将依法配建平时用作停车及其他用途的人防工程出售、赠与；
（五）强行向业主指定特定服务企业或者推销商品；
（六）未按照服务合同约定，擅自退出物业管理服务区域，或者物业服务合同终止后，拒不移交相关资料资产；
（七）强制业主、物业使用人通过提供人脸、指纹等生物信息方式进入物业管理区域；
（八）擅自泄露业主信息或者将其用于与物业管理服务无关的活动；
（九）违反法律、法规规定的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_c1de956f4ed7_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c1de956f4ed7_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c1de956f4ed7_35 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c1de956f4ed7_35, and_assoc]
example : (check_c1de956f4ed7_35 false false false false false false false false false, check_c1de956f4ed7_35 false false false false false false false false true, check_c1de956f4ed7_35 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第四十三条　物业管理区域内禁止下列行为：
（一）损坏房屋承重结构、主体结构，将卫生间改在下层住户客厅、厨房、卧室、书房的上方，下挖建筑物内底层地面，擅自改变门窗位置等行为；
（二）擅自占用物业共用部位、共用设施设备进行经营；
（三）违法搭建建筑物、构筑物，破坏或者擅自改变房屋外观等违反规划规定的行为；
（四）擅自拆改供水、排水、燃气、供暖等管线；
（五）违反规定饲养动物；
（六）从建筑物中抛掷物品和任意弃置垃圾；
（七）制造超标噪音，制造震动、异响等干扰他人正常工作、生活；
（八）侵占绿地、毁坏绿化植物和绿化设施；
（九）擅自改变人防工程主体结构和平时使用功能，拆除、损坏人防工程设施设备等违反人防法律、法规的行为；
（十）擅自通过设置地锁、石墩、栅栏等障碍物、违规停放车辆和乱堆乱放杂物等方式，占用、堵塞、封闭消防通道、疏散通道等共用部位，或者损坏消防设施等共用设施设备；
（十一）法律、法规、规章和临时管理规约、管理规约禁止的其他行为。
禁止行为 · 「物业管理区域内禁止下列行为：」
-/
def check_c1de956f4ed7_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_c1de956f4ed7_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_c1de956f4ed7_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_c1de956f4ed7_43, and_assoc]
example : (check_c1de956f4ed7_43 false false false false false false false false false false false, check_c1de956f4ed7_43 false false false false false false false false false false true, check_c1de956f4ed7_43 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第五十八条　违反本条例第三十四条的规定，物业服务人未公示相关内容的，由市、县（市、区）人民政府确定的物业管理执法部门给予警告，并责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c1de956f4ed7_58 := inBand 100000 500000
theorem rule_c1de956f4ed7_58 (fen : Nat) :
    check_c1de956f4ed7_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c1de956f4ed7_58 99999, check_c1de956f4ed7_58 100000, check_c1de956f4ed7_58 500000, check_c1de956f4ed7_58 500001) =
    (false, true, true, false) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第五十九条　违反本条例第三十七条的规定，物业服务人采取停止或者以限时、限量等方式变相停止供水、供电、供气、供热和限制人员、车辆进出等方式催交物业服务费的，由市、县（市、区）人民政府确定的物业管理执法部门给予警告，并责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_c1de956f4ed7_59 := inBand 200000 1000000
theorem rule_c1de956f4ed7_59 (fen : Nat) :
    check_c1de956f4ed7_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c1de956f4ed7_59 199999, check_c1de956f4ed7_59 200000, check_c1de956f4ed7_59 1000000, check_c1de956f4ed7_59 1000001) =
    (false, true, true, false) := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第五十三条　生活垃圾分类投放管理责任人有下列行为之一，由市、县（市、区）人民政府确定的生活垃圾分类管理部门责令改正；拒不改正的，处以罚款:
（一）未建立日常管理制度或者未明确生活垃圾投放时间、投放地点的；
（二）未按照规定配置生活垃圾分类收集容器的；
（三）未在责任范围内尽到生活垃圾分类投放的监督职责，导致生活垃圾投放工作严重混乱的；
（四）未保持生活垃圾分类收集容器完好或者未及时清洗、消毒杀菌的；
（五）未将分类生活垃圾交由符合要求的单位收集、运输，并与其签订生活垃圾收集运输服务合同的。
有前款第一项行为，处五百元以上一千元以下罚款；有前款第二项、第三项行为之一，处一千元以上五千元以下罚款；有前款第四项行为，处一千元以上三千元以下罚款；有前款第五项行为，处三千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f9da8cd4ec11_53 := inBand 50000 100000
theorem rule_f9da8cd4ec11_53 (fen : Nat) :
    check_f9da8cd4ec11_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f9da8cd4ec11_53 49999, check_f9da8cd4ec11_53 50000, check_f9da8cd4ec11_53 100000, check_f9da8cd4ec11_53 100001) =
    (false, true, true, false) := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第五十四条　生活垃圾投放单位和个人未将生活垃圾分类投放到指定的收集点或者收集容器内的，生活垃圾分类投放管理责任人应当及时劝阻；不听劝阻的，由市、县（市、区）人民政府确定的生活垃圾分类管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_f9da8cd4ec11_54 := inBand 5000000 50000000
theorem rule_f9da8cd4ec11_54 (fen : Nat) :
    check_f9da8cd4ec11_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f9da8cd4ec11_54 4999999, check_f9da8cd4ec11_54 5000000, check_f9da8cd4ec11_54 50000000, check_f9da8cd4ec11_54 50000001) =
    (false, true, true, false) := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第五十五条　生活垃圾收集、运输单位有下列行为之一，由市、县（市、区）人民政府确定的生活垃圾分类管理部门责令改正，处以罚款：
（一）未使用符合国家规定和本市生活垃圾类别标志、标识的密闭化车辆的；
（二）未按规定的时间、地点、路线，将生活垃圾分类收集、运输至指定场所的；
（三）将分类交付的生活垃圾混收混运的；
（四）未按规定如实记录收集的生活垃圾类别、数量和运输去向的。
有前款第一项、第二项、第三项行为之一，处五千元以上三万元以下罚款；有前款第四项行为，处五千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_f9da8cd4ec11_55 := inBand 500000 3000000
theorem rule_f9da8cd4ec11_55 (fen : Nat) :
    check_f9da8cd4ec11_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_f9da8cd4ec11_55 499999, check_f9da8cd4ec11_55 500000, check_f9da8cd4ec11_55 3000000, check_f9da8cd4ec11_55 3000001) =
    (false, true, true, false) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第十四条　电动车所有人应当自车辆购置之日起三十日内，向居住地所在辖区公安机关交通管理部门申请注册登记，现场交验车辆，并提交下列材料：
（一）所有人的身份证明；
（二）购车发票等车辆来历证明；
（三）整车出厂合格证明；
（四）法律法规规定应当提交的其他证明、凭证。
日数余量 · 「自车辆购置之日起三十日内」
-/
def check_148d9875ddd9_14 := remaining .day 30
theorem rule_148d9875ddd9_14 (used : Nat) :
    (∃ r : Int, check_148d9875ddd9_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_148d9875ddd9_14 .day 29, check_148d9875ddd9_14 .day 30, check_148d9875ddd9_14 .day 31, check_148d9875ddd9_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第十八条　已注册登记的电动车被盗、遗失、灭失以及因质量原因退车或者其他需要注销的情形，电动车所有人应当在三十日内向公安机关交通管理部门申请办理注销登记。
日数余量 · 「三十日内」
-/
def check_148d9875ddd9_18 := remaining .day 30
theorem rule_148d9875ddd9_18 (used : Nat) :
    (∃ r : Int, check_148d9875ddd9_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_148d9875ddd9_18 .day 29, check_148d9875ddd9_18 .day 30, check_148d9875ddd9_18 .day 31, check_148d9875ddd9_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第二十二条　电动车驾驶人应当符合下列条件：
（一）驾驶电动自行车的，应当年满16周岁；
（二）驾驶电动普通摩托车、电动轻便摩托车、电动三轮汽车、四轮低速电动汽车的，应当取得相应准驾车型的机动车驾驶证。
全部条件 · 「电动车驾驶人应当符合下列条件：」
-/
def check_148d9875ddd9_22 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_148d9875ddd9_22 (x1 x2 : Bool) :
    check_148d9875ddd9_22 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_148d9875ddd9_22]
example : (check_148d9875ddd9_22 true true, check_148d9875ddd9_22 true false, check_148d9875ddd9_22 false true) =
    (true, false, false) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第四十二条　电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处二十元罚款：
（一）不按照交通信号规定通行，不服从交通警察指挥或者交通协管员引导；
（二）在路段上横过机动车道，不下车推行；
（三）驾驶时手中持物、单手扶持行驶或者浏览电子设备等影响安全驾驶的行为；
（四）擅自拼装，改装，加装车箱、棚架和遮雨蓬等影响行驶安全；
（五）违反规定载人、载物；
（六）不按规定停放。
任一情形 · 「电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处二十元罚款：」
-/
def check_148d9875ddd9_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_148d9875ddd9_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_148d9875ddd9_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_148d9875ddd9_42, and_assoc]
example : (check_148d9875ddd9_42 false false false false false false, check_148d9875ddd9_42 false false false false false true, check_148d9875ddd9_42 true false false false false false) =
    (false, true, true) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第四十三条　电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处三十元罚款：
（一）有非机动车道不在非机动车道行驶或者没有非机动车道不靠车行道右侧行驶；
（二）驾驶时牵引动物或者牵引车辆；
（三）违反规定进入专用车道行驶；
（四）驾驶时扶身并行或者互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全行为。
任一情形 · 「电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处三十元罚款：」
-/
def check_148d9875ddd9_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_148d9875ddd9_43 (x1 x2 x3 x4 : Bool) :
    check_148d9875ddd9_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_148d9875ddd9_43, and_assoc]
example : (check_148d9875ddd9_43 false false false false, check_148d9875ddd9_43 false false false true, check_148d9875ddd9_43 true false false false) =
    (false, true, true) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第四十六条　互联网租赁电动车停放影响行人和车辆正常通行的，公安机关交通管理部门应当责令互联网租赁电动车经营企业限期整改；规定期限内整改不到位的，公安机关交通管理部门可以将违法停放的电动车搬离、拖移现场，并对经营企业处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_148d9875ddd9_46 := inBand 200000 500000
theorem rule_148d9875ddd9_46 (fen : Nat) :
    check_148d9875ddd9_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_148d9875ddd9_46 199999, check_148d9875ddd9_46 200000, check_148d9875ddd9_46 500000, check_148d9875ddd9_46 500001) =
    (false, true, true, false) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第五十条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_148d9875ddd9_50 := reached 20201201
theorem rule_148d9875ddd9_50 (d : Nat) (h : check_148d9875ddd9_50 d) (later : Nat) (le : d ≤ later) :
    check_148d9875ddd9_50 later := reached_later h le
example : ¬ check_148d9875ddd9_50 20201130 ∧ check_148d9875ddd9_50 20201201 := by
  unfold check_148d9875ddd9_50 reached
  decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第二十七条　实施电梯安装、改造或者重大维修的施工单位应当在电梯交付使用前，向检验机构申请监督检验；电梯使用单位应当在安全检验标志所标注的下次检验日期届满前三十日内，向检验机构提出定期检验申请。电梯检验机构应当自受理申请之日起五个工作日内安排检验，并在检验后十个工作日内出具检验报告。
电梯检验机构应当在出具检验报告十个工作日内，将检验结果报送市市场监督管理部门。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_902c95b2f951_27 := remaining .workday 5
theorem rule_902c95b2f951_27 (used : Nat) :
    (∃ r : Int, check_902c95b2f951_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_902c95b2f951_27 .workday 4, check_902c95b2f951_27 .workday 5, check_902c95b2f951_27 .workday 6, check_902c95b2f951_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第二十八条　电梯使用单位对电梯检验结果有异议的，可以在收到电梯检验报告之日起十五个工作日内以书面形式向电梯检验机构提出，电梯检验机构应当在十五个工作日内向电梯使用单位作出书面答复。
电梯使用单位对电梯检验机构的书面答复有异议的，可以自收到书面答复之日起十五个工作日内，以书面形式向市市场监督管理部门提出，市市场监督管理部门应当在十日内组织复检并作出书面答复。
工作日数余量 · 「自收到书面答复之日起十五个工作日内」
-/
def check_902c95b2f951_28 := remaining .workday 15
theorem rule_902c95b2f951_28 (used : Nat) :
    (∃ r : Int, check_902c95b2f951_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_902c95b2f951_28 .workday 14, check_902c95b2f951_28 .workday 15, check_902c95b2f951_28 .workday 16, check_902c95b2f951_28 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第三十六条　违反本条例规定，电梯使用单位未确保电梯运行监测装置和紧急报警装置正常使用的，由市场监督管理部门责令停用电梯，限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_902c95b2f951_36 := inBand 1000000 3000000
theorem rule_902c95b2f951_36 (fen : Nat) :
    check_902c95b2f951_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_902c95b2f951_36 999999, check_902c95b2f951_36 1000000, check_902c95b2f951_36 3000000, check_902c95b2f951_36 3000001) =
    (false, true, true, false) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第三十七条　违反本条例规定，用乘客电梯运载电动自行车、电动摩托车或者其蓄电池，拒不听从劝阻、制止的，由消防救援机构处以二百元以上一千元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人人身、财产损害的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_902c95b2f951_37 := inBand 20000 100000
theorem rule_902c95b2f951_37 (fen : Nat) :
    check_902c95b2f951_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_902c95b2f951_37 19999, check_902c95b2f951_37 20000, check_902c95b2f951_37 100000, check_902c95b2f951_37 100001) =
    (false, true, true, false) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第三十八条　违反本条例规定，电梯维护保养单位采用更改软件程序、变动硬件设施、设置不公开的使用密码等手段设置技术障碍影响电梯安全运行的，由市场监督管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_902c95b2f951_38 := inBand 1000000 10000000
theorem rule_902c95b2f951_38 (fen : Nat) :
    check_902c95b2f951_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_902c95b2f951_38 999999, check_902c95b2f951_38 1000000, check_902c95b2f951_38 10000000, check_902c95b2f951_38 10000001) =
    (false, true, true, false) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第三十九条　违反本条例规定，电梯检验、检测机构及其检验、检测人员发现电梯存在严重事故隐患，未立即书面告知电梯使用单位和维保单位采取相应措施，同时向电梯所在地市场监督管理部门报告的，由市场监督管理部门责令改正，对机构处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款；情节严重的，吊销机构资质和有关人员的资格。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_902c95b2f951_39 := inBand 5000000 20000000
theorem rule_902c95b2f951_39 (fen : Nat) :
    check_902c95b2f951_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_902c95b2f951_39 4999999, check_902c95b2f951_39 5000000, check_902c95b2f951_39 20000000, check_902c95b2f951_39 20000001) =
    (false, true, true, false) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第四十条　违反本条例规定，有下列行为之一的，由市场监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得：
（一）受委托的单位转委托或者变相转委托电梯安装、改造、修理业务；
（二）未经电梯使用单位书面同意，电梯维护保养单位将其承揽的业务转包或者分包。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_902c95b2f951_40 := inBand 1000000 10000000
theorem rule_902c95b2f951_40 (fen : Nat) :
    check_902c95b2f951_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_902c95b2f951_40 999999, check_902c95b2f951_40 1000000, check_902c95b2f951_40 10000000, check_902c95b2f951_40 10000001) =
    (false, true, true, false) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第四十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_902c95b2f951_42 := reached 20240501
theorem rule_902c95b2f951_42 (d : Nat) (h : check_902c95b2f951_42 d) (later : Nat) (le : d ≤ later) :
    check_902c95b2f951_42 later := reached_later h le
example : ¬ check_902c95b2f951_42 20240430 ∧ check_902c95b2f951_42 20240501 := by
  unfold check_902c95b2f951_42 reached
  decide

end LocalLaw.Supplement
