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

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文
第六十二条　市人民代表大会及其常务委员会制定并经省人民代表大会常务委员会批准的地方性法规和常务委员会对地方性法规的解释应当在公布之日起十五日内，由常务委员会法制工作机构报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_344d81a25f43_62 := remaining .day 15
theorem rule_344d81a25f43_62 (used : Nat) :
    (∃ r : Int, check_344d81a25f43_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_344d81a25f43_62 .day 14, check_344d81a25f43_62 .day 15, check_344d81a25f43_62 .day 16, check_344d81a25f43_62 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第二十二条　犬只免疫证、犬牌、养犬登记证损毁或者遗失的，养犬人应当在三十日内向原登记部门申请补办。
不得伪造、变造、冒用、转让、赠与、买卖犬只免疫证、养犬登记证、犬牌、电子标识植入证明和动物检疫合格证明。
日数余量 · 「三十日内」
-/
def check_e400bf82e349_22 := remaining .day 30
theorem rule_e400bf82e349_22 (used : Nat) :
    (∃ r : Int, check_e400bf82e349_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e400bf82e349_22 .day 29, check_e400bf82e349_22 .day 30, check_e400bf82e349_22 .day 31, check_e400bf82e349_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第三十一条　携带当地未登记的犬只进入严格管理区的，应当持有效的犬只免疫证明。逗留时间超过三个月的，应于进入之日起十日内按照规定办理养犬登记。
日数余量 · 「十日内」
-/
def check_e400bf82e349_31 := remaining .day 10
theorem rule_e400bf82e349_31 (used : Nat) :
    (∃ r : Int, check_e400bf82e349_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e400bf82e349_31 .day 9, check_e400bf82e349_31 .day 10, check_e400bf82e349_31 .day 11, check_e400bf82e349_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第四十三条　违反本条例规定，养犬人有下列行为之一的，由城市管理部门予以处罚:
（一）违反本条例第十六条第一款规定的，责令限期改正；逾期不改正的，处二百元以上五百元以下罚款，并收容犬只；
（二）违反本条例第十六条第二款规定的，责令限期改正；逾期不改正的，对养犬个人处五百元以上两千元以下罚款，对养犬单位处五千元以上一万元以下罚款，并收容犬只；
（三）违反本条例第十八条第一款、第二十二条第一款、第三十一条规定的，责令限期改正；逾期不改正的，对养犬个人处二百元以上五百元以下罚款，对养犬单位处五百元以上一千元以下罚款，并收容犬只；
（四）违反本条例第二十三条、第二十五条规定的，责令限期改正；逾期不改正的，对养犬个人处二百元以上五百元以下罚款，对养犬单位处五百元以上一千元以下罚款；
（五）违反本条例第二十七条第一、四、五、六、七项和第三十五条第三款、第三十六条规定的，给予警告；警告后仍不改正的，处一百元以上五百元以下罚款；
（六）违反本条例第二十八条第一、二、三、五、六、八项和第二十九条、第三十条规定的，给予警告；警告后仍不改正的，处一百元以上二百元以下罚款；
（七）违反本条例第四十条、第四十一条、第四十二条规定的，责令限期改正；逾期不改正的，对养犬个人处二百元以上五百元以下罚款，对养犬单位处五百元以上一千元以下罚款，注销养犬登记证，并收容犬只。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_e400bf82e349_43 := inBand 50000 200000
theorem rule_e400bf82e349_43 (fen : Nat) :
    check_e400bf82e349_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e400bf82e349_43 49999, check_e400bf82e349_43 50000, check_e400bf82e349_43 200000, check_e400bf82e349_43 200001) =
    (false, true, true, false) := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第四十五条　养犬人违反本条例第十七条未按规定进行免疫的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e400bf82e349_45 := inBand 100000 500000
theorem rule_e400bf82e349_45 (fen : Nat) :
    check_e400bf82e349_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e400bf82e349_45 99999, check_e400bf82e349_45 100000, check_e400bf82e349_45 500000, check_e400bf82e349_45 500001) =
    (false, true, true, false) := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第四十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_e400bf82e349_48 := reached 20230101
theorem rule_e400bf82e349_48 (d : Nat) (h : check_e400bf82e349_48 d) (later : Nat) (le : d ≤ later) :
    check_e400bf82e349_48 later := reached_later h le
example : ¬ check_e400bf82e349_48 20221231 ∧ check_e400bf82e349_48 20230101 := by
  unfold check_e400bf82e349_48 reached
  decide

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文
第四十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_a64400ca802b_47 := reached 20260101
theorem rule_a64400ca802b_47 (d : Nat) (h : check_a64400ca802b_47 d) (later : Nat) (le : d ≤ later) :
    check_a64400ca802b_47 later := reached_later h le
example : ¬ check_a64400ca802b_47 20251231 ∧ check_a64400ca802b_47 20260101 := by
  unfold check_a64400ca802b_47 reached
  decide

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文
第二十三条　禁止任何组织和个人在哈达铺红军长征旧址保护范围内进行下列行为：
（一）擅自修缮、重建、迁移、拆除文物保护对象；
（二）在文物和保护设施上张贴、涂污、刻划、蹬踏、翻越的；
（三）擅自移动或者损毁保护标志、界碑界桩、说明牌、标记牌的；
（四）扭曲、丑化、玷污红色文化的；
（五）法律、法规规定的其他禁止性行为。
禁止行为 · 「禁止任何组织和个人在哈达铺红军长征旧址保护范围内进行下列行为：」
-/
def check_df932d460ccb_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_df932d460ccb_23 (x1 x2 x3 x4 x5 : Bool) :
    check_df932d460ccb_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_df932d460ccb_23, and_assoc]
