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

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文
第二十九条　违反本条例第十七条第三项规定，在遗址保护范围内种植危害遗址安全的深根系植物的，由文物主管部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_249386732b22_29 := inBand 20000 200000
theorem rule_249386732b22_29 (fen : Nat) :
    check_249386732b22_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_249386732b22_29 19999, check_249386732b22_29 20000, check_249386732b22_29 200000, check_249386732b22_29 200001) =
    (false, true, true, false) := by decide

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文
第三十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_249386732b22_32 := reached 20240101
theorem rule_249386732b22_32 (d : Nat) (h : check_249386732b22_32 d) (later : Nat) (le : d ≤ later) :
    check_249386732b22_32 later := reached_later h le
example : ¬ check_249386732b22_32 20231231 ∧ check_249386732b22_32 20240101 := by
  unfold check_249386732b22_32 reached
  decide

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文
第十七条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用传统村落保护发展规划确定保留的园林绿地、林地、湿地等；
（三）擅自拆除、迁建传统建筑或者拆卸传统建筑构件；
（四）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（五）未依法取得规划许可证或者未按照规划许可证的规定进行建设；
（六）在传统建筑上刻划、涂污、张贴广告等影响传统建筑保护的行为；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_f9f1e2a64f0d_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f9f1e2a64f0d_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f9f1e2a64f0d_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f9f1e2a64f0d_17, and_assoc]
example : (check_f9f1e2a64f0d_17 false false false false false false false, check_f9f1e2a64f0d_17 false false false false false false true, check_f9f1e2a64f0d_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文
第二十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_f9f1e2a64f0d_26 := reached 20260101
theorem rule_f9f1e2a64f0d_26 (d : Nat) (h : check_f9f1e2a64f0d_26 d) (later : Nat) (le : d ≤ later) :
    check_f9f1e2a64f0d_26 later := reached_later h le
example : ¬ check_f9f1e2a64f0d_26 20251231 ∧ check_f9f1e2a64f0d_26 20260101 := by
  unfold check_f9f1e2a64f0d_26 reached
  decide

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文
第十条　市、县（市）、区人民政府古树名木主管部门应当按照国家有关规定每十年组织开展一次古树名木资源普查，按照一树一档要求，建立图文档案和电子信息数据库。在普查间隔期内，加强补充调查，做好日常监测，实行动态管理。
鼓励单位和个人向古树名木主管部门报告未经认定登记的古树名木信息。古树名木主管部门应当在五个工作日内进行现场查验，并将查验结果反馈报告人。
工作日数余量 · 「五个工作日内」
-/
def check_14725648f1b8_10 := remaining .workday 5
theorem rule_14725648f1b8_10 (used : Nat) :
    (∃ r : Int, check_14725648f1b8_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_14725648f1b8_10 .workday 4, check_14725648f1b8_10 .workday 5, check_14725648f1b8_10 .workday 6, check_14725648f1b8_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文
第二十六条　有本条例第二十一条第二项、第三项规定行为之一的，由县（市）、区人民政府古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处三千元以上一万元以下罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处一万元以上十万元以下的罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_14725648f1b8_26 := inBand 300000 1000000
theorem rule_14725648f1b8_26 (fen : Nat) :
    check_14725648f1b8_26 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_14725648f1b8_26 299999, check_14725648f1b8_26 300000, check_14725648f1b8_26 1000000, check_14725648f1b8_26 1000001) =
    (false, true, true, false) := by decide

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文
第三十六条　任何单位和个人应当自觉维护城市环境卫生，禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；乱丢烟蒂、果皮、纸屑、废电池等固体废物；
（二）乱倒垃圾、污水、粪便，乱扔动物尸体；
（三）向花坛、绿化带、窨井、雨水通道、湖泊、河道扫入或者倾倒废弃物；
（四）从室内向外抛洒垃圾；
（五）从车内向外抛洒物品；
（六）从船舶向水中抛弃垃圾、排放粪便；
（七）在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（八）张贴、喷涂、散发小广告；
（九）占用城市道路、公共场所冲洗车辆；
（十）挤占、堵塞用于收集、运输、中转和处置垃圾的作业场所或者通道；
（十一）其他影响环境卫生的行为。
禁止行为 · 「任何单位和个人应当自觉维护城市环境卫生，禁止下列影响公共场所环境卫生的行为：」
-/
def check_82213b7c4ea9_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_82213b7c4ea9_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_82213b7c4ea9_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_82213b7c4ea9_36, and_assoc]
example : (check_82213b7c4ea9_36 false false false false false false false false false false false, check_82213b7c4ea9_36 false false false false false false false false false false true, check_82213b7c4ea9_36 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文
第四十条　对违反本条例规定，有下列行为的，由环境卫生行政主管部门责令改正，逾期不改正的，按下列规定予以处罚：
（一）违反本条例第十八条规定的，对单位处以五千元以上五万元以下罚款，对个人处以二百元以下罚款；
（二）违反本条例第二十条、第二十八条规定的，处以一千元以上一万元以下罚款；
（三）违反本条例第三十一条、第三十六条第九项规定，非经营性的，处以五十元以上一百元以下罚款；经营性的，处以二百元以上两千元以下罚款；
（四）违反本条例第三十六条第一项规定随地吐痰、便溺的，处以十元以上五十元以下罚款；违反第十项规定的，处以五十元以上二百元以下以下罚款；
（五）违反本条例第二十七条规定的，由环境卫生主管部门责令改正，没收违法所得，对单位并处十万元以上一百万元以下罚款，对个人并处一百元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_82213b7c4ea9_40 := inBand 500000 5000000
theorem rule_82213b7c4ea9_40 (fen : Nat) :
    check_82213b7c4ea9_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_82213b7c4ea9_40 499999, check_82213b7c4ea9_40 500000, check_82213b7c4ea9_40 5000000, check_82213b7c4ea9_40 5000001) =
    (false, true, true, false) := by decide

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文
第四十一条　违反本条例第二十六条规定的，按照下列规定予以处罚：
（一）对单位实施违法行为的，由环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；
（二）对个人实施违法行为的，由环境卫生主管部门责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_82213b7c4ea9_41 := inBand 10000000 100000000
theorem rule_82213b7c4ea9_41 (fen : Nat) :
    check_82213b7c4ea9_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_82213b7c4ea9_41 9999999, check_82213b7c4ea9_41 10000000, check_82213b7c4ea9_41 100000000, check_82213b7c4ea9_41 100000001) =
    (false, true, true, false) := by decide

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文
第四十二条　对违反本条例规定，有下列行为的，由环境卫生行政主管部门责令其限期处理或者予以没收，拒不处理的，按下列规定予以处罚：
（一）违反本条例第三十五条第一款规定的，处以禽类每只十元以上五十元以下罚款，畜类每头五十元以上一百元以下罚款；违反第二款规定的，处以二十元以上一百元以下罚款；
（二）违反本条例第三十六条第八项规定的，每处处以十元以上五十元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_82213b7c4ea9_42 := inBand 5000 10000
theorem rule_82213b7c4ea9_42 (fen : Nat) :
    check_82213b7c4ea9_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_82213b7c4ea9_42 4999, check_82213b7c4ea9_42 5000, check_82213b7c4ea9_42 10000, check_82213b7c4ea9_42 10001) =
    (false, true, true, false) := by decide

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文
第四十三条　对违反本条例规定，有下列行为的，按下列规定予以处罚：
（一）违反本条例第二十二条第二款规定的，由环境卫生行政主管部门责令其赔偿损失，处以五百元以上五千元以下罚款。
（二）违反本条例第二十三条规定的，由环境卫生主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下罚款；对生活垃圾处置设施以外的其他环境卫生设施，处以三千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_82213b7c4ea9_43 := inBand 50000 500000
theorem rule_82213b7c4ea9_43 (fen : Nat) :
    check_82213b7c4ea9_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_82213b7c4ea9_43 49999, check_82213b7c4ea9_43 50000, check_82213b7c4ea9_43 500000, check_82213b7c4ea9_43 500001) =
    (false, true, true, false) := by decide

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文
第四十七条　违反本条例第三十八条第一款规定的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_6706978b09b5_47 := inBand 50000 500000
theorem rule_6706978b09b5_47 (fen : Nat) :
    check_6706978b09b5_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6706978b09b5_47 49999, check_6706978b09b5_47 50000, check_6706978b09b5_47 500000, check_6706978b09b5_47 500001) =
    (false, true, true, false) := by decide

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文
第三十九条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_5af196fa6a08_39 := reached 20250301
theorem rule_5af196fa6a08_39 (d : Nat) (h : check_5af196fa6a08_39 d) (later : Nat) (le : d ≤ later) :
    check_5af196fa6a08_39 later := reached_later h le
