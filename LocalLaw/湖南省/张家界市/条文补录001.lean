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

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文
第三十五条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由市人民代表大会常务委员会发布公告予以公布，并在《张家界日报》和张家界市人民代表大会常务委员会官网上刊载公告和地方性法规全文。公告中应当载明该地方性法规的制定机关、通过和施行日期，并注明批准机关和批准时间。在《张家界日报》上刊载的地方性法规文本为标准文本。
地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由市人民代表大会常务委员会发布公告予以公布。
地方性法规发布公告予以公布之日起十日内，市人民代表大会常务委员会应当将有关地方性法规标准文本和公告等书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_97552dd6ac9a_35 := remaining .day 30
theorem rule_97552dd6ac9a_35 (used : Nat) :
    (∃ r : Int, check_97552dd6ac9a_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_97552dd6ac9a_35 .day 29, check_97552dd6ac9a_35 .day 30, check_97552dd6ac9a_35 .day 31, check_97552dd6ac9a_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文
第三十八条　法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过。法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_97552dd6ac9a_38 := remaining .day 30
theorem rule_97552dd6ac9a_38 (used : Nat) :
    (∃ r : Int, check_97552dd6ac9a_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_97552dd6ac9a_38 .day 29, check_97552dd6ac9a_38 .day 30, check_97552dd6ac9a_38 .day 31, check_97552dd6ac9a_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文
第五十一条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_97552dd6ac9a_51 := reached 20200501
theorem rule_97552dd6ac9a_51 (d : Nat) (h : check_97552dd6ac9a_51 d) (later : Nat) (le : d ≤ later) :
    check_97552dd6ac9a_51 later := reached_later h le
example : ¬ check_97552dd6ac9a_51 20200430 ∧ check_97552dd6ac9a_51 20200501 := by
  unfold check_97552dd6ac9a_51 reached
  decide

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文
第四十七条　市、区县人民政府应当建立健全旅游投诉统一受理机制、法律援助机制和快速处理机制，公布旅游投诉电话、网站等。
旅游投诉受理机构接到投诉后，应当即时审查，符合受理条件的，即时受理；不符合受理条件的，应当即时告知投诉者并说明理由。
旅游投诉一般应当在受理投诉后一日内处理完毕；重大、复杂的旅游投诉，应当从受理之日起二十日内处理完毕。
旅游者可以委托旅游投诉法律援助机构处理在本市范围内旅游投诉的调处事宜。
日数余量 · 「一日内」
-/
def check_3511dabcf897_47 := remaining .day 1
theorem rule_3511dabcf897_47 (used : Nat) :
    (∃ r : Int, check_3511dabcf897_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (check_3511dabcf897_47 .day 0, check_3511dabcf897_47 .day 1, check_3511dabcf897_47 .day 2, check_3511dabcf897_47 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文
第四十九条　违反本条例第四十六条第二款规定的，由公安部门责令改正，可以并处两百元以上五百元以下罚款。
旅游经营者违反第四十六条第三款规定的，由公安部门责令改正，并处一千元以上五千元以下罚款。
罚款区间 · 「两百元以上五百元以下罚款」
-/
def check_3511dabcf897_49 := inBand 20000 50000
theorem rule_3511dabcf897_49 (fen : Nat) :
    check_3511dabcf897_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3511dabcf897_49 19999, check_3511dabcf897_49 20000, check_3511dabcf897_49 50000, check_3511dabcf897_49 50001) =
    (false, true, true, false) := by decide

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文
第二十三条　本规定自2021年1月1日起施行。
施行日 · 「本规定自2021年1月1日起施行。」
-/
def check_0116f0dbdeb8_23 := reached 20210101
theorem rule_0116f0dbdeb8_23 (d : Nat) (h : check_0116f0dbdeb8_23 d) (later : Nat) (le : d ≤ later) :
    check_0116f0dbdeb8_23 later := reached_later h le
example : ¬ check_0116f0dbdeb8_23 20201231 ∧ check_0116f0dbdeb8_23 20210101 := by
  unfold check_0116f0dbdeb8_23 reached
  decide

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文
第二十一条　禁止下列损害古树名木的行为：
（一）砍伐；
（二）刻划、钉钉、击打、剥皮、掘根、攀树、折枝、缠绕悬挂重物或者以古树名木为支撑物；
（三）在古树名木所在生态保护红线范围内挖坑取土、采石挖砂、非通透性硬化树干周围地面、非保护性填土、圈地养殖、铺管架线、烧火、排烟、倾倒污水、堆放和倾倒易燃易爆或者有毒有害物品，以及修建或者扩建临时和永久性建（构）筑物；
（四）危害古树名木正常生长的其他行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_2a9fef91f002_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2a9fef91f002_21 (x1 x2 x3 x4 : Bool) :
    check_2a9fef91f002_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2a9fef91f002_21, and_assoc]
example : (check_2a9fef91f002_21 false false false false, check_2a9fef91f002_21 false false false true, check_2a9fef91f002_21 true false false false) =
    (false, true, true) := by decide

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文
第二十二条　违反本条例第十四条规定，养护责任单位或者责任人未尽到养护责任的，由市、县（区）林业主管部门责令限期改正；因养护不当造成古树名木死亡的，对养护责任单位或者责任人处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_2a9fef91f002_22 := inBand 100000 1000000
theorem rule_2a9fef91f002_22 (fen : Nat) :
    check_2a9fef91f002_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2a9fef91f002_22 99999, check_2a9fef91f002_22 100000, check_2a9fef91f002_22 1000000, check_2a9fef91f002_22 1000001) =
    (false, true, true, false) := by decide

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文
第二十三条　违反本条例第十七条规定，擅自移动或者损毁古树名木保护牌、保护设施的，由市、县（区）林业主管部门责令停止违法行为、限期恢复原状；逾期不恢复原状的，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_2a9fef91f002_23 := inBand 50000 100000
theorem rule_2a9fef91f002_23 (fen : Nat) :
    check_2a9fef91f002_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2a9fef91f002_23 49999, check_2a9fef91f002_23 50000, check_2a9fef91f002_23 100000, check_2a9fef91f002_23 100001) =
    (false, true, true, false) := by decide

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文
第二十九条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_2a9fef91f002_29 := reached 20210301
theorem rule_2a9fef91f002_29 (d : Nat) (h : check_2a9fef91f002_29 d) (later : Nat) (le : d ≤ later) :
    check_2a9fef91f002_29 later := reached_later h le