example : (check_df932d460ccb_23 false false false false false, check_df932d460ccb_23 false false false false true, check_df932d460ccb_23 true false false false false) =
    (false, true, true) := by decide

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文
第三十八条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_df932d460ccb_38 := reached 20230701
theorem rule_df932d460ccb_38 (d : Nat) (h : check_df932d460ccb_38 d) (later : Nat) (le : d ≤ later) :
    check_df932d460ccb_38 later := reached_later h le
example : ¬ check_df932d460ccb_38 20230630 ∧ check_df932d460ccb_38 20230701 := by
  unfold check_df932d460ccb_38 reached
  decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文
第二十三条　城乡水域水体应当保持畅通清洁；水域堤岸应当依照规划设计实施绿化美化，并与周边自然和人文景观相协调；桥梁、管道、闸门、亲水平台等附属设施应当整洁完好。禁止实施下列行为：
（一）占用河道、堤岸及其附属设施进行建设、开展经营、堆放物品等；
（二）向河道、水体、堤岸及其附属设施抛撒、倾倒垃圾、渣土；
（三）其他占用或者造成河道、水体、堤岸及其附属设施污损的行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_f6fb202c9c35_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f6fb202c9c35_23 (x1 x2 x3 : Bool) :
    check_f6fb202c9c35_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f6fb202c9c35_23, and_assoc]
example : (check_f6fb202c9c35_23 false false false, check_f6fb202c9c35_23 false false true, check_f6fb202c9c35_23 true false false) =
    (false, true, true) := by decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文
第三十七条　违反本条例第二十条第三款规定，集贸市场经营管理人未按照垃圾分类标准设置垃圾分类收集容器的，由市、县（区）城乡环境卫生综合治理主管部门责令限期改正，逾期未改正的，对单位处一千元以上五千元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_f6fb202c9c35_37 := inBand 100000 500000
theorem rule_f6fb202c9c35_37 (fen : Nat) :
    check_f6fb202c9c35_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f6fb202c9c35_37 99999, check_f6fb202c9c35_37 100000, check_f6fb202c9c35_37 500000, check_f6fb202c9c35_37 500001) =
    (false, true, true, false) := by decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文