example : ¬ check_5af196fa6a08_39 20250228 ∧ check_5af196fa6a08_39 20250301 := by
  unfold check_5af196fa6a08_39 reached
  decide

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文
第三十二条　违反本条例第二十三条第二款规定的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处以三万元以上十万元以下的罚款，并可以依法实施代履行。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_1f33dbecf7bf_32 := inBand 3000000 10000000
theorem rule_1f33dbecf7bf_32 (fen : Nat) :
    check_1f33dbecf7bf_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1f33dbecf7bf_32 2999999, check_1f33dbecf7bf_32 3000000, check_1f33dbecf7bf_32 10000000, check_1f33dbecf7bf_32 10000001) =
    (false, true, true, false) := by decide

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文
第三十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_1f33dbecf7bf_35 := reached 20220101
theorem rule_1f33dbecf7bf_35 (d : Nat) (h : check_1f33dbecf7bf_35 d) (later : Nat) (le : d ≤ later) :
    check_1f33dbecf7bf_35 later := reached_later h le
example : ¬ check_1f33dbecf7bf_35 20211231 ∧ check_1f33dbecf7bf_35 20220101 := by
  unfold check_1f33dbecf7bf_35 reached
  decide

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文
第三十八条　违反本条例第十二条第二项规定，在道路（含人行道）范围内，由公安机关交通管理部门依法处罚；在城市公共空间或建筑退让区范围内，由城市管理部门责令车辆所有人或者使用人改正，挪移车辆；拒不改正的，处五十元罚款。
违反本条例第十二条第三项规定，影响城市市容超过七日的车辆，由城市管理部门责令车辆所有人或者使用人限期三日内改正，处五十元以上二百元以下罚款；逾期未改正的，由城市管理部门将车辆拖移至其他场所，并告知车辆所有人或者使用人申领。
公安机关交通管理部门、城市管理部门应当建立协调联络机制，在信息共享、联合执法、案件移送等方面加强协作。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_dfe6c882ef56_38 := inBand 5000 20000
theorem rule_dfe6c882ef56_38 (fen : Nat) :
    check_dfe6c882ef56_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_dfe6c882ef56_38 4999, check_dfe6c882ef56_38 5000, check_dfe6c882ef56_38 20000, check_dfe6c882ef56_38 20001) =
    (false, true, true, false) := by decide

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文
第三十九条　违反本条例第十七条第二项规定，依照《中华人民共和国治安管理处罚法》处罚。
违反第十七条第四项规定，由城市管理部门责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只。犬只伤害他人的，养犬人应当依法承担相应的法律责任。
违反第十七条第五项规定，未即时清理犬只在公共场所产生的粪便的，由城市管理部门处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_dfe6c882ef56_39 := inBand 50000 100000
theorem rule_dfe6c882ef56_39 (fen : Nat) :
    check_dfe6c882ef56_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_dfe6c882ef56_39 49999, check_dfe6c882ef56_39 50000, check_dfe6c882ef56_39 100000, check_dfe6c882ef56_39 100001) =
    (false, true, true, false) := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第十条　建设工程设计单位应当根据建筑物的使用功能，按照有关规定和安全技术规范及标准，结合安全舒适出行的需要，设计电梯井道、底坑、机房和层站等建筑结构，并提出电梯选型配置的意见。