example : ¬ check_2a9fef91f002_29 20210228 ∧ check_2a9fef91f002_29 20210301 := by
  unfold check_2a9fef91f002_29 reached
  decide

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文
第二十六条　违反本条例第二十条第二款规定，应当清洗、维修而不清洗、维修的，由县级以上人民政府城市管理部门或街道办事处、乡（镇）人民政府责令限期改正；逾期不改正的，对单位处五千元以上一万元以下罚款，对个人处两千元以上五千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_bad13381ab3a_26 := inBand 500000 1000000
theorem rule_bad13381ab3a_26 (fen : Nat) :
    check_bad13381ab3a_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_bad13381ab3a_26 499999, check_bad13381ab3a_26 500000, check_bad13381ab3a_26 1000000, check_bad13381ab3a_26 1000001) =
    (false, true, true, false) := by decide

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文
第二十八条　违反本条例第二十二条第一款规定，影响既有建筑风貌的，由县级以上人民政府城市管理部门或街道办事处、乡（镇）人民政府责令限期改正；逾期不改正的，对单位处五千元以上一万元以下罚款，对个人处二千元以上五千元以下罚款。
违反本条例第二十二条第二款规定，影响建筑风貌的，由县级以上人民政府城市管理部门责令管线所有权人或者管理人限期改正；逾期不改正的，对单位处二千元以上一万元以下罚款，对个人处五百元以上两千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_bad13381ab3a_28 := inBand 500000 1000000
theorem rule_bad13381ab3a_28 (fen : Nat) :
    check_bad13381ab3a_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_bad13381ab3a_28 499999, check_bad13381ab3a_28 500000, check_bad13381ab3a_28 1000000, check_bad13381ab3a_28 1000001) =
    (false, true, true, false) := by decide

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文
第二十九条　违反本条例第二十三条规定，超出建筑外墙（外沿）或者栏板（杆）设置防盗防护安全设施的，由县级以上人民政府城市管理部门或街道办事处、乡（镇）人民政府责令限期改正；拒不改正的，对单位处二千元以上五千元以下罚款，对个人处五百元以上两千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_bad13381ab3a_29 := inBand 200000 500000
theorem rule_bad13381ab3a_29 (fen : Nat) :
    check_bad13381ab3a_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_bad13381ab3a_29 199999, check_bad13381ab3a_29 200000, check_bad13381ab3a_29 500000, check_bad13381ab3a_29 500001) =
    (false, true, true, false) := by decide

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文
第十九条　禁止下列损害城镇绿化及其设施的行为：
（一）在城镇绿地上擅自设置构筑物和其他设施；
（二）在城镇绿地上擅自挖坑、采石、取土、焚烧；
（三）在城镇绿地上停放车辆，堆放杂物，倾倒垃圾，排放污水、污物；
（四）在城镇绿地上设置摊点、放养禽畜、种植蔬菜或者其他农作物；
（五）借用树木或者绿化设施作为支撑物悬挂物体或者固定物体；
（六）攀折、损坏树木，采摘花草，践踏绿篱和草坪；
（七）其他损害城镇绿化的行为。
禁止行为 · 「禁止下列损害城镇绿化及其设施的行为：」
-/
def check_2a96f01a021d_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2a96f01a021d_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2a96f01a021d_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2a96f01a021d_19, and_assoc]
example : (check_2a96f01a021d_19 false false false false false false false, check_2a96f01a021d_19 false false false false false false true, check_2a96f01a021d_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第十三条　有下列情形之一的，禁止设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）妨碍生产或者人民生活，损害市容市貌的；
（四）在国家机关、文物保护单位、风景名胜区等建筑控制地带或者县级以上地方人民政府禁止设置户外广告的区域设置的；
（五）利用危房、违法建筑或者危及建（构）筑物及其设施安全的；
（六）利用行道树或者损毁绿地的；
（七）在机场净空保护区域设置空中飞行物或者漂浮物户外广告的；
（八）影响景区公共设施、损害景区形象或者旅游观赏，以及与各类旅游规划不相符的其他情形；
（九）法律法规规定的其他情形。
任一情形 · 「有下列情形之一的，禁止设置户外广告：」
-/
def check_e14654e20914_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_e14654e20914_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_e14654e20914_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_e14654e20914_13, and_assoc]
example : (check_e14654e20914_13 false false false false false false false false false, check_e14654e20914_13 false false false false false false false false true, check_e14654e20914_13 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第十六条　大型户外广告设置许可按照下列程序申请：
（一）城市管理部门负责受理户外广告设置申请；
（二）依法须经相关部门同意的，城市管理部门应当于受理之日起五个工作日内将申请材料转送相关部门，相关部门应当自收到转送材料之日起三个工作日内向城市管理部门反馈书面意见，逾期不反馈的，视为同意；
（三）对申请材料不齐或者不符合法定形式的，应当当场或者在三个工作日内一次性告知申请人需要补正的全部材料，在规定时间内申请人未补正材料的，视为撤回申请；
（四）对材料齐全且符合法定形式的，应当在十个工作日内作出许可或者不予许可的书面决定，作出不予许可决定的，应当同时书面说明理由。在期限内不能作出决定的，经本行政机关负责人批准，可以延长十日，并应当将延长期限的原因书面告知申请人。
工作日数余量 · 「五个工作日内」
-/
def check_e14654e20914_16 := remaining .workday 5
theorem rule_e14654e20914_16 (used : Nat) :
    (∃ r : Int, check_e14654e20914_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e14654e20914_16 .workday 4, check_e14654e20914_16 .workday 5, check_e14654e20914_16 .workday 6, check_e14654e20914_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第十七条　因举办文化、旅游、体育、公益活动或者展销会、交易会等需要设置临时性大型户外广告设施的，应当提前向城市管理部门提出申请，并提交下列材料：
（一）临时性大型户外广告设施设置申请表；
（二）营业执照或者其他合法有效的主体资格证明；
（三）临时性大型户外广告设施设置形式、范围和期限的书面说明；
（四）法律、法规规定的其他材料。
城市管理部门应当自受理之日起五个工作日内作出是否准予许可的决定。作出不予许可决定的，应当同时书面说明理由。
工作日数余量 · 「自受理之日起五个工作日内」
-/
def check_e14654e20914_17 := remaining .workday 5
theorem rule_e14654e20914_17 (used : Nat) :
    (∃ r : Int, check_e14654e20914_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e14654e20914_17 .workday 4, check_e14654e20914_17 .workday 5, check_e14654e20914_17 .workday 6, check_e14654e20914_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第十九条　设置人应当按照行政许可的具体要求设置大型户外广告，不得擅自变更；确需变更的，设置人应当到城市管理部门办理变更手续。
设置人名称依法变更的，应当自名称核准变更之日起三十日内向原审批部门办理变更手续。
日数余量 · 「自名称核准变更之日起三十日内」
-/
def check_e14654e20914_19 := remaining .day 30
theorem rule_e14654e20914_19 (used : Nat) :
    (∃ r : Int, check_e14654e20914_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e14654e20914_19 .day 29, check_e14654e20914_19 .day 30, check_e14654e20914_19 .day 31, check_e14654e20914_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第二十四条　户外广告和招牌设置人应当对其设置的户外广告设施和招牌进行日常维护和安全检查，发现安全隐患及时整改，保证设施和招牌的安全、完好、整洁、美观。
户外广告设施和招牌的文字、图案显示不全或者出现破损、污渍、褪色、变形等情况时，设置人应当及时修复或者更换。
在气象部门发布雨、雪、大风等蓝色以上预警信号时，设置人应当及时对户外广告设施和招牌进行安全检查；
大型户外广告设置后，应当每年进行安全检测。设置人应当在完成安全检测后五日内向作出准予许可决定的城市管理部门提交安全检测报告。对安全检测或者检查不合格的大型户外广告，设置人应当立即整修或者拆除。
日数余量 · 「五日内」
-/
def check_e14654e20914_24 := remaining .day 5
theorem rule_e14654e20914_24 (used : Nat) :
    (∃ r : Int, check_e14654e20914_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e14654e20914_24 .day 4, check_e14654e20914_24 .day 5, check_e14654e20914_24 .day 6, check_e14654e20914_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第二十五条　大型户外广告设置期限届满不再设置的，设置人应当在设置期限届满后十五日内自行拆除，并将载体恢复原状。
临时性户外广告设置期限届满不再设置或者延续申请未获得批准的，设置人应当在设置期限届满后三日内自行拆除，并将载体恢复原状。
日数余量 · 「十五日内」
-/
def check_e14654e20914_25 := remaining .day 15
theorem rule_e14654e20914_25 (used : Nat) :
    (∃ r : Int, check_e14654e20914_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e14654e20914_25 .day 14, check_e14654e20914_25 .day 15, check_e14654e20914_25 .day 16, check_e14654e20914_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第三十条　违反本条例，设置非大型户外广告和招牌设施有下列行为之一的，由城市管理部门责令设置人限期改正或者自行拆除；逾期未改正的，处二百元以上二千元以下罚款；逾期未自行拆除的，依法强制拆除：
（一）不符合户外广告和招牌设置专项规划、城市容貌标准、户外广告设施技术规范和招牌设置导则等要求的；
（二）存在较大安全隐患的。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_e14654e20914_30 := inBand 20000 200000
theorem rule_e14654e20914_30 (fen : Nat) :
    check_e14654e20914_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e14654e20914_30 19999, check_e14654e20914_30 20000, check_e14654e20914_30 200000, check_e14654e20914_30 200001) =
    (false, true, true, false) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第三十一条　违反本条例第二十一条第二款，在公共信息栏等指定位置以外的区域悬挂、张贴、涂写、刻画、散发广告品影响市容环境卫生的，由城市管理部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e14654e20914_31 := inBand 20000 100000
theorem rule_e14654e20914_31 (fen : Nat) :
    check_e14654e20914_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e14654e20914_31 19999, check_e14654e20914_31 20000, check_e14654e20914_31 100000, check_e14654e20914_31 100001) =
    (false, true, true, false) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第三十二条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_e14654e20914_32 := reached 20220601
theorem rule_e14654e20914_32 (d : Nat) (h : check_e14654e20914_32 d) (later : Nat) (le : d ≤ later) :
    check_e14654e20914_32 later := reached_later h le
example : ¬ check_e14654e20914_32 20220531 ∧ check_e14654e20914_32 20220601 := by
  unfold check_e14654e20914_32 reached
  decide

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文
第二十七条　公民、法人和其他组织依法享有获取扬尘污染防治信息的权利，对违反扬尘污染管理规定的行为进行投诉、举报。
负有扬尘污染防治监督管理职责的部门应当建立投诉、举报制度，向社会公布投诉、举报电话及其他监督方式。
负有扬尘污染防治监督管理职责的部门对公民、法人和其他组织的投诉、举报应当及时处理，在处理完毕后7日内反馈处理结果，并为投诉人、举报人保密。
日数余量 · 「7日内」
-/
def check_9cc4ad6b4b80_27 := remaining .day 7
theorem rule_9cc4ad6b4b80_27 (used : Nat) :
    (∃ r : Int, check_9cc4ad6b4b80_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_9cc4ad6b4b80_27 .day 6, check_9cc4ad6b4b80_27 .day 7, check_9cc4ad6b4b80_27 .day 8, check_9cc4ad6b4b80_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文
第三十二条　违反本条例规定，由住房和城乡建设主管部门按照职责责令改正，并按照下列规定给予处罚：
（一）违反本条例第九条规定，未履行扬尘污染监理责任的，处三千元以上一万元以下罚款。
（二）违反本条例第十二条规定，未落实房屋建筑工程扬尘污染防治要求的，处五万元以上十万元以下的罚款；拒不改正的，责令停工整治。
（三）违反本条例第十六条第一项、第二项、第三项规定的，未落实绿化作业扬尘污染防治要求的，处一万元以上五万元以下罚款。
（四）违反本条例第二十三条第一项规定的，责令改正，处一万元以上五万元以下罚款；违反本条例第二十三条其他规定的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
（五）违反本条例第二十五条规定，施工单位未执行特殊天气应急措施的，处一万元以上十万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9cc4ad6b4b80_32 := inBand 300000 1000000
theorem rule_9cc4ad6b4b80_32 (fen : Nat) :
    check_9cc4ad6b4b80_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9cc4ad6b4b80_32 299999, check_9cc4ad6b4b80_32 300000, check_9cc4ad6b4b80_32 1000000, check_9cc4ad6b4b80_32 1000001) =
    (false, true, true, false) := by decide

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文
第三十三条　违反本条例第二十一条第二款、第三款、第四款规定，未落实矿山企业扬尘污染防治要求的，由生态环境主管部门及其派出机构责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
违反本条例第二十二条规定，未落实石材建材加工扬尘污染防治要求的，由生态环境主管部门及其派出机构责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9cc4ad6b4b80_33 := inBand 1000000 10000000
theorem rule_9cc4ad6b4b80_33 (fen : Nat) :
    check_9cc4ad6b4b80_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9cc4ad6b4b80_33 999999, check_9cc4ad6b4b80_33 1000000, check_9cc4ad6b4b80_33 10000000, check_9cc4ad6b4b80_33 10000001) =
    (false, true, true, false) := by decide

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文
第三十四条　违反本条例规定，由城市管理主管部门责令改正，并按照下列规定给予处罚：
（一）违反本条例第十四条第一款第一项、第二项、第三项、第四项规定，未落实市政公用设施、城市道路、地下管线工程扬尘污染防治要求的，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
（二）违反本条例第十八条规定，未落实渣土运输扬尘污染防治要求的，处二千元以上二万元以下罚款；拒不改正的，不得上路行驶。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9cc4ad6b4b80_34 := inBand 1000000 10000000
theorem rule_9cc4ad6b4b80_34 (fen : Nat) :
    check_9cc4ad6b4b80_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9cc4ad6b4b80_34 999999, check_9cc4ad6b4b80_34 1000000, check_9cc4ad6b4b80_34 10000000, check_9cc4ad6b4b80_34 10000001) =
    (false, true, true, false) := by decide

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文
第四十七条　违反本条例第二十三条第一项规定的，由公安机关责令改正，处五十元以上二百元以下罚款；情节严重的，处五百元以上两千元以下罚款。
违反本条例第二十三条第二项规定的，由公安机关对组织者责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_6ec67b33b8f9_47 := inBand 5000 20000
theorem rule_6ec67b33b8f9_47 (fen : Nat) :
    check_6ec67b33b8f9_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6ec67b33b8f9_47 4999, check_6ec67b33b8f9_47 5000, check_6ec67b33b8f9_47 20000, check_6ec67b33b8f9_47 20001) =
    (false, true, true, false) := by decide

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文
第五十一条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_6ec67b33b8f9_51 := reached 20200301
theorem rule_6ec67b33b8f9_51 (d : Nat) (h : check_6ec67b33b8f9_51 d) (later : Nat) (le : d ≤ later) :
    check_6ec67b33b8f9_51 later := reached_later h le
example : ¬ check_6ec67b33b8f9_51 20200229 ∧ check_6ec67b33b8f9_51 20200301 := by
  unfold check_6ec67b33b8f9_51 reached
  decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第十条　旅行社应当与其聘用的导游依法签订劳动合同，支付劳动报酬，缴纳社会保险费用。旅行社临时聘用导游为旅游者提供服务的，应当全额向导游支付包价旅游合同中载明的导游服务费用。
旅行社不得有下列行为：
（一）以出租、挂靠等方式委托他人经营企业所属部门或者服务网点，变相转让旅行社业务经营权；
（二）为其他企业或者个人代开具电子行程单，或者虚构、假借他人信息开具电子行程单；
（三）未经旅游者书面同意进行同城转交；
（四）编造、制造旅行困境，拒绝履行包价旅游合同或者强行推销商品或服务；
（五）未经旅游者书面委托，代替或者模仿旅游者在旅游服务合同、旅游服务质量评价、安全风险确认等涉及旅游者重大权益的文书上签字；
（六）要求导游人员和领队人员承担、垫付接待旅游团队的相关费用。
禁止行为 · 「旅行社不得有下列行为：」
-/
def check_a99f6600d799_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a99f6600d799_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a99f6600d799_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a99f6600d799_10, and_assoc]
example : (check_a99f6600d799_10 false false false false false false, check_a99f6600d799_10 false false false false false true, check_a99f6600d799_10 true false false false false false) =
    (false, true, true) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第十一条　旅行社服务网点不得有下列行为：
