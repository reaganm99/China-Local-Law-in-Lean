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

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文
第三十五条　地方性法规案经常务委员会会议第一次审议后，有关委员会与法制委员会、法制工作委员会协商一致，认为可以进入继续审议程序的，应当在5个工作日内，将常务委员会组成人员的审议意见以及其他有关材料移交法制工作委员会。有关委员会认为审议意见中提出的重大意见一时难以协调解决的，应当与法制委员会、法制工作委员会和提案人协商，并向主任会议报告协商意见，由主任会议决定该法规草案继续审议、暂缓审议或者搁置审议。
工作日数余量 · 「5个工作日内」
-/
def check_d7c735d0cee7_35 := remaining .workday 5
theorem rule_d7c735d0cee7_35 (used : Nat) :
    (∃ r : Int, check_d7c735d0cee7_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d7c735d0cee7_35 .workday 4, check_d7c735d0cee7_35 .workday 5, check_d7c735d0cee7_35 .workday 6, check_d7c735d0cee7_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文
第四十四条　地方性法规经省人民代表大会常务委员会批准后，由常务委员会在30日内发布公告予以公布，并于公布后10日内将公告、地方性法规文本及草案说明等有关备案材料报送省人民代表大会常务委员会。
地方性法规被修改的，应当公布新的地方性法规文本。
地方性法规被废止的，除由其他地方性法规规定废止该法规以外，由常务委员会发布公告予以公布。
日数余量 · 「10日内」
-/
def check_d7c735d0cee7_44 := remaining .day 10
theorem rule_d7c735d0cee7_44 (used : Nat) :
    (∃ r : Int, check_d7c735d0cee7_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d7c735d0cee7_44 .day 9, check_d7c735d0cee7_44 .day 10, check_d7c735d0cee7_44 .day 11, check_d7c735d0cee7_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文
第四十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_0e62bd00764a_47 := reached 20240101
theorem rule_0e62bd00764a_47 (d : Nat) (h : check_0e62bd00764a_47 d) (later : Nat) (le : d ≤ later) :
    check_0e62bd00764a_47 later := reached_later h le
example : ¬ check_0e62bd00764a_47 20231231 ∧ check_0e62bd00764a_47 20240101 := by
  unfold check_0e62bd00764a_47 reached
  decide

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文
第十六条　古茶树资源保护范围内禁止下列行为：
（一）擅自采伐、损毁、移植古茶树或者其他林木、植被；
（二）擅自取土、采矿、采石、采砂，爆破、钻探、挖掘，开垦、烧荒；
（三）排放、倾倒、填埋不符合国家、省、市规定标准的废气、废水、固体废物和其他有毒有害物质；
（四）施用有害于古茶树生长或者品质的化肥、化学农药、生长调节剂；
（五）种植对古茶树生长或者品质有不良影响的植物；
（六）伪造、破坏或者擅自移动保护标志、挂牌；
（七）其他危害古茶树资源或者影响古茶树生存环境的行为。
禁止行为 · 「古茶树资源保护范围内禁止下列行为：」
-/
def check_c20b556d0919_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c20b556d0919_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c20b556d0919_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c20b556d0919_16, and_assoc]
example : (check_c20b556d0919_16 false false false false false false false, check_c20b556d0919_16 false false false false false false true, check_c20b556d0919_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文
第二十六条　违反本条例第十四条第二款规定的，由县（区）林业行政部门责令停止违法行为，并处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_c20b556d0919_26 := inBand 20000 100000
theorem rule_c20b556d0919_26 (fen : Nat) :
    check_c20b556d0919_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c20b556d0919_26 19999, check_c20b556d0919_26 20000, check_c20b556d0919_26 100000, check_c20b556d0919_26 100001) =
    (false, true, true, false) := by decide

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文
第二十七条　违反本条例第十六条规定的，由县（区）林业行政部门责令停止违法行为，并按照下列规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）违反第一项规定的，没收违法所得，涉及古茶树的，每株并处6000元以上3万元以下罚款，其他林木、植被并处其价值5倍以上10倍以下罚款。
（二）违反第二项、第三项规定的，责令限期恢复原状或者采取补救措施，并处600元以上3000元以下罚款；情节严重的，处3000元以上1万元以下罚款。
（三）违反第四项规定的，处200元以上1000元以下罚款。
（四）违反第五项规定的，责令限期改正，恢复原状，并处200元以上1000元以下罚款。
（五）违反第六项规定的，责令限期恢复，并处200元以上1000元以下罚款。
罚款区间 · 「6000元以上3万元以下罚款」
-/
def check_c20b556d0919_27 := inBand 600000 3000000
theorem rule_c20b556d0919_27 (fen : Nat) :
    check_c20b556d0919_27 fen = true ↔ 600000 ≤ fen ∧ fen - 600000 ≤ 2400000 :=
  offset_iff 600000 3000000 fen (by decide)
example : (check_c20b556d0919_27 599999, check_c20b556d0919_27 600000, check_c20b556d0919_27 3000000, check_c20b556d0919_27 3000001) =
    (false, true, true, false) := by decide

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文
第三十条　本条例自2018年7月1日起施行。
施行日 · 「本条例自2018年7月1日起施行。」
-/
def check_c20b556d0919_30 := reached 20180701
theorem rule_c20b556d0919_30 (d : Nat) (h : check_c20b556d0919_30 d) (later : Nat) (le : d ≤ later) :
    check_c20b556d0919_30 later := reached_later h le
example : ¬ check_c20b556d0919_30 20180630 ∧ check_c20b556d0919_30 20180701 := by
  unfold check_c20b556d0919_30 reached
  decide

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文
第十七条　在思茅城区河道管理和保护范围内禁止下列行为：
（一）在禁止水域内游泳、垂钓、捕鱼；
（二）清洗生产用具、生活物品、机动车，放养畜禽；
（三）种植蔬菜、农作物等；
（四）倾倒、堆放、填埋矿渣、石渣、煤灰、泥土、生活垃圾、动物尸体等；
（五）毁坏各类水工程、护岸、闸门以及防汛、水文、环保监测等设施；
（六）在河道内设置影响行洪的建筑物、构筑物、障碍物或者种植阻碍行洪的林木等；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在思茅城区河道管理和保护范围内禁止下列行为：」
-/
def check_c0f3b68a7826_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c0f3b68a7826_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c0f3b68a7826_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c0f3b68a7826_17, and_assoc]
example : (check_c0f3b68a7826_17 false false false false false false false, check_c0f3b68a7826_17 false false false false false false true, check_c0f3b68a7826_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文
第二十一条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_c0f3b68a7826_21 := reached 20230101
theorem rule_c0f3b68a7826_21 (d : Nat) (h : check_c0f3b68a7826_21 d) (later : Nat) (le : d ≤ later) :
    check_c0f3b68a7826_21 later := reached_later h le
example : ¬ check_c0f3b68a7826_21 20221231 ∧ check_c0f3b68a7826_21 20230101 := by
  unfold check_c0f3b68a7826_21 reached
  decide

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文
第三十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_0e8aec98c0c4_38 := reached 20200901
theorem rule_0e8aec98c0c4_38 (d : Nat) (h : check_0e8aec98c0c4_38 d) (later : Nat) (le : d ≤ later) :
    check_0e8aec98c0c4_38 later := reached_later h le
example : ¬ check_0e8aec98c0c4_38 20200831 ∧ check_0e8aec98c0c4_38 20200901 := by
  unfold check_0e8aec98c0c4_38 reached
  decide

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文
第十四条　二级保护区内禁止下列行为：
（一）擅自采伐、损毁、移植古茶树或者其他林木、植被；
（二）破坏土地资源，擅自取土、采矿、采石、采砂，爆破、钻探、挖掘，开垦、烧荒；
（三）实施影响古茶树生长行为；
（四）种植对古茶树生长有不良影响的植物；
（五）擅自引进、释放或者丢弃外来种子、苗木和野生动植物等外来物种；
（六）破坏或者擅自移动保护标志、挂牌，擅自移动、破坏界桩；
（七）新建、改建、扩建不符合文化景观保护规划的建筑物、构筑物或者设施；
（八）擅自设置、张贴广告；
（九）法律、法规禁止的其他行为。
禁止行为 · 「二级保护区内禁止下列行为：」
-/
def check_a29d372d04ca_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a29d372d04ca_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a29d372d04ca_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a29d372d04ca_14, and_assoc]
example : (check_a29d372d04ca_14 false false false false false false false false false, check_a29d372d04ca_14 false false false false false false false false true, check_a29d372d04ca_14 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文
第十五条　一级保护区内禁止下列行为：
（一）开发房地产，建设度假村、疗养院、工业厂房等；
（二）修坟立碑；
（三）损毁、分隔防护林、传统民居建筑；
（四）二级保护区内禁止的行为。
禁止行为 · 「一级保护区内禁止下列行为：」
-/
def check_a29d372d04ca_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a29d372d04ca_15 (x1 x2 x3 x4 : Bool) :
    check_a29d372d04ca_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a29d372d04ca_15, and_assoc]
