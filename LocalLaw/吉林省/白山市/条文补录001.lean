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

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文
第十二条　市人民代表大会通过的地方性法规经省人民代表大会常务委员会批准，由市人民代表大会常务委员会发布公告予以公布，并于十日内在《长白山日报》等媒体上刊载。
日数余量 · 「十日内」
-/
def check_443cceb2e3e1_12 := remaining .day 10
theorem rule_443cceb2e3e1_12 (used : Nat) :
    (∃ r : Int, check_443cceb2e3e1_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_443cceb2e3e1_12 .day 9, check_443cceb2e3e1_12 .day 10, check_443cceb2e3e1_12 .day 11, check_443cceb2e3e1_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第十一条　实行养犬登记制度。养犬人应当自取得犬只免疫证明之日起十五个工作日内，向养犬所在地公安机关申请办理养犬登记。
公安机关应当公布养犬登记办理场所的地点和联系方式。
工作日数余量 · 「自取得犬只免疫证明之日起十五个工作日内」
-/
def check_95e45d76a4ab_11 := remaining .workday 15
theorem rule_95e45d76a4ab_11 (used : Nat) :
    (∃ r : Int, check_95e45d76a4ab_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_95e45d76a4ab_11 .workday 14, check_95e45d76a4ab_11 .workday 15, check_95e45d76a4ab_11 .workday 16, check_95e45d76a4ab_11 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第十二条　申请养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具备固定住所；
（三）独户居住；
（四）犬只经过疫病免疫。
全部条件 · 「申请养犬登记，应当符合下列条件：」
-/
def check_95e45d76a4ab_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_95e45d76a4ab_12 (x1 x2 x3 x4 : Bool) :
    check_95e45d76a4ab_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_95e45d76a4ab_12, and_assoc]
example : (check_95e45d76a4ab_12 true true true true, check_95e45d76a4ab_12 true true true false, check_95e45d76a4ab_12 false true true true) =
    (true, false, false) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第十四条　公安机关收到养犬登记申请材料后，应当在七个工作日内进行审核。对于符合养犬条件的，予以登记，发放养犬登记证、识别牌；不符合养犬条件的，不予登记，并书面说明理由。
因不符合养犬登记条件，公安机关不予办理养犬登记的，申请人应当在二十日内将犬只自行处理。
工作日数余量 · 「七个工作日内」
-/
def check_95e45d76a4ab_14 := remaining .workday 7
theorem rule_95e45d76a4ab_14 (used : Nat) :
    (∃ r : Int, check_95e45d76a4ab_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_95e45d76a4ab_14 .workday 6, check_95e45d76a4ab_14 .workday 7, check_95e45d76a4ab_14 .workday 8, check_95e45d76a4ab_14 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第十八条　具有下列情形之一的，养犬人应当办理养犬变更、注销登记：
（一）转让或者赠予犬只的，养犬人应当自犬只转让、赠予之日起十五个工作日内办理变更登记；
（二）养犬人姓名、住址、联系方式变更的，应当在变更后十五个工作日内办理变更登记；
（三）犬只死亡或者失踪的，养犬人应当办理注销登记；
（四）养犬人将犬只送交犬只收容场所的，应当办理注销登记。
养犬登记证、识别牌遗失或者损毁的，养犬人应当持有效证明到原登记机关申请补办。
工作日数余量 · 「自犬只转让、赠予之日起十五个工作日内」
-/
def check_95e45d76a4ab_18 := remaining .workday 15
theorem rule_95e45d76a4ab_18 (used : Nat) :
    (∃ r : Int, check_95e45d76a4ab_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_95e45d76a4ab_18 .workday 14, check_95e45d76a4ab_18 .workday 15, check_95e45d76a4ab_18 .workday 16, check_95e45d76a4ab_18 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第三十二条　违反本条例规定，未办理养犬登记或变更登记的，由公安机关责令限期改正，可以处以二百元以上五百元以下罚款；逾期拒不改正的，没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_95e45d76a4ab_32 := inBand 20000 50000
theorem rule_95e45d76a4ab_32 (fen : Nat) :
    check_95e45d76a4ab_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_95e45d76a4ab_32 19999, check_95e45d76a4ab_32 20000, check_95e45d76a4ab_32 50000, check_95e45d76a4ab_32 50001) =
    (false, true, true, false) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第三十三条　违反本条例规定，有下列行为之一的，由公安机关处警告；警告后拒不改正的，处以二百元以上五百元以下罚款：
（一）携犬出户未给犬只佩戴犬只识别牌的；
（二）携犬出户未用长度1.5米以下且不具有伸缩功能的犬绳控制犬只的；
（三）携带犬只未避让他人的；
（四）未即时制止犬只吠叫和干扰他人正常生活的；
（五）未即时制止犬只攻击行为和放任犬只恐吓他人的；
（六）交由无民事行为能力或者限制民事行为能力人携带犬只的；
（七）进入楼道、电梯，未将犬只装入犬袋、犬笼或者贴身约束的；
（八）携带犬只进入犬只禁入场所的。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_95e45d76a4ab_33 := inBand 20000 50000
theorem rule_95e45d76a4ab_33 (fen : Nat) :
    check_95e45d76a4ab_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_95e45d76a4ab_33 19999, check_95e45d76a4ab_33 20000, check_95e45d76a4ab_33 50000, check_95e45d76a4ab_33 50001) =
    (false, true, true, false) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第三十六条　违反本条例规定，携犬出户未即时清理犬只粪便和呕吐物的，由城市管理行政执法部门责令改正；拒不改正的，处以一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_95e45d76a4ab_36 := inBand 10000 20000
theorem rule_95e45d76a4ab_36 (fen : Nat) :
    check_95e45d76a4ab_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_95e45d76a4ab_36 9999, check_95e45d76a4ab_36 10000, check_95e45d76a4ab_36 20000, check_95e45d76a4ab_36 20001) =
    (false, true, true, false) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第三十九条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_95e45d76a4ab_39 := reached 20200501
