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

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文
第十二条　在二级保护区内禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）向水体排放、倾倒垃圾及其他废弃物，或者在水体周边的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存可能造成水体污染的固体废物和其他污染物；
（四）采矿、采砂、采石、取土、爆破；
（五）设置屠宰厂（场）、畜禽养殖场、养殖小区；
（六）围水造田、造地；
（七）使用农药，滥用化肥；
（八）向水体丢弃动物尸体；
（九）在水体中清洗车辆；
（十）毒鱼、电鱼、炸鱼；
（十一）未按照规定采取措施从事网箱养殖、旅游等活动；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「在二级保护区内禁止下列行为：」
-/
def check_e06f906e2bcf_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_e06f906e2bcf_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_e06f906e2bcf_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_e06f906e2bcf_12, and_assoc]
example : (check_e06f906e2bcf_12 false false false false false false false false false false false false, check_e06f906e2bcf_12 false false false false false false false false false false false true, check_e06f906e2bcf_12 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文
第十三条　在一级保护区内除第十二条规定的禁止行为以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）在水体中清洗衣物、生活器具；
（三）从事网箱养殖、投饵养殖、餐饮、旅游、游泳、垂钓、放生、露营、野炊等活动；
（四）种植农作物，放养畜禽；
（五）建造陵园、墓地；
（六）水上训练以及其他水上体育、娱乐活动；
（七）非执行水环境保护公务的船舶、排筏等航行工具下水、停泊或者作业；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在一级保护区内除第十二条规定的禁止行为以外，还禁止下列行为：」
-/
def check_e06f906e2bcf_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e06f906e2bcf_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e06f906e2bcf_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e06f906e2bcf_13, and_assoc]
example : (check_e06f906e2bcf_13 false false false false false false false false, check_e06f906e2bcf_13 false false false false false false false true, check_e06f906e2bcf_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文
第四十三条　违反本条例第十二条规定，有下列行为之一的，由生态环境主管部门或者其派出机构按照下列规定处罚：
（一）向水体排放、倾倒垃圾及其他废弃物的，或者在水体周边的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存可能造成水体污染的固体废物和其他污染物的，责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（二）在水体中清洗装贮过油类、有毒有害污染物的车辆的，责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下的罚款；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担。在水体中清洗其他车辆的，责令停止违法行为，处一千元以上五千元以下的罚款；
（三）未按照规定采取措施从事网箱养殖、旅游等活动，造成水体污染的，责令停止违法行为，限期采取治理措施，消除污染，处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_e06f906e2bcf_43 := inBand 10000000 100000000
theorem rule_e06f906e2bcf_43 (fen : Nat) :
    check_e06f906e2bcf_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_e06f906e2bcf_43 9999999, check_e06f906e2bcf_43 10000000, check_e06f906e2bcf_43 100000000, check_e06f906e2bcf_43 100000001) =
    (false, true, true, false) := by decide

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文
第四十四条　违反本条例第十三条规定，有下列行为之一的，由生态环境主管部门或者其派出机构，按照下列规定处罚：
（一）从事网箱养殖、投饵养殖，设置餐饮服务项目或者组织进行旅游、垂钓、放生、露营、野炊或者其他可能污染水体的活动的，责令停止违法行为，处二万元以上十万元以下的罚款；
（二）个人在水体中清洗衣物、生活器具，临时搭棚、摆摊、设点经营或者进行游泳、垂钓、放生、露营、野炊或者其他可能污染水体的活动的，责令停止违法行为，可以处二百元以上五百元以下的罚款；
（三）种植农作物，放养畜禽的，责令停止违法行为，处五百元以上二千元以下的罚款；
（四）水上训练以及其他水上体育、娱乐活动的，责令停止违法行为，处二万元以上十万元以下的罚款。
非执行水环境保护公务的船舶、排筏等航行工具下水、停泊或者作业的，由水行政主管部门责令停止违法行为，处一千元以上五千元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_e06f906e2bcf_44 := inBand 20000 50000
theorem rule_e06f906e2bcf_44 (fen : Nat) :
    check_e06f906e2bcf_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_e06f906e2bcf_44 19999, check_e06f906e2bcf_44 20000, check_e06f906e2bcf_44 50000, check_e06f906e2bcf_44 50001) =
    (false, true, true, false) := by decide

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文
第四十六条　违反本条例第二十四条第二款规定，新种植速生桉的，由林业主管部门责令停止违法行为，限期恢复原状；逾期不恢复原状或者情节严重的，对个人处一千元以上五千元以下的罚款，对单位处一万元以上五万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_e06f906e2bcf_46 := inBand 100000 500000
theorem rule_e06f906e2bcf_46 (fen : Nat) :
    check_e06f906e2bcf_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e06f906e2bcf_46 99999, check_e06f906e2bcf_46 100000, check_e06f906e2bcf_46 500000, check_e06f906e2bcf_46 500001) =
    (false, true, true, false) := by decide

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文
第三十三条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_cd641ea89486_33 := reached 20180901
theorem rule_cd641ea89486_33 (d : Nat) (h : check_cd641ea89486_33 d) (later : Nat) (le : d ≤ later) :
    check_cd641ea89486_33 later := reached_later h le
