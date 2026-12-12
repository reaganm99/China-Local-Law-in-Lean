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

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文
第十条　县（市、区）人民政府在编制保护发展规划过程中，应当广泛征求有关部门、专家和公众的意见，并经村（居）民会议或者村（居）民代表会议讨论同意；必要时，可以举行听证。
保护发展规划报送审批前，应当予以公示，公示时间不少于三十日。
保护发展规划应当自批准之日起三十日内向社会公布，并报送市人民政府住房城乡建设、自然资源、文广旅体主管部门备案。
日数余量 · 「自批准之日起三十日内」
-/
def check_da5f5b2408cd_10 := remaining .day 30
theorem rule_da5f5b2408cd_10 (used : Nat) :
    (∃ r : Int, check_da5f5b2408cd_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_da5f5b2408cd_10 .day 29, check_da5f5b2408cd_10 .day 30, check_da5f5b2408cd_10 .day 31, check_da5f5b2408cd_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文
第二十五条　违反本条例第十二条第二款规定，擅自设置、移动、涂改或者损毁保护标志牌的，由县（市、区）住房城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_da5f5b2408cd_25 := inBand 1000000 5000000
theorem rule_da5f5b2408cd_25 (fen : Nat) :
    check_da5f5b2408cd_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_da5f5b2408cd_25 999999, check_da5f5b2408cd_25 1000000, check_da5f5b2408cd_25 5000000, check_da5f5b2408cd_25 5000001) =
    (false, true, true, false) := by decide

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文
第二十六条　违反本条例第十五条第三款规定，擅自拆除、迁移传统风貌建筑的，由县（市、区）住房城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_da5f5b2408cd_26 := inBand 5000000 10000000
theorem rule_da5f5b2408cd_26 (fen : Nat) :
    check_da5f5b2408cd_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_da5f5b2408cd_26 4999999, check_da5f5b2408cd_26 5000000, check_da5f5b2408cd_26 10000000, check_da5f5b2408cd_26 10000001) =
    (false, true, true, false) := by decide

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文
第二十一条　有下列情形之一的，农村村民宅基地申请不予批准：
（一）不符合一户一宅原则的；
（二）不符合村庄规划的；
（三）削坡建房存在安全隐患的；
（四）建房用地存在权属争议的；
（五）原有住房和宅基地被征收已依法安置的；
（六）将住房出卖、出租或者赠与他人的；
（七）将现有住房改作非生活居住用房的；
（八）法律法规规定不予批准的其他情形。
任一情形 · 「有下列情形之一的，农村村民宅基地申请不予批准：」
-/
def check_3b9c2e28eaf3_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3b9c2e28eaf3_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3b9c2e28eaf3_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3b9c2e28eaf3_21, and_assoc]
example : (check_3b9c2e28eaf3_21 false false false false false false false false, check_3b9c2e28eaf3_21 false false false false false false false true, check_3b9c2e28eaf3_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文
第二十七条　有下列情形之一，应当撤销农村宅基地批准书或者注销不动产权属证书，由集体经济组织收回宅基地：
(一)实施旧村改造，已迁入新村居住的原宅基地；
(二)非本村村民因房屋倒塌或灭失的宅基地；
(三)使用权人死亡，且未有合法继承人的宅基地；
(四)其他应当收回的宅基地。
任一情形 · 「有下列情形之一，应当撤销农村宅基地批准书或者注销不动产权属证书，由集体经济组织收回宅基地：」
-/
def check_3b9c2e28eaf3_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3b9c2e28eaf3_27 (x1 x2 x3 x4 : Bool) :
    check_3b9c2e28eaf3_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3b9c2e28eaf3_27, and_assoc]
example : (check_3b9c2e28eaf3_27 false false false false, check_3b9c2e28eaf3_27 false false false true, check_3b9c2e28eaf3_27 true false false false) =
    (false, true, true) := by decide

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文
第四十条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_3b9c2e28eaf3_40 := reached 20210301
theorem rule_3b9c2e28eaf3_40 (d : Nat) (h : check_3b9c2e28eaf3_40 d) (later : Nat) (le : d ≤ later) :
    check_3b9c2e28eaf3_40 later := reached_later h le
