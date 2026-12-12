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

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文
第十六条　拟提请常务委员会会议第一次审议的法规案，一般应当在常务委员会会议召开的三十日前报送常务委员会办公室。常务委员会办公室应当在三日内将法规案交法制工作委员会和有关的专门委员会或者工作委员会，有关的专门委员会或者工作委员会应当就立法的必要性、可行性和合法性，立法条件是否成熟、立法内容是否科学合理，进行审查，提出意见，向主任会议报告。
列入常务委员会会议议程的法规案，常务委员会办公室一般应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数余量 · 「三日内」
-/
def check_a743fc9b5b9e_16 := remaining .day 3
theorem rule_a743fc9b5b9e_16 (used : Nat) :
    (∃ r : Int, check_a743fc9b5b9e_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a743fc9b5b9e_16 .day 2, check_a743fc9b5b9e_16 .day 3, check_a743fc9b5b9e_16 .day 4, check_a743fc9b5b9e_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文
第二十五条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《拂晓报》、市人大网站上全文公布，并在《宿州市人民代表大会常务委员会公报》上全文刊登。
在《宿州市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_a743fc9b5b9e_25 := remaining .day 20
theorem rule_a743fc9b5b9e_25 (used : Nat) :
    (∃ r : Int, check_a743fc9b5b9e_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a743fc9b5b9e_25 .day 19, check_a743fc9b5b9e_25 .day 20, check_a743fc9b5b9e_25 .day 21, check_a743fc9b5b9e_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文
第三十条　法规部分条文的修改和废止程序，适用本规定。
法规部分条文被修改或者废止的，应当于省人民代表大会常务委员会批准之日起二十日内公布修改或者废止的决定，并同时公布新的法规文本。
日数余量 · 「二十日内」
-/
def check_a743fc9b5b9e_30 := remaining .day 20
theorem rule_a743fc9b5b9e_30 (used : Nat) :
    (∃ r : Int, check_a743fc9b5b9e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a743fc9b5b9e_30 .day 19, check_a743fc9b5b9e_30 .day 20, check_a743fc9b5b9e_30 .day 21, check_a743fc9b5b9e_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文
第二十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_6504949c0f4e_23 := reached 20230101
theorem rule_6504949c0f4e_23 (d : Nat) (h : check_6504949c0f4e_23 d) (later : Nat) (le : d ≤ later) :
    check_6504949c0f4e_23 later := reached_later h le
example : ¬ check_6504949c0f4e_23 20221231 ∧ check_6504949c0f4e_23 20230101 := by
  unfold check_6504949c0f4e_23 reached
  decide

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文
第十一条　违反本条例第七条规定的，按照下列规定处罚：
（一）中小学校、幼儿园、托育机构和其他未成年人集中活动场所的经营者或者管理者对违反规定的吸烟行为未劝阻的，由本条例第三条规定的市、县（区）人民政府有关部门给予警告，并处一千元以上五千元以下罚款；
（二）其他禁止吸烟场所的经营者或者管理者对违反规定的吸烟行为未劝阻的，由本条例第三条规定的市、县（区）人民政府有关部门给予警告，可以并处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e0afbd5dfaa8_11 := inBand 100000 500000
theorem rule_e0afbd5dfaa8_11 (fen : Nat) :
    check_e0afbd5dfaa8_11 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e0afbd5dfaa8_11 99999, check_e0afbd5dfaa8_11 100000, check_e0afbd5dfaa8_11 500000, check_e0afbd5dfaa8_11 500001) =
    (false, true, true, false) := by decide

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文
第十二条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_e0afbd5dfaa8_12 := reached 20240801
theorem rule_e0afbd5dfaa8_12 (d : Nat) (h : check_e0afbd5dfaa8_12 d) (later : Nat) (le : d ≤ later) :
    check_e0afbd5dfaa8_12 later := reached_later h le
example : ¬ check_e0afbd5dfaa8_12 20240731 ∧ check_e0afbd5dfaa8_12 20240801 := by
  unfold check_e0afbd5dfaa8_12 reached
  decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文
第三十七条　违反本条例第二十五条规定，在公园内擅自摆摊设点的，由城市管理部门责令改正，可给予警告，并可处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ad63e44c3c02_37 := inBand 10000 50000
theorem rule_ad63e44c3c02_37 (fen : Nat) :
    check_ad63e44c3c02_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ad63e44c3c02_37 9999, check_ad63e44c3c02_37 10000, check_ad63e44c3c02_37 50000, check_ad63e44c3c02_37 50001) =
    (false, true, true, false) := by decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文
第三十八条　违反本条例第二十七条第二款规定，游人开展健身娱乐活动所产生的环境噪声超过限值的，由城市管理部门说服教育，责令改正；拒不改正的，给予警告，可以处二百元以上一千元以下罚款。
违反本条例第二十七条第三款规定，医院、学校、住宅等噪声敏感建筑物周边五十米以内的公园区域内，在午间、夜间、中考和高考等特殊期间使用音响器材，开展娱乐、集会等活动，制造噪声干扰他人正常生活的，由城市管理部门给予警告；警告后不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ad63e44c3c02_38 := inBand 20000 100000
theorem rule_ad63e44c3c02_38 (fen : Nat) :
    check_ad63e44c3c02_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ad63e44c3c02_38 19999, check_ad63e44c3c02_38 20000, check_ad63e44c3c02_38 100000, check_ad63e44c3c02_38 100001) =
    (false, true, true, false) := by decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文