example : ¬ check_cd641ea89486_33 20180831 ∧ check_cd641ea89486_33 20180901 := by
  unfold check_cd641ea89486_33 reached
  decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文
第四十条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_2653133ec44d_40 := remaining .day 15
theorem rule_2653133ec44d_40 (used : Nat) :
    (∃ r : Int, check_2653133ec44d_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2653133ec44d_40 .day 14, check_2653133ec44d_40 .day 15, check_2653133ec44d_40 .day 16, check_2653133ec44d_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文
第四十五条　专门委员会、常务委员会工作机构研究拟定法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，自通过之日起十五日内报请省人民代表大会常务委员会批准。批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_2653133ec44d_45 := remaining .day 15
theorem rule_2653133ec44d_45 (used : Nat) :
    (∃ r : Int, check_2653133ec44d_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2653133ec44d_45 .day 14, check_2653133ec44d_45 .day 15, check_2653133ec44d_45 .day 16, check_2653133ec44d_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文
第四十九条　市人民政府制定的规章，应当自公布之日起三十日内报送市人民代表大会常务委员会备案。报送备案的规章包括备案报告、规章文本和说明。
日数余量 · 「自公布之日起三十日内」
-/
def check_2653133ec44d_49 := remaining .day 30
theorem rule_2653133ec44d_49 (used : Nat) :
    (∃ r : Int, check_2653133ec44d_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2653133ec44d_49 .day 29, check_2653133ec44d_49 .day 30, check_2653133ec44d_49 .day 31, check_2653133ec44d_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
原文
第二十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_ead69f0e87cd_25 := reached 20250101
theorem rule_ead69f0e87cd_25 (d : Nat) (h : check_ead69f0e87cd_25 d) (later : Nat) (le : d ≤ later) :
    check_ead69f0e87cd_25 later := reached_later h le
example : ¬ check_ead69f0e87cd_25 20241231 ∧ check_ead69f0e87cd_25 20250101 := by
  unfold check_ead69f0e87cd_25 reached
  decide

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文
第二十一条　在历史文化名城、街区、名镇、名村和传统村落保护范围内，禁止下列行为：
（一）开山、采石、采砂、开矿、毁林开荒等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、古树名木、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库、码头等；
（四）修建损害传统格局和历史风貌的建（构）筑物和其他设施；
（五）设置破坏或者影响风貌的广告、标牌、招贴；
（六）随处倾倒垃圾、排放污水等污染环境的行为；
（七）损毁非物质文化遗产组成部分的实物和场所；
（八）法律、法规规定的其他禁止行为。
禁止行为 · 「在历史文化名城、街区、名镇、名村和传统村落保护范围内，禁止下列行为：」
-/
def check_13d559671429_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_13d559671429_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_13d559671429_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_13d559671429_21, and_assoc]
example : (check_13d559671429_21 false false false false false false false false, check_13d559671429_21 false false false false false false false true, check_13d559671429_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文
第三十条　违反本条例规定，有下列情形之一的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，按照下列规定进行处罚：
（一）擅自设置、移动、涂改或者损毁历史文化街区、名镇、名村、传统村落、历史建筑的保护标志的，对单位处以一万元以上五万元以下的罚款，对个人处以一千元以上一万元以下的罚款；
（二）擅自设置、移动、涂改或者损毁传统风貌建筑的保护标志的，对单位处以一千元以上五千元以下的罚款，对个人处以五百元以上一千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_13d559671429_30 := inBand 1000000 5000000
theorem rule_13d559671429_30 (fen : Nat) :
    check_13d559671429_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_13d559671429_30 999999, check_13d559671429_30 1000000, check_13d559671429_30 5000000, check_13d559671429_30 5000001) =
    (false, true, true, false) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文
第十二条　禁止下列影响公共环境卫生的行为：
（一）乱倒（扔）生活垃圾、污水、粪便、动物尸体等废弃物；
（二）在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（三）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（四）在禁止的时段和区域内燃放烟花爆竹；
（五）其他影响城乡环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_eed03bb2e2ef_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eed03bb2e2ef_12 (x1 x2 x3 x4 x5 : Bool) :
    check_eed03bb2e2ef_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eed03bb2e2ef_12, and_assoc]
example : (check_eed03bb2e2ef_12 false false false false false, check_eed03bb2e2ef_12 false false false false true, check_eed03bb2e2ef_12 true false false false false) =
    (false, true, true) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文
第十三条　城市、城镇建成区范围内禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）在道路等公共场所冲洗各种机动车辆；
（三）从建（构）筑物内向外泼水、抛掷废弃物，凌空排放空调器冷凝水；
（四）在公共场所抛撒或者未使用容器就地焚烧丧葬、祭祀用品；
（五）在县（区）人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地。
禁止行为 · 「城市、城镇建成区范围内禁止下列影响公共环境卫生的行为：」
-/
def check_eed03bb2e2ef_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eed03bb2e2ef_13 (x1 x2 x3 x4 x5 : Bool) :
    check_eed03bb2e2ef_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eed03bb2e2ef_13, and_assoc]
