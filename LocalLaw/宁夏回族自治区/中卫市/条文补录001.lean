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

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文
第四十一条　法规自通过之日起十五日内，由常务委员会报请自治区人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_14fac2b78656_41 := remaining .day 15
theorem rule_14fac2b78656_41 (used : Nat) :
    (∃ r : Int, check_14fac2b78656_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_14fac2b78656_41 .day 14, check_14fac2b78656_41 .day 15, check_14fac2b78656_41 .day 16, check_14fac2b78656_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文
第四十五条　常务委员会法制工作机构会同常务委员会有关工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，并在法规解释通过后的十五日内报送自治区人民代表大会常务委员会审查批准，批准后由常务委员会发布公告予以公布。
日数余量 · 「十五日内」
-/
def check_14fac2b78656_45 := remaining .day 15
theorem rule_14fac2b78656_45 (used : Nat) :
    (∃ r : Int, check_14fac2b78656_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_14fac2b78656_45 .day 14, check_14fac2b78656_45 .day 15, check_14fac2b78656_45 .day 16, check_14fac2b78656_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文
第四十九条　主任会议根据工作需要，可以安排专门委员会、常务委员会工作机构对法规或者法规中有关规定开展立法后评估。
评估报告经主任会议决定，提请常务委员会会议审议。常务委员会组成人员审议评估报告的意见，常务委员会工作机构应当会同有关部门研究；建议完善配套制度或者法规实施工作的，有关部门应当在六十日内向有关专门委员会或者常务委员会工作机构反馈处理情况。
日数余量 · 「六十日内」
-/
def check_14fac2b78656_49 := remaining .day 60
theorem rule_14fac2b78656_49 (used : Nat) :
    (∃ r : Int, check_14fac2b78656_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_14fac2b78656_49 .day 59, check_14fac2b78656_49 .day 60, check_14fac2b78656_49 .day 61, check_14fac2b78656_49 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文
第二十一条　建设停车场或者设置停车泊位，不得有下列行为：
（一）占用盲道和无障碍坡道；
（二）占用、堵塞、封闭疏散通道、安全出口、消防车通道等；
（三）妨碍非机动车、行人通行；
（四）法律法规规定的其他禁止行为。
禁止行为 · 「建设停车场或者设置停车泊位，不得有下列行为：」
-/
def check_be880f346a46_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_be880f346a46_21 (x1 x2 x3 x4 : Bool) :
    check_be880f346a46_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_be880f346a46_21, and_assoc]
example : (check_be880f346a46_21 false false false false, check_be880f346a46_21 false false false true, check_be880f346a46_21 true false false false) =
    (false, true, true) := by decide

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文
第二十二条　停车场经营管理者在取得营业执照之日起三十日内，持相关手续到所在县（区）城市管理部门备案。具体备案办法由市人民政府制定并公布。
日数余量 · 「三十日内」
-/
def check_be880f346a46_22 := remaining .day 30
theorem rule_be880f346a46_22 (used : Nat) :
    (∃ r : Int, check_be880f346a46_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_be880f346a46_22 .day 29, check_be880f346a46_22 .day 30, check_be880f346a46_22 .day 31, check_be880f346a46_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文
第三十八条　违反本条例第三十二条第三项规定，未经设立登记从事停车场经营活动的，由市场监督管理部门责令改正，没收违法所得；拒不改正的，处一万元以上十万元以下的罚款；情节严重的，依法责令关闭停业，并处十万元以上五十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_be880f346a46_38 := inBand 1000000 10000000
theorem rule_be880f346a46_38 (fen : Nat) :
    check_be880f346a46_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_be880f346a46_38 999999, check_be880f346a46_38 1000000, check_be880f346a46_38 10000000, check_be880f346a46_38 10000001) =
    (false, true, true, false) := by decide

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文
第四十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_be880f346a46_40 := reached 20250101
theorem rule_be880f346a46_40 (d : Nat) (h : check_be880f346a46_40 d) (later : Nat) (le : d ≤ later) :
    check_be880f346a46_40 later := reached_later h le
example : ¬ check_be880f346a46_40 20241231 ∧ check_be880f346a46_40 20250101 := by
  unfold check_be880f346a46_40 reached
  decide

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文
第十六条　养犬登记证、电子标识遗失或者毁损的，养犬人应当自遗失或者毁损之日起三十日内，到原登记机关申请补发。
犬只转让、死亡的，养犬人应当在转让、死亡之日起六十日内办理变更、注销手续。犬只被没收的，公安机关应当及时注销养犬登记证。
养犬人的居住地或者单位住所地发生变更的，应当自变更之日起三十日内持养犬登记证到现居住地或者单位住所地的公安机关办理变更手续。
日数余量 · 「自遗失或者毁损之日起三十日内」
-/
def check_b8e19ce71264_16 := remaining .day 30
theorem rule_b8e19ce71264_16 (used : Nat) :
    (∃ r : Int, check_b8e19ce71264_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b8e19ce71264_16 .day 29, check_b8e19ce71264_16 .day 30, check_b8e19ce71264_16 .day 31, check_b8e19ce71264_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文
第二十八条　 
违反本条例规定，有下列行为之一的，由县（区）人民政府公安机关予以处罚：
（一）未按照规定办理养犬登记的，责令养犬人限期改正；逾期不改正的，对养犬个人处五百元罚款，对单位处一千元罚款，并可没收犬只。
（二）超过限养数量的，责令养犬人限期改正；逾期不改正的，没收超养犬只，每超养一只处一千元罚款。
（三）在重点管理区擅自饲养烈性犬的，没收犬只，对养犬个人处五千元罚款，对单位处一万元罚款。
（四）在一般管理区饲养烈性犬未采取安全措施的，对养犬个人处五百元罚款，对单位处一千元罚款，责令限期改正；逾期不改正的，没收犬只。
（五）未及时办理养犬登记补办、变更、注销手续的，责令养犬人限期改正；逾期不改正的，处一百元以上五百元以下罚款。
（六）未采取有效措施制止犬吠影响他人正常工作和休息的，予以警告；拒不改正的，处二百元以上五百元以下罚款。
（七）遗弃犬只的，责令养犬人领回犬只；拒不领回的，处一千元以上二千元以下罚款，收容被遗弃犬只。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b8e19ce71264_28 := inBand 10000 50000
theorem rule_b8e19ce71264_28 (fen : Nat) :
    check_b8e19ce71264_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b8e19ce71264_28 9999, check_b8e19ce71264_28 10000, check_b8e19ce71264_28 50000, check_b8e19ce71264_28 50001) =
    (false, true, true, false) := by decide

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文
第二十九条　违反本条例规定，未定期进行狂犬病免疫接种的，由市、县（区）人民政府农业农村部门依职权责令养犬人限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由市、县（区）人民政府农业农村部门委托动物诊疗机构代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b8e19ce71264_29 := inBand 100000 500000
theorem rule_b8e19ce71264_29 (fen : Nat) :
    check_b8e19ce71264_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b8e19ce71264_29 99999, check_b8e19ce71264_29 100000, check_b8e19ce71264_29 500000, check_b8e19ce71264_29 500001) =
    (false, true, true, false) := by decide

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文
第三十条　违反本条例规定，有下列情形之一的，由县（区）人民政府综合执法部门给予警告，并可处五十元罚款：
（一）在住宅公共区间设置犬舍、搭晒犬具的；
（二）携带犬只未使用束犬链牵领，或者束犬牵领链超过1.5米的；
（三）携带犬只出入住宅楼道或者乘坐电梯，不主动避让他人、未采取安全措施的；
（四）携带犬只乘坐公共交通工具的；
（五）犬只在户外排泄粪便，携犬人不立即予以清除的；
（六）携带犬只进入禁止的公共场所的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县（区）人民政府综合执法部门给予警告，并可处五十元罚款：」
-/
def check_b8e19ce71264_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b8e19ce71264_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b8e19ce71264_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b8e19ce71264_30, and_assoc]
example : (check_b8e19ce71264_30 false false false false false false, check_b8e19ce71264_30 false false false false false true, check_b8e19ce71264_30 true false false false false false) =
    (false, true, true) := by decide

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文
第三十一条　违反本条例规定，在居民小区、办公楼或者占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只销售、诊疗、美容等经营活动的，由县（区）人民政府综合执法部门责令改正；拒不改正的，处一千元以上五千元以下罚款，并没收犬只。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b8e19ce71264_31 := inBand 100000 500000
theorem rule_b8e19ce71264_31 (fen : Nat) :
    check_b8e19ce71264_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b8e19ce71264_31 99999, check_b8e19ce71264_31 100000, check_b8e19ce71264_31 500000, check_b8e19ce71264_31 500001) =
    (false, true, true, false) := by decide

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文
第三十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_b8e19ce71264_34 := reached 20230101
theorem rule_b8e19ce71264_34 (d : Nat) (h : check_b8e19ce71264_34 d) (later : Nat) (le : d ≤ later) :
    check_b8e19ce71264_34 later := reached_later h le
