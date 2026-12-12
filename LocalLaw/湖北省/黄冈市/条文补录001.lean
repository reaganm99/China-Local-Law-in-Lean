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

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第二十九条　市人民代表大会通过的法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_8d26e9c8970b_29 := remaining .day 15
theorem rule_8d26e9c8970b_29 (used : Nat) :
    (∃ r : Int, check_8d26e9c8970b_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d26e9c8970b_29 .day 14, check_8d26e9c8970b_29 .day 15, check_8d26e9c8970b_29 .day 16, check_8d26e9c8970b_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第四十九条　常务委员会通过的法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_8d26e9c8970b_49 := remaining .day 15
theorem rule_8d26e9c8970b_49 (used : Nat) :
    (∃ r : Int, check_8d26e9c8970b_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d26e9c8970b_49 .day 14, check_8d26e9c8970b_49 .day 15, check_8d26e9c8970b_49 .day 16, check_8d26e9c8970b_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第五十三条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并于公布之日起七日内报省人民代表大会常务委员会备案。法规解释的公布适用本条例第五章有关规定。
日数余量 · 「七日内」
-/
def check_8d26e9c8970b_53 := remaining .day 7
theorem rule_8d26e9c8970b_53 (used : Nat) :
    (∃ r : Int, check_8d26e9c8970b_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8d26e9c8970b_53 .day 6, check_8d26e9c8970b_53 .day 7, check_8d26e9c8970b_53 .day 8, check_8d26e9c8970b_53 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第五十七条　常务委员会报请省人民代表大会常务委员会批准法规，应当提供法规文本、法规说明和必要的参阅资料。
法规经批准后，常务委员会发布法规的公告应当载明该法规的制定机关、批准机关和通过、批准、施行的日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
法规经批准后，常务委员会工作机构应当及时将常务委员会公告、法规文本、草案的说明、修改情况的说明在常务委员会公报上刊登，在黄冈市人大常委会官方网站公布，并于十五日内在《黄冈日报》上刊登。在常务委员会公报上刊登的法规文本为标准文本。
日数余量 · 「十五日内」
-/
def check_8d26e9c8970b_57 := remaining .day 15
theorem rule_8d26e9c8970b_57 (used : Nat) :
    (∃ r : Int, check_8d26e9c8970b_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d26e9c8970b_57 .day 14, check_8d26e9c8970b_57 .day 15, check_8d26e9c8970b_57 .day 16, check_8d26e9c8970b_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第十二条　符合召开首次业主大会会议条件的，建设单位应当书面报告住房和城乡建设主管部门；业主也可以向住房和城乡建设主管部门提出召开首次业主大会会议的书面报告；住房和城乡建设主管部门应当书面通知街道办事处、乡镇人民政府。
街道办事处、乡镇人民政府应当自收到通知之日起三十日内组织成立业主大会会议筹备组，并自筹备组成立之日起六十日内按照国家和省有关规定组织召开首次业主大会会议。
因组织召开业主大会会议，需要对业主身份进行核实的，住房和城乡建设、不动产登记和负责征收补偿、拆迁安置的部门或者单位应当向筹备组提供必要的协助。
业主大会会议组织者应当对业主资料保密，不得将业主资料用于与召开业主大会会议无关的活动。
日数余量 · 「自收到通知之日起三十日内」
-/
def check_f1658a0f6288_12 := remaining .day 30
theorem rule_f1658a0f6288_12 (used : Nat) :
    (∃ r : Int, check_f1658a0f6288_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f1658a0f6288_12 .day 29, check_f1658a0f6288_12 .day 30, check_f1658a0f6288_12 .day 31, check_f1658a0f6288_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第二十一条　建设单位与物业服务人应当在新建物业交付使用十五日前完成物业承接查验；承接查验完成后，双方应当签订物业承接查验协议并作为前期物业服务合同的补充协议。
物业服务人应当将承接查验有关的文件、资料和记录建档保存，在业主大会成立之日起十日内，向业主委员会移交物业承接查验档案。
物业承接查验档案属于全体业主所有，业主有权免费查询。
日数余量 · 「十日内」
-/
def check_f1658a0f6288_21 := remaining .day 10
theorem rule_f1658a0f6288_21 (used : Nat) :
    (∃ r : Int, check_f1658a0f6288_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f1658a0f6288_21 .day 9, check_f1658a0f6288_21 .day 10, check_f1658a0f6288_21 .day 11, check_f1658a0f6288_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第二十五条　物业服务人不得有下列行为：
（一）违反物业服务合同约定降低物业服务标准；
（二）擅自提高物业服务收费标准、增加收费内容；
（三）擅自处分业主共有财产，擅自利用或者允许他人利用业主共有部位、共有设施设备从事广告、宣传、经营等活动；
（四）擅自撤离住宅小区，停止物业服务；
（五）泄露业主隐私或者其他个人信息；
（六）采取停止供电、供水、供热、供燃气、供电信网络服务或者擅自改换门禁、设置道闸限制业主进出小区等方式催交物业服务费；
（七）法律法规和管理规约禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_f1658a0f6288_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f1658a0f6288_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f1658a0f6288_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f1658a0f6288_25, and_assoc]
example : (check_f1658a0f6288_25 false false false false false false false, check_f1658a0f6288_25 false false false false false false true, check_f1658a0f6288_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第四十二条　物业服务人有下列行为之一的，由住房和城乡建设主管部门按照下列规定处罚：
（一）违反本条例第二十四条第二款，原物业服务人未按照规定办理交接手续、拒不退出的，责令限期改正，处五万元以上十万元以下罚款；逾期未改正的，按照原处罚数额按日连续处罚；
（二）违反本条例第二十五条第六项，采取停止供电、供水、供热、供燃气、供电信网络服务或者擅自改换门禁、设置道闸限制业主进出小区等方式催交物业服务费的，责令限期改正，处一万元以上五万元以下罚款；逾期未改正的，按照原处罚数额按日连续处罚；
（三）违反本条例第二十六条，未按照规定在住宅小区内公示或者更新有关信息的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
任一情形 · 「物业服务人有下列行为之一的，由住房和城乡建设主管部门按照下列规定处罚：」
-/
def check_f1658a0f6288_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f1658a0f6288_42 (x1 x2 x3 : Bool) :
    check_f1658a0f6288_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f1658a0f6288_42, and_assoc]
example : (check_f1658a0f6288_42 false false false, check_f1658a0f6288_42 false false true, check_f1658a0f6288_42 true false false) =
    (false, true, true) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第四十六条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_f1658a0f6288_46 := reached 20240701
theorem rule_f1658a0f6288_46 (d : Nat) (h : check_f1658a0f6288_46 d) (later : Nat) (le : d ≤ later) :
    check_f1658a0f6288_46 later := reached_later h le
example : ¬ check_f1658a0f6288_46 20240630 ∧ check_f1658a0f6288_46 20240701 := by
  unfold check_f1658a0f6288_46 reached
  decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第九条　本市行政区域内实行犬只狂犬病免疫接种制度。养犬人应当在以下时限内，将犬只送至狂犬病免疫点接种，取得免疫证明：
（一）幼犬自出生满三个月之日起十五日内；
（二）已经实施狂犬病免疫接种的犬只在免疫间隔期满前；
（三）其他未实施狂犬病免疫接种的犬只，自取得犬只之日起十五日内。
日数余量 · 「自出生满三个月之日起十五日内」
-/
def check_e9d04fe8975e_9 := remaining .day 15
theorem rule_e9d04fe8975e_9 (used : Nat) :
    (∃ r : Int, check_e9d04fe8975e_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e9d04fe8975e_9 .day 14, check_e9d04fe8975e_9 .day 15, check_e9d04fe8975e_9 .day 16, check_e9d04fe8975e_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第十条　重点管理区内实行犬只登记管理制度。养犬人应当自取得狂犬病免疫接种证明之日起十五日内办理养犬登记。
携带未在本市登记的非禁养犬只进入重点管理区的，应当持有犬只狂犬病免疫证明，并在十日内到公安机关备案；连续逗留超过三个月的，按照规定办理登记手续。
市公安机关应当会同市农业农村等部门建立养犬管理信息系统，实现狂犬病免疫接种、登记、监督等信息互联共享。
日数余量 · 「自取得狂犬病免疫接种证明之日起十五日内」
-/
def check_e9d04fe8975e_10 := remaining .day 15
theorem rule_e9d04fe8975e_10 (used : Nat) :
    (∃ r : Int, check_e9d04fe8975e_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e9d04fe8975e_10 .day 14, check_e9d04fe8975e_10 .day 15, check_e9d04fe8975e_10 .day 16, check_e9d04fe8975e_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第十三条　公安机关收到养犬申请人提交的养犬登记材料，应当在五个工作日内审查完毕。经审查符合条件的，予以登记，办理养犬登记证，发放犬只标识牌或者植入电子标识；经审查不符合条件的，不予登记、说明理由，并告知申请人十日内将犬只依法送交符合本条例规定的个人、单位饲养或者送交犬只收容留检场所。
养犬登记证、犬只标识牌、电子标识毁损、遗失的，养犬人应当在十五日内向公安机关申请补办。禁止伪造、变造、买卖养犬登记证、犬只标识牌、电子标识。
工作日数余量 · 「五个工作日内」
-/
def check_e9d04fe8975e_13 := remaining .workday 5
theorem rule_e9d04fe8975e_13 (used : Nat) :
    (∃ r : Int, check_e9d04fe8975e_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e9d04fe8975e_13 .workday 4, check_e9d04fe8975e_13 .workday 5, check_e9d04fe8975e_13 .workday 6, check_e9d04fe8975e_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第二十三条　违反本条例第八条第一款规定，饲养禁养犬只的，由公安机关没收犬只，并处五千元以上一万元以下罚款。
违反本条例第八条第二款规定，重点管理区内养犬人饲养犬只超过限养数量的，由公安机关责令改正，予以警告；拒不改正的，没收超过限养数量的犬只，每超养一只处五百元以上一千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_e9d04fe8975e_23 := inBand 500000 1000000
theorem rule_e9d04fe8975e_23 (fen : Nat) :
    check_e9d04fe8975e_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e9d04fe8975e_23 499999, check_e9d04fe8975e_23 500000, check_e9d04fe8975e_23 1000000, check_e9d04fe8975e_23 1000001) =
    (false, true, true, false) := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第二十四条　违反本条例第十条第一款、第二款规定，重点管理区内养犬人未按期办理养犬登记的，由公安机关责令改正，予以警告；拒不改正的，没收犬只，并对个人处二百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
违反本条例第十五条规定，重点管理区内养犬人未按期办理变更登记的，由公安机关责令改正，予以警告；拒不改正的，对个人处五十元以上二百元以下罚款，对单位处二百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_e9d04fe8975e_24 := inBand 50000 100000
theorem rule_e9d04fe8975e_24 (fen : Nat) :
    check_e9d04fe8975e_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e9d04fe8975e_24 49999, check_e9d04fe8975e_24 50000, check_e9d04fe8975e_24 100000, check_e9d04fe8975e_24 100001) =
    (false, true, true, false) := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第二十五条　违反本条例第十八条第一款第一项规定，占用楼顶、楼道、绿地、地下停车场等共有部分饲养犬只的；违反本条例第十八条第一款第二项规定，饲养犬只干扰他人正常生活的，由公安机关责令改正，予以警告；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第十八条第一款第三项规定，遗弃、虐待犬只的，由公安机关没收犬只，并处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_e9d04fe8975e_25 := inBand 20000 50000
theorem rule_e9d04fe8975e_25 (fen : Nat) :
    check_e9d04fe8975e_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_e9d04fe8975e_25 19999, check_e9d04fe8975e_25 20000, check_e9d04fe8975e_25 50000, check_e9d04fe8975e_25 50001) =
    (false, true, true, false) := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第二十六条　违反本条例第十九条第一款第一项规定，重点管理区内携犬只外出未束犬链（绳）的；违反本条例第十九条第一款第四项规定，重点管理区内携犬只进入电梯等密闭空间或者在人员密集场所，未戴嘴套或者装入犬袋（笼）的，由公安机关责令改正，予以警告；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，并处没收犬只。
违反本条例第十九条第一款第二项规定，重点管理区内携犬只进入公共场所的；违反本条例第十九条第一款第三项规定，乘坐公共交通工具或者未经驾驶人、同乘人员同意乘坐出租汽车的，由公安机关处五十元以上二百元以下罚款。
违反本条例第十九条第一款第五项规定，重点管理区内不及时清除犬只粪便的，由城市管理执法部门责令予以清除，可以并处警告、十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_e9d04fe8975e_26 := inBand 50000 100000
theorem rule_e9d04fe8975e_26 (fen : Nat) :
    check_e9d04fe8975e_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e9d04fe8975e_26 49999, check_e9d04fe8975e_26 50000, check_e9d04fe8975e_26 100000, check_e9d04fe8975e_26 100001) =
    (false, true, true, false) := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第二十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_e9d04fe8975e_29 := reached 20240301
theorem rule_e9d04fe8975e_29 (d : Nat) (h : check_e9d04fe8975e_29 d) (later : Nat) (le : d ≤ later) :
    check_e9d04fe8975e_29 later := reached_later h le
example : ¬ check_e9d04fe8975e_29 20240229 ∧ check_e9d04fe8975e_29 20240301 := by
  unfold check_e9d04fe8975e_29 reached
  decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文
第五十六条　市和县（市、区）人民政府应当按照各自职责，建立养老服务举报投诉制度，公布举报投诉联系方式，受理并处理有关举报和投诉。
对接到的举报和投诉，应当在十五个工作日内核实处理，并将处理结果告知举报人、投诉人。
工作日数余量 · 「十五个工作日内」
-/
def check_2fd93f15a258_56 := remaining .workday 15
theorem rule_2fd93f15a258_56 (used : Nat) :
    (∃ r : Int, check_2fd93f15a258_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_2fd93f15a258_56 .workday 14, check_2fd93f15a258_56 .workday 15, check_2fd93f15a258_56 .workday 16, check_2fd93f15a258_56 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文
第五十九条　违反本条例第十三条第一款规定，按照下列规定予以处罚：
（一）擅自改变养老服务设施使用性质的，由民政部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；
（二）侵占、损害或者擅自拆除养老服务设施的，由民政部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款，情节严重的处十万元以上五十万元以下罚款；造成损失的，依法承担民事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_2fd93f15a258_59 := inBand 1000000 3000000
theorem rule_2fd93f15a258_59 (fen : Nat) :
    check_2fd93f15a258_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2fd93f15a258_59 999999, check_2fd93f15a258_59 1000000, check_2fd93f15a258_59 3000000, check_2fd93f15a258_59 3000001) =
    (false, true, true, false) := by decide

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文
第十七条　养护责任人应当切实履行养护责任，按照国家有关规定和技术规范、日常养护方案对古树名木进行养护。
养护责任人发现古树名木有病虫害、遭受人为损害或者雷击等自然损伤，出现明显的生长衰弱、濒危症状的，应当及时向县（市、区）古树名木主管部门报告；发现正在遭受人为损害的，在报告前应当及时制止。县（市、区）古树名木主管部门应当在接到报告后五个工作日内采取抢救、治理或者复壮措施。
工作日数余量 · 「五个工作日内」
-/
def check_0a9fe1ffa936_17 := remaining .workday 5
theorem rule_0a9fe1ffa936_17 (used : Nat) :
    (∃ r : Int, check_0a9fe1ffa936_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0a9fe1ffa936_17 .workday 4, check_0a9fe1ffa936_17 .workday 5, check_0a9fe1ffa936_17 .workday 6, check_0a9fe1ffa936_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文
第二十二条　禁止采伐古树名木。
因重大植物疫情防控、抢险救灾等特殊紧急情形，依法采取应急处置措施采伐古树名木的，县（市、区）有关部门应当及时通知县（市、区）古树名木主管部门。县（市、区）古树名木主管部门应当在应急处置工作结束后三十日内将有关情况逐级上报。
日数余量 · 「三十日内」
-/
def check_0a9fe1ffa936_22 := remaining .day 30
theorem rule_0a9fe1ffa936_22 (used : Nat) :
    (∃ r : Int, check_0a9fe1ffa936_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0a9fe1ffa936_22 .day 29, check_0a9fe1ffa936_22 .day 30, check_0a9fe1ffa936_22 .day 31, check_0a9fe1ffa936_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文
第二十五条　违反本条例第十九条第一项、第二项、第三项、第四项规定行为之一的，由古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并处一万元以上十万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处五万元以上二十万元以下的罚款。
违反本条例第十九条第五项、第六项、第七项规定行为之一的，由古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处一万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处一万元以上十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_0a9fe1ffa936_25 := inBand 5000000 20000000
theorem rule_0a9fe1ffa936_25 (fen : Nat) :
    check_0a9fe1ffa936_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0a9fe1ffa936_25 4999999, check_0a9fe1ffa936_25 5000000, check_0a9fe1ffa936_25 20000000, check_0a9fe1ffa936_25 20000001) =
    (false, true, true, false) := by decide

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文
第二十六条　违反本条例第二十条第一款规定的，由古树名木主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得；拒不停止违法行为、逾期不恢复原状、不采取其他补救措施或者造成严重后果的，依照下列规定处以罚款：
（一）涉及实行一级保护古树和名木的，处每株二十万元以上五十万元以下的罚款；
（二）涉及实行二级保护古树的，处每株十万元以上二十万元以下的罚款；
（三）涉及实行三级保护古树的，处每株五万元以上十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_0a9fe1ffa936_26 := inBand 20000000 50000000
theorem rule_0a9fe1ffa936_26 (fen : Nat) :
    check_0a9fe1ffa936_26 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_0a9fe1ffa936_26 19999999, check_0a9fe1ffa936_26 20000000, check_0a9fe1ffa936_26 50000000, check_0a9fe1ffa936_26 50000001) =
    (false, true, true, false) := by decide

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文
第二十七条　违反本条例第二十一条、第二十二条规定的，由古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照下列规定处以罚款：
（一）涉及实行一级保护古树和名木的，处每株五十万元以上一百万元以下的罚款；
（二）涉及实行二级保护古树的，处每株二十万元以上五十万元以下的罚款；
（三）涉及实行三级保护古树的，处每株十万元以上二十万元以下的罚款。
违反本条例规定，损害古树名木及其生长环境，造成古树名木死亡的，依照前款规定处罚。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_0a9fe1ffa936_27 := inBand 50000000 100000000
theorem rule_0a9fe1ffa936_27 (fen : Nat) :
    check_0a9fe1ffa936_27 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_0a9fe1ffa936_27 49999999, check_0a9fe1ffa936_27 50000000, check_0a9fe1ffa936_27 100000000, check_0a9fe1ffa936_27 100000001) =
    (false, true, true, false) := by decide

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文
第二十九条　交通运输部门和城市公共交通企业应当分别建立完善投诉受理和处理制度，运用交通运输服务监督电话和其他有效方式，接受乘客投诉，并于受理投诉之日起十五日内将处理意见答复投诉人。
日数余量 · 「十五日内」
-/
def check_828faf43a59b_29 := remaining .day 15
theorem rule_828faf43a59b_29 (used : Nat) :
    (∃ r : Int, check_828faf43a59b_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_828faf43a59b_29 .day 14, check_828faf43a59b_29 .day 15, check_828faf43a59b_29 .day 16, check_828faf43a59b_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文
第四十四条　违反本条例第十二条第一款规定的，由交通运输部门责令限期改正；逾期不改正的，对个人处二百元以上一千元以下的罚款，对单位处一千元以上五千元以下的罚款。造成城市公共交通设施损坏的，应当依法承担责任。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_828faf43a59b_44 := inBand 20000 100000
theorem rule_828faf43a59b_44 (fen : Nat) :
    check_828faf43a59b_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_828faf43a59b_44 19999, check_828faf43a59b_44 20000, check_828faf43a59b_44 100000, check_828faf43a59b_44 100001) =
    (false, true, true, false) := by decide

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文
第四十五条　违反本条例第十八条第二款规定的，由交通运输部门责令改正，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_828faf43a59b_45 := inBand 1000000 5000000
theorem rule_828faf43a59b_45 (fen : Nat) :
    check_828faf43a59b_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_828faf43a59b_45 999999, check_828faf43a59b_45 1000000, check_828faf43a59b_45 5000000, check_828faf43a59b_45 5000001) =
    (false, true, true, false) := by decide

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文
第二十条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）从车辆、房屋向外抛掷废弃物；
（三）乱扔果皮、纸屑、烟蒂、塑料袋；
（四）乱丢废电池、荧光灯管、显示屏等有毒有害物品；
（五）乱倒垃圾、污水、泔水、粪便，乱扔动物尸体；
（六）在道路或者公共场所抛撒、焚烧物品；
（七）擅自占用绿化带、水域等公共场地种植、养殖；
（八）其他影响城市环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_4a8c5ce4c918_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4a8c5ce4c918_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4a8c5ce4c918_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4a8c5ce4c918_20, and_assoc]
example : (check_4a8c5ce4c918_20 false false false false false false false false, check_4a8c5ce4c918_20 false false false false false false false true, check_4a8c5ce4c918_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文
第三十四条　违反第二十一条规定的，责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4a8c5ce4c918_34 := inBand 500000 5000000
theorem rule_4a8c5ce4c918_34 (fen : Nat) :
    check_4a8c5ce4c918_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4a8c5ce4c918_34 499999, check_4a8c5ce4c918_34 500000, check_4a8c5ce4c918_34 5000000, check_4a8c5ce4c918_34 5000001) =
    (false, true, true, false) := by decide

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文
第三十五条　违反第三十一条第一款规定，市容和环境卫生责任区的责任人未履行市容环境和卫生责任的，责令限期改正；逾期不改正的，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_4a8c5ce4c918_35 := inBand 5000 50000
theorem rule_4a8c5ce4c918_35 (fen : Nat) :
    check_4a8c5ce4c918_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_4a8c5ce4c918_35 4999, check_4a8c5ce4c918_35 5000, check_4a8c5ce4c918_35 50000, check_4a8c5ce4c918_35 50001) =
    (false, true, true, false) := by decide

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文
第三十八条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_4a8c5ce4c918_38 := reached 20181201
theorem rule_4a8c5ce4c918_38 (d : Nat) (h : check_4a8c5ce4c918_38 d) (later : Nat) (le : d ≤ later) :
    check_4a8c5ce4c918_38 later := reached_later h le