example : (check_a29d372d04ca_15 false false false false, check_a29d372d04ca_15 false false false true, check_a29d372d04ca_15 true false false false) =
    (false, true, true) := by decide

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_a29d372d04ca_30 := reached 20230101
theorem rule_a29d372d04ca_30 (d : Nat) (h : check_a29d372d04ca_30 d) (later : Nat) (le : d ≤ later) :
    check_a29d372d04ca_30 later := reached_later h le
example : ¬ check_a29d372d04ca_30 20221231 ∧ check_a29d372d04ca_30 20230101 := by
  unfold check_a29d372d04ca_30 reached
  decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第二十一条　任何单位和个人不得有下列行为：
（一）未经许可从事河道采砂活动；
（二）涂改、伪造、变造河道采砂许可证从事河道采砂活动；
（三）买卖、出租、出借或者以其他方式转让河道采砂许可证。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4f12ed2a15e7_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4f12ed2a15e7_21 (x1 x2 x3 : Bool) :
    check_4f12ed2a15e7_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4f12ed2a15e7_21, and_assoc]
example : (check_4f12ed2a15e7_21 false false false, check_4f12ed2a15e7_21 false false true, check_4f12ed2a15e7_21 true false false) =
    (false, true, true) := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第二十七条　任何单位和个人不得有下列行为：