（一）签订其设立社之外的旅游接待合同；
（二）直接将旅游者交由其设立社之外的旅行社提供接待服务；
（三）直接与旅游服务供应商实施旅游业务往来。
禁止行为 · 「旅行社服务网点不得有下列行为：」
-/
def check_a99f6600d799_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a99f6600d799_11 (x1 x2 x3 : Bool) :
    check_a99f6600d799_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a99f6600d799_11, and_assoc]
example : (check_a99f6600d799_11 false false false, check_a99f6600d799_11 false false true, check_a99f6600d799_11 true false false) =
    (false, true, true) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第十九条　违反本规定第七条第一款规定，由市场监管部门责令改正；拒不改正的，可以处五千元以上三万元以下罚款；情节严重的，并处责令停业整顿一个月至三个月。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_a99f6600d799_19 := inBand 500000 3000000
theorem rule_a99f6600d799_19 (fen : Nat) :
    check_a99f6600d799_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_a99f6600d799_19 499999, check_a99f6600d799_19 500000, check_a99f6600d799_19 3000000, check_a99f6600d799_19 3000001) =
    (false, true, true, false) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第二十条　旅游经营者违反本规定，有下列行为之一的，由主管部门责令改正；拒不改正的，处五千元以上三万元以下罚款；情节严重的，并处责令停业整顿一个月至三个月：