theorem rule_95e45d76a4ab_39 (d : Nat) (h : check_95e45d76a4ab_39 d) (later : Nat) (le : d ≤ later) :
    check_95e45d76a4ab_39 later := reached_later h le
example : ¬ check_95e45d76a4ab_39 20200430 ∧ check_95e45d76a4ab_39 20200501 := by
  unfold check_95e45d76a4ab_39 reached
  decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文
第二十三条　禁止下列影响村容村貌的行为：
（一）随处便溺、乱扔杂物、随意堆放畜禽粪便和生活垃圾；
（二）向公共场所、村庄街道倾倒生活污水；
（三）随处张贴和喷涂广告；
（四）乱堆柴草、杂物；
（五）违规搭建生产、生活用房和畜禽养殖棚圈；
（六）侵占、损毁公共绿地、广场、道路及其配套设施；
（七）其他影响村容村貌的行为。
禁止行为 · 「禁止下列影响村容村貌的行为：」
-/
def check_1b4b68a579c9_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1b4b68a579c9_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1b4b68a579c9_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1b4b68a579c9_23, and_assoc]
example : (check_1b4b68a579c9_23 false false false false false false false, check_1b4b68a579c9_23 false false false false false false true, check_1b4b68a579c9_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文
第三十六条　违反本条例规定，随处便溺、乱扔杂物，或者向公共场所、村庄街道倾倒生活污水的，由乡（镇）人民政府或者街道办事处责令改正，处以二十元以上一百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_1b4b68a579c9_36 := inBand 2000 10000
theorem rule_1b4b68a579c9_36 (fen : Nat) :
    check_1b4b68a579c9_36 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_1b4b68a579c9_36 1999, check_1b4b68a579c9_36 2000, check_1b4b68a579c9_36 10000, check_1b4b68a579c9_36 10001) =
    (false, true, true, false) := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文
第三十八条　违反本条例规定，乱堆柴草、杂物的，由乡（镇）人民政府或者街道办事处责令限期改正；逾期拒不改正的，处以二十元以上一百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_1b4b68a579c9_38 := inBand 2000 10000
theorem rule_1b4b68a579c9_38 (fen : Nat) :
    check_1b4b68a579c9_38 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_1b4b68a579c9_38 1999, check_1b4b68a579c9_38 2000, check_1b4b68a579c9_38 10000, check_1b4b68a579c9_38 10001) =
    (false, true, true, false) := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文
第三十九条　违反本条例规定，侵占、损毁公共绿地、广场及其配套设施的，由乡（镇）人民政府或者街道办事处责令停止侵害，处以一百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1b4b68a579c9_39 := inBand 10000 50000
theorem rule_1b4b68a579c9_39 (fen : Nat) :
    check_1b4b68a579c9_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1b4b68a579c9_39 9999, check_1b4b68a579c9_39 10000, check_1b4b68a579c9_39 50000, check_1b4b68a579c9_39 50001) =
    (false, true, true, false) := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文
第四十一条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_1b4b68a579c9_41 := reached 20231001
theorem rule_1b4b68a579c9_41 (d : Nat) (h : check_1b4b68a579c9_41 d) (later : Nat) (le : d ≤ later) :
    check_1b4b68a579c9_41 later := reached_later h le
example : ¬ check_1b4b68a579c9_41 20230930 ∧ check_1b4b68a579c9_41 20231001 := by
  unfold check_1b4b68a579c9_41 reached
  decide

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文
第二十七条　违反本条例下列规定，由城市供水行政主管部门予以处罚：
（一）违反第十一条第一款规定，责令限期改正，并处以一万元以上五万元以下罚款；
（二）违反第十五条第二款规定，责令限期改正，并处以五千元以上二万元以下罚款，可以一次性追缴擅自改变用水性质后产生的水费差；
（三）违反第十七条规定，责令限期改正，自行为发生之日起按管径流量收缴水费，并处以应缴水费2倍罚款；
（四）违反第十八条规定，责令限期改正，并没收违法所得，自行为发生之日起按管径流量收缴水费，并处以应缴水费2倍罚款；
（五）违反第二十条规定，责令停止违法行为，限期改正，并处以五千元以上一万元以下罚款；
（六）违反第二十三条第（一）项规定，责令限期改正，并处以五千元以上二万元以下罚款；
（七）违反第二十三条第（二）项规定，责令限期改正，并处以一万元以上五万元以下罚款。存在安全隐患的，城市供水行政主管部门应当立即采取紧急安全保障措施，直至隐患排除；
（八）违反第二十三条第（三）项规定，责令限期改正，并处以五千元以上二万元以下罚款。
有前款第（一）项、第（三）项、第（四）项、第（六）项、第（七）项所列行为之一，情节严重的，经县级以上人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_7c72b167ed04_27 := inBand 500000 1000000
theorem rule_7c72b167ed04_27 (fen : Nat) :
    check_7c72b167ed04_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7c72b167ed04_27 499999, check_7c72b167ed04_27 500000, check_7c72b167ed04_27 1000000, check_7c72b167ed04_27 1000001) =
    (false, true, true, false) := by decide

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文
第三十二条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_7c72b167ed04_32 := reached 20190501
theorem rule_7c72b167ed04_32 (d : Nat) (h : check_7c72b167ed04_32 d) (later : Nat) (le : d ≤ later) :
    check_7c72b167ed04_32 later := reached_later h le