（一）在可采区以外或者禁采期进行采砂活动；
（二）在河道内堆积砂石、废弃物或者筑堤拦河蓄砂等影响行洪、航运、河道安全；
（三）危害堤防、桥梁、道路、航道、港口、码头、水工建筑物、输变电线路安全；
（四）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4f12ed2a15e7_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4f12ed2a15e7_27 (x1 x2 x3 x4 : Bool) :
    check_4f12ed2a15e7_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4f12ed2a15e7_27, and_assoc]
example : (check_4f12ed2a15e7_27 false false false false, check_4f12ed2a15e7_27 false false false true, check_4f12ed2a15e7_27 true false false false) =
    (false, true, true) := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第二十九条　违反本条例第二十一条第一项规定的，由县（区）人民政府水行政主管部门责令停止违法行为，没收违法所得，并处3万元以上5万元以下罚款；情节严重的，并处5万元以上10万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第二十一条第二项、第三项规定的，由县（区）人民政府水行政主管部门收缴或者吊销河道采砂许可证，没收违法所得，并处1万元以上3万元以下罚款；情节严重的，并处3万元以上5万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_4f12ed2a15e7_29 := inBand 5000000 10000000
theorem rule_4f12ed2a15e7_29 (fen : Nat) :
    check_4f12ed2a15e7_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4f12ed2a15e7_29 4999999, check_4f12ed2a15e7_29 5000000, check_4f12ed2a15e7_29 10000000, check_4f12ed2a15e7_29 10000001) =
    (false, true, true, false) := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第三十一条　违反本条例第二十六条第一项规定的，由县（区）人民政府水行政主管部门责令限期改正；逾期未改正的，处500元罚款。