（一）违反规定签订合同或者开具行程单的；
（二）拒绝将其资质、经营项目、旅游消费、旅游合同和旅游服务质量评价等信息纳入政府数字旅游监管系统和数据库管理的；
（三）旅游团队购物经营者组织包厢式购物活动的。
违反前款第一项、第二项的，由文化旅游部门负责查处；违反第三项的，由市场监管部门负责查处。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_a99f6600d799_20 := inBand 500000 3000000
theorem rule_a99f6600d799_20 (fen : Nat) :
    check_a99f6600d799_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_a99f6600d799_20 499999, check_a99f6600d799_20 500000, check_a99f6600d799_20 3000000, check_a99f6600d799_20 3000001) =
    (false, true, true, false) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第二十一条　旅游道路运输经营者在车辆行驶过程中兜售商品的，由交通运输部门责令改正；拒不改正的，没收违法所得，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_a99f6600d799_21 := inBand 200000 2000000
theorem rule_a99f6600d799_21 (fen : Nat) :
    check_a99f6600d799_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a99f6600d799_21 199999, check_a99f6600d799_21 200000, check_a99f6600d799_21 2000000, check_a99f6600d799_21 2000001) =
    (false, true, true, false) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第二十二条　负有旅游市场秩序监督管理职责的部门及其工作人员有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：