example : (check_eed03bb2e2ef_13 false false false false false, check_eed03bb2e2ef_13 false false false false true, check_eed03bb2e2ef_13 true false false false false) =
    (false, true, true) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文
第三十六条　环境卫生责任人违反本条例第八条规定，不履行环境卫生责任的，责令限期改正；逾期不改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_eed03bb2e2ef_36 := inBand 100000 500000
theorem rule_eed03bb2e2ef_36 (fen : Nat) :
    check_eed03bb2e2ef_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eed03bb2e2ef_36 99999, check_eed03bb2e2ef_36 100000, check_eed03bb2e2ef_36 500000, check_eed03bb2e2ef_36 500001) =
    (false, true, true, false) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文
第三十七条　个人违反本条例有关公共环境卫生管理规定的，按照下列规定予以处罚：
（一）违反本条例第十二条第一项规定，乱倒（扔）生活垃圾、污水的，责令改正，处二百元以上一千元以下罚款。
（二）违反本条例第十二条第二项、第三项规定的，责令改正，处五百元以上二千元以下罚款。
（三）违反本条例第十二条第四项规定的，责令改正，处五百元罚款。
（四）违反本条例第十三条第二项、第四项规定的，责令改正，处二百元以上一千元以下罚款。
（五）违反本条例第十三条第五项规定的，责令改正，没收烧烤工具和违法所得，并处一千元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_eed03bb2e2ef_37 := inBand 50000 200000
theorem rule_eed03bb2e2ef_37 (fen : Nat) :
    check_eed03bb2e2ef_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_eed03bb2e2ef_37 49999, check_eed03bb2e2ef_37 50000, check_eed03bb2e2ef_37 200000, check_eed03bb2e2ef_37 200001) =
    (false, true, true, false) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文
第三十八条　违反本条例关于垃圾处理有关规定的，按照下列规定予以处罚：
（一）违反本条例第十五条第一款规定的，责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处二百元以下罚款。
（二）违反本条例第十五条第二款规定的，责令限期改正，处一万元以上三万元以下罚款。
（三）违反本条例第十六条第三款规定的，责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款；对个人处一百元以上五百元以下的罚款。
（四）违反本条例第十七条规定的，责令改正，没收违法所得，对单位处十万元以上一百万元以下罚款；对个人处二百元以上一千元以下罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_eed03bb2e2ef_38 := inBand 5000000 50000000
theorem rule_eed03bb2e2ef_38 (fen : Nat) :
    check_eed03bb2e2ef_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_eed03bb2e2ef_38 4999999, check_eed03bb2e2ef_38 5000000, check_eed03bb2e2ef_38 50000000, check_eed03bb2e2ef_38 50000001) =
    (false, true, true, false) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文