example : ¬ check_3b9c2e28eaf3_40 20210228 ∧ check_3b9c2e28eaf3_40 20210301 := by
  unfold check_3b9c2e28eaf3_40 reached
  decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第二十一条　禁止下列危害消防安全的行为：
（一）损坏、挪用或者擅自拆除、停用消防设施、器材；
（二）埋压、圈占、遮挡消防栓或者占用防火间距；
（三）占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（四）在人员密集场所的门窗设置影响逃生和灭火救援的障碍物；
（五）其他危害消防安全的行为。
禁止行为 · 「禁止下列危害消防安全的行为：」
-/
def check_61f57272cf02_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_61f57272cf02_21 (x1 x2 x3 x4 x5 : Bool) :
    check_61f57272cf02_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_61f57272cf02_21, and_assoc]
example : (check_61f57272cf02_21 false false false false false, check_61f57272cf02_21 false false false false true, check_61f57272cf02_21 true false false false false) =
    (false, true, true) := by decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第二十五条　单位违反本条例第二十一条规定的，由消防救援机构责令改正，处五千元以上五万元以下罚款。
个人违反本条例第二十一条第一项、第二项、第三项规定的，由消防救援机构处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_61f57272cf02_25 := inBand 500000 5000000
theorem rule_61f57272cf02_25 (fen : Nat) :
    check_61f57272cf02_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_61f57272cf02_25 499999, check_61f57272cf02_25 500000, check_61f57272cf02_25 5000000, check_61f57272cf02_25 5000001) =
    (false, true, true, false) := by decide

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第二十六条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_61f57272cf02_26 := reached 20250501
theorem rule_61f57272cf02_26 (d : Nat) (h : check_61f57272cf02_26 d) (later : Nat) (le : d ≤ later) :
    check_61f57272cf02_26 later := reached_later h le
example : ¬ check_61f57272cf02_26 20250430 ∧ check_61f57272cf02_26 20250501 := by
  unfold check_61f57272cf02_26 reached
  decide

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文
第十六条　农村分散式饮用水水源保护范围内，禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）从事畜禽养殖业；
（三）设立有毒、有害化学物品储存场所或者堆放丢弃医疗废弃物、电池、电瓶等有毒有害类垃圾；
（四）使用高毒高残留农药；
（五）栽种桉树等不利于水源涵养的树种或者破坏植被和非更新性砍伐；
（六）新建墓地；
（七）电鱼、炸鱼、毒鱼等；
（八）采石、取土、采砂；
（九）法律、法规规定的其他污染或者破坏饮用水水源的行为。
禁止行为 · 「农村分散式饮用水水源保护范围内，禁止下列行为：」
-/
def check_8221f45b0d5c_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8221f45b0d5c_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8221f45b0d5c_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8221f45b0d5c_16, and_assoc]
example : (check_8221f45b0d5c_16 false false false false false false false false false, check_8221f45b0d5c_16 false false false false false false false false true, check_8221f45b0d5c_16 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文
第三十一条　违反本条例第十六条规定，在农村分散式饮用水水源保护范围内有下列行为的，按照下列规定处理：
新建、改建、扩建排放污染物的建设项目的，由县级以上人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
设立有毒、有害化学物品储存场所的，由县级以上人民政府生态环境主管部门责令停止违法行为，处十万元以上一百万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
（三）堆放丢弃医疗废弃物、电池、电瓶等有毒有害类垃圾的，由县级以上人民政府生态环境主管部门责令限期采取治理措施，消除污染，并处二万元以上二十万元以下的罚款。
（四）其他污染或者破坏饮用水水源的行为，按照相关法律法规规定处罚。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_8221f45b0d5c_31 := inBand 10000000 50000000
theorem rule_8221f45b0d5c_31 (fen : Nat) :
    check_8221f45b0d5c_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8221f45b0d5c_31 9999999, check_8221f45b0d5c_31 10000000, check_8221f45b0d5c_31 50000000, check_8221f45b0d5c_31 50000001) =
    (false, true, true, false) := by decide

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文
第三十二条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_8221f45b0d5c_32 := reached 20220501
theorem rule_8221f45b0d5c_32 (d : Nat) (h : check_8221f45b0d5c_32 d) (later : Nat) (le : d ≤ later) :
    check_8221f45b0d5c_32 later := reached_later h le