example : ¬ check_4a8c5ce4c918_38 20181130 ∧ check_4a8c5ce4c918_38 20181201 := by
  unfold check_4a8c5ce4c918_38 reached
  decide

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文
第三十八条　违反本条例第八条第一项规定，在城市绿地、公园、景区等区域采摘花果的，由城市管理执法部门、林业行政主管部门或者风景名胜区管理机构责令停止侵害；造成花草树木严重损害或者死亡的，赔偿损失，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_32969c8180e7_38 := inBand 20000 200000
theorem rule_32969c8180e7_38 (fen : Nat) :
    check_32969c8180e7_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_32969c8180e7_38 19999, check_32969c8180e7_38 20000, check_32969c8180e7_38 200000, check_32969c8180e7_38 200001) =
    (false, true, true, false) := by decide

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文
第四十条　违反本条例第十六条，按照下列规定予以处罚：
（一）违反第一项规定的，由农业农村主管部门责令限期改正；
（二）违反第二项规定的，由公安机关责令限期改正；逾期不改正的，对单位处二百元以上一千元以下罚款，对个人处五十元以上二百元以下罚款；
（三）违反第三项规定的，由公安机关责令限期改正；逾期不改正的，处五千元以上一万元以下罚款；
（四）违反第四项规定的，由城市管理执法部门责令改正；拒不改正的，处警告或者五十元罚款；
（五）违反第五项规定的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_32969c8180e7_40 := inBand 20000 100000
theorem rule_32969c8180e7_40 (fen : Nat) :
    check_32969c8180e7_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_32969c8180e7_40 19999, check_32969c8180e7_40 20000, check_32969c8180e7_40 100000, check_32969c8180e7_40 100001) =
    (false, true, true, false) := by decide

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文
第四十五条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_32969c8180e7_45 := reached 20210301
theorem rule_32969c8180e7_45 (d : Nat) (h : check_32969c8180e7_45 d) (later : Nat) (le : d ≤ later) :
    check_32969c8180e7_45 later := reached_later h le