example : ¬ check_7c72b167ed04_32 20190430 ∧ check_7c72b167ed04_32 20190501 := by
  unfold check_7c72b167ed04_32 reached
  decide

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文
第二十条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_d2c355d8f302_20 := reached 20180501
theorem rule_d2c355d8f302_20 (d : Nat) (h : check_d2c355d8f302_20 d) (later : Nat) (le : d ≤ later) :
    check_d2c355d8f302_20 later := reached_later h le
example : ¬ check_d2c355d8f302_20 20180430 ∧ check_d2c355d8f302_20 20180501 := by
  unfold check_d2c355d8f302_20 reached
  decide

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文
第二十二条　违反本条例第九条第一款规定，未经批准擅自设置大型户外广告的，由城市管理行政主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施,并处以一千元以上五千元以下罚款;情节严重的,处以五千元以上一万元以下罚款。
违反本条例第九条第二款规定，未经批准擅自设置户外广告的，由城市管理行政主管部门予以警告、责令限期改正;逾期不改正的,处以五百元以上二千元以下罚款;情节严重的,处以二千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_966d6c2c0b57_22 := inBand 100000 500000
theorem rule_966d6c2c0b57_22 (fen : Nat) :
    check_966d6c2c0b57_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_966d6c2c0b57_22 99999, check_966d6c2c0b57_22 100000, check_966d6c2c0b57_22 500000, check_966d6c2c0b57_22 500001) =
    (false, true, true, false) := by decide

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文
第二十七条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_966d6c2c0b57_27 := reached 20181201
theorem rule_966d6c2c0b57_27 (d : Nat) (h : check_966d6c2c0b57_27 d) (later : Nat) (le : d ≤ later) :
    check_966d6c2c0b57_27 later := reached_later h le
example : ¬ check_966d6c2c0b57_27 20181130 ∧ check_966d6c2c0b57_27 20181201 := by
  unfold check_966d6c2c0b57_27 reached
  decide

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文
第二十七条　本条例自2018年2月1日起施行。
施行日 · 「本条例自2018年2月1日起施行。」
-/
def check_042c20f82110_27 := reached 20180201
theorem rule_042c20f82110_27 (d : Nat) (h : check_042c20f82110_27 d) (later : Nat) (le : d ≤ later) :
    check_042c20f82110_27 later := reached_later h le
example : ¬ check_042c20f82110_27 20180131 ∧ check_042c20f82110_27 20180201 := by
  unfold check_042c20f82110_27 reached
  decide

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文
第三十一条　城市管理行政执法部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法予以处理：
（一）没有法定依据实施行政处罚、行政强制措施的；
（二）违反法定程序实施行政处罚、行政强制措施的；
（三）泄露投诉人或者举报人信息的；
（四）以罚款、没收违法所得作为经费来源的；
（五）使用、截留、损毁或者擅自处置查封、扣押物品的；
（六）违反法律法规规定的其他行为。
任一情形 · 「城市管理行政执法部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法予以处理：」
-/
def check_081176c8c6fd_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_081176c8c6fd_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_081176c8c6fd_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_081176c8c6fd_31, and_assoc]
example : (check_081176c8c6fd_31 false false false false false false, check_081176c8c6fd_31 false false false false false true, check_081176c8c6fd_31 true false false false false false) =
    (false, true, true) := by decide

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文
第三十三条　本条例自2020年2月1日起施行。
施行日 · 「本条例自2020年2月1日起施行。」
-/
def check_081176c8c6fd_33 := reached 20200201
theorem rule_081176c8c6fd_33 (d : Nat) (h : check_081176c8c6fd_33 d) (later : Nat) (le : d ≤ later) :
    check_081176c8c6fd_33 later := reached_later h le
example : ¬ check_081176c8c6fd_33 20200131 ∧ check_081176c8c6fd_33 20200201 := by
  unfold check_081176c8c6fd_33 reached
  decide

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文
第二十一条　禁止下列损害城市绿化及其设施的行为：
（一）攀折、钉栓、刻划树木，在树木或者绿化设施上晾晒捆绑，利用树木倚靠车辆；
（二）在绿地、树池内堆放垃圾杂物、渣土及其他废弃物，放养家畜家禽、遛放宠物；
（三）践踏草坪，采摘花果；
（四）在绿地内取土、焚烧、烧烤、停放车辆，耕种、硬化或者圈占公共绿地；
（五）向绿地、树池内倾倒废水、热水和含融雪剂的冰雪或者有毒有害物质；
（六）剥损树皮，挖掘树根等毁树行为；
（七）损坏树木支架、边石、围栏、花坛等绿化设施；
（八）其他损害城市绿化及其设施的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_a3f9aa505df8_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a3f9aa505df8_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a3f9aa505df8_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a3f9aa505df8_21, and_assoc]
example : (check_a3f9aa505df8_21 false false false false false false false false, check_a3f9aa505df8_21 false false false false false false false true, check_a3f9aa505df8_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文
第二十六条　违反本条例第二十条规定，商业、服务摊点不服从公共绿地管理责任单位管理的，由城市绿化主管部门给予警告，可以处以二百元以上一千元以下罚款；情节严重的，可以提请市场监督管理部门吊销其营业执照。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_a3f9aa505df8_26 := inBand 20000 100000
theorem rule_a3f9aa505df8_26 (fen : Nat) :
    check_a3f9aa505df8_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a3f9aa505df8_26 19999, check_a3f9aa505df8_26 20000, check_a3f9aa505df8_26 100000, check_a3f9aa505df8_26 100001) =
    (false, true, true, false) := by decide

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文
第二十七条　违反本条例第二十一条规定，由城市绿化主管部门责令停止违法行为，造成损害的，可以按以下规定处罚：
（一）违反第四项规定的，处以二百元以上一千元以下罚款；
（二）违反第五项规定的，处以五百元以上一千元以下罚款；
（三）违反第六项规定的，处以三千元以上五千元以下罚款；造成重大损失的，处以实际损失额二倍以上五倍以下罚款；
（四）违反第七项规定的，处以实际损失额二倍以上五倍以下罚款。
上述违法行为造成损失的，应当承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_a3f9aa505df8_27 := inBand 20000 100000
theorem rule_a3f9aa505df8_27 (fen : Nat) :
    check_a3f9aa505df8_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a3f9aa505df8_27 19999, check_a3f9aa505df8_27 20000, check_a3f9aa505df8_27 100000, check_a3f9aa505df8_27 100001) =
    (false, true, true, false) := by decide

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文
第二十九条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_a3f9aa505df8_29 := reached 20250901
theorem rule_a3f9aa505df8_29 (d : Nat) (h : check_a3f9aa505df8_29 d) (later : Nat) (le : d ≤ later) :
    check_a3f9aa505df8_29 later := reached_later h le