example : ¬ check_8221f45b0d5c_32 20220430 ∧ check_8221f45b0d5c_32 20220501 := by
  unfold check_8221f45b0d5c_32 reached
  decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文
第五十六条　市人民代表大会及其常务委员会制定的地方性法规，应当在法规通过后三十日内报请省人民代表大会常务委员会批准。
报请批准的报告，应当提交法规文本及其说明，修改地方性法规的，还应当提交修改前后的对照文本。
日数余量 · 「三十日内」
-/
def check_a8ca1805338b_56 := remaining .day 30
theorem rule_a8ca1805338b_56 (used : Nat) :
    (∃ r : Int, check_a8ca1805338b_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a8ca1805338b_56 .day 29, check_a8ca1805338b_56 .day 30, check_a8ca1805338b_56 .day 31, check_a8ca1805338b_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文
第五十九条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内，将公布的法规公告、法规正式文本和说明及其电子文本报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_a8ca1805338b_59 := remaining .day 15
theorem rule_a8ca1805338b_59 (used : Nat) :
    (∃ r : Int, check_a8ca1805338b_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a8ca1805338b_59 .day 14, check_a8ca1805338b_59 .day 15, check_a8ca1805338b_59 .day 16, check_a8ca1805338b_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文
第六十五条　法规解释，应当在法规解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_a8ca1805338b_65 := remaining .day 15
theorem rule_a8ca1805338b_65 (used : Nat) :
    (∃ r : Int, check_a8ca1805338b_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a8ca1805338b_65 .day 14, check_a8ca1805338b_65 .day 15, check_a8ca1805338b_65 .day 16, check_a8ca1805338b_65 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文
第十九条　城市园林绿化行政主管部门应当制定树木迁移、修剪等城市绿地保护和管理工作的相关技术规范并加强指导、培训，对城市绿地的保护和管理工作进行检查、监督。
城市绿地内的树木生长影响电力、交通、供水、排水、通信等市政设施安全，需要修剪的，应当按照兼顾管线安全使用和树木正常生长的原则进行修剪；确需移栽的，相关设施的管理单位应当报县（市、区）城市园林绿化行政主管部门批准后组织实施。
因自然灾害或者突发性事故等紧急情况致使树木倾倒危及公共安全的，城市绿地养护责任人或者应急处置的单位和人员可以先行移栽或者砍伐树木，及时排除安全隐患，并在五日内补办手续。
居住区内的树木生长影响居民采光、通风或者安全的，由城市绿地养护责任人按照相关技术规范组织修剪。
日数余量 · 「五日内」
-/
def check_381d4f5ef043_19 := remaining .day 5
theorem rule_381d4f5ef043_19 (used : Nat) :
    (∃ r : Int, check_381d4f5ef043_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_381d4f5ef043_19 .day 4, check_381d4f5ef043_19 .day 5, check_381d4f5ef043_19 .day 6, check_381d4f5ef043_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文
第二十五条　在城市绿地内禁止下列行为：
（一）攀折树枝、拴钉树木、剥损树皮等；
（二）损坏树木支架、栏杆、花基、供排水等绿化设施；
（三）以树承重、就树搭建；
（四）倾倒、排放有毒有害物质；
（五）非法采石、取土；
（六）违规停放机动车辆、堆放砂石杂物等；
（七）擅自占用公共绿地种植蔬菜及其他农作物；
（八）其他损坏城市绿地的行为。
禁止行为 · 「在城市绿地内禁止下列行为：」
-/
def check_381d4f5ef043_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_381d4f5ef043_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_381d4f5ef043_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_381d4f5ef043_25, and_assoc]
example : (check_381d4f5ef043_25 false false false false false false false false, check_381d4f5ef043_25 false false false false false false false true, check_381d4f5ef043_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文
第二十九条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_381d4f5ef043_29 := reached 20240501
theorem rule_381d4f5ef043_29 (d : Nat) (h : check_381d4f5ef043_29 d) (later : Nat) (le : d ≤ later) :
    check_381d4f5ef043_29 later := reached_later h le
example : ¬ check_381d4f5ef043_29 20240430 ∧ check_381d4f5ef043_29 20240501 := by
  unfold check_381d4f5ef043_29 reached
  decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第三十三条　违反本条例第十二条第（一）、（三）、（四）、（五）、（七）、（八）项行为之一的，由住房城乡建设行政主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
违反本条例第十二条第（六）项规定的，由住房城乡建设行政主管部门按照职责责令改正，处五万元以上十万元以下的罚款，拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_48c968b262ab_33 := inBand 1000000 10000000
theorem rule_48c968b262ab_33 (fen : Nat) :
    check_48c968b262ab_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_48c968b262ab_33 999999, check_48c968b262ab_33 1000000, check_48c968b262ab_33 10000000, check_48c968b262ab_33 10000001) =
    (false, true, true, false) := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第三十五条　违反本条例第十七条第（一）项规定的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处五千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
违反本条例第十七条第（三）项规定的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_48c968b262ab_35 := inBand 500000 2000000
theorem rule_48c968b262ab_35 (fen : Nat) :
    check_48c968b262ab_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_48c968b262ab_35 499999, check_48c968b262ab_35 500000, check_48c968b262ab_35 2000000, check_48c968b262ab_35 2000001) =
    (false, true, true, false) := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第三十七条　违反本条例第二十条第（一）、（二）项行为之一的，由住房城乡建设行政主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
违反本条例第二十条第（三）项规定的，由住房城乡建设行政主管部门按照职责责令改正，处五万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_48c968b262ab_37 := inBand 1000000 10000000
theorem rule_48c968b262ab_37 (fen : Nat) :
    check_48c968b262ab_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_48c968b262ab_37 999999, check_48c968b262ab_37 1000000, check_48c968b262ab_37 10000000, check_48c968b262ab_37 10000001) =
    (false, true, true, false) := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第三十八条　违反本条例第三十一条第一款、第二款规定，工程施工单位擅自倾倒、抛撒或者堆放建筑垃圾的，由环境卫生行政主管部门责令改正，没收违法所得，并对单位处十万元以上一百万元以下的罚款，对个人处一百元以上五百元以下的罚款。
违反本条例第三十一条第三款规定，将危险废物混入建筑垃圾进行处置的，由生态环境行政主管部门责令改正，没收违法所得，并对单位处十万元以上一百万元以下的罚款，情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭；将生活垃圾混入建筑垃圾进行处置的，由环境卫生行政主管部门责令改正，情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百以下罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_48c968b262ab_38 := inBand 10000 50000
theorem rule_48c968b262ab_38 (fen : Nat) :
    check_48c968b262ab_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_48c968b262ab_38 9999, check_48c968b262ab_38 10000, check_48c968b262ab_38 50000, check_48c968b262ab_38 50001) =
    (false, true, true, false) := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第四十一条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_48c968b262ab_41 := reached 20210501
