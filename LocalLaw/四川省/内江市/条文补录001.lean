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

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文
第五十六条　市人民政府制定的规章应当在公布后的三十日内报市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_0ce8f41ab7e1_56 := remaining .day 30
theorem rule_0ce8f41ab7e1_56 (used : Nat) :
    (∃ r : Int, check_0ce8f41ab7e1_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ce8f41ab7e1_56 .day 29, check_0ce8f41ab7e1_56 .day 30, check_0ce8f41ab7e1_56 .day 31, check_0ce8f41ab7e1_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文
第六十条　市人民代表大会专门委员会、常务委员会工作机构在审查中认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规、本市地方性法规以及省人民政府规章相抵触，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关的专门委员会、常务委员会工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。制定机关应当在三十日内提出是否修改或者废止的书面意见，并向法制委员会、有关的专门委员会或者常务委员会工作机构反馈。
日数余量 · 「三十日内」
-/
def check_0ce8f41ab7e1_60 := remaining .day 30
theorem rule_0ce8f41ab7e1_60 (used : Nat) :
    (∃ r : Int, check_0ce8f41ab7e1_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0ce8f41ab7e1_60 .day 29, check_0ce8f41ab7e1_60 .day 30, check_0ce8f41ab7e1_60 .day 31, check_0ce8f41ab7e1_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文
第三十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_8dd29563165c_36 := reached 20260101
theorem rule_8dd29563165c_36 (d : Nat) (h : check_8dd29563165c_36 d) (later : Nat) (le : d ≤ later) :
    check_8dd29563165c_36 later := reached_later h le
example : ¬ check_8dd29563165c_36 20251231 ∧ check_8dd29563165c_36 20260101 := by
  unfold check_8dd29563165c_36 reached
  decide

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文
第二十三条　市场开办者违反本条例第九条第六项规定，有下列情形之一的，由城市管理行政执法部门或者依法确定的其他执法主体责令改正；拒不改正的，处五百元以上二千元以下罚款：
（一）未及时清理市场内各类生活垃圾、建筑垃圾、积水等；
（二）未保持环境卫生设施完好，未保持市场内公共厕所清洁卫生。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_28c996611771_23 := inBand 50000 200000
theorem rule_28c996611771_23 (fen : Nat) :
    check_28c996611771_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_28c996611771_23 49999, check_28c996611771_23 50000, check_28c996611771_23 200000, check_28c996611771_23 200001) =
    (false, true, true, false) := by decide

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文
第二十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_28c996611771_26 := reached 20250301
theorem rule_28c996611771_26 (d : Nat) (h : check_28c996611771_26 d) (later : Nat) (le : d ≤ later) :
    check_28c996611771_26 later := reached_later h le
example : ¬ check_28c996611771_26 20250228 ∧ check_28c996611771_26 20250301 := by
  unfold check_28c996611771_26 reached
  decide

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文
第四条　任何单位和个人应当爱护绿化成果和绿化设施，对破坏城市园林绿化的行为有权进行劝阻、投诉或者举报。
市、县（市、区）人民政府城市园林绿化行政主管部门和镇人民政府应当向社会公布受理投诉、举报的电话和其他联系方式，在接到投诉、举报之日起十五个工作日内将调查处理情况答复投诉人、举报人。
工作日数余量 · 「十五个工作日内」
-/
def check_01d02694f337_4 := remaining .workday 15
theorem rule_01d02694f337_4 (used : Nat) :
    (∃ r : Int, check_01d02694f337_4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_01d02694f337_4 .workday 14, check_01d02694f337_4 .workday 15, check_01d02694f337_4 .workday 16, check_01d02694f337_4 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文
第二十三条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_01d02694f337_23 := reached 20190301
theorem rule_01d02694f337_23 (d : Nat) (h : check_01d02694f337_23 d) (later : Nat) (le : d ≤ later) :
    check_01d02694f337_23 later := reached_later h le
example : ¬ check_01d02694f337_23 20190228 ∧ check_01d02694f337_23 20190301 := by
  unfold check_01d02694f337_23 reached
  decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文
第二十六条　违反本条例第十条第一款规定，未经批准架设杆、管线的，由市容和环境卫生行政主管部门责令限期改正；逾期不改正的，对单位处二千元以上二万元以下罚款，对个人处五十元以上五百元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3a2a65458642_26 := inBand 200000 2000000
theorem rule_3a2a65458642_26 (fen : Nat) :
    check_3a2a65458642_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3a2a65458642_26 199999, check_3a2a65458642_26 200000, check_3a2a65458642_26 2000000, check_3a2a65458642_26 2000001) =
    (false, true, true, false) := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文
第二十七条　违反本条例第十二条规定，擅自占用城市道路、地下通道、广场、绿地以及其他公共场所开展经营活动的以及在县级人民政府市容和环境卫生行政主管部门规定的时间内，超出经营场地的门、窗、外墙进行经营、作业或者堆放物品的，由市容和环境卫生行政主管部门责令改正；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3a2a65458642_27 := inBand 5000 20000
theorem rule_3a2a65458642_27 (fen : Nat) :
    check_3a2a65458642_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3a2a65458642_27 4999, check_3a2a65458642_27 5000, check_3a2a65458642_27 20000, check_3a2a65458642_27 20001) =
    (false, true, true, false) := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文