第三十九条　违反本条例关于特殊场所和活动卫生管理有关规定的，按照下列规定予以处罚：
（一）违反本条例第十八条第一款规定的，责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。
（二）违反本条例第十八条第二款规定的，责令限期改正，处一千元以上五千元以下罚款。
（三）违反本条例第十八条第三款规定的，责令限期改正，对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款。
（四）违反本条例第十九条规定的，责令改正，处二千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
（五）违反本条例第二十条规定的，责令改正，处一千元以上五千元以下罚款。
（六）违反本条例第二十一条第三款规定的，责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_eed03bb2e2ef_39 := inBand 2000000 10000000
theorem rule_eed03bb2e2ef_39 (fen : Nat) :
    check_eed03bb2e2ef_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_eed03bb2e2ef_39 1999999, check_eed03bb2e2ef_39 2000000, check_eed03bb2e2ef_39 10000000, check_eed03bb2e2ef_39 10000001) =
    (false, true, true, false) := by decide

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文
第十八条　在城市内河管理范围内，禁止下列行为：
（一）侵占城市内河岸线；
（二）围河造地、围垦河道；
（三）建设妨碍行洪的建筑物、构筑物；
（四）擅自截弯取直或者填堵、缩减、硬化城市内河；
（五）排放、倾倒工业废渣、城镇垃圾或者其他废弃物；
（六）未经审批或者登记擅自新建、改建或者扩建入河排污口；
（七）法律、法规规定的其他损坏城市内河设施和破坏城市内河生态环境的行为。
禁止行为 · 「在城市内河管理范围内，禁止下列行为：」
-/
def check_af721c0a1854_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_af721c0a1854_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_af721c0a1854_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_af721c0a1854_18, and_assoc]
example : (check_af721c0a1854_18 false false false false false false false, check_af721c0a1854_18 false false false false false false true, check_af721c0a1854_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文
第二十一条　任何单位和个人不得擅自砍伐、移植树木。
因下列特殊情形确需砍伐、移植树木的，应当经园林绿化主管部门依法批准：
（一）工程建设无法避让的；
（二）对人身安全、交通安全或者其他设施安全构成威胁的；
（三）树木已经死亡的；
（四）发生检疫性病虫害或者其他严重病虫害的；
（五）法律、法规规定的其他情形。
因抢险救灾等紧急情况，有关单位可以根据险情先行砍伐、移植树木（不含古树名木），但事后三个工作日内应当向园林绿化主管部门补办有关手续，并及时通知园林绿化管护责任单位（人）。
工作日数余量 · 「三个工作日内」
-/
def check_11ff289ebeb2_21 := remaining .workday 3
theorem rule_11ff289ebeb2_21 (used : Nat) :
    (∃ r : Int, check_11ff289ebeb2_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_11ff289ebeb2_21 .workday 2, check_11ff289ebeb2_21 .workday 3, check_11ff289ebeb2_21 .workday 4, check_11ff289ebeb2_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文
第二十五条　禁止下列破坏城市园林绿化的行为：
（一）采摘花果、攀树折枝；
（二）以树承重，就树搭盖、牵绳挂物；
（三）在树木上刻划、钉钉、张贴；
（四）剥损树皮、损伤树根，在树木根部封砌、封固地面，灌注损伤树木或者影响树木正常生长的物质；
（五）在园林绿地内摆摊设点、违章停放机动车、堆放物品，踩踏设有禁止进入标志的绿地；
（六）在园林绿地内挖坑、取土，倾倒垃圾、污水；
（七）在园林绿地内种植农作物，养殖畜禽；
（八）损毁园林绿化设施；
（九）其他破坏城市园林绿化的行为。
禁止行为 · 「禁止下列破坏城市园林绿化的行为：」
-/
def check_11ff289ebeb2_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_11ff289ebeb2_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_11ff289ebeb2_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_11ff289ebeb2_25, and_assoc]
example : (check_11ff289ebeb2_25 false false false false false false false false false, check_11ff289ebeb2_25 false false false false false false false false true, check_11ff289ebeb2_25 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文
第三十二条　违反本条例第二十五条规定，破坏城市园林绿化的，由城市管理主管部门责令停止侵害、采取补救措施，处以一百元以上五百元以下罚款；造成损失的，应当赔偿损失。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_11ff289ebeb2_32 := inBand 10000 50000
theorem rule_11ff289ebeb2_32 (fen : Nat) :
    check_11ff289ebeb2_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_11ff289ebeb2_32 9999, check_11ff289ebeb2_32 10000, check_11ff289ebeb2_32 50000, check_11ff289ebeb2_32 50001) =
    (false, true, true, false) := by decide

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文
第十六条　绿心水域实行河长制、湖长制管理，水质主要指标不得低于国家《地表水环境质量标准》Ⅲ类标准。
住房和城乡建设、生态环境主管部门应当按照各自职责，加强绿心生活污水管网和农村小型污水处理设施建设，统一收集处理污水，实现达标排放。
绿心水域航行的船舶应当使用无污染的新能源动力。
禁止在绿心水域进行下列行为：
（一）排放、倾倒废渣、废料、动物尸体和城镇垃圾等废弃物；
（二）从事餐饮、娱乐等经营活动；
（三）围湖造地、围垦河道；
（四）建设妨碍行洪的建筑物、构筑物；
（五）法律、法规禁止的其他行为。
禁止行为 · 「禁止在绿心水域进行下列行为：」
-/
def check_f705b891eeef_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f705b891eeef_16 (x1 x2 x3 x4 x5 : Bool) :
    check_f705b891eeef_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f705b891eeef_16, and_assoc]