第三十九条　违反本条例第三十条规定，游人携带犬只进入禁止进入的公园或者其部分区域的，由城市管理部门处五十元以上一百元以下罚款；未即时清除犬只粪便，影响环境卫生的，由城市管理部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_ad63e44c3c02_39 := inBand 5000 10000
theorem rule_ad63e44c3c02_39 (fen : Nat) :
    check_ad63e44c3c02_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_ad63e44c3c02_39 4999, check_ad63e44c3c02_39 5000, check_ad63e44c3c02_39 10000, check_ad63e44c3c02_39 10001) =
    (false, true, true, false) := by decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文
第四十条　违反本条例第三十三条第四项规定，在非指定区域游泳、露营和营火的，由城市管理部门责令限期改正，逾期未改正的，处二百元以上一千元以下罚款。
违反本条例第三十三条第四项规定，在非指定区域烧烤的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ad63e44c3c02_40 := inBand 20000 100000
theorem rule_ad63e44c3c02_40 (fen : Nat) :
    check_ad63e44c3c02_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ad63e44c3c02_40 19999, check_ad63e44c3c02_40 20000, check_ad63e44c3c02_40 100000, check_ad63e44c3c02_40 100001) =
    (false, true, true, false) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第十一条　任何单位和个人有权对违反本条例的行为进行劝阻、投诉和举报。
市住房和城乡建设主管部门、县（区）人民政府确定的农村垃圾治理主管部门应当建立举报投诉制度，公布举报投诉电话、信箱和电子邮箱等；接到举报后，应当在十五日内作出处理，并将处理结果反馈举报人。对于不属于本部门职权范围内的，应当及时移送相关部门处理，并将移送情况反馈举报人。相关部门应当及时处理，并将处理结果反馈市住房和城乡建设主管部门、县（区）人民政府确定的农村垃圾治理主管部门。
日数余量 · 「十五日内」
-/
def check_224267fe70b0_11 := remaining .day 15
theorem rule_224267fe70b0_11 (used : Nat) :
    (∃ r : Int, check_224267fe70b0_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_224267fe70b0_11 .day 14, check_224267fe70b0_11 .day 15, check_224267fe70b0_11 .day 16, check_224267fe70b0_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第二十九条　违反本条例第十八条规定，擅自拆除、迁移、改建、停用农村垃圾收集、转运、处置设施、场所或者擅自改变其用途的，由县（区）人民政府确定的农村垃圾治理主管部门责令停止违法行为，限期改正，逾期不能改正或者造成严重后果的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_224267fe70b0_29 := inBand 1000000 10000000
theorem rule_224267fe70b0_29 (fen : Nat) :
    check_224267fe70b0_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_224267fe70b0_29 999999, check_224267fe70b0_29 1000000, check_224267fe70b0_29 10000000, check_224267fe70b0_29 10000001) =
    (false, true, true, false) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第三十条　违反本条例第十九条规定，随意倾倒、丢弃、抛撒、堆放、焚烧垃圾或者非法向农村转移堆弃垃圾的，由县（区）人民政府确定的农村垃圾治理主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治。