example : ¬ check_b8e19ce71264_34 20221231 ∧ check_b8e19ce71264_34 20230101 := by
  unfold check_b8e19ce71264_34 reached
  decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文
第十条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建的建设项目中新增水污染物和排污量；
（三）使用剧毒、高残留农药；
（四）毁林开荒、非更新砍伐水源林；
（五）利用渗井、渗坑、裂隙、暗管排放、灌注、倾倒废水、含病原体的污水或者其他放射性固体废物；
（六）利用或者开挖无防渗漏措施的沟渠、坑塘输送或者储存含有毒污染物的废水；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_c4b1c1c3b9c8_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c4b1c1c3b9c8_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c4b1c1c3b9c8_10 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c4b1c1c3b9c8_10, and_assoc]
example : (check_c4b1c1c3b9c8_10 false false false false false false false, check_c4b1c1c3b9c8_10 false false false false false false true, check_c4b1c1c3b9c8_10 true false false false false false false) =
    (false, true, true) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文
第十一条　在饮用水水源二级保护区内，除第十条规定的禁止行为外，禁止下列行为：
（一）新建、改建、扩建排放水污染物的建设项目；
（二）从事污染饮用水水源的畜禽、网箱养殖、旅游等活动，未采取防止污染措施的；
（三）清洗装贮过油类或者有毒污染物的车辆和容器；
（四）排放油类、酸液、碱液；
（五）排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水；
（六）排放剧毒废液，将含有汞、镉、砷、铬、铅、氰化物、黄磷等可溶性剧毒废渣排放、倾倒或者直接埋入地下；
（七）违反国家有关规定或者标准，向水源排放含低放射性物质的废水、热废水或者含病原体的污水；
（八）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（九）使用不符合标准的污水进行农田灌溉；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源二级保护区内，除第十条规定的禁止行为外，禁止下列行为：」
-/
def check_c4b1c1c3b9c8_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c4b1c1c3b9c8_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c4b1c1c3b9c8_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c4b1c1c3b9c8_11, and_assoc]
example : (check_c4b1c1c3b9c8_11 false false false false false false false false false false, check_c4b1c1c3b9c8_11 false false false false false false false false false true, check_c4b1c1c3b9c8_11 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文
第十二条　在饮用水水源一级保护区内，除第十条、第十一条规定的禁止行为外，禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水源的活动；
（三）设置垃圾、粪便和其他污染物堆放场所和处置场所；
（四）建设墓地、丢弃或者掩埋动物尸体；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源一级保护区内，除第十条、第十一条规定的禁止行为外，禁止下列行为：」
-/
def check_c4b1c1c3b9c8_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c4b1c1c3b9c8_12 (x1 x2 x3 x4 x5 : Bool) :
    check_c4b1c1c3b9c8_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c4b1c1c3b9c8_12, and_assoc]