第四十条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_f6fb202c9c35_40 := reached 20260815
theorem rule_f6fb202c9c35_40 (d : Nat) (h : check_f6fb202c9c35_40 d) (later : Nat) (le : d ≤ later) :
    check_f6fb202c9c35_40 later := reached_later h le
example : ¬ check_f6fb202c9c35_40 20260814 ∧ check_f6fb202c9c35_40 20260815 := by
  unfold check_f6fb202c9c35_40 reached
  decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第三十八条　违反本条例第二十四条第二款规定，建设单位只售不租拒绝出租，将未处置且空置的业主共有停车位不优先出租给本住宅小区内业主或者将多余停车位出租给本住宅小区外使用人租赁期限超过六个月的，由市、县（区）住建部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0eab1c420efe_38 := inBand 5000000 10000000
theorem rule_0eab1c420efe_38 (fen : Nat) :
    check_0eab1c420efe_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0eab1c420efe_38 4999999, check_0eab1c420efe_38 5000000, check_0eab1c420efe_38 10000000, check_0eab1c420efe_38 10000001) =
    (false, true, true, false) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第三十九条　违反本条例第二十八条第一、二、三、四项规定，停车场经营者未遵守相关规定的，由县（区）住建部门或者城市管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0eab1c420efe_39 := inBand 100000 500000
theorem rule_0eab1c420efe_39 (fen : Nat) :
    check_0eab1c420efe_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0eab1c420efe_39 99999, check_0eab1c420efe_39 100000, check_0eab1c420efe_39 500000, check_0eab1c420efe_39 500001) =
    (false, true, true, false) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第四十条　违反本条例第二十九条规定，停车场经营者擅自停止经营的，由县（区）住建部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0eab1c420efe_40 := inBand 1000000 3000000
theorem rule_0eab1c420efe_40 (fen : Nat) :
    check_0eab1c420efe_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0eab1c420efe_40 999999, check_0eab1c420efe_40 1000000, check_0eab1c420efe_40 3000000, check_0eab1c420efe_40 3000001) =
    (false, true, true, false) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第四十四条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_0eab1c420efe_44 := reached 20231201
theorem rule_0eab1c420efe_44 (d : Nat) (h : check_0eab1c420efe_44 d) (later : Nat) (le : d ≤ later) :
    check_0eab1c420efe_44 later := reached_later h le
example : ¬ check_0eab1c420efe_44 20231130 ∧ check_0eab1c420efe_44 20231201 := by
  unfold check_0eab1c420efe_44 reached
  decide

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文
第十七条　南北两山绿化范围内，除法律、法规禁止的行为外，还不得实施下列行为：
（一）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（二）擅自攀折、采挖苗木或者损害绿化植被；
（三）其他损害绿化的行为。
禁止行为 · 「南北两山绿化范围内，除法律、法规禁止的行为外，还不得实施下列行为：」
-/
def check_2147d27e730c_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2147d27e730c_17 (x1 x2 x3 : Bool) :
    check_2147d27e730c_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2147d27e730c_17, and_assoc]
example : (check_2147d27e730c_17 false false false, check_2147d27e730c_17 false false true, check_2147d27e730c_17 true false false) =
    (false, true, true) := by decide

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文
第二十四条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_2147d27e730c_24 := reached 20260501
theorem rule_2147d27e730c_24 (d : Nat) (h : check_2147d27e730c_24 d) (later : Nat) (le : d ≤ later) :
    check_2147d27e730c_24 later := reached_later h le
example : ¬ check_2147d27e730c_24 20260430 ∧ check_2147d27e730c_24 20260501 := by
  unfold check_2147d27e730c_24 reached
  decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第十二条　符合法律、法规规定的业主大会成立条件的，建设单位应当及时、真实、完整地向物业所在地的乡（镇）人民政府、街道办事处报送筹备首次业主大会会议所需的文件资料。乡（镇）人民政府、街道办事处在收到符合要求的资料后，应当依法组织开展筹备工作。乡（镇）人民政府、街道办事处应当在收到申请后六十日内，负责组织、指导成立首次业主大会会议筹备组。