theorem rule_48c968b262ab_41 (d : Nat) (h : check_48c968b262ab_41 d) (later : Nat) (le : d ≤ later) :
    check_48c968b262ab_41 later := reached_later h le
example : ¬ check_48c968b262ab_41 20210430 ∧ check_48c968b262ab_41 20210501 := by
  unfold check_48c968b262ab_41 reached
  decide

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文
第四十四条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_f2c5ccbe066d_44 := reached 20201001
theorem rule_f2c5ccbe066d_44 (d : Nat) (h : check_f2c5ccbe066d_44 d) (later : Nat) (le : d ≤ later) :
    check_f2c5ccbe066d_44 later := reached_later h le
example : ¬ check_f2c5ccbe066d_44 20200930 ∧ check_f2c5ccbe066d_44 20201001 := by
  unfold check_f2c5ccbe066d_44 reached
  decide

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文
第二十四条　违反第十六条第二款、第三款规定的，由安全生产监督管理部门责令停止违法行为，处一千元以上五千元以下的罚款，并没收非法经营的物品及违法所得;情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_394524b89665_24 := inBand 100000 500000
theorem rule_394524b89665_24 (fen : Nat) :
    check_394524b89665_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_394524b89665_24 99999, check_394524b89665_24 100000, check_394524b89665_24 500000, check_394524b89665_24 500001) =
    (false, true, true, false) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第十八条　燃气经营实行许可证制度。燃气经营者从事燃气经营活动应当具备下列条件：
（一）符合燃气发展规划；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
全部条件 · 「燃气经营者从事燃气经营活动应当具备下列条件：」
-/
def check_696130ab9e2d_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_696130ab9e2d_18 (x1 x2 x3 x4 x5 : Bool) :
    check_696130ab9e2d_18 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_696130ab9e2d_18, and_assoc]