（一）对投诉举报未及时处理或未按规定及时移交有管辖权的部门处理，造成严重后果的；
（二）发现违法行为未予查处，造成严重后果的；
（三）不履行旅游市场秩序监督管理职责，造成严重后果的；
（四）其他滥用职权、玩忽职守、徇私舞弊的违法行为。
任一情形 · 「负有旅游市场秩序监督管理职责的部门及其工作人员有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_a99f6600d799_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a99f6600d799_22 (x1 x2 x3 x4 : Bool) :
    check_a99f6600d799_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a99f6600d799_22, and_assoc]
example : (check_a99f6600d799_22 false false false false, check_a99f6600d799_22 false false false true, check_a99f6600d799_22 true false false false) =
    (false, true, true) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第二十五条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_a99f6600d799_25 := reached 20260101
theorem rule_a99f6600d799_25 (d : Nat) (h : check_a99f6600d799_25 d) (later : Nat) (le : d ≤ later) :
    check_a99f6600d799_25 later := reached_later h le
example : ¬ check_a99f6600d799_25 20251231 ∧ check_a99f6600d799_25 20260101 := by
  unfold check_a99f6600d799_25 reached
  decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第十四条　有下列情形之一的，不得设置道路停车泊位：
（一）有碍市容或者占用消防通道、盲道的；
（二）能够提供充足停车位的公共停车场服务半径三百米以内的；
（三）道路交叉口、学校出入口和公交站点附近五十米范围内；
（四）城市微循环道路；
（五）其他不宜设置的情形。
任一情形 · 「有下列情形之一的，不得设置道路停车泊位：」
-/
def check_ccf69c6c2aaf_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ccf69c6c2aaf_14 (x1 x2 x3 x4 x5 : Bool) :
    check_ccf69c6c2aaf_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ccf69c6c2aaf_14, and_assoc]