违反本条例第十九条第一款规定，个人随意倾倒、丢弃、抛撒、堆放、焚烧垃圾的，由县（区）人民政府确定的农村垃圾治理主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_224267fe70b0_30 := inBand 10000000 100000000
theorem rule_224267fe70b0_30 (fen : Nat) :
    check_224267fe70b0_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_224267fe70b0_30 9999999, check_224267fe70b0_30 10000000, check_224267fe70b0_30 100000000, check_224267fe70b0_30 100000001) =
    (false, true, true, false) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第三十二条　违反本条例第二十四条规定，将已分类的垃圾混合投放的，由县（区）人民政府确定的农村垃圾治理主管部门责令限期改正，逾期不能改正或者造成严重后果的，处二百元以下罚款。
违反本条例第二十四条规定，将已分类的垃圾混合收集、运输的，由县（区）人民政府确定的农村垃圾治理主管部门对垃圾收集、运输单位处五千元以上三万元以下罚款。
违反本条例第二十四条规定，将已分类的垃圾混合处置的，由县（区）人民政府确定的农村垃圾治理主管部门对垃圾集中转运、处置设施、场所的运行管理单位处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_224267fe70b0_32 := inBand 500000 3000000
theorem rule_224267fe70b0_32 (fen : Nat) :
    check_224267fe70b0_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_224267fe70b0_32 499999, check_224267fe70b0_32 500000, check_224267fe70b0_32 3000000, check_224267fe70b0_32 3000001) =
    (false, true, true, false) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第三十三条　农村垃圾收集、运输单位违反本条例第二十七条第一项、第二项规定的，由县（区）人民政府确定的农村垃圾治理主管部门责令限期改正，逾期不能改正或者造成严重后果的，处五千元以上三万元以下罚款。
农村垃圾收集、运输单位违反第二十七条第三项规定的，由县（区）人民政府确定的农村垃圾治理主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_224267fe70b0_33 := inBand 500000 3000000
theorem rule_224267fe70b0_33 (fen : Nat) :
    check_224267fe70b0_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_224267fe70b0_33 499999, check_224267fe70b0_33 500000, check_224267fe70b0_33 3000000, check_224267fe70b0_33 3000001) =
    (false, true, true, false) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文