施工图纸审查机构应当按照有关规定和安全技术规范及标准对电梯井道、底坑、机房和层站等建筑结构以及电梯选型配置进行审查。
建设单位应当依据审查意见，采购符合国家有关规定，与建筑结构、使用需求相适应，满足节能、消防、应急救援、医疗救护、无障碍通行等要求的电梯；建设单位应当会同通信运营企业实现电梯轿厢和井道、机房等地的移动通信信号有效覆盖。
建设工程竣工验收后三十日内，建设单位应当将电梯相关资料移交电梯使用单位。
日数余量 · 「三十日内」
-/
def check_15acfa3d6f96_10 := remaining .day 30
theorem rule_15acfa3d6f96_10 (used : Nat) :
    (∃ r : Int, check_15acfa3d6f96_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_15acfa3d6f96_10 .day 29, check_15acfa3d6f96_10 .day 30, check_15acfa3d6f96_10 .day 31, check_15acfa3d6f96_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第二十四条　违反本条例第十一条第一项规定、第十七条第一项规定的，由特种设备安全监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_15acfa3d6f96_24 := inBand 1000000 10000000
theorem rule_15acfa3d6f96_24 (fen : Nat) :
    check_15acfa3d6f96_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_15acfa3d6f96_24 999999, check_15acfa3d6f96_24 1000000, check_15acfa3d6f96_24 10000000, check_15acfa3d6f96_24 10000001) =
    (false, true, true, false) := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第二十五条　违反本条例第十一条第二项至第四项规定、第十六条第一项至第二项规定的，由特种设备安全监督管理部门责令限期改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_15acfa3d6f96_25 := inBand 200000 2000000