example : (check_c4b1c1c3b9c8_12 false false false false false, check_c4b1c1c3b9c8_12 false false false false true, check_c4b1c1c3b9c8_12 true false false false false) =
    (false, true, true) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文
第三十八条　二次供水设施管理单位未按规定对其供水设施清洗消毒的，由卫生健康、住房和城乡建设、水行政主管部门依据职责责令限期改正；逾期未改正的，处以五千元以上二万元以下罚款；情节严重的，处以二万元以上三万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c4b1c1c3b9c8_38 := inBand 500000 2000000
theorem rule_c4b1c1c3b9c8_38 (fen : Nat) :
    check_c4b1c1c3b9c8_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c4b1c1c3b9c8_38 499999, check_c4b1c1c3b9c8_38 500000, check_c4b1c1c3b9c8_38 2000000, check_c4b1c1c3b9c8_38 2000001) =
    (false, true, true, false) := by decide

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文
第四十条　违反本条例第十三条第五项规定，有随地吐痰、便溺或者乱扔果皮（壳）、纸屑、烟蒂、包装制品、一次性餐（饮）具等废弃物行为的，给予警告，并可以处五元以上五十元以下罚款。
违反本条例第十三条第七项规定，在禁止吸烟的场所吸烟的，责令改正，拒不改正的，处五十元罚款。
违反本条例第十三条第八项规定，遛犬不牵引、不及时清理犬只粪便、携犬乘坐公共交通工具、携犬进入公共场所的，给予警告，并可以处五十元罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_3f5cbf1f075b_40 := inBand 500 5000
theorem rule_3f5cbf1f075b_40 (fen : Nat) :
    check_3f5cbf1f075b_40 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_3f5cbf1f075b_40 499, check_3f5cbf1f075b_40 500, check_3f5cbf1f075b_40 5000, check_3f5cbf1f075b_40 5001) =
    (false, true, true, false) := by decide

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文
第四十一条　违反本条例第十四条第十项规定，在建筑物、构筑物中向外抛掷物品的，责令改正，处五十元以上五百元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_3f5cbf1f075b_41 := inBand 5000 50000
theorem rule_3f5cbf1f075b_41 (fen : Nat) :
    check_3f5cbf1f075b_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_3f5cbf1f075b_41 4999, check_3f5cbf1f075b_41 5000, check_3f5cbf1f075b_41 50000, check_3f5cbf1f075b_41 50001) =
    (false, true, true, false) := by decide

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文
第四十七条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_3f5cbf1f075b_47 := reached 20201101
theorem rule_3f5cbf1f075b_47 (d : Nat) (h : check_3f5cbf1f075b_47 d) (later : Nat) (le : d ≤ later) :
    check_3f5cbf1f075b_47 later := reached_later h le
example : ¬ check_3f5cbf1f075b_47 20201031 ∧ check_3f5cbf1f075b_47 20201101 := by
  unfold check_3f5cbf1f075b_47 reached
  decide

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文
第二十三条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土，擅自改变湿地用途；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、遗撒固体废物；
（四）擅自放牧、捕捞、取水、烧荒、砍伐树木；
（五）擅自引进或者放生外来物种；
（六）损毁、涂改、擅自移动湿地保护界标、界桩，设施、设备；
（七）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_cbccb66906a4_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cbccb66906a4_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cbccb66906a4_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cbccb66906a4_23, and_assoc]
example : (check_cbccb66906a4_23 false false false false false false false, check_cbccb66906a4_23 false false false false false false true, check_cbccb66906a4_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文
第三十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_cbccb66906a4_32 := reached 20240101
theorem rule_cbccb66906a4_32 (d : Nat) (h : check_cbccb66906a4_32 d) (later : Nat) (le : d ≤ later) :
    check_cbccb66906a4_32 later := reached_later h le
example : ¬ check_cbccb66906a4_32 20231231 ∧ check_cbccb66906a4_32 20240101 := by
  unfold check_cbccb66906a4_32 reached
  decide

end LocalLaw.Supplement