example : (check_f705b891eeef_16 false false false false false, check_f705b891eeef_16 false false false false true, check_f705b891eeef_16 true false false false false) =
    (false, true, true) := by decide

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文
第二十七条　违反本条例第十六条第四款规定，排放、倾倒废渣、废料和城镇垃圾等废弃物的，由生态环境主管部门或者其派出机构责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_f705b891eeef_27 := inBand 10000000 100000000
theorem rule_f705b891eeef_27 (fen : Nat) :
    check_f705b891eeef_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_f705b891eeef_27 9999999, check_f705b891eeef_27 10000000, check_f705b891eeef_27 100000000, check_f705b891eeef_27 100000001) =
    (false, true, true, false) := by decide

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文
第二十八条　违反本条例第十六条第四款规定，有下列行为之一的，由水行政主管部门按照下列规定处罚：
（一）从事餐饮、娱乐等经营活动的，责令停止违法行为，限期改正，处一万元以上五万元以下的罚款；
（二）围湖造地、围垦河道的，责令停止违法行为，恢复原状或者采取其他补救措施，可以处一万元以上五万元以下的罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担；
（三）建设妨碍行洪的建筑物、构筑物的，责令停止违法行为，排除阻碍或者采取其他补救措施，可以处一万元以上五万元以下的罚款。
任一情形 · 「违反本条例第十六条第四款规定，有下列行为之一的，由水行政主管部门按照下列规定处罚：」
-/
def check_f705b891eeef_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f705b891eeef_28 (x1 x2 x3 : Bool) :
    check_f705b891eeef_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f705b891eeef_28, and_assoc]
example : (check_f705b891eeef_28 false false false, check_f705b891eeef_28 false false true, check_f705b891eeef_28 true false false) =
    (false, true, true) := by decide

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文
第十四条　重点保护山体范围内，经依法批准并办理相关手续，可以进行国防、军事、交通、水利、林业、电网、消防、通信、气象、地震监测等公共服务设施和公共基础设施建设；可以根据山体保护规划依山就势、因地制宜建设山体公园、体育运动等市政、景观游赏配套设施，发挥山体生态、旅游、休闲功能。道路建设需要穿越城镇规划区内山体的，应当采取建设隧道方式，保持山体原貌。
在已有宗教活动场所内改建或者新建建筑物，应当经所在地县级以上地方人民政府宗教事务部门批准后，依法办理规划、建设等手续。建筑物的布局、高度、体量、风格、色彩等应当与山体风貌相协调。
重点保护山体范围内，禁止下列行为：
（一）采石、采矿、挖砂、取土；
（二）房地产开发；
（三）新建、扩建风力发电项目；
（四）新建、扩建坟墓；
（五）建设固体废物贮存、利用、处置的设施、场所或者倾倒、堆放、填埋固体废物；
（六）新建、改建或者扩建与山体保护规划不相符的其他建（构）筑物；
（七）法律法规禁止的其他侵占、破坏山体的行为。
禁止行为 · 「重点保护山体范围内，禁止下列行为：」
-/
def check_d4e72af1d765_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d4e72af1d765_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d4e72af1d765_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d4e72af1d765_14, and_assoc]
example : (check_d4e72af1d765_14 false false false false false false false, check_d4e72af1d765_14 false false false false false false true, check_d4e72af1d765_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文
第二十四条　任何单位和个人有权投诉和举报侵占、破坏山体的行为，有关部门收到投诉和举报后应当于三个工作日内进行调查处理，并于三十日内将调查处理结果向投诉人、举报人反馈。
工作日数余量 · 「三个工作日内」
-/
def check_d4e72af1d765_24 := remaining .workday 3
theorem rule_d4e72af1d765_24 (used : Nat) :
    (∃ r : Int, check_d4e72af1d765_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d4e72af1d765_24 .workday 2, check_d4e72af1d765_24 .workday 3, check_d4e72af1d765_24 .workday 4, check_d4e72af1d765_24 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文
第二十七条　违反本条例第十四条第三款规定的，按照以下情形处理：
（一）采石、采矿、挖砂、取土的，由自然资源主管部门责令停止开采、赔偿损失，没收违法采出的矿产品和违法所得，依法并处罚款。
（二）进行房地产开发，新建、扩建风力发电项目的，由自然资源主管部门责令停止建设，限期拆除，并处建设工程造价百分之十以下的罚款。
（三）新建、扩建公墓的，予以取缔，由民政主管部门、自然资源主管部门按照职责责令恢复原状，没收违法所得，并处违法所得一倍以上三倍以下的罚款；个人新建、扩建坟墓的，责令限期改正。
（四）建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场的，由生态环境主管部门责令关闭，没收违法所得，并处二十万元以上一百万元以下的罚款；倾倒、堆放、填埋固体废物的，依法处理。
（五）新建、改建或者扩建与山体保护规划不相符的其他建（构）筑物的，由自然资源主管部门、城市管理综合行政执法部门、乡（镇）人民政府按照职责责令停止建设，限期拆除。
以上行为同时违反林业、水土保持等法律、法规的，由有关主管部门依法处理。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_d4e72af1d765_27 := inBand 20000000 100000000
theorem rule_d4e72af1d765_27 (fen : Nat) :
    check_d4e72af1d765_27 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_d4e72af1d765_27 19999999, check_d4e72af1d765_27 20000000, check_d4e72af1d765_27 100000000, check_d4e72af1d765_27 100000001) =
    (false, true, true, false) := by decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文
第四十二条　个人在室内公共场所、室内工作场所、公共交通工具及市、县（区）人民政府划定的禁止吸烟区域吸烟的，由卫生健康主管部门责令改正，可以处五十元的罚款；拒不改正的，处二百元的罚款。
前款规定公共场所的管理单位未设置明显的禁止吸烟标志和举报投诉电话号码标识，或者对吸烟者未予以劝阻、制止的，由卫生健康主管部门予以警告，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_cbbd90c03a4a_42 := inBand 50000 200000
theorem rule_cbbd90c03a4a_42 (fen : Nat) :
    check_cbbd90c03a4a_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cbbd90c03a4a_42 49999, check_cbbd90c03a4a_42 50000, check_cbbd90c03a4a_42 200000, check_cbbd90c03a4a_42 200001) =
    (false, true, true, false) := by decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文