第三十条　违反本条例第十八条规定，占用公共道路和公共场所从事车辆维修、清洗、装饰和再生资源回收的，由市容和环境卫生行政主管部门责令改正，恢复原状，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3a2a65458642_30 := inBand 50000 200000
theorem rule_3a2a65458642_30 (fen : Nat) :
    check_3a2a65458642_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3a2a65458642_30 49999, check_3a2a65458642_30 50000, check_3a2a65458642_30 200000, check_3a2a65458642_30 200001) =
    (false, true, true, false) := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文
第三十一条　违反本条例第二十二条规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由市容和环境卫生行政主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_3a2a65458642_31 := inBand 200000 2000000
theorem rule_3a2a65458642_31 (fen : Nat) :
    check_3a2a65458642_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3a2a65458642_31 199999, check_3a2a65458642_31 200000, check_3a2a65458642_31 2000000, check_3a2a65458642_31 2000001) =
    (false, true, true, false) := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文
第三十四条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_3a2a65458642_34 := reached 20200101
theorem rule_3a2a65458642_34 (d : Nat) (h : check_3a2a65458642_34 d) (later : Nat) (le : d ≤ later) :
    check_3a2a65458642_34 later := reached_later h le
example : ¬ check_3a2a65458642_34 20191231 ∧ check_3a2a65458642_34 20200101 := by
  unfold check_3a2a65458642_34 reached
  decide

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文
第二十八条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_7f85c67e7fd1_28 := reached 20211101
theorem rule_7f85c67e7fd1_28 (d : Nat) (h : check_7f85c67e7fd1_28 d) (later : Nat) (le : d ≤ later) :
    check_7f85c67e7fd1_28 later := reached_later h le
example : ¬ check_7f85c67e7fd1_28 20211031 ∧ check_7f85c67e7fd1_28 20211101 := by
  unfold check_7f85c67e7fd1_28 reached
  decide

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文
第二十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_d9e259300634_29 := reached 20230701
theorem rule_d9e259300634_29 (d : Nat) (h : check_d9e259300634_29 d) (later : Nat) (le : d ≤ later) :
    check_d9e259300634_29 later := reached_later h le