第十九条　城镇绿化工程和建设项目附属绿化工程竣工后，建设单位应当依法组织验收。
城乡规划行政主管部门应当按照规定对相关绿化工程面积和位置是否符合规划许可事项予以核实。
居住区附属绿化工程竣工验收合格后，建设单位应当在居住区的显著位置公示绿地平面图。
城镇绿化工程和建设项目附属绿化工程在验收合格之日起十五个工作日内，将竣工验收资料报送城镇绿化行政主管部门备案。有关资料应当纳入城镇建设档案进行管理。
工作日数余量 · 「十五个工作日内」
-/
def check_1f22c159645e_19 := remaining .workday 15
theorem rule_1f22c159645e_19 (used : Nat) :
    (∃ r : Int, check_1f22c159645e_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_1f22c159645e_19 .workday 14, check_1f22c159645e_19 .workday 15, check_1f22c159645e_19 .workday 16, check_1f22c159645e_19 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文
第三十一条　禁止下列损坏城镇绿化及其设施的行为：
（一）损毁绿化设施；
（二）在绿地内非法设置营业摊点、非法设置广告设施；
（三）在草坪内停放车辆、露营等踩踏毁损草坪；
（四）在花坛、绿地内堆放物品、倾倒垃圾；
（五）在绿地内取土、挖石、填埋、焚烧物品；
（六）擅自采摘花果枝叶、攀折花木、掘取树根、剥取树皮；
（七）依树搭建或者在树木及绿化设施上拴挂、钉钉、刻划、晾晒衣物、涂抹、粘贴宣传品；
（八）在绿地内种植蔬菜等农作物或者饲养家禽家畜；
（九）向树穴、树池内倾倒热水、酸液、机油等妨害树木正常生长的物质或者硬化树穴、树池；
（十）其他损害绿化及其设施的行为。
禁止行为 · 「禁止下列损坏城镇绿化及其设施的行为：」
-/
def check_1f22c159645e_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_1f22c159645e_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_1f22c159645e_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_1f22c159645e_31, and_assoc]
example : (check_1f22c159645e_31 false false false false false false false false false false, check_1f22c159645e_31 false false false false false false false false false true, check_1f22c159645e_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文
第三十四条　城镇绿化行政主管部门应当会同相关部门建立工作协调机制，加强城镇绿化工作监督检查，依法查处违反城镇绿化管理规定的行为。
城镇绿化行政主管部门、镇人民政府及其工作人员发现损害城镇绿化及其设施的行为或者接到举报后十五日内应作出处理，并反馈举报人;对不属于自己职权范围内的，应及时移送有关部门处理，并将移送情况及处理结果反馈举报人。
日数余量 · 「十五日内」
-/
def check_1f22c159645e_34 := remaining .day 15
theorem rule_1f22c159645e_34 (used : Nat) :
    (∃ r : Int, check_1f22c159645e_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1f22c159645e_34 .day 14, check_1f22c159645e_34 .day 15, check_1f22c159645e_34 .day 16, check_1f22c159645e_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文
第三十五条　有下列行为之一的，由城镇绿化行政主管部门予以处罚：
（一）违反本条例第十条、第二十四条第一款规定，未经批准擅自占用城镇绿地、改变绿地规划用途的，责令限期退还、恢复原状，并处所占绿地面积每平方米五百元以上一千元以下的罚款；造成损失的，应当承担赔偿责任；经批准占用城镇绿地但未及时归还、恢复原状的，责令限期退还、恢复原状，并处所占绿地面积每平方米五百元以下的罚款。
（二）建设项目竣工后未达到本条例第十二条规定的绿地率标准的，责令限期改正，并按照建设工程管理有关法律法规的规定予以处罚。
（三）违反本条例第十七条第一款规定，建设单位未按照规定期限完成绿化工程建设的，责令限期完成。
（四）违反本条例第十七条第三款规定，建设单位、施工单位未经批准或者未按照批准的绿化设计方案进行施工的，责令停止施工、限期改正，或者采取其他补救措施。
（五）城镇绿化养护责任人未按照本条例第二十三条规定履行养护义务的，责令限期改正，逾期不改的，处以二千元以上一万元以下的罚款。
（六）违反本条例第二十九条规定，擅自移植、砍伐城镇绿化树木的，责令停止违法行为，按照规定补植树木或者采取其他补救措施，并处以每棵二千元以上一万元以下的罚款；造成其他损失的，应当承担赔偿责任。
（七）违反本条例第三十一条第一项至第八项规定的，责令停止侵害，恢复原状，造成损失的，应当赔偿损失，可以并处损失额三倍以上五倍以下罚款；未造成损失的，可以并处五十元以上五百元以下罚款。
（八）违反本条例第三十一条第九项规定的，责令停止侵害，恢复原状，造成损失的，应当赔偿损失，可以并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_1f22c159645e_35 := inBand 50000 100000
theorem rule_1f22c159645e_35 (fen : Nat) :
    check_1f22c159645e_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1f22c159645e_35 49999, check_1f22c159645e_35 50000, check_1f22c159645e_35 100000, check_1f22c159645e_35 100001) =
    (false, true, true, false) := by decide

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文
第十八条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_5457261f9b26_18 := reached 20230801
theorem rule_5457261f9b26_18 (d : Nat) (h : check_5457261f9b26_18 d) (later : Nat) (le : d ≤ later) :
    check_5457261f9b26_18 later := reached_later h le
example : ¬ check_5457261f9b26_18 20230731 ∧ check_5457261f9b26_18 20230801 := by
  unfold check_5457261f9b26_18 reached
  decide

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文
第三十三条　城市管理行政主管部门应当建立市容治理举报投诉制度，公布举报电话和电子邮箱。
城市管理行政主管部门接到举报后，应当在十五日内作出处理，并将处理结果反馈举报人。对于不属于本部门职权范围的，应当及时移送相关部门处理，并将移送情况反馈举报人。相关部门应当及时处理，并将处理结果反馈城市管理行政主管部门。
日数余量 · 「十五日内」
-/
def check_14f988fc7124_33 := remaining .day 15
theorem rule_14f988fc7124_33 (used : Nat) :
    (∃ r : Int, check_14f988fc7124_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_14f988fc7124_33 .day 14, check_14f988fc7124_33 .day 15, check_14f988fc7124_33 .day 16, check_14f988fc7124_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文
第三十六条　违反本条例第十三条规定，未经城市管理行政主管部门批准，擅自在街道两侧和公共场地堆放物料，影响市容的，由城市管理行政执法部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以处一百元以上五百元以下罚款；擅自在街道两侧和公共场地搭建建（构）筑物及其他设施，影响市容的，由城市管理行政执法部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以处五百元以上二千五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_14f988fc7124_36 := inBand 10000 50000
theorem rule_14f988fc7124_36 (fen : Nat) :
    check_14f988fc7124_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_14f988fc7124_36 9999, check_14f988fc7124_36 10000, check_14f988fc7124_36 50000, check_14f988fc7124_36 50001) =
    (false, true, true, false) := by decide

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文
第三十八条　违反本条例第十八条第四款规定，在城市建（构）筑物、设施以及树木上涂写、刻画，或者未经批准张贴标语和广告的，由城市管理行政执法部门责令纠正违法行为、采取补救措施，可以处警告，并可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_14f988fc7124_38 := inBand 10000 50000
theorem rule_14f988fc7124_38 (fen : Nat) :
    check_14f988fc7124_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_14f988fc7124_38 9999, check_14f988fc7124_38 10000, check_14f988fc7124_38 50000, check_14f988fc7124_38 50001) =
    (false, true, true, false) := by decide

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文
第四十二条　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由有关机关依法予以处理：
（一）对有关设施、场所怠于规划、建设、管理，致使供给严重不足、设施严重残缺或者丧失功能；
（二）怠于履行监督管理职责，或者违反文明执法有关规定；
（三）未依法及时处理投诉、举报；
（四）其他滥用职权、徇私舞弊、玩忽职守的行为。
任一情形 · 「国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由有关机关依法予以处理：」
-/
def check_144c768c5c3d_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_144c768c5c3d_42 (x1 x2 x3 x4 : Bool) :
    check_144c768c5c3d_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_144c768c5c3d_42, and_assoc]