第四十四条　从建筑物向外倾倒液体或者抛撒物品，影响市容环境卫生的，由城市管理主管部门责令改正，处二百元以上一千元以下的罚款；危害公共安全的，由公安机关依法予以处理。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_cbbd90c03a4a_44 := inBand 20000 100000
theorem rule_cbbd90c03a4a_44 (fen : Nat) :
    check_cbbd90c03a4a_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cbbd90c03a4a_44 19999, check_cbbd90c03a4a_44 20000, check_cbbd90c03a4a_44 100000, check_cbbd90c03a4a_44 100001) =
    (false, true, true, false) := by decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文
第四十五条　制造噪声干扰他人正常生活，有下列行为之一的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款：
（一）在医疗区、文教科研区、机关办公区、居民住宅区等城市市区噪声敏感建筑物集中区域内使用高音广播喇叭的；
（二）违反公共场所管理者有关规定，在城区街道、广场、公园等公共场所组织娱乐、集会、健身等活动，使用音响器材产生干扰周围生活环境的过大音量的；
（三）使用家用电器、乐器或者进行其他家庭室内娱乐活动，未控制音量，或者未采取其他有效措施，对周围居民造成环境噪声污染的；
（四）在已竣工交付使用的住宅楼进行室内装修活动，超出限制作业时间，或者未采取有效措施，对周围居民造成环境噪声污染的。
在商业经营活动中使用高音广播喇叭、大功率音响设备或者采用其他持续反复发出高噪声的方法招揽顾客的，由公安机关责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_cbbd90c03a4a_45 := inBand 20000 100000
theorem rule_cbbd90c03a4a_45 (fen : Nat) :
    check_cbbd90c03a4a_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cbbd90c03a4a_45 19999, check_cbbd90c03a4a_45 20000, check_cbbd90c03a4a_45 100000, check_cbbd90c03a4a_45 100001) =
    (false, true, true, false) := by decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文
第四十六条　占用公共绿地、居住区绿地种植蔬菜、水果等农作物的，由城市管理主管部门按照下列规定处罚：
（一）属于公共绿地、非物业管理区域内的居住区绿地的，责令限期改正，按日每平方米三十元处以罚款；对已形成的建筑物、构筑物或者其他设施，责令限期拆除、补种或者予以没收；
（二）属于物业管理区域内的居住区绿地的，责令限期改正；逾期不改正的，对个人处一千元以上五千元以下的罚款，对单位处五万元以上十万元以下的罚款；造成损失的，责任人应当依法予以赔偿。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_cbbd90c03a4a_46 := inBand 100000 500000
theorem rule_cbbd90c03a4a_46 (fen : Nat) :
    check_cbbd90c03a4a_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cbbd90c03a4a_46 99999, check_cbbd90c03a4a_46 100000, check_cbbd90c03a4a_46 500000, check_cbbd90c03a4a_46 500001) =
    (false, true, true, false) := by decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文
第四十七条　在道路、开放式小区范围内擅自设置地桩、地锁或者放置其他障碍物侵占公共场地、阻碍通行的，按照下列规定处罚：
（一）在道路范围内的，由公安机关交通管理部门依据道路交通安全的有关规定予以处罚；
（二）在开放式小区范围内的，由城市管理主管部门责令改正；拒不改正的，对个人处一千元以上五千元以下的罚款，对单位处五万元以上十万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_cbbd90c03a4a_47 := inBand 100000 500000
theorem rule_cbbd90c03a4a_47 (fen : Nat) :
    check_cbbd90c03a4a_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cbbd90c03a4a_47 99999, check_cbbd90c03a4a_47 100000, check_cbbd90c03a4a_47 500000, check_cbbd90c03a4a_47 500001) =
    (false, true, true, false) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文