example : ¬ check_a3f9aa505df8_29 20250831 ∧ check_a3f9aa505df8_29 20250901 := by
  unfold check_a3f9aa505df8_29 reached
  decide

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文
第十九条　违反本条例规定，占用、堵塞、封闭消防车登高操作场地，在消防车通道上方、登高作业面设置妨碍消防车作业障碍物的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_2fd8bc6eea64_19 := inBand 500000 5000000
theorem rule_2fd8bc6eea64_19 (fen : Nat) :
    check_2fd8bc6eea64_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2fd8bc6eea64_19 499999, check_2fd8bc6eea64_19 500000, check_2fd8bc6eea64_19 5000000, check_2fd8bc6eea64_19 5000001) =
    (false, true, true, false) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文
第十九条　城市道路管理范围内禁止下列行为：
（一）擅自在机动车道与人行道之间设置接坡；
（二）擅自取消缘石坡道和盲道；
（三）擅自取消、破坏、占用残疾人无障碍设施；
（四）其他损害城市道路设施以及影响其使用功能的行为。
禁止行为 · 「城市道路管理范围内禁止下列行为：」
-/
def check_d42ab9f75bbe_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d42ab9f75bbe_19 (x1 x2 x3 x4 : Bool) :
    check_d42ab9f75bbe_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d42ab9f75bbe_19, and_assoc]
example : (check_d42ab9f75bbe_19 false false false false, check_d42ab9f75bbe_19 false false false true, check_d42ab9f75bbe_19 true false false false) =
    (false, true, true) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文
第二十八条　在城市桥涵设施安全管理范围内，禁止下列行为：
（一）擅自占用城市桥涵设施；
（二）损坏、移动城市桥涵设施及测量标志；
（三）试车、超车、随意停车；
（四）擅自挖沙取土、施工作业、堆放物料、装置设施或进行经营活动；
（五）其他损害城市桥涵设施以及影响其安全的行为。
禁止行为 · 「在城市桥涵设施安全管理范围内，禁止下列行为：」
-/
def check_d42ab9f75bbe_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d42ab9f75bbe_28 (x1 x2 x3 x4 x5 : Bool) :
    check_d42ab9f75bbe_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d42ab9f75bbe_28, and_assoc]
example : (check_d42ab9f75bbe_28 false false false false false, check_d42ab9f75bbe_28 false false false false true, check_d42ab9f75bbe_28 true false false false false) =
    (false, true, true) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文
第三十一条　城市排水设施，禁止下列行为：
（一）移动、损坏或盗用排水设施及其附件；
（二）擅自在排水管道上圈占用地或兴建构筑物；
（三）向排水设施内倾倒粪便、泥水及易燃、易爆液体和垃圾、渣土、建筑砂浆等杂物；
（四）在排水设施内设闸堵水或安泵抽升；
（五）在排水系统采用分流制的管网中将雨水和污水管道混接；
（六）擅自连接或更改排水管线；
（七）其他损害城市排水设施以及影响其安全使用的行为。
禁止行为 · 「城市排水设施，禁止下列行为：」
-/
def check_d42ab9f75bbe_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d42ab9f75bbe_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d42ab9f75bbe_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d42ab9f75bbe_31, and_assoc]
example : (check_d42ab9f75bbe_31 false false false false false false false, check_d42ab9f75bbe_31 false false false false false false true, check_d42ab9f75bbe_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文
第三十三条　城市照明设施及其管理范围内，禁止下列行为：
（一）擅自迁移、拆卸、改动城市道路照明设施；
（二）在照明灯柱周围一米范围内堆放各种物料；
（三）非路灯维护管理人员攀登灯柱；
（四）损坏、盗窃灯具、电线等城市道路照明设施及其附属设施；
（五）其他损害城市照明设施以及影响其使用的行为。
禁止行为 · 「城市照明设施及其管理范围内，禁止下列行为：」
-/
def check_d42ab9f75bbe_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d42ab9f75bbe_33 (x1 x2 x3 x4 x5 : Bool) :
    check_d42ab9f75bbe_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d42ab9f75bbe_33, and_assoc]
example : (check_d42ab9f75bbe_33 false false false false false, check_d42ab9f75bbe_33 false false false false true, check_d42ab9f75bbe_33 true false false false false) =
    (false, true, true) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文
第三十五条　违反本条例第九条规定，由市政设施行政主管部门责令其停止建设、限期拆除、赔偿损失，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_d42ab9f75bbe_35 := inBand 100000 500000
theorem rule_d42ab9f75bbe_35 (fen : Nat) :
    check_d42ab9f75bbe_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d42ab9f75bbe_35 99999, check_d42ab9f75bbe_35 100000, check_d42ab9f75bbe_35 500000, check_d42ab9f75bbe_35 500001) =
    (false, true, true, false) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文