example : ¬ check_d9e259300634_29 20230630 ∧ check_d9e259300634_29 20230701 := by
  unfold check_d9e259300634_29 reached
  decide

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文
第三十条　违反本条例第二十一条第一款规定，未在指定的地点分类投放生活垃圾的，由城市管理行政主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人依法处五十元罚款。
违反本条例第二十一条第二款规定，单位擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由城市管理行政主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由城市管理行政主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_d0bb90d4f38e_30 := inBand 5000000 50000000
theorem rule_d0bb90d4f38e_30 (fen : Nat) :
    check_d0bb90d4f38e_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d0bb90d4f38e_30 4999999, check_d0bb90d4f38e_30 5000000, check_d0bb90d4f38e_30 50000000, check_d0bb90d4f38e_30 50000001) =
    (false, true, true, false) := by decide

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文
第三十二条　生活垃圾收集、运输、处理单位违反本条例第二十六条、第二十七条规定，有下列情形之一的，由城市管理行政主管部门责令改正，处以罚款，没收违法所得：
（一）收集、运输、处理单位未如实记录生活垃圾来源、类别、数量等情况的，处五千元以上五万元以下的罚款；
（二）在运输过程中沿途丢弃、遗撒生活垃圾的，处五万元以上五十万元以下的罚款；
（三）运输、处理单位将已分类的生活垃圾混合运输或者混合处理，情节严重的，处五万元以上五十万元以下的罚款。
任一情形 · 「生活垃圾收集、运输、处理单位违反本条例第二十六条、第二十七条规定，有下列情形之一的，由城市管理行政主管部门责令改正，处以罚款，没收违法所得：」
-/
def check_d0bb90d4f38e_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d0bb90d4f38e_32 (x1 x2 x3 : Bool) :
    check_d0bb90d4f38e_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d0bb90d4f38e_32, and_assoc]
example : (check_d0bb90d4f38e_32 false false false, check_d0bb90d4f38e_32 false false true, check_d0bb90d4f38e_32 true false false) =
    (false, true, true) := by decide

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文
第十八条　在石窟石刻建设控制地带内禁止下列可能危及石窟石刻安全及其环境的行为：
（一）擅自开山、采石、采砂、采矿、挖坡、挖沟、毁林；
（二）违规升放携带明火的升空物体；
（三）未经批准放飞无人机；
（四）燃放烟花爆竹；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「在石窟石刻建设控制地带内禁止下列可能危及石窟石刻安全及其环境的行为：」
-/
def check_6023f0a55c06_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6023f0a55c06_18 (x1 x2 x3 x4 x5 : Bool) :
    check_6023f0a55c06_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6023f0a55c06_18, and_assoc]
example : (check_6023f0a55c06_18 false false false false false, check_6023f0a55c06_18 false false false false true, check_6023f0a55c06_18 true false false false false) =
    (false, true, true) := by decide

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文
第十九条　在石窟石刻保护范围内禁止下列行为：
（一）擅自修缮石窟石刻；
（二）擅自进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；
（三）擅自迁移、拆除石窟石刻；
（四）刻划、污损或者以其他方式故意损坏石窟石刻；
（五）在非指定地点燃烧香蜡纸烛；
（六）损坏保护设施、设备等基础设施、安全设施；
（七）法律、法规规定的其他禁止行为。
禁止行为 · 「在石窟石刻保护范围内禁止下列行为：」
-/
def check_6023f0a55c06_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6023f0a55c06_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6023f0a55c06_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6023f0a55c06_19, and_assoc]
example : (check_6023f0a55c06_19 false false false false false false false, check_6023f0a55c06_19 false false false false false false true, check_6023f0a55c06_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文
第三十一条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_ba3efecb2ba9_31 := reached 20210101
theorem rule_ba3efecb2ba9_31 (d : Nat) (h : check_ba3efecb2ba9_31 d) (later : Nat) (le : d ≤ later) :
    check_ba3efecb2ba9_31 later := reached_later h le
example : ¬ check_ba3efecb2ba9_31 20201231 ∧ check_ba3efecb2ba9_31 20210101 := by
  unfold check_ba3efecb2ba9_31 reached
  decide

end LocalLaw.Supplement