example : (check_144c768c5c3d_42 false false false false, check_144c768c5c3d_42 false false false true, check_144c768c5c3d_42 true false false false) =
    (false, true, true) := by decide

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文
第四十五条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_194f2de6a466_45 := reached 20250701
theorem rule_194f2de6a466_45 (d : Nat) (h : check_194f2de6a466_45 d) (later : Nat) (le : d ≤ later) :
    check_194f2de6a466_45 later := reached_later h le
example : ¬ check_194f2de6a466_45 20250630 ∧ check_194f2de6a466_45 20250701 := by
  unfold check_194f2de6a466_45 reached
  decide

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文
第二十三条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_e0b3d5aa808d_23 := reached 20260301
theorem rule_e0b3d5aa808d_23 (d : Nat) (h : check_e0b3d5aa808d_23 d) (later : Nat) (le : d ≤ later) :
    check_e0b3d5aa808d_23 later := reached_later h le
example : ¬ check_e0b3d5aa808d_23 20260228 ∧ check_e0b3d5aa808d_23 20260301 := by
  unfold check_e0b3d5aa808d_23 reached
  decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第二十三条　在集中式饮用水地表水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）设置易溶性、有毒有害废弃物暂存和转运站；
（四）施用高毒、高残留农药；
（五）破坏水源涵养林、水土保持林以及与水源保护相关的植被；
（六）向水域倾倒工业废渣、生活垃圾、农作物秸秆和其他废弃物；
（七）使用电力、炸药、毒药和其他化学物品捕捞；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在集中式饮用水地表水源准保护区内，禁止下列行为：」
-/
def check_3287b0b949c7_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3287b0b949c7_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3287b0b949c7_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3287b0b949c7_23, and_assoc]
example : (check_3287b0b949c7_23 false false false false false false false false, check_3287b0b949c7_23 false false false false false false false true, check_3287b0b949c7_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第二十四条　在集中式饮用水地表水源二级保护区内，除遵守本条例第二十三条的规定外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）堆放化工原料、危险化学品、矿物油类以及有毒有害矿产品；
（四）从事规模化畜禽养殖；
（五）丢弃及掩埋动物尸体；
（六）从事经营性取土和采石（砂）等活动；
（七）设立装卸垃圾、油类和有毒物品的码头。
禁止行为 · 「在集中式饮用水地表水源二级保护区内，除遵守本条例第二十三条的规定外，还禁止下列行为：」
-/
def check_3287b0b949c7_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3287b0b949c7_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3287b0b949c7_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3287b0b949c7_24, and_assoc]
example : (check_3287b0b949c7_24 false false false false false false false, check_3287b0b949c7_24 false false false false false false true, check_3287b0b949c7_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第二十五条　在集中式饮用水地表水源一级保护区内，除遵守本条例第二十三条、第二十四条的规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）堆放工业废渣、生活垃圾、农作物秸秆和其他废弃物；
（三）从事网箱养殖、畜禽养殖、施用化肥农药的种植以及旅游、游泳、垂钓等可能污染饮用水水源的行为；
（四）停靠与保护水源无关的机动船舶。
禁止行为 · 「在集中式饮用水地表水源一级保护区内，除遵守本条例第二十三条、第二十四条的规定外，还禁止下列行为：」
-/
def check_3287b0b949c7_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3287b0b949c7_25 (x1 x2 x3 x4 : Bool) :
    check_3287b0b949c7_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3287b0b949c7_25, and_assoc]