第三十八条　违反本条例第二十八条、第三十一条、第三十三条规定，由相关行政主管部门依照法定权限责令其停止占用、排除妨碍、恢复原状、赔偿损失，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d42ab9f75bbe_38 := inBand 50000 100000
theorem rule_d42ab9f75bbe_38 (fen : Nat) :
    check_d42ab9f75bbe_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d42ab9f75bbe_38 49999, check_d42ab9f75bbe_38 50000, check_d42ab9f75bbe_38 100000, check_d42ab9f75bbe_38 100001) =
    (false, true, true, false) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文
第四十条　本条例自2019年2月1日起施行。
施行日 · 「本条例自2019年2月1日起施行。」
-/
def check_d42ab9f75bbe_40 := reached 20190201
theorem rule_d42ab9f75bbe_40 (d : Nat) (h : check_d42ab9f75bbe_40 d) (later : Nat) (le : d ≤ later) :
    check_d42ab9f75bbe_40 later := reached_later h le
example : ¬ check_d42ab9f75bbe_40 20190131 ∧ check_d42ab9f75bbe_40 20190201 := by
  unfold check_d42ab9f75bbe_40 reached
  decide

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文
第十二条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_4dbe3a627dbe_12 := reached 20210101
theorem rule_4dbe3a627dbe_12 (d : Nat) (h : check_4dbe3a627dbe_12 d) (later : Nat) (le : d ≤ later) :
    check_4dbe3a627dbe_12 later := reached_later h le
example : ¬ check_4dbe3a627dbe_12 20201231 ∧ check_4dbe3a627dbe_12 20210101 := by
  unfold check_4dbe3a627dbe_12 reached
  decide

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文
第三十三条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_bc323a212755_33 := reached 20230501
theorem rule_bc323a212755_33 (d : Nat) (h : check_bc323a212755_33 d) (later : Nat) (le : d ≤ later) :
    check_bc323a212755_33 later := reached_later h le
example : ¬ check_bc323a212755_33 20230430 ∧ check_bc323a212755_33 20230501 := by
  unfold check_bc323a212755_33 reached
  decide

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文
第十一条　在杨靖宇将军殉国地保护范围内，禁止下列行为：
（一）从事餐饮、娱乐、野炊、露营、垂钓等有损环境和与纪念、瞻仰、悼念烈士无关的活动；
（二）非法采挖、猎捕野生动植物资源等行为；
（三）毁林开垦、盗伐林木及其他毁坏林木和林地的行为；
（四）存放易燃、易爆等危及安全和环境的物品；
（五）为英雄烈士以外的其他人修建纪念设施或者安放骨灰、埋葬遗体；
（六）擅自从事爆破、钻探、挖掘、取土、挖沙、采石和修筑沟渠等活动；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在杨靖宇将军殉国地保护范围内，禁止下列行为：」
-/
def check_a37af1cb31b6_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a37af1cb31b6_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a37af1cb31b6_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a37af1cb31b6_11, and_assoc]
example : (check_a37af1cb31b6_11 false false false false false false false, check_a37af1cb31b6_11 false false false false false false true, check_a37af1cb31b6_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文
第十二条　在杨靖宇将军殉国地纪念场馆及其他公共区域内，禁止下列行为：
（一）大声喧哗、嬉戏打闹，着装不整洁、不规范；
（二）吸烟、随地吐痰、丢弃废弃物等；
（三）攀爬树木、采摘花草、践踏草坪等。
禁止行为 · 「在杨靖宇将军殉国地纪念场馆及其他公共区域内，禁止下列行为：」
-/
def check_a37af1cb31b6_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a37af1cb31b6_12 (x1 x2 x3 : Bool) :
    check_a37af1cb31b6_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a37af1cb31b6_12, and_assoc]
example : (check_a37af1cb31b6_12 false false false, check_a37af1cb31b6_12 false false true, check_a37af1cb31b6_12 true false false) =
    (false, true, true) := by decide

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文
第二十五条　违反本条例第十一条第（一）项规定，由退役军人事务主管部门给予批评教育，责令改正;情节严重的，处以一百元以上一千元以下罚款。
违反本条例第十一条第（五）项规定，由退役军人事务主管部门责令改正，恢复原状、原貌；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第十一条第（六）项规定，由文物保护主管部门责令改正，造成严重后果的，处以五万元以上五十万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_a37af1cb31b6_25 := inBand 10000 100000
theorem rule_a37af1cb31b6_25 (fen : Nat) :
    check_a37af1cb31b6_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a37af1cb31b6_25 9999, check_a37af1cb31b6_25 10000, check_a37af1cb31b6_25 100000, check_a37af1cb31b6_25 100001) =
    (false, true, true, false) := by decide

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文
第二十六条　违反本条例第十二条规定，由退役军人事务主管部门给予批评教育，责令改正;拒不改正的，处以二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_a37af1cb31b6_26 := inBand 2000 10000
theorem rule_a37af1cb31b6_26 (fen : Nat) :
    check_a37af1cb31b6_26 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_a37af1cb31b6_26 1999, check_a37af1cb31b6_26 2000, check_a37af1cb31b6_26 10000, check_a37af1cb31b6_26 10001) =
    (false, true, true, false) := by decide

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文
第二十七条　违反本条例第十三条规定，由退役军人事务主管部门责令改正；被刻划、涂污、损坏的纪念设施属于文物保护单位的，尚不严重的，由公安机关或者文物保护主管部门给予警告，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_a37af1cb31b6_27 := inBand 5000 20000
theorem rule_a37af1cb31b6_27 (fen : Nat) :
    check_a37af1cb31b6_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a37af1cb31b6_27 4999, check_a37af1cb31b6_27 5000, check_a37af1cb31b6_27 20000, check_a37af1cb31b6_27 20001) =
    (false, true, true, false) := by decide

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文
第三十一条　本条例自2020年9月3日起施行。
施行日 · 「本条例自2020年9月3日起施行。」
-/
def check_a37af1cb31b6_31 := reached 20200903
theorem rule_a37af1cb31b6_31 (d : Nat) (h : check_a37af1cb31b6_31 d) (later : Nat) (le : d ≤ later) :
    check_a37af1cb31b6_31 later := reached_later h le