theorem rule_15acfa3d6f96_25 (fen : Nat) :
    check_15acfa3d6f96_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_15acfa3d6f96_25 199999, check_15acfa3d6f96_25 200000, check_15acfa3d6f96_25 2000000, check_15acfa3d6f96_25 2000001) =
    (false, true, true, false) := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第二十六条　违反本条例第十三条第一项至第三项规定的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_15acfa3d6f96_26 := inBand 200000 2000000
theorem rule_15acfa3d6f96_26 (fen : Nat) :
    check_15acfa3d6f96_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_15acfa3d6f96_26 199999, check_15acfa3d6f96_26 200000, check_15acfa3d6f96_26 2000000, check_15acfa3d6f96_26 2000001) =
    (false, true, true, false) := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第二十九条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_15acfa3d6f96_29 := reached 20241001
theorem rule_15acfa3d6f96_29 (d : Nat) (h : check_15acfa3d6f96_29 d) (later : Nat) (le : d ≤ later) :
    check_15acfa3d6f96_29 later := reached_later h le
example : ¬ check_15acfa3d6f96_29 20240930 ∧ check_15acfa3d6f96_29 20241001 := by
  unfold check_15acfa3d6f96_29 reached
  decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文
第十六条　在保护区内禁止下列行为：
（一）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙、养殖；
（二）开渠、打井、挖窑、挖塘、取土；
（三）倾倒、堆放、丢弃、抛撒、遗撒或者焚烧垃圾；排放污水或者有毒、有害气体；投放可能危害水体、水生生物的化学物品等；
（四）擅自建造建筑物、构筑物；
（五）围垦、填埋湿地；
（六）擅自捡拾鸟蛋；
（七）擅自引进、释放或者丢弃外来物种；
（八）其他破坏保护区生态环境的行为。
禁止行为 · 「在保护区内禁止下列行为：」
-/
def check_2667b19caf67_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2667b19caf67_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2667b19caf67_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2667b19caf67_16, and_assoc]
example : (check_2667b19caf67_16 false false false false false false false false, check_2667b19caf67_16 false false false false false false false true, check_2667b19caf67_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文
第十七条　除第十六条规定外，在重点保护区内还禁止下列行为：
（一）种植影响白天鹅起飞、降落、游动、觅食等栖息活动的高杆陆生植物和水生植物；
（二）划船、行船、垂钓、野炊、宿营；
（三）捡拾、采挖可作为白天鹅食物的野生植物、种子、果实；
（四）擅自放生；
（五）涂刷红色等容易惊吓白天鹅的鲜艳颜色；
（六）其他破坏重点保护区生态环境的行为。
禁止行为 · 「除第十六条规定外，在重点保护区内还禁止下列行为：」
-/
def check_2667b19caf67_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2667b19caf67_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2667b19caf67_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2667b19caf67_17, and_assoc]
example : (check_2667b19caf67_17 false false false false false false, check_2667b19caf67_17 false false false false false true, check_2667b19caf67_17 true false false false false false) =
    (false, true, true) := by decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文
第三十三条　违反本条例第十六条规定的，由县级以上林业行政主管部门或者相关部门责令其停止违法行为，并按照下列规定给予处罚：
（一）违反第一项规定的，没收违法所得，限期恢复原状或者采取其他补救措施；对白天鹅栖息地造成破坏的，处以一千元以上一万元以下罚款；
（二）违反第二项规定擅自在保护区开渠、打井、挖窑、挖塘等破坏白天鹅栖息地的，限期恢复原状，并处一万元以上五万元以下罚款；擅自取土的，处以每立方米二百元以上五百元以下罚款；
（三）违反第四项规定的，限期恢复原状或者采取补救措施，并处以二万元以上二十万元以下罚款；
（四）违反第五项规定的，限期恢复原状，并处每平方米五十元以上一百元以下罚款；
（五）违反第七项规定，未经批准，擅自引进外来物种的，由县级以上人民政府有关部门根据职责分工，没收引进的外来物种，并处五万元以上二十五万元以下的罚款。未经批准，擅自释放或者丢弃外来物种的，由县级以上人民政府有关部门根据职责分工，责令限期捕回、找回释放或者丢弃的外来物种，处一万元以上五万元以下的罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2667b19caf67_33 := inBand 100000 1000000
theorem rule_2667b19caf67_33 (fen : Nat) :
    check_2667b19caf67_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2667b19caf67_33 99999, check_2667b19caf67_33 100000, check_2667b19caf67_33 1000000, check_2667b19caf67_33 1000001) =
    (false, true, true, false) := by decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文