第三十条　河湖管理范围内禁止从事下列行为：
（一）侵占河湖岸线；
（二）围湖造地、围垦河道；
（三）建设妨碍行洪的建筑物、构筑物；
（四）擅自截弯取直或者填堵、缩减、硬化河湖；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「河湖管理范围内禁止从事下列行为：」
-/
def check_e0ba4add2a02_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e0ba4add2a02_30 (x1 x2 x3 x4 x5 : Bool) :
    check_e0ba4add2a02_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e0ba4add2a02_30, and_assoc]
example : (check_e0ba4add2a02_30 false false false false false, check_e0ba4add2a02_30 false false false false true, check_e0ba4add2a02_30 true false false false false) =
    (false, true, true) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文
第四十五条　违反本条例第十九条第一款规定，有下列行为之一的，按照下列规定处罚：
（一）侵占水域从事餐饮、娱乐等经营活动的，由水行政主管部门责令停止违法行为，限期改正，处一万元以上五万元以下的罚款；
（二）在饮用水水源保护区、河道内丢弃农药、农药包装物或者清洗施药器械的，由生态环境主管部门或者其派出机构、农业农村主管部门按照各自职责分工，责令改正，对单位处五万元以上十万元以下的罚款，对个人处一万元以下的罚款。
任一情形 · 「违反本条例第十九条第一款规定，有下列行为之一的，按照下列规定处罚：」
-/
def check_e0ba4add2a02_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e0ba4add2a02_45 (x1 x2 : Bool) :
    check_e0ba4add2a02_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e0ba4add2a02_45]
example : (check_e0ba4add2a02_45 false false, check_e0ba4add2a02_45 false true, check_e0ba4add2a02_45 true false) =
    (false, true, true) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文
第四十六条　违反本条例第十九条第二款规定，新建、扩建化工园区和化工项目的，由生态环境主管部门或者其派出机构、自然资源主管部门按照职责分工，责令停止违法行为，没收违法所得，限期拆除并恢复原状，所需费用由违法者承担，并处五十万元以上五百万元以下的罚款，对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十九条第三款规定，新建、改建、扩建生活垃圾填埋场的，由生态环境主管部门或者其派出机构责令改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
罚款区间 · 「五十万元以上五百万元以下的罚款」
-/
def check_e0ba4add2a02_46 := inBand 50000000 500000000
theorem rule_e0ba4add2a02_46 (fen : Nat) :
    check_e0ba4add2a02_46 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 450000000 :=
  offset_iff 50000000 500000000 fen (by decide)
example : (check_e0ba4add2a02_46 49999999, check_e0ba4add2a02_46 50000000, check_e0ba4add2a02_46 500000000, check_e0ba4add2a02_46 500000001) =
    (false, true, true, false) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文
第四十七条　违反本条例第二十条第一款规定，新建、扩建排污口，或者改建增加水污染物排放量的排污口的，由生态环境主管部门或者其派出机构责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_e0ba4add2a02_47 := inBand 2000000 10000000
theorem rule_e0ba4add2a02_47 (fen : Nat) :
    check_e0ba4add2a02_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e0ba4add2a02_47 1999999, check_e0ba4add2a02_47 2000000, check_e0ba4add2a02_47 10000000, check_e0ba4add2a02_47 10000001) =
    (false, true, true, false) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文
第四十九条　违反本条例第三十条规定，有下列行为之一的，由水行政主管部门按照下列规定处罚：
（一）侵占河湖岸线的，责令停止违法行为，限期改正，处二万元以上五万元以下的罚款；
（二）围湖造地、围垦河道的，责令停止违法行为，恢复原状或者采取其他补救措施，处二万元以上五万元以下的罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担；
（三）建设妨碍行洪的建筑物、构筑物的，责令停止违法行为，排除阻碍或者采取其他补救措施，处二万元以上五万元以下的罚款；
（四）擅自截弯取直或者填堵、缩减、硬化河湖的，责令停止违法行为，限期改正，处三万元以上十万元以下的罚款。
任一情形 · 「违反本条例第三十条规定，有下列行为之一的，由水行政主管部门按照下列规定处罚：」
-/
def check_e0ba4add2a02_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e0ba4add2a02_49 (x1 x2 x3 x4 : Bool) :
    check_e0ba4add2a02_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e0ba4add2a02_49, and_assoc]