example : (check_3287b0b949c7_25 false false false false, check_3287b0b949c7_25 false false false true, check_3287b0b949c7_25 true false false false) =
    (false, true, true) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第二十六条　在集中式饮用水地下水源准保护区内，除遵守本条例第二十三条第一项至第五项的规定外，还禁止下列行为：
（一）利用渗井、渗坑、裂隙和溶洞排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物；
（二）利用透水层孔隙、裂隙、溶洞和废弃矿坑储存油类、放射性物质、有毒有害化工物品、农药等；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在集中式饮用水地下水源准保护区内，除遵守本条例第二十三条第一项至第五项的规定外，还禁止下列行为：」
-/
def check_3287b0b949c7_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3287b0b949c7_26 (x1 x2 x3 : Bool) :
    check_3287b0b949c7_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3287b0b949c7_26, and_assoc]
example : (check_3287b0b949c7_26 false false false, check_3287b0b949c7_26 false false true, check_3287b0b949c7_26 true false false) =
    (false, true, true) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第二十八条　在集中式饮用水地下水源一级保护区内，除遵守本条例第二十五条第一项至第三项、第二十六条、第二十七条的规定外，还禁止下列行为：
（一）修建、铺设输送污水的渠道、管道和输油管道；
（二）建立墓地。
禁止行为 · 「在集中式饮用水地下水源一级保护区内，除遵守本条例第二十五条第一项至第三项、第二十六条、第二十七条的规定外，还禁止下列行为：」
-/
def check_3287b0b949c7_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3287b0b949c7_28 (x1 x2 : Bool) :
    check_3287b0b949c7_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3287b0b949c7_28]