第三十四条　违反本条例第十七条规定的，由县级以上林业行政主管部门或者相关部门责令其停止违法行为，并按照下列规定给予处罚：
（一）违反第一项规定的，限期恢复原状，没收违法所得；
（二）违反第二项规定的，没收违法所得；拒不改正的，处以五百元罚款；对白天鹅栖息地造成破坏的，处以二千元以上二万元以下罚款；
（三）违反第三项规定的，没收违法所得，并处以实物价值三倍以上五倍以下罚款；
（四）违反第四项规定造成环境破坏的，处以五千元以上五万元以下罚款；
（五）违反第五项规定的，限期恢复原状，并处以每平方米五十元罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2667b19caf67_34 := inBand 200000 2000000
theorem rule_2667b19caf67_34 (fen : Nat) :
    check_2667b19caf67_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2667b19caf67_34 199999, check_2667b19caf67_34 200000, check_2667b19caf67_34 2000000, check_2667b19caf67_34 2000001) =
    (false, true, true, false) := by decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文
第三十五条　违反本条例第十八条规定的，由县级以上林业行政主管部门或者相关部门责令其停止违法行为，并按照下列规定给予处罚：
（一）违反第一项规定的，处以二千元罚款；
（二）违反第二项规定的，处以二百元以上一千元以下罚款；
（三）违反第三项规定的，处以一百元以上五百元以下罚款；
（四）违反第五项、第六项规定拒不改正的，处以二百元罚款；
（五）违反第七项规定拒不改正的，处以五十元罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2667b19caf67_35 := inBand 20000 100000
theorem rule_2667b19caf67_35 (fen : Nat) :
    check_2667b19caf67_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2667b19caf67_35 19999, check_2667b19caf67_35 20000, check_2667b19caf67_35 100000, check_2667b19caf67_35 100001) =
    (false, true, true, false) := by decide

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文
第三十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_481235dcac19_32 := reached 20230101
theorem rule_481235dcac19_32 (d : Nat) (h : check_481235dcac19_32 d) (later : Nat) (le : d ≤ later) :
    check_481235dcac19_32 later := reached_later h le
example : ¬ check_481235dcac19_32 20221231 ∧ check_481235dcac19_32 20230101 := by
  unfold check_481235dcac19_32 reached
  decide

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文
第二十三条　违反本条例第十一条第五项规定的，由小秦岭保护区管理机构责令停止违法行为，对个人处三百元以上三千元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_c3e40b26f7a9_23 := inBand 30000 300000
theorem rule_c3e40b26f7a9_23 (fen : Nat) :
    check_c3e40b26f7a9_23 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_c3e40b26f7a9_23 29999, check_c3e40b26f7a9_23 30000, check_c3e40b26f7a9_23 300000, check_c3e40b26f7a9_23 300001) =
    (false, true, true, false) := by decide

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文
第二十四条　违反本条例规定，有下列行为之一的，由小秦岭保护区管理机构责令改正，并可以根据不同情节处五百元以上五千元以下的罚款：
（一）擅自移动或者破坏小秦岭保护区界标和保护设施的；
（二）未经批准进入小秦岭保护区或者在小秦岭保护区内不服从小秦岭保护区管理机构管理的；
（三）经批准在小秦岭保护区内从事科学研究、教学实习和标本采集，不向小秦岭保护区管理机构提交活动成果副本的。
任一情形 · 「违反本条例规定，有下列行为之一的，由小秦岭保护区管理机构责令改正，并可以根据不同情节处五百元以上五千元以下的罚款：」
-/
def check_c3e40b26f7a9_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c3e40b26f7a9_24 (x1 x2 x3 : Bool) :
    check_c3e40b26f7a9_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c3e40b26f7a9_24, and_assoc]
example : (check_c3e40b26f7a9_24 false false false, check_c3e40b26f7a9_24 false false true, check_c3e40b26f7a9_24 true false false) =
    (false, true, true) := by decide

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文
第二十六条　小秦岭保护区管理机构违反有关规定，拒绝生态环境行政主管部门或者小秦岭保护区行政主管部门监督检查，或者在被检查时弄虚作假的，由县级以上人民政府生态环境行政主管部门或者小秦岭保护区行政主管部门给予一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_c3e40b26f7a9_26 := inBand 100000 300000
theorem rule_c3e40b26f7a9_26 (fen : Nat) :
    check_c3e40b26f7a9_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_c3e40b26f7a9_26 99999, check_c3e40b26f7a9_26 100000, check_c3e40b26f7a9_26 300000, check_c3e40b26f7a9_26 300001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