example : (check_696130ab9e2d_18 true true true true true, check_696130ab9e2d_18 true true true true false, check_696130ab9e2d_18 false true true true true) =
    (true, false, false) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第二十三条　燃气经营者不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受供用气协议以外的有偿服务；
（七）擅自为非自有气瓶充装燃气；
（八）充装非燃气气体或者掺杂、掺假，以次充好，危及燃气气瓶安全；
（九）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（十）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十一）使用不符合安全标准的载货车辆运输燃气；
（十二）违反法律、法规或者标准规范的其他行为。
禁止行为 · 「燃气经营者不得有下列行为：」
-/
def check_696130ab9e2d_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_696130ab9e2d_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_696130ab9e2d_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_696130ab9e2d_23, and_assoc]
example : (check_696130ab9e2d_23 false false false false false false false false false false false false, check_696130ab9e2d_23 false false false false false false false false false false false true, check_696130ab9e2d_23 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第二十四条　任何单位和个人应当遵守燃气安全管理法律法规和安全用气规则，不得有下列行为：
（一）自行拆卸、维修、改装气瓶阀门或者清除气瓶内的残液；
（二）给残液量超过规定的气瓶充装燃气，用储罐、槽车直接向气瓶充装燃气；
（三）加热、摔、砸气瓶，气瓶相互过气，使用燃气时倒卧气瓶；
（四）使用超期限未检验、检验不合格、无技术档案或者报废的气瓶充装的燃气；
（五）在同一用气场所安装两套供气系统或者使用两种以上燃气；
（六）使用虚假姓名，与燃气经营者签订协议，购买燃气；
（七）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人应当遵守燃气安全管理法律法规和安全用气规则，不得有下列行为：」
-/
def check_696130ab9e2d_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_696130ab9e2d_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_696130ab9e2d_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_696130ab9e2d_24, and_assoc]
example : (check_696130ab9e2d_24 false false false false false false false, check_696130ab9e2d_24 false false false false false false true, check_696130ab9e2d_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第三十二条　违反本条例第九条规定，在管道燃气已覆盖区域内新建气化站、瓶组站的，由燃气主管部门责令停止建设，限期改正；逾期未改正的，对建设单位处三万元以上二十万元以下罚款。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_696130ab9e2d_32 := inBand 3000000 20000000
theorem rule_696130ab9e2d_32 (fen : Nat) :
    check_696130ab9e2d_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_696130ab9e2d_32 2999999, check_696130ab9e2d_32 3000000, check_696130ab9e2d_32 20000000, check_696130ab9e2d_32 20000001) =
    (false, true, true, false) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第三十三条　违反本条例第十三条第一款规定，燃气经营者未按照有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志的，或者未定期进行巡查、检测、维修和维护的，或者未采取措施及时消除燃气安全事故隐患的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款。
违反本条例第十三条第二款规定，毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志的，由燃气主管部门责令限期改正，恢复原状，可以处五千元以下罚款。
违反本条例第十七条第一款规定，侵占、毁损、擅自拆除、移动燃气设施或者擅自改动市政燃气设施的，由燃气主管部门责令限期改正，恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_696130ab9e2d_33 := inBand 1000000 10000000
theorem rule_696130ab9e2d_33 (fen : Nat) :
    check_696130ab9e2d_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_696130ab9e2d_33 999999, check_696130ab9e2d_33 1000000, check_696130ab9e2d_33 10000000, check_696130ab9e2d_33 10000001) =
    (false, true, true, false) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第三十四条　违反本条例第十四条第一项规定的，依照有关城乡规划的法律、行政法规的规定进行处罚。违反本条例第十四条第二项、第三项、第四项规定，以及第十六条规定的，由燃气主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_696130ab9e2d_34 := inBand 5000000 10000000
theorem rule_696130ab9e2d_34 (fen : Nat) :
    check_696130ab9e2d_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_696130ab9e2d_34 4999999, check_696130ab9e2d_34 5000000, check_696130ab9e2d_34 10000000, check_696130ab9e2d_34 10000001) =
    (false, true, true, false) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第三十五条　违反本条例第十八条规定，未取得燃气经营许可证从事燃气经营活动的，由燃气主管部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。燃气经营者不按照燃气经营许可证的规定从事燃气经营活动的，由燃气主管部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_696130ab9e2d_35 := inBand 5000000 50000000