example : ¬ check_32969c8180e7_45 20210228 ∧ check_32969c8180e7_45 20210301 := by
  unfold check_32969c8180e7_45 reached
  decide

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文
第十条　加装人应当向所在地县（市、区）住房和城乡建设部门提出初步申请。
县（市、区）住房和城乡建设部门在收到初步申请后，应当在十五个工作日内组织相关乡镇人民政府或者街道办事处，自然资源和规划、市场监督管理、城市管理、消防救援以及电力、燃气、给排水、通信等单位现场勘察，并就加装电梯的可行性、安全性等出具初步审查意见。
工作日数余量 · 「十五个工作日内」
-/
def check_9b64ef0f7cd7_10 := remaining .workday 15
theorem rule_9b64ef0f7cd7_10 (used : Nat) :
    (∃ r : Int, check_9b64ef0f7cd7_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_9b64ef0f7cd7_10 .workday 14, check_9b64ef0f7cd7_10 .workday 15, check_9b64ef0f7cd7_10 .workday 16, check_9b64ef0f7cd7_10 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文
第十六条　村（居）民委员会出具公示符合有关规定的意见单后，加装人应当向所在地县（市、区）住房和城乡建设部门书面提出联合审查申请。
县（市、区）住房和城乡建设部门在收到申请后，应当在十个工作日内组织自然资源和规划、市场监督管理等部门按照有关规定进行联合审查，并出具联合审查意见。
工作日数余量 · 「十个工作日内」
-/
def check_9b64ef0f7cd7_16 := remaining .workday 10
theorem rule_9b64ef0f7cd7_16 (used : Nat) :
    (∃ r : Int, check_9b64ef0f7cd7_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9b64ef0f7cd7_16 .workday 9, check_9b64ef0f7cd7_16 .workday 10, check_9b64ef0f7cd7_16 .workday 11, check_9b64ef0f7cd7_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文
第三十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_9b64ef0f7cd7_32 := reached 20250701
theorem rule_9b64ef0f7cd7_32 (d : Nat) (h : check_9b64ef0f7cd7_32 d) (later : Nat) (le : d ≤ later) :
    check_9b64ef0f7cd7_32 later := reached_later h le
example : ¬ check_9b64ef0f7cd7_32 20250630 ∧ check_9b64ef0f7cd7_32 20250701 := by
  unfold check_9b64ef0f7cd7_32 reached
  decide

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文
第三十一条　违反本条例第十四条第二款、第十五条第二款规定，未建设污染防治配套设施或者自行建设的配套设施不合格，也未委托第三方对畜禽养殖废弃物进行综合利用和无害化处理，畜禽养殖场所即投入生产、使用，或者建设的污染防治配套设施未正常运行的：
（一）对畜禽养殖场，由生态环境主管部门责令停止生产或者使用，可以处二万元以上五万元以下的罚款，情节严重的，可以处五万元以上十万元以下的罚款。
（二）对养殖专业户，由生态环境主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款，情节严重的，处一万元以上二万元以下的罚款。
（三）对散养户，由生态环境主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下的罚款，情节严重的，处二千元以上五千元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_6d3924ce6023_31 := inBand 2000000 5000000
theorem rule_6d3924ce6023_31 (fen : Nat) :
    check_6d3924ce6023_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_6d3924ce6023_31 1999999, check_6d3924ce6023_31 2000000, check_6d3924ce6023_31 5000000, check_6d3924ce6023_31 5000001) =
    (false, true, true, false) := by decide

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文
第三十三条　违反本条例第十八条第一款规定，对染疫畜禽及其排泄物、染疫畜禽产品或者被染疫畜禽、畜禽产品污染的运载工具、垫料、包装物、容器等未按照规定处置的，由农业农村主管部门责令限期处理；逾期不处理的，由农业农村主管部门委托有关单位代为处理，所需费用由违法行为人承担，处五千元以上五万元以下的罚款。对病死畜禽、病害畜禽产品未按照规定处置的，由农业农村主管部门责令改正，处三千元以上三万元以下的罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_6d3924ce6023_33 := inBand 500000 5000000
theorem rule_6d3924ce6023_33 (fen : Nat) :
    check_6d3924ce6023_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6d3924ce6023_33 499999, check_6d3924ce6023_33 500000, check_6d3924ce6023_33 5000000, check_6d3924ce6023_33 5000001) =
    (false, true, true, false) := by decide

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文
第三十三条　违反本条例第二十条规定的，由白莲河库区管理机构按下列规定处理：
（一）违反第一项规定网箱养殖、围网（堰）养殖的，责令限期拆除，没收违法所得；逾期不拆除的，指定有关单位代为拆除，所需费用由违法者承担，处一万元以上五万元以下罚款。投饵养殖、投肥（粪、药）养殖污染水体的，责令停止违法行为，没收违法所得，并处五万元以上十万元以下罚款；经处罚后，再次投饵养殖、投肥（粪、药）养殖的，处十万元以上三十万元以下罚款，由发证机关吊销养殖证；
（二）违反第三项规定排干湿地或者永久性截断湿地水源的，责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款；
（三）违反第四项规定的，责令停止违法行为，限期采取补救措施，可以处二百元以上一千元以下罚款；
（四）违反第五、六项规定，不符合环境保护标准的船舶航行、停靠、作业或者非法设置水上浮动设施的，责令停止违法行为；拒不停止的，暂扣船舶或者浮动设施；
（五）违反第七、八项规定的，责令限期改正；
（六）违反第十项规定，向水体排放污染物、倾倒固体废物的，责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。向水体丢弃动物尸体的，责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4d5783b3d225_33 := inBand 1000000 5000000
theorem rule_4d5783b3d225_33 (fen : Nat) :
    check_4d5783b3d225_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4d5783b3d225_33 999999, check_4d5783b3d225_33 1000000, check_4d5783b3d225_33 5000000, check_4d5783b3d225_33 5000001) =
    (false, true, true, false) := by decide

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文
第十六条　 
对举报、日常巡查等渠道发现的违法建设，查处机关应当在二十四小时内进行核查。
经核查属于本机关职责范围的，应当及时立案查处；不属于本机关查处职责范围的，应当在三个工作日内将案件移送有权处理机关。
工作日数余量 · 「三个工作日内」
-/
def check_3d4d48a10e05_16 := remaining .workday 3
theorem rule_3d4d48a10e05_16 (used : Nat) :
    (∃ r : Int, check_3d4d48a10e05_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_3d4d48a10e05_16 .workday 2, check_3d4d48a10e05_16 .workday 3, check_3d4d48a10e05_16 .workday 4, check_3d4d48a10e05_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文
第二十条　查处机关依照有关法律、法规对违法建设进行调查取证后，拟作出责令限期拆除决定的，应当使用统一的事先告知书，告知当事人相关的事实、理由和依据以及所享有的陈述、申辩权利。
当事人在规定的期限内提出陈述、申辩的，查处机关应当听取其意见，并做好记录。对当事人提出的事实、理由及其证据，查处机关应当在十个工作日内进行复核。当事人提出的事实、理由成立的，查处机关应当予以采纳。
工作日数余量 · 「十个工作日内」
-/
def check_3d4d48a10e05_20 := remaining .workday 10
theorem rule_3d4d48a10e05_20 (used : Nat) :
    (∃ r : Int, check_3d4d48a10e05_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3d4d48a10e05_20 .workday 9, check_3d4d48a10e05_20 .workday 10, check_3d4d48a10e05_20 .workday 11, check_3d4d48a10e05_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文
第二十八条　违反本条例规定，建筑施工单位及个人承接违法建设项目施工的，由查处机关责令改正;拒不改正的，没收违法所得，对单位并处二万元以上十万元以下罚款，对个人并处二千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3d4d48a10e05_28 := inBand 2000000 10000000
theorem rule_3d4d48a10e05_28 (fen : Nat) :
    check_3d4d48a10e05_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3d4d48a10e05_28 1999999, check_3d4d48a10e05_28 2000000, check_3d4d48a10e05_28 10000000, check_3d4d48a10e05_28 10000001) =
    (false, true, true, false) := by decide

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文
第三十一条　本条例自2018年4月1日起施行。
施行日 · 「本条例自2018年4月1日起施行。」
-/
def check_3d4d48a10e05_31 := reached 20180401
theorem rule_3d4d48a10e05_31 (d : Nat) (h : check_3d4d48a10e05_31 d) (later : Nat) (le : d ≤ later) :
    check_3d4d48a10e05_31 later := reached_later h le
example : ¬ check_3d4d48a10e05_31 20180331 ∧ check_3d4d48a10e05_31 20180401 := by
  unfold check_3d4d48a10e05_31 reached
  decide

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文
第十六条　对已经列入保护名录的革命遗址遗迹，禁止下列行为：
（一）在革命遗址遗迹上粘贴或者刻划、涂污；
（二）在革命遗址遗迹上设置非保护用的广告标牌；
（三）转让、抵押非国有革命遗址遗迹或者改变其用途未依法备案；
（四）未经批准改变国有革命遗址遗迹用途；
（五）擅自改建、迁移、拆除革命遗址遗迹；
（六）法律法规规定的其他情形。
禁止行为 · 「对已经列入保护名录的革命遗址遗迹，禁止下列行为：」
-/
def check_4b8fcd4debff_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4b8fcd4debff_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4b8fcd4debff_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4b8fcd4debff_16, and_assoc]
example : (check_4b8fcd4debff_16 false false false false false false, check_4b8fcd4debff_16 false false false false false true, check_4b8fcd4debff_16 true false false false false false) =
    (false, true, true) := by decide

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文
第十七条　在革命遗址遗迹保护范围内禁止下列行为：
（一）堆放易燃、易爆、腐蚀性等危险品；
（二）未经批准进行爆破、钻探、挖掘等作业；
（三）未经批准建设与革命遗址遗迹保护无关的建筑物、构筑物；
（四）其他对革命遗址遗迹可能造成破坏性影响的活动。
禁止行为 · 「在革命遗址遗迹保护范围内禁止下列行为：」
-/
def check_4b8fcd4debff_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4b8fcd4debff_17 (x1 x2 x3 x4 : Bool) :
    check_4b8fcd4debff_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4b8fcd4debff_17, and_assoc]