业主大会筹备组中业主代表产生困难或者筹备工作无法推进的，乡（镇）人民政府、街道办事处可以指定村（居）民委员会工作人员临时担任筹备组成员，直至业主代表产生。筹备工作及首次业主大会会议应当在基层组织的指导下依法规范进行。
日数余量 · 「六十日内」
-/
def check_7c74d41aef51_12 := remaining .day 60
theorem rule_7c74d41aef51_12 (used : Nat) :
    (∃ r : Int, check_7c74d41aef51_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_7c74d41aef51_12 .day 59, check_7c74d41aef51_12 .day 60, check_7c74d41aef51_12 .day 61, check_7c74d41aef51_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第十三条　业主委员会是业主大会的执行机构，由业主大会选举产生，对业主大会负责，接受业主大会以及业主的监督，按照依法通过的业主委员会工作规则开展工作。
业主委员会成员由本物业服务区域内符合法律、法规规定条件的业主或者业主授权的代表担任。
业主委员会每名成员具有同等表决权，人数、任期等应当符合法律、法规规定。业主委员会成员以及候补委员的条件、人数、选举方式、任期等具体事项由业主大会议事规则规定。
业主委员会应当自选举产生之日起三十日内向县（区）人民政府住房和城乡建设主管部门和物业所在地乡（镇）人民政府、街道办事处备案。乡（镇）人民政府、街道办事处应当在收到备案材料后五个工作日内进行登记，七个工作日内将备案材料抄送县（区）人民政府住房和城乡建设主管部门、公安机关。
业主大会或者业主委员会在备案后，凭备案证明和依法申请取得的统一社会信用代码向银行申请开立业主共有资金账户，在共有资金账户中设立业主委员会工作经费和补贴科目。
业主委员会应当将相关情况在物业服务区域显著位置公告。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_7c74d41aef51_13 := remaining .day 30
theorem rule_7c74d41aef51_13 (used : Nat) :
    (∃ r : Int, check_7c74d41aef51_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7c74d41aef51_13 .day 29, check_7c74d41aef51_13 .day 30, check_7c74d41aef51_13 .day 31, check_7c74d41aef51_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第十四条　业主委员会及其成员应当遵守法律、法规和管理规约，诚实守信、勤勉尽责，不得有下列行为：
（一）挪用、侵占业主共有财产；
（二）非法索取、收受建设单位、物业服务人或者有利害关系业主提供的利益或者报酬；
（三）利用职务之便要求在物业服务企业内任职或者减免其个人物业服务费；
（四）擅自以业主大会或者业主委员会的名义从事活动；
（五）其他有损业主共同利益或者可能影响其公正履行职责的行为。
禁止行为 · 「业主委员会及其成员应当遵守法律、法规和管理规约，诚实守信、勤勉尽责，不得有下列行为：」
-/
def check_7c74d41aef51_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7c74d41aef51_14 (x1 x2 x3 x4 x5 : Bool) :
    check_7c74d41aef51_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7c74d41aef51_14, and_assoc]
example : (check_7c74d41aef51_14 false false false false false, check_7c74d41aef51_14 false false false false true, check_7c74d41aef51_14 true false false false false) =
    (false, true, true) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第十七条　乡（镇）人民政府、街道办事处应当在有下列情形之一的住宅小区组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）连续两次以上组建业主大会筹备组失败的；
（三）具备首次业主大会会议召开条件，经筹备组两次组织仍未能召开的；
（四）筹备组两次组织召开首次业主大会会议仍未选举产生业主委员会的；
（五）业主委员会因任期届满、成员缺额、被罢免等情形，需要重新选举，经两次选举仍不能产生新的业主委员会的；
（六）其他需要组建物业管理委员会的情形。
任一情形 · 「乡（镇）人民政府、街道办事处应当在有下列情形之一的住宅小区组建物业管理委员会：」
-/
def check_7c74d41aef51_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7c74d41aef51_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7c74d41aef51_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7c74d41aef51_17, and_assoc]
example : (check_7c74d41aef51_17 false false false false false false, check_7c74d41aef51_17 false false false false false true, check_7c74d41aef51_17 true false false false false false) =
    (false, true, true) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第四十七条　物业服务人违反本条例第二十八条规定，有下列情形之一的，由市、县（区）人民政府住房和城乡建设主管部门依据职权予以查处：