违反本条例第二十六条第二项规定的，由县（区）人民政府水行政主管部门责令限期改正，可以处1万元以上3万元以下罚款；情节严重的，处3万元以上5万元以下罚款。
违反本条例第二十六条第三项规定的，由县（区）人民政府水行政主管部门责令限期整改；逾期不整改的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_4f12ed2a15e7_31 := inBand 1000000 3000000
theorem rule_4f12ed2a15e7_31 (fen : Nat) :
    check_4f12ed2a15e7_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4f12ed2a15e7_31 999999, check_4f12ed2a15e7_31 1000000, check_4f12ed2a15e7_31 3000000, check_4f12ed2a15e7_31 3000001) =
    (false, true, true, false) := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第三十二条　违反本条例第二十七条第一项规定的，由县（区）人民政府水行政主管部门责令停止违法行为，查封、扣押采砂机具、船舶，没收违法所得，并处3万元以上5万元以下罚款；情节严重的，并处5万元以上10万元以下罚款。
违反本条例第二十七条第二项、第三项规定的，由县（区）人民政府水行政主管部门责令停止违法行为，采取补救措施，可以处1万元以上2万元以下罚款；情节严重的，处2万元以上5万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_4f12ed2a15e7_32 := inBand 3000000 5000000
theorem rule_4f12ed2a15e7_32 (fen : Nat) :
    check_4f12ed2a15e7_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_4f12ed2a15e7_32 2999999, check_4f12ed2a15e7_32 3000000, check_4f12ed2a15e7_32 5000000, check_4f12ed2a15e7_32 5000001) =
    (false, true, true, false) := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文
第三十五条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_4f12ed2a15e7_35 := reached 20200101
theorem rule_4f12ed2a15e7_35 (d : Nat) (h : check_4f12ed2a15e7_35 d) (later : Nat) (le : d ≤ later) :
    check_4f12ed2a15e7_35 later := reached_later h le
example : ¬ check_4f12ed2a15e7_35 20191231 ∧ check_4f12ed2a15e7_35 20200101 := by
  unfold check_4f12ed2a15e7_35 reached
  decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文
第四十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_445492ab2ce7_43 := reached 20250101
theorem rule_445492ab2ce7_43 (d : Nat) (h : check_445492ab2ce7_43 d) (later : Nat) (le : d ≤ later) :
    check_445492ab2ce7_43 later := reached_later h le
example : ¬ check_445492ab2ce7_43 20241231 ∧ check_445492ab2ce7_43 20250101 := by
  unfold check_445492ab2ce7_43 reached
  decide

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文
第十七条　违反本条例第九条第二款规定的，由县（区）文化和旅游行政部门按照以下规定予以处罚；造成损失的，依法承担民事责任；构成违反治安管理行为的，由县（区）公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）擅自移动、涂改、损毁保护标志的，责令改正；拒不改正的，给予警告，可以并处300元以下的罚款；
（二）刻划、涂污、故意损坏物质文化遗产本体及其附属设施的，责令改正；拒不改正的，给予警告，可以并处100元以上500元以下的罚款；情节严重的，处500元以上1000元以下的罚款；
（三）损毁物质文化遗产本体及其附属设施的，处2000元以上1万元以下的罚款；情节严重的，处1万元以上5万元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def check_a6f9c0e63912_17 := inBand 10000 50000
theorem rule_a6f9c0e63912_17 (fen : Nat) :
    check_a6f9c0e63912_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_a6f9c0e63912_17 9999, check_a6f9c0e63912_17 10000, check_a6f9c0e63912_17 50000, check_a6f9c0e63912_17 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