theorem rule_696130ab9e2d_35 (fen : Nat) :
    check_696130ab9e2d_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_696130ab9e2d_35 4999999, check_696130ab9e2d_35 5000000, check_696130ab9e2d_35 50000000, check_696130ab9e2d_35 50000001) =
    (false, true, true, false) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第三十六条　违反本条例第二十三条第一项至第六项规定的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条第七项、第八项规定的，由市场监督管理部门依据有关法律、法规予以相应处罚。
违反本条例第二十三条第九项规定的，由燃气主管部门依据有关法律、法规予以相应处罚。
违反本条例第二十三条第十项规定的，由市场监督管理部门依照有关反不正当竞争的法律规定进行处罚。
违反本条例第二十三条第十一项规定的，由交通运输管理部门依据有关法律、法规予以相应处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_696130ab9e2d_36 := inBand 1000000 10000000
theorem rule_696130ab9e2d_36 (fen : Nat) :
    check_696130ab9e2d_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_696130ab9e2d_36 999999, check_696130ab9e2d_36 1000000, check_696130ab9e2d_36 10000000, check_696130ab9e2d_36 10000001) =
    (false, true, true, false) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第三十八条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_696130ab9e2d_38 := reached 20260501
theorem rule_696130ab9e2d_38 (d : Nat) (h : check_696130ab9e2d_38 d) (later : Nat) (le : d ≤ later) :
    check_696130ab9e2d_38 later := reached_later h le
example : ¬ check_696130ab9e2d_38 20260430 ∧ check_696130ab9e2d_38 20260501 := by
  unfold check_696130ab9e2d_38 reached
  decide

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文
第二十三条　珠玑古巷历史文化资源保护规划确定的保护范围内，禁止下列行为：
（一）损毁古驿道、古楼、古塔等建筑物；
（二）砍伐、擅自迁移、损坏古树名木；
（三）在古巷、古驿道、古楼、古塔等建筑物和古树名木上涂写、刻画，擅自张贴广告、标语等宣传品；
（四）擅自设置、移动、涂改、损毁保护标识；
（五）使用高音广播喇叭或者采用其他持续反复发出高噪声的方法招揽顾客；
（六）擅自占用道路、公共场地等摆摊设点从事经营活动；
（七）其他损害珠玑古巷历史文化资源的行为。
禁止行为 · 「珠玑古巷历史文化资源保护规划确定的保护范围内，禁止下列行为：」
-/
def check_53ddcadd0308_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_53ddcadd0308_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_53ddcadd0308_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_53ddcadd0308_23, and_assoc]
example : (check_53ddcadd0308_23 false false false false false false false, check_53ddcadd0308_23 false false false false false false true, check_53ddcadd0308_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文
第三十一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_53ddcadd0308_31 := reached 20241001
theorem rule_53ddcadd0308_31 (d : Nat) (h : check_53ddcadd0308_31 d) (later : Nat) (le : d ≤ later) :
    check_53ddcadd0308_31 later := reached_later h le
example : ¬ check_53ddcadd0308_31 20240930 ∧ check_53ddcadd0308_31 20241001 := by
  unfold check_53ddcadd0308_31 reached
  decide

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文
第二十二条　"三山"保护范围内禁止下列破坏森林资源的行为：
（一）猎捕和其他妨碍野生动物生息繁衍的活动；
（二）砍伐、损毁古树名木、珍贵树木和其他国家重点保护植物；
（三）毁林开垦和毁林采石、采砂、采土以及其他毁林、破坏景观的行为；
（四）排放超标的废水、废气和生活污水以及乱倒垃圾和其他污染物；
（五）新建、改建坟墓；
（六）法律、法规禁止的其他行为。
禁止行为 · 「"三山"保护范围内禁止下列破坏森林资源的行为：」
-/
def check_04b8ec46e703_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_04b8ec46e703_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_04b8ec46e703_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_04b8ec46e703_22, and_assoc]
example : (check_04b8ec46e703_22 false false false false false false, check_04b8ec46e703_22 false false false false false true, check_04b8ec46e703_22 true false false false false false) =
    (false, true, true) := by decide

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文
第二十五条　违反本条例第二十二条规定，在"三山"保护范围内从事破坏森林资源活动的，由市林业主管部门或者有关行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_04b8ec46e703_25 := inBand 100000 1000000
theorem rule_04b8ec46e703_25 (fen : Nat) :
    check_04b8ec46e703_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_04b8ec46e703_25 99999, check_04b8ec46e703_25 100000, check_04b8ec46e703_25 1000000, check_04b8ec46e703_25 1000001) =
    (false, true, true, false) := by decide

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文
第二十六条　违反本条例第二十三条第一款规定的，由市林业主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并处五十元以上五百元以下的罚款。
违反本条例第二十三条第二款规定，携带除导盲犬、扶助犬等工作犬以外的宠物犬进入设有禁止动物进入标识的区域的，由市林业主管部门责令改正，并处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_04b8ec46e703_26 := inBand 5000 50000
theorem rule_04b8ec46e703_26 (fen : Nat) :
    check_04b8ec46e703_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_04b8ec46e703_26 4999, check_04b8ec46e703_26 5000, check_04b8ec46e703_26 50000, check_04b8ec46e703_26 50001) =
    (false, true, true, false) := by decide

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文
第四十条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_6ed8869a1378_40 := reached 20230501
theorem rule_6ed8869a1378_40 (d : Nat) (h : check_6ed8869a1378_40 d) (later : Nat) (le : d ≤ later) :
    check_6ed8869a1378_40 later := reached_later h le