（一）违反第一项规定的，责令限期改正；
（二）违反第二项规定的，责令限期改正，给予警告，并对个人处一千元以上一万元以下的罚款，对单位处五万元以上二十万元以下的罚款。所得收益用于物业服务区域内物业共有部分的维修、养护，剩余部分按照业主大会的决定使用；给业主造成损失的，依法承担赔偿责任；
（三）违反第四项规定的，责令限期改正，处委托合同价款百分之三十以上百分之五十以下的罚款。委托所得收益，用于物业服务区域内物业共有部分的维修、养护，剩余部分按照业主大会的决定使用；给业主造成损失的，依法承担赔偿责任；
（四）违反第三、五项规定的，责令限期改正，拒不改正的，纳入企业信用档案。违反治安管理规定的，由公安机关依法查处；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_7c74d41aef51_47 := inBand 100000 1000000
theorem rule_7c74d41aef51_47 (fen : Nat) :
    check_7c74d41aef51_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7c74d41aef51_47 99999, check_7c74d41aef51_47 100000, check_7c74d41aef51_47 1000000, check_7c74d41aef51_47 1000001) =
    (false, true, true, false) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第四十八条　违反本条例第三十九条第二款的，由市、县（区）人民政府指定的部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_7c74d41aef51_48 := inBand 20000 100000
theorem rule_7c74d41aef51_48 (fen : Nat) :
    check_7c74d41aef51_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7c74d41aef51_48 19999, check_7c74d41aef51_48 20000, check_7c74d41aef51_48 100000, check_7c74d41aef51_48 100001) =
    (false, true, true, false) := by decide

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文
第二十四条　分散式饮用水水源地保护范围内，除遵守法律、法规有关规定外，禁止下列行为：
（一）修建渗水的厕所、化粪池和渗水坑，利用废弃井排放污水；
（二）设立生活垃圾的收集、转运站；
（三）堆放医疗垃圾；
（四）堆放有毒有害物质和化学物质，设立有毒、有害化学物品仓库、堆栈；
（五）随意丢弃和处置农药包装物及清洗器械；
（六）建设规模化畜禽养殖场、养殖小区；
（七）新建、改建、扩建排放污染物的建设项目；
（八）其他可能污染饮用水水体的活动。
禁止行为 · 「分散式饮用水水源地保护范围内，除遵守法律、法规有关规定外，禁止下列行为：」
-/
def check_83f1837a87aa_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_83f1837a87aa_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_83f1837a87aa_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_83f1837a87aa_24, and_assoc]
example : (check_83f1837a87aa_24 false false false false false false false false, check_83f1837a87aa_24 false false false false false false false true, check_83f1837a87aa_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文
第三十九条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_83f1837a87aa_39 := reached 20260815
theorem rule_83f1837a87aa_39 (d : Nat) (h : check_83f1837a87aa_39 d) (later : Nat) (le : d ≤ later) :
    check_83f1837a87aa_39 later := reached_later h le
example : ¬ check_83f1837a87aa_39 20260814 ∧ check_83f1837a87aa_39 20260815 := by
  unfold check_83f1837a87aa_39 reached
  decide

end LocalLaw.Supplement