example : (check_ccf69c6c2aaf_14 false false false false false, check_ccf69c6c2aaf_14 false false false false true, check_ccf69c6c2aaf_14 true false false false false) =
    (false, true, true) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第二十二条　公安机关交通管理部门和城市管理部门对施划的道路停车泊位应当定期组织评估，根据评估结果进行调整。
有下列情形之一的，应当予以撤除：
（一）影响车辆、行人正常通行的；
（二）周边停车设施能够满足停车需求的；
（三）因城市基础设施建设或者其他公共项目建设需要的；
（四）其他需要撤除的情形。
任一情形 · 「有下列情形之一的，应当予以撤除：」
-/
def check_ccf69c6c2aaf_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ccf69c6c2aaf_22 (x1 x2 x3 x4 : Bool) :
    check_ccf69c6c2aaf_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ccf69c6c2aaf_22, and_assoc]
example : (check_ccf69c6c2aaf_22 false false false false, check_ccf69c6c2aaf_22 false false false true, check_ccf69c6c2aaf_22 true false false false) =
    (false, true, true) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第二十四条　任何单位和个人不得有下列行为：
（一）擅自在道路和其他公共区域内设置地桩、地锁、石墩等固定或者可移动障碍物阻碍机动车停放和通行；
（二）擅自设置、撤除道路停车泊位；
（三）破坏停车设施；
（四）其他影响停车设施正常使用的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_ccf69c6c2aaf_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ccf69c6c2aaf_24 (x1 x2 x3 x4 : Bool) :
    check_ccf69c6c2aaf_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ccf69c6c2aaf_24, and_assoc]