example : ¬ check_6ed8869a1378_40 20230430 ∧ check_6ed8869a1378_40 20230501 := by
  unfold check_6ed8869a1378_40 reached
  decide

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文
第九条　森林防火区内禁止下列野外用火行为：
（一）上坟烧纸、烧香点烛；
（二）燃放烟花爆竹、孔明灯等；
（三）携带易燃易爆物品；
（四）吸烟、野炊、烧烤、烤火取暖；
（五）烧野蜂、熏蛇鼠、烧山狩猎；
（六）炼山、烧杂、烧灰积肥、烧荒烧炭或者烧秸秆、田基草、果园草等；
（七）其他容易引起森林火灾的用火行为。
禁止行为 · 「森林防火区内禁止下列野外用火行为：」
-/
def check_3abda6679910_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3abda6679910_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3abda6679910_9 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3abda6679910_9, and_assoc]
example : (check_3abda6679910_9 false false false false false false false, check_3abda6679910_9 false false false false false false true, check_3abda6679910_9 true false false false false false false) =
    (false, true, true) := by decide

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文
第十八条　违反本条例第九条规定，在森林防火区内野外用火未引起森林火灾的，由县级以上人民政府林业行政主管部门责令停止违法行为，给予警告，对个人并处五百元以上二千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人并处两千元以上三千元以下罚款，对单位并处三万元以上五万元以下罚款；造成损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3abda6679910_18 := inBand 50000 200000
theorem rule_3abda6679910_18 (fen : Nat) :
    check_3abda6679910_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3abda6679910_18 49999, check_3abda6679910_18 50000, check_3abda6679910_18 200000, check_3abda6679910_18 200001) =
    (false, true, true, false) := by decide

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文
第二十条　违反本条例第十一条第一款第一项、第三项规定，由县级以上人民政府市容环境卫生行政主管部门责令改正，并可以处五百元以上二千元以下的罚款。
违反本条例第十一条第一款第二项规定，由县级以上人民政府市容环境卫生行政主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_3abda6679910_20 := inBand 1000000 10000000
theorem rule_3abda6679910_20 (fen : Nat) :
    check_3abda6679910_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3abda6679910_20 999999, check_3abda6679910_20 1000000, check_3abda6679910_20 10000000, check_3abda6679910_20 10000001) =
    (false, true, true, false) := by decide

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文
第二十二条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_3abda6679910_22 := reached 20190101
theorem rule_3abda6679910_22 (d : Nat) (h : check_3abda6679910_22 d) (later : Nat) (le : d ≤ later) :
    check_3abda6679910_22 later := reached_later h le
example : ¬ check_3abda6679910_22 20181231 ∧ check_3abda6679910_22 20190101 := by
  unfold check_3abda6679910_22 reached
  decide

end LocalLaw.Supplement