example : (check_e0ba4add2a02_49 false false false false, check_e0ba4add2a02_49 false false false true, check_e0ba4add2a02_49 true false false false) =
    (false, true, true) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第二十六条　严格保护湄洲岛生态环境，爱护公共设施，维护公序良俗，自觉遵守文明行为规范，禁止下列行为：
（一）以刻划、涂污等形式损坏景物和公共设施；
（二）随地吐痰、便溺，乱扔垃圾；
（三）在公共场所、沙滩、道路摆卖、兜售、晾晒物品；
（四）在禁火区内吸烟、生火、燃放烟花爆竹；
（五）以纠缠、强行讨要等滋扰他人的方式乞讨；
（六）法律、法规禁止的其他行为。
禁止行为 · 「严格保护湄洲岛生态环境，爱护公共设施，维护公序良俗，自觉遵守文明行为规范，禁止下列行为：」
-/
def check_684a47b083b5_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_684a47b083b5_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_684a47b083b5_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_684a47b083b5_26, and_assoc]
example : (check_684a47b083b5_26 false false false false false false, check_684a47b083b5_26 false false false false false true, check_684a47b083b5_26 true false false false false false) =
    (false, true, true) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第三十条　违反本条例第十四条第二款规定，扩散、放生或者丢弃外来入侵物种的，责令改正，并处一万元以上二万元以下罚款；造成严重后果的，处二万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_684a47b083b5_30 := inBand 1000000 2000000
theorem rule_684a47b083b5_30 (fen : Nat) :
    check_684a47b083b5_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_684a47b083b5_30 999999, check_684a47b083b5_30 1000000, check_684a47b083b5_30 2000000, check_684a47b083b5_30 2000001) =
    (false, true, true, false) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第三十一条　违反本条例第十七条规定，在阳台外、窗外吊挂、晾晒和堆放有碍观瞻的物品的，或者违反规定设置广告牌的，责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_684a47b083b5_31 := inBand 20000 100000
theorem rule_684a47b083b5_31 (fen : Nat) :
    check_684a47b083b5_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_684a47b083b5_31 19999, check_684a47b083b5_31 20000, check_684a47b083b5_31 100000, check_684a47b083b5_31 100001) =
    (false, true, true, false) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第三十二条　违反本条例第十九条第三款规定，向海域、陆域水体丢弃废旧电池、农药包装废弃物的，责令限期改正，并对单位处五千元以上一万元以下罚款，对个人处一千元以下罚款；情节严重的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
向海域排放油类、酸液、碱液等污染物的，责令停止违法行为、限期改正或者责令采取限制生产、停产整治等措施，并处五万元以上二十万元以下罚款；拒不改正的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
向陆域水体排放油类、酸液、碱液等污染物的，责令停止违法行为，限期采取治理措施，消除污染，并处十万元以上一百万元以下罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十条第二款规定，私设入海排污口的，责令关闭，并处二万元以上十万元以下罚款。
违反本条例第二十一条第一款规定，将油烟排入下水管道的，责令改正；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_684a47b083b5_32 := inBand 500000 1000000
theorem rule_684a47b083b5_32 (fen : Nat) :
    check_684a47b083b5_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_684a47b083b5_32 499999, check_684a47b083b5_32 500000, check_684a47b083b5_32 1000000, check_684a47b083b5_32 1000001) =
    (false, true, true, false) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第三十三条　违反本条例第二十六条第一项、第二项、第三项规定的，责令改正，并处二百元以下罚款。
违反本条例第二十六条第四项规定的，给予警告，责令停止违法行为，并处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_684a47b083b5_33 := inBand 50000 300000
theorem rule_684a47b083b5_33 (fen : Nat) :
    check_684a47b083b5_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_684a47b083b5_33 49999, check_684a47b083b5_33 50000, check_684a47b083b5_33 300000, check_684a47b083b5_33 300001) =
    (false, true, true, false) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第三十六条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_684a47b083b5_36 := reached 20191001
theorem rule_684a47b083b5_36 (d : Nat) (h : check_684a47b083b5_36 d) (later : Nat) (le : d ≤ later) :
    check_684a47b083b5_36 later := reached_later h le
example : ¬ check_684a47b083b5_36 20190930 ∧ check_684a47b083b5_36 20191001 := by
  unfold check_684a47b083b5_36 reached
  decide

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文
第二十四条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_17ec0f94fb37_24 := reached 20231001
theorem rule_17ec0f94fb37_24 (d : Nat) (h : check_17ec0f94fb37_24 d) (later : Nat) (le : d ≤ later) :
    check_17ec0f94fb37_24 later := reached_later h le
example : ¬ check_17ec0f94fb37_24 20230930 ∧ check_17ec0f94fb37_24 20231001 := by
  unfold check_17ec0f94fb37_24 reached
  decide

end LocalLaw.Supplement