example : (check_ccf69c6c2aaf_24 false false false false, check_ccf69c6c2aaf_24 false false false true, check_ccf69c6c2aaf_24 true false false false) =
    (false, true, true) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第二十五条　任何单位和个人不得将废弃机动车在城市道路停车泊位、广场等公共场所停放。
有下列情形之一的，公安机关交通管理部门、城市管理部门应当及时拖移，并公告告知停放地点：
（一）零部件严重缺失且失去驾驶功能的；
（二）经认定已达到报废标准的；
（三）其他可认定为废弃机动车的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门、城市管理部门应当及时拖移，并公告告知停放地点：」
-/
def check_ccf69c6c2aaf_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ccf69c6c2aaf_25 (x1 x2 x3 : Bool) :
    check_ccf69c6c2aaf_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ccf69c6c2aaf_25, and_assoc]
example : (check_ccf69c6c2aaf_25 false false false, check_ccf69c6c2aaf_25 false false true, check_ccf69c6c2aaf_25 true false false) =
    (false, true, true) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第三十二条　建设单位违反本条例第九条第三款规定，配套建设的停车设施未与主体工程同步交付使用的，由自然资源和规划部门、城市管理部门依照管理权限责令限期改正；逾期未改正的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_ccf69c6c2aaf_32 := inBand 2000000 10000000
theorem rule_ccf69c6c2aaf_32 (fen : Nat) :
    check_ccf69c6c2aaf_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ccf69c6c2aaf_32 1999999, check_ccf69c6c2aaf_32 2000000, check_ccf69c6c2aaf_32 10000000, check_ccf69c6c2aaf_32 10000001) =
    (false, true, true, false) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第三十三条　建设单位违反本条例第十二条第三款规定，未按规定配建停车场管理信息系统并接入智慧停车公共服务系统的，由公安机关交通管理部门责令限期改正；逾期未改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_ccf69c6c2aaf_33 := inBand 500000 1000000
theorem rule_ccf69c6c2aaf_33 (fen : Nat) :
    check_ccf69c6c2aaf_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ccf69c6c2aaf_33 499999, check_ccf69c6c2aaf_33 500000, check_ccf69c6c2aaf_33 1000000, check_ccf69c6c2aaf_33 1000001) =
    (false, true, true, false) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第三十四条　停车设施经营者或者管理者违反本条例第二十条、第三十条免费停车规定的，由市场监管部门责令改正，没收违法所得，可以并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_ccf69c6c2aaf_34 := inBand 100000 500000
theorem rule_ccf69c6c2aaf_34 (fen : Nat) :
    check_ccf69c6c2aaf_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ccf69c6c2aaf_34 99999, check_ccf69c6c2aaf_34 100000, check_ccf69c6c2aaf_34 500000, check_ccf69c6c2aaf_34 500001) =
    (false, true, true, false) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第三十五条　违反本条例第二十四条规定的，按照下列规定处理：
（一）擅自设置固定或者可移动障碍物阻碍机动车停放或者通行的，由公安机关交通管理部门和城市管理部门依照管理权限，责令限期改正；逾期不改正的，对个人处五百元以上二千元以下的罚款，对单位处一千元以上五千元以下的罚款；
（二）擅自设置、撤除道路停车泊位的，由公安机关交通管理部门和城市管理部门依照管理权限，责令限期改正；逾期不改正的，处每车位五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_ccf69c6c2aaf_35 := inBand 50000 200000
theorem rule_ccf69c6c2aaf_35 (fen : Nat) :
    check_ccf69c6c2aaf_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ccf69c6c2aaf_35 49999, check_ccf69c6c2aaf_35 50000, check_ccf69c6c2aaf_35 200000, check_ccf69c6c2aaf_35 200001) =
    (false, true, true, false) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第三十八条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_ccf69c6c2aaf_38 := reached 20231001
theorem rule_ccf69c6c2aaf_38 (d : Nat) (h : check_ccf69c6c2aaf_38 d) (later : Nat) (le : d ≤ later) :
    check_ccf69c6c2aaf_38 later := reached_later h le
example : ¬ check_ccf69c6c2aaf_38 20230930 ∧ check_ccf69c6c2aaf_38 20231001 := by
  unfold check_ccf69c6c2aaf_38 reached
  decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文