example : ¬ check_a37af1cb31b6_31 20200902 ∧ check_a37af1cb31b6_31 20200903 := by
  unfold check_a37af1cb31b6_31 reached
  decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文
第三十四条　违反本条例第二十一条第一款、第二款规定，实行排污许可管理的企业事业单位和其他生产经营者超过水污染物排放标准、未依法取得排污许可证排放水污染物的；企业事业单位和其他生产经营者超过重点水污染物排放总量控制指标排放水污染物的，由市生态环境主管部门责令改正或者限制生产、停业整顿，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_d69535dbb2d1_34 := inBand 10000000 100000000
theorem rule_d69535dbb2d1_34 (fen : Nat) :
    check_d69535dbb2d1_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_d69535dbb2d1_34 9999999, check_d69535dbb2d1_34 10000000, check_d69535dbb2d1_34 100000000, check_d69535dbb2d1_34 100000001) =
    (false, true, true, false) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文
第三十五条　违反本条例第二十一条第三款规定，在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，并处十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，并可以责令停产整治。
除前款规定外，企业事业单位和其他生产经营者未按照国家有关规定设置排污口的，由市生态环境主管部门责令限期拆除，并处二万元以上十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，并处十万元以上五十万元以下罚款；情节严重的，可以责令停产整治。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_d69535dbb2d1_35 := inBand 50000000 100000000
theorem rule_d69535dbb2d1_35 (fen : Nat) :
    check_d69535dbb2d1_35 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_d69535dbb2d1_35 49999999, check_d69535dbb2d1_35 50000000, check_d69535dbb2d1_35 100000000, check_d69535dbb2d1_35 100000001) =
    (false, true, true, false) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文
第三十六条　违反本条例第二十二条第一款、第二款规定，实行排污许可管理的企业事业单位和其他生产经营者未按照国家有关规定和监测规范自行监测水污染物或者未保存原始监测记录的；重点排污单位未安装水污染物排放自动监测设备、未按照规定与生态环境主管部门的监控设备联网或者未保证监测设备正常运行的，由市生态环境主管部门责令限期改正，并处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_d69535dbb2d1_36 := inBand 2000000 20000000
theorem rule_d69535dbb2d1_36 (fen : Nat) :
    check_d69535dbb2d1_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_d69535dbb2d1_36 1999999, check_d69535dbb2d1_36 2000000, check_d69535dbb2d1_36 20000000, check_d69535dbb2d1_36 20000001) =
    (false, true, true, false) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文
第三十八条　违反本条例第二十五条第二款规定，在雨水、污水分流地区将污水排入雨水管网的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处以十万元以上二十万元以下罚款，对个人处以二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_d69535dbb2d1_38 := inBand 10000000 20000000
theorem rule_d69535dbb2d1_38 (fen : Nat) :
    check_d69535dbb2d1_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_d69535dbb2d1_38 9999999, check_d69535dbb2d1_38 10000000, check_d69535dbb2d1_38 20000000, check_d69535dbb2d1_38 20000001) =
    (false, true, true, false) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文
第四十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_d69535dbb2d1_40 := reached 20210701
theorem rule_d69535dbb2d1_40 (d : Nat) (h : check_d69535dbb2d1_40 d) (later : Nat) (le : d ≤ later) :
    check_d69535dbb2d1_40 later := reached_later h le
example : ¬ check_d69535dbb2d1_40 20210630 ∧ check_d69535dbb2d1_40 20210701 := by
  unfold check_d69535dbb2d1_40 reached
  decide

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文
第二十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_521d6bdf6a3e_21 := reached 20250101
theorem rule_521d6bdf6a3e_21 (d : Nat) (h : check_521d6bdf6a3e_21 d) (later : Nat) (le : d ≤ later) :
    check_521d6bdf6a3e_21 later := reached_later h le
example : ¬ check_521d6bdf6a3e_21 20241231 ∧ check_521d6bdf6a3e_21 20250101 := by
  unfold check_521d6bdf6a3e_21 reached
  decide

/- 《白山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156
原文
第十一条　燃放烟花爆竹，不得有下列行为：
（一）向人群、车辆、建（构）筑物和人员密集场所抛掷；
（二）指向易燃易爆物品；
（三）在房屋走廊、楼道、屋顶、阳台、窗台燃放或者向外抛掷；
（四）妨碍行人、车辆安全通行或者影响交通秩序；
（五）以其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
禁止行为 · 「燃放烟花爆竹，不得有下列行为：」
-/
def check_847742aa417b_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_847742aa417b_11 (x1 x2 x3 x4 x5 : Bool) :
    check_847742aa417b_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_847742aa417b_11, and_assoc]
example : (check_847742aa417b_11 false false false false false, check_847742aa417b_11 false false false false true, check_847742aa417b_11 true false false false false) =
    (false, true, true) := by decide

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文
第四十一条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_5aec7c0eed10_41 := reached 20190901
theorem rule_5aec7c0eed10_41 (d : Nat) (h : check_5aec7c0eed10_41 d) (later : Nat) (le : d ≤ later) :
    check_5aec7c0eed10_41 later := reached_later h le