example : (check_4b8fcd4debff_17 false false false false, check_4b8fcd4debff_17 false false false true, check_4b8fcd4debff_17 true false false false) =
    (false, true, true) := by decide

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文
第二十五条　违反本条例第十六条规定的，按下列规定处理：
（一）违反第一项的，由公安机关处警告或者二百元以下罚款；情节较重的，处二百元以上五百元以下罚款；
（二）违反第二项的，由城管部门责令限期改正或者自行拆除，并处一千元以上二万元以下的罚款；
（三）违反第三项的，由文物主管部门责令改正；情节严重的，对单位处十万元以上三百万元以下的罚款，限制业务活动或者由原发证机关吊销许可证书，对个人处五千元以上五万元以下的罚款；
（四）违反第四项，擅自改变属于国有文物保护单位革命遗址遗迹中的纪念建筑物或者古建筑的用途的，由文物主管部门责令改正，给予警告或者通报批评，没收违法所得；违法所得五千元以上的，并处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足五千元的，并处一万元以上五万元以下的罚款；
（五）违反第五项，擅自迁移、拆除不可移动文物的，由文物主管部门责令改正，给予警告；造成文物损坏或者其他严重后果的，对单位处五十万元以上五百万元以下的罚款，对个人处五万元以上五十万元以下的罚款，责令承担相关文物修缮和复原费用，由原发证机关降低资质等级；情节严重的，对单位可以处五百万元以上一千万元以下的罚款，由原发证机关吊销资质证书。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4b8fcd4debff_25 := inBand 20000 50000
theorem rule_4b8fcd4debff_25 (fen : Nat) :
    check_4b8fcd4debff_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4b8fcd4debff_25 19999, check_4b8fcd4debff_25 20000, check_4b8fcd4debff_25 50000, check_4b8fcd4debff_25 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