第十五条　公民应当学习健康知识和技能，养成健康文明的生活方式，遵守卫生行为规范和公共环境卫生规定，不得有下列行为：
（一）随地吐痰、吐槟榔渣、吐口香糖、便溺；
（二）乱扔瓜果皮、纸屑、烟蒂、包装物等废弃物；
（三）不及时清除所饲养宠物的粪便；
（四）乱倒生活垃圾、污水、粪便；
（五）从建筑物、车内向外抛物；
（六）在城市道路、建筑物、构筑物以及设施上乱涂写、乱刻画、乱张贴；
（七）其他影响公共场所环境卫生的行为。
禁止行为 · 「公民应当学习健康知识和技能，养成健康文明的生活方式，遵守卫生行为规范和公共环境卫生规定，不得有下列行为：」
-/
def check_ee65727510aa_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ee65727510aa_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ee65727510aa_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ee65727510aa_15, and_assoc]
example : (check_ee65727510aa_15 false false false false false false false, check_ee65727510aa_15 false false false false false false true, check_ee65727510aa_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文
第三十九条　任何单位和个人都有权利举报违反本条例规定的行为。
爱卫会应当建立举报制度，公开举报电话、信箱或者电子邮件地址。爱卫会及其成员单位对举报事项应当及时处理，处理结果应当在十五日内向举报单位或者举报人反馈。
日数余量 · 「十五日内」
-/
def check_ee65727510aa_39 := remaining .day 15
theorem rule_ee65727510aa_39 (used : Nat) :
    (∃ r : Int, check_ee65727510aa_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ee65727510aa_39 .day 14, check_ee65727510aa_39 .day 15, check_ee65727510aa_39 .day 16, check_ee65727510aa_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文
第四十条　违反本条例第十五条第一、二、三项规定的，由城市管理综合执法部门责令改正，可以处二十元罚款。
违反本条例第十五条第四、五项规定的，由城市管理综合执法部门责令改正，可以处五十元以上二百元以下罚款。
违反本条例第十五条第六项规定的，由城市管理综合执法部门责令改正，可以处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_ee65727510aa_40 := inBand 5000 20000
theorem rule_ee65727510aa_40 (fen : Nat) :
    check_ee65727510aa_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_ee65727510aa_40 4999, check_ee65727510aa_40 5000, check_ee65727510aa_40 20000, check_ee65727510aa_40 20001) =
    (false, true, true, false) := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文
第四十一条　违反本条例第十七条第二款规定的，由城市管理综合执法部门或者其委托的具有管理公共事务职能的组织责令改正，对行为人处二十元以下罚款。
违反本条例第十八条第一款规定的，由城市管理综合执法部门责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ee65727510aa_41 := inBand 10000 50000
theorem rule_ee65727510aa_41 (fen : Nat) :
    check_ee65727510aa_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ee65727510aa_41 9999, check_ee65727510aa_41 10000, check_ee65727510aa_41 50000, check_ee65727510aa_41 50001) =
    (false, true, true, false) := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文
第四十五条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_ee65727510aa_45 := reached 20190501
theorem rule_ee65727510aa_45 (d : Nat) (h : check_ee65727510aa_45 d) (later : Nat) (le : d ≤ later) :
    check_ee65727510aa_45 later := reached_later h le
example : ¬ check_ee65727510aa_45 20190430 ∧ check_ee65727510aa_45 20190501 := by
  unfold check_ee65727510aa_45 reached
  decide

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文
第十六条　违反本规定第十条规定，单位和个人不按照规定投放生活垃圾的，由城市管理部门或者乡镇人民政府、街道办事处责令改正；情节严重的，对单位按照《中华人民共和国生态环境法典》规定处罚，对个人处二十元以上一百元以下罚款。
依据前款规定应当受到罚款处罚的个人，经教育、劝诫后自愿参加并完成城市管理部门或者乡镇人民政府、街道办事处安排的生活垃圾分类社会服务活动的，可以依法减轻或者不予罚款处罚。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_c0c05191171b_16 := inBand 2000 10000
theorem rule_c0c05191171b_16 (fen : Nat) :
    check_c0c05191171b_16 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_c0c05191171b_16 1999, check_c0c05191171b_16 2000, check_c0c05191171b_16 10000, check_c0c05191171b_16 10001) =
    (false, true, true, false) := by decide

/- 《张家界市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77
原文
第五条　农业生产区在森林特别防火期内禁止下列行为：
（一）可能引起森林火灾的焚烧垃圾、烧野蜂、熏蛇鼠、祭祀等非生产性野外用火；
（二）未经报备的焚烧秸秆、烧草除杂、烧灰积肥、烧垦开荒等可能引起森林火灾的生产性野外用火。
禁止行为 · 「农业生产区在森林特别防火期内禁止下列行为：」
-/
def check_5ce60a540aba_5 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5ce60a540aba_5 (x1 x2 : Bool) :
    check_5ce60a540aba_5 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5ce60a540aba_5]
example : (check_5ce60a540aba_5 false false, check_5ce60a540aba_5 false true, check_5ce60a540aba_5 true false) =
    (false, true, true) := by decide

/- 《张家界市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77
原文
第九条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_5ce60a540aba_9 := reached 20250501
theorem rule_5ce60a540aba_9 (d : Nat) (h : check_5ce60a540aba_9 d) (later : Nat) (le : d ≤ later) :
    check_5ce60a540aba_9 later := reached_later h le
example : ¬ check_5ce60a540aba_9 20250430 ∧ check_5ce60a540aba_9 20250501 := by
  unfold check_5ce60a540aba_9 reached
  decide

end LocalLaw.Supplement