example : ¬ check_5aec7c0eed10_41 20190831 ∧ check_5aec7c0eed10_41 20190901 := by
  unfold check_5aec7c0eed10_41 reached
  decide

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文
第十一条　在石人血泪山保护范围内，禁止下列行为：
（一）存放易燃、易爆等危及安全和环境的物品；
（二）非法采挖、猎捕野生动植物资源等行为；
（三）损坏、挪用或者擅自拆除、停用消防设施、器材；
（四）修建与纪念地无关的坟墓或者设施；
（五）擅自从事取土、挖沙、采石和修筑沟渠等活动；
（六）法律法规禁止的其他行为。
禁止行为 · 「在石人血泪山保护范围内，禁止下列行为：」
-/
def check_97fb5d52596e_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_97fb5d52596e_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_97fb5d52596e_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_97fb5d52596e_11, and_assoc]
example : (check_97fb5d52596e_11 false false false false false false, check_97fb5d52596e_11 false false false false false true, check_97fb5d52596e_11 true false false false false false) =
    (false, true, true) := by decide

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文
第十四条　在石人血泪山纪念场馆及其他公共区域内，禁止下列行为：
（一）大声喧哗、嬉戏打闹，着装不整洁、不规范；
（二）吸烟、随地吐痰、丢弃废弃物等；
（三）攀爬树木、采摘花草、践踏草坪等。
禁止行为 · 「在石人血泪山纪念场馆及其他公共区域内，禁止下列行为：」
-/
def check_97fb5d52596e_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_97fb5d52596e_14 (x1 x2 x3 : Bool) :
    check_97fb5d52596e_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_97fb5d52596e_14, and_assoc]
example : (check_97fb5d52596e_14 false false false, check_97fb5d52596e_14 false false true, check_97fb5d52596e_14 true false false) =
    (false, true, true) := by decide

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文
第二十七条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_97fb5d52596e_27 := reached 20240601
theorem rule_97fb5d52596e_27 (d : Nat) (h : check_97fb5d52596e_27 d) (later : Nat) (le : d ≤ later) :
    check_97fb5d52596e_27 later := reached_later h le
example : ¬ check_97fb5d52596e_27 20240531 ∧ check_97fb5d52596e_27 20240601 := by
  unfold check_97fb5d52596e_27 reached
  decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第十一条　在水源二级保护区内禁止下列行为：
（一）建设排放污染物的项目；
（二）建设畜禽养殖场、养殖小区；
（三）设置排污口；
（四）排放、倾倒工业废渣、城市垃圾及丢弃废弃物；
（五）其他可能对水源保护区造成污染的行为。
禁止行为 · 「在水源二级保护区内禁止下列行为：」
-/
def check_4c3cfbd4396d_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4c3cfbd4396d_11 (x1 x2 x3 x4 x5 : Bool) :
    check_4c3cfbd4396d_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4c3cfbd4396d_11, and_assoc]
example : (check_4c3cfbd4396d_11 false false false false false, check_4c3cfbd4396d_11 false false false false true, check_4c3cfbd4396d_11 true false false false false) =
    (false, true, true) := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第十四条　在水源一级保护区内除应当遵守本条例第十一条规定的禁止事项外，禁止下列行为：
（一）建设与供水设施和饮用水水源保护、水生态修复无关的项目；
（二）养殖、放牧、旅游、游泳、垂钓、放生；
（三）采砂、取土；
（四）一切破坏水源涵养林、护岸林和生态环境的行为。
禁止行为 · 「在水源一级保护区内除应当遵守本条例第十一条规定的禁止事项外，禁止下列行为：」
-/
def check_4c3cfbd4396d_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4c3cfbd4396d_14 (x1 x2 x3 x4 : Bool) :
    check_4c3cfbd4396d_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4c3cfbd4396d_14, and_assoc]
example : (check_4c3cfbd4396d_14 false false false false, check_4c3cfbd4396d_14 false false false true, check_4c3cfbd4396d_14 true false false false) =
    (false, true, true) := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第二十五条　违反本条例规定，在水源保护区内设置排污口的，由市或者江源区人民政府责令限期拆除，处以十万元以上五十万元以下的罚款；逾期拒不拆除的，强制拆除，所需费用由违法行为人承担，处以五十万元以上一百万元以下的罚款，并可以责令停产整顿。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_4c3cfbd4396d_25 := inBand 10000000 50000000
theorem rule_4c3cfbd4396d_25 (fen : Nat) :
    check_4c3cfbd4396d_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4c3cfbd4396d_25 9999999, check_4c3cfbd4396d_25 10000000, check_4c3cfbd4396d_25 50000000, check_4c3cfbd4396d_25 50000001) =
    (false, true, true, false) := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第二十六条　违反本条例规定，向水源保护区内排放、倾倒工业废渣、垃圾及其它废弃物的，由市或者江源区人民政府环境保护部门责令停止违法行为，限期采取治理措施，消除污染，处以二万元以上二十万元以下的罚款；逾期拒不采取治理措施的，作出处理决定的人民政府环境保护部门可以指定有治理能力的单位代为治理，所需费用由违法行为人承担。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_4c3cfbd4396d_26 := inBand 2000000 20000000
theorem rule_4c3cfbd4396d_26 (fen : Nat) :
    check_4c3cfbd4396d_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4c3cfbd4396d_26 1999999, check_4c3cfbd4396d_26 2000000, check_4c3cfbd4396d_26 20000000, check_4c3cfbd4396d_26 20000001) =
    (false, true, true, false) := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第二十八条　违反本条例规定，有下列行为之一的，由市或者江源区人民政府环境保护部门责令停止违法行为，处以十万元以上二十万元以下的罚款；情节严重的处以二十万元以上五十万元以下的罚款，并报同级人民政府批准，责令拆除或者关闭：