example : (check_3287b0b949c7_28 false false, check_3287b0b949c7_28 false true, check_3287b0b949c7_28 true false) =
    (false, true, true) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第三十五条　违反本条例二十二条第三款规定，损毁或者擅自移动集中式饮用水水源保护区地理界标、警示标志和隔离防护设施的，由市、县（区）人民政府确定的部门责令停止违法行为，限期恢复原状；情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_3287b0b949c7_35 := inBand 200000 1000000
theorem rule_3287b0b949c7_35 (fen : Nat) :
    check_3287b0b949c7_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3287b0b949c7_35 199999, check_3287b0b949c7_35 200000, check_3287b0b949c7_35 1000000, check_3287b0b949c7_35 1000001) =
    (false, true, true, false) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第三十七条　违反本条例第二十三条第六项和第二十五条第二项规定，在集中式饮用水地表水源保护区和准保护区内向水域倾倒工业废渣、生活垃圾、农作物秸秆和其他废弃物的，或者在集中式饮用水水源一级保护区内堆放工业废渣、生活垃圾、农作物秸秆和其他废弃物的，由市、县（区）人民政府生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_3287b0b949c7_37 := inBand 10000000 100000000
theorem rule_3287b0b949c7_37 (fen : Nat) :
    check_3287b0b949c7_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_3287b0b949c7_37 9999999, check_3287b0b949c7_37 10000000, check_3287b0b949c7_37 100000000, check_3287b0b949c7_37 100000001) =
    (false, true, true, false) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第三十八条　违反本条例第二十三条第七项规定，在集中式饮用水地表水源保护区和准保护区内使用电力、炸药、毒药和其他化学物品捕捞的，由市、县（区）人民政府农业农村主管部门没收违法所得，处一万元以上五万元以下的罚款；情节严重的，并处没收渔具，吊销捕捞许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3287b0b949c7_38 := inBand 1000000 5000000
theorem rule_3287b0b949c7_38 (fen : Nat) :
    check_3287b0b949c7_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3287b0b949c7_38 999999, check_3287b0b949c7_38 1000000, check_3287b0b949c7_38 5000000, check_3287b0b949c7_38 5000001) =
    (false, true, true, false) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第四十条　违反本条例第二十五条第三项规定，在集中式饮用水水源一级保护区内从事网箱养殖、畜禽养殖、施用化肥农药的种植以及组织进行旅游、垂钓等可能污染饮用水水源的活动的，由市、县（区）人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在集中式饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水源的行为的，由市、县（区）人民政府生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_3287b0b949c7_40 := inBand 2000000 10000000
theorem rule_3287b0b949c7_40 (fen : Nat) :
    check_3287b0b949c7_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3287b0b949c7_40 1999999, check_3287b0b949c7_40 2000000, check_3287b0b949c7_40 10000000, check_3287b0b949c7_40 10000001) =
    (false, true, true, false) := by decide

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文
第十六条　县（区）人民政府应当按照规定将已建成的高标准农田划为永久基本农田，实行严格保护。
禁止任何单位和个人从事下列行为：
（一）闲置、荒芜高标准农田；
（二）占用高标准农田建窑、建坟或者擅自在高标准农田上建房、挖砂、采石、采矿、取土、堆放固体废弃物等；
（三）占用高标准农田发展林果业和挖塘养鱼；
（四）毁坏、擅自砍伐高标准农田的农田防护林、水土保持林；
（五）侵占、损毁高标准农田的水利工程设施；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止任何单位和个人从事下列行为：」
-/
def check_0245da39adc3_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0245da39adc3_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0245da39adc3_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0245da39adc3_16, and_assoc]
example : (check_0245da39adc3_16 false false false false false false, check_0245da39adc3_16 false false false false false true, check_0245da39adc3_16 true false false false false false) =
    (false, true, true) := by decide

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文
第二十一条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_0245da39adc3_21 := reached 20240301
theorem rule_0245da39adc3_21 (d : Nat) (h : check_0245da39adc3_21 d) (later : Nat) (le : d ≤ later) :
    check_0245da39adc3_21 later := reached_later h le
example : ¬ check_0245da39adc3_21 20240229 ∧ check_0245da39adc3_21 20240301 := by
  unfold check_0245da39adc3_21 reached
  decide

end LocalLaw.Supplement