（一）在水源一级保护区内建设与供水设施和饮用水水源保护无关项目的；
（二）在水源二级保护区内建设排放污染物项目的。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_4c3cfbd4396d_28 := inBand 10000000 20000000
theorem rule_4c3cfbd4396d_28 (fen : Nat) :
    check_4c3cfbd4396d_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4c3cfbd4396d_28 9999999, check_4c3cfbd4396d_28 10000000, check_4c3cfbd4396d_28 20000000, check_4c3cfbd4396d_28 20000001) =
    (false, true, true, false) := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第三十条　违反本条例规定，移动、占用、损毁、涂改水源保护区防护网、监控设备、界桩、界碑或警示标志的，由市人民政府水行政部门所属的饮用水水源管理机构责令限期恢复原状；逾期拒不恢复原状的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_4c3cfbd4396d_30 := inBand 100000 500000
theorem rule_4c3cfbd4396d_30 (fen : Nat) :
    check_4c3cfbd4396d_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4c3cfbd4396d_30 99999, check_4c3cfbd4396d_30 100000, check_4c3cfbd4396d_30 500000, check_4c3cfbd4396d_30 500001) =
    (false, true, true, false) := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第三十一条　违反本条例规定，在水源一级保护区内从事网箱养殖、畜禽养殖或者组织进行旅游、游泳、垂钓、放牧、放生或者其他可能污染饮用水水体活动的，由市或者江源区人民政府环境保护部门责令停止违法行为，处以二万元以上五万元以下的罚款。
个人在水源一级保护区内游泳、垂钓、放牧、放生或者从事其他可能污染饮用水水体活动的，由市或者江源区人民政府环境保护部门责令停止违法行为，处以五百元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_4c3cfbd4396d_31 := inBand 2000000 5000000
theorem rule_4c3cfbd4396d_31 (fen : Nat) :
    check_4c3cfbd4396d_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_4c3cfbd4396d_31 1999999, check_4c3cfbd4396d_31 2000000, check_4c3cfbd4396d_31 5000000, check_4c3cfbd4396d_31 5000001) =
    (false, true, true, false) := by decide

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文
第十七条　餐厨垃圾产生单位和其他生产经营者违反本条例下列规定，由城市管理行政执法部门责令改正，处以罚款，没收违法所得：
（一）违反第七条第二项规定，未保持专用收集容器密闭、整洁的，对单位处以五百元以上二千元以下罚款，对个人处以一百元以上五百元以下罚款；
（二）违反第七条第三项规定，将一次性餐饮具、酒水饮料容器、塑料袋（台布）等与餐厨垃圾相混合，且不能当场分离的，对单位处以五百元以上二千元以下罚款，对个人处以一百元以上五百元以下罚款；
（三）违反第七条第四项规定，未将餐厨垃圾交由具备相应资质条件的单位进行无害化处理的，对单位处以十万元以上一百万元以下罚款，对个人处以一百元以上五百元以下罚款；
（四）违反第七条第五项规定，随意倾倒、抛撒、堆放、焚烧餐厨垃圾的，对单位处以五万元以上五十万元以下罚款，对个人处以一百元以上五百元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_807655db570e_17 := inBand 10000000 100000000
theorem rule_807655db570e_17 (fen : Nat) :
    check_807655db570e_17 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_807655db570e_17 9999999, check_807655db570e_17 10000000, check_807655db570e_17 100000000, check_807655db570e_17 100000001) =
    (false, true, true, false) := by decide

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文
第十八条　餐厨垃圾收运、处理单位违反本条例下列规定，由城市管理行政执法部门责令改正，予以处罚，没收违法所得：
（一）违反第八条第四项规定，未按照规定路线和时间运送餐厨垃圾至处理单位的，给予警告；
（二）违反第八条第五项规定，将其他生活垃圾混入餐厨垃圾造成不能分离的，处以三万元以上五万元以下罚款；
（三）违反第十条第一款规定，擅自拆除、改装、闲置或者损毁安装、使用的在线视频、车辆行驶及装卸记录仪等监测设备的，处以一万元以上三万元以下罚款；
（四）违反第十二条第一款规定，未建立收运和处理台账，或者台账记载不真实、不完整的，处以三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_807655db570e_18 := inBand 1000000 3000000
theorem rule_807655db570e_18 (fen : Nat) :
    check_807655db570e_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_807655db570e_18 999999, check_807655db570e_18 1000000, check_807655db570e_18 3000000, check_807655db570e_18 3000001) =
    (false, true, true, false) := by decide

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文
第十九条　违反本条例第九条第五项规定，餐厨垃圾处理单位未按照国家有关规定安装使用监测设备、实时监测污染物的排放情况并公开污染排放数据的，由生态环境主管部门责令改正，处以十万元以上一百万元以下罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_807655db570e_19 := inBand 10000000 100000000
theorem rule_807655db570e_19 (fen : Nat) :
    check_807655db570e_19 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_807655db570e_19 9999999, check_807655db570e_19 10000000, check_807655db570e_19 100000000, check_807655db570e_19 100000001) =
    (false, true, true, false) := by decide

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文
第二十二条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_807655db570e_22 := reached 20220701
theorem rule_807655db570e_22 (d : Nat) (h : check_807655db570e_22 d) (later : Nat) (le : d ≤ later) :
    check_807655db570e_22 later := reached_later h le
example : ¬ check_807655db570e_22 20220630 ∧ check_807655db570e_22 20220701 := by
  unfold check_807655db570e_22 reached
  decide

end LocalLaw.Supplement
