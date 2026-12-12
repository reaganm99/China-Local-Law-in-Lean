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

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文
第十九条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_0208da6facf8_19 := reached 20200101
theorem rule_0208da6facf8_19 (d : Nat) (h : check_0208da6facf8_19 d) (later : Nat) (le : d ≤ later) :
    check_0208da6facf8_19 later := reached_later h le
example : ¬ check_0208da6facf8_19 20191231 ∧ check_0208da6facf8_19 20200101 := by
  unfold check_0208da6facf8_19 reached
  decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文
第三十五条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由市人民代表大会常务委员会发布公告予以公布，并在《衡阳日报》上刊登公告和地方性法规全文。公告中应当载明该地方性法规的制定机关、通过和施行日期，并注明批准机关和批准时间。
地方性法规公布后，应当在《衡阳市人民代表大会常务委员会公报》和衡阳人大网上全文刊登。在公报上刊登的地方性法规文本为标准文本。地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由市人民代表大会常务委员会发布公告予以公布。
地方性法规发布公告予以公布之日起十日内，市人民代表大会常务委员会应当将有关地方性法规标准文本和公告等书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_1085f4ddfce7_35 := remaining .day 30
theorem rule_1085f4ddfce7_35 (used : Nat) :
    (∃ r : Int, check_1085f4ddfce7_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1085f4ddfce7_35 .day 29, check_1085f4ddfce7_35 .day 30, check_1085f4ddfce7_35 .day 31, check_1085f4ddfce7_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文
第三十八条　法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过。法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_1085f4ddfce7_38 := remaining .day 30
theorem rule_1085f4ddfce7_38 (used : Nat) :
    (∃ r : Int, check_1085f4ddfce7_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1085f4ddfce7_38 .day 29, check_1085f4ddfce7_38 .day 30, check_1085f4ddfce7_38 .day 31, check_1085f4ddfce7_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文
第四十九条　市人民代表大会常务委员会应当建立健全地方性法规贯彻实施机制，做好地方性法规的宣传、立法后评估、执法检查等工作。
新制定的地方性法规通过后，法规实施机关应当制定法规实施工作方案，保障法规全面、正确、有效实施。
新制定的地方性法规实施满二年的，法规实施机关应当自期满之日起六十日内向常务委员会报告法规实施情况。
日数余量 · 「自期满之日起六十日内」
-/
def check_1085f4ddfce7_49 := remaining .day 60
theorem rule_1085f4ddfce7_49 (used : Nat) :
    (∃ r : Int, check_1085f4ddfce7_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_1085f4ddfce7_49 .day 59, check_1085f4ddfce7_49 .day 60, check_1085f4ddfce7_49 .day 61, check_1085f4ddfce7_49 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文
第四条　本市实行犬只狂犬病强制免疫制度。养犬人应当按照以下规定到动物诊疗机构或者乡镇（街道）动物防疫机构等狂犬病免疫点定期为犬只接种狂犬病疫苗，领取犬只免疫证明：
（一）已经取得犬只免疫证明的，免疫有效期届满前一个月进行免疫；
（二）幼犬犬龄满三个月之日起十五日内进行初次免疫；
（三）无免疫证明的其他犬只，自取得之日起十五日内进行免疫。
日数余量 · 「自取得之日起十五日内」
-/
def check_92fda7f46466_4 := remaining .day 15
theorem rule_92fda7f46466_4 (used : Nat) :
    (∃ r : Int, check_92fda7f46466_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_92fda7f46466_4 .day 14, check_92fda7f46466_4 .day 15, check_92fda7f46466_4 .day 16, check_92fda7f46466_4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文
第十条　养犬人有下列行为之一的，按照下列规定予以处罚：
（一）违反本规定第四条规定，养犬人未按规定对犬只进行免疫接种的，由市、县（市、区）人民政府农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由市、县（市、区）人民政府农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担；
（二）违反本规定第五条规定，养犬人未办理登记的，由公安机关责令限期改正；逾期不改正的，没收犬只，并处五百元罚款。养犬人超过限养数量养犬的，由公安机关责令限期改正；逾期不改正的，没收超养犬只，并处五百元以上二千元以下罚款；
（三）违反本规定第六条第一项、第二项规定，养犬人未用犬绳牵引犬只或者使用总长超过两米犬绳（链）的、未为犬只佩戴犬牌或者嘴套的，或者携带犬只进入禁止进入场所的，由公安机关责令改正；拒不改正的，处五十元以上二百元以下罚款，并可以扣押犬只；
（四）违反本规定第六条第三项规定，养犬人所携犬只在户外便溺、未即时清理犬只粪便的，由城市管理部门责令改正；拒不改正的，处五十元以上一百元以下罚款；
（五）违反本规定第六条第七项规定，养犬人遗弃犬只的，由公安机关处一千元罚款并吊销养犬登记；养犬人虐待犬只的，由公安机关处一千元罚款，造成严重社会影响的，由公安机关吊销养犬登记并没收犬只；
（六）养犬人在一年内因违法养犬行为被处罚三次以上的，公安机关可以没收犬只，吊销养犬登记，二年内不予办理养犬登记；
违反本规定的其他行为，法律法规已经规定法律责任的，从其规定。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_92fda7f46466_10 := inBand 100000 500000
theorem rule_92fda7f46466_10 (fen : Nat) :
    check_92fda7f46466_10 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_92fda7f46466_10 99999, check_92fda7f46466_10 100000, check_92fda7f46466_10 500000, check_92fda7f46466_10 500001) =
    (false, true, true, false) := by decide

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文
第二十七条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_d9b303518fd9_27 := reached 20220301
theorem rule_d9b303518fd9_27 (d : Nat) (h : check_d9b303518fd9_27 d) (later : Nat) (le : d ≤ later) :
    check_d9b303518fd9_27 later := reached_later h le
example : ¬ check_d9b303518fd9_27 20220228 ∧ check_d9b303518fd9_27 20220301 := by
  unfold check_d9b303518fd9_27 reached
  decide

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文
第十五条　农村村民申请建房，有下列情形之一的，不予批准：
（一）不符合乡（镇）国土空间规划或者村庄规划的；
（二）不符合一户一宅规定的；
（三）不是本集体经济组织成员的；
（四）原有住房出租、出售、赠与他人或者将原有住房改作生产经营用途的；
（五）原有住房被征收已得到安置补偿的；
（六）申请建房的宅基地存在权属争议的；
（七）法律、法规、规章规定的其他情形。
任一情形 · 「农村村民申请建房，有下列情形之一的，不予批准：」
-/
def check_200235256754_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_200235256754_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_200235256754_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_200235256754_15, and_assoc]
example : (check_200235256754_15 false false false false false false false, check_200235256754_15 false false false false false false true, check_200235256754_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文
第二十条　农村村民住房建设竣工后，乡（镇）人民政府应当在收到核实申请之日起五个工作日内对用地和规划审批内容进行核实。核实合格的，出具核实证明。
建房村民收到核实证明后，负责组织农村建筑工匠或者建筑施工企业对农村住房进行竣工验收，并出具验收证明。竣工验收合格的，按照有关规定申请办理不动产登记。竣工验收不合格的，不得入住，不得办理不动产登记。
农村村民异地新建住房验收合格后，应当在十二个月内自行拆除原有住房，并将宅基地退回本集体经济组织。
工作日数余量 · 「五个工作日内」
-/
def check_200235256754_20 := remaining .workday 5
theorem rule_200235256754_20 (used : Nat) :
    (∃ r : Int, check_200235256754_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_200235256754_20 .workday 4, check_200235256754_20 .workday 5, check_200235256754_20 .workday 6, check_200235256754_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文
第二十八条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_200235256754_28 := reached 20210301
theorem rule_200235256754_28 (d : Nat) (h : check_200235256754_28 d) (later : Nat) (le : d ≤ later) :
    check_200235256754_28 later := reached_later h le
example : ¬ check_200235256754_28 20210228 ∧ check_200235256754_28 20210301 := by
  unfold check_200235256754_28 reached
  decide

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文
第二十六条　实施本条例第十四条所列行为，尚不构成治安管理处罚的，由南岳区行政管理综合执法部门予以制止，责令改正，没收违法所得，可以处五十元以上二百元以下罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9713ae27cae4_26 := inBand 5000 20000
theorem rule_9713ae27cae4_26 (fen : Nat) :
    check_9713ae27cae4_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9713ae27cae4_26 4999, check_9713ae27cae4_26 5000, check_9713ae27cae4_26 20000, check_9713ae27cae4_26 20001) =
    (false, true, true, false) := by decide

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文
第二十七条　违反本条例第十五条规定，阻挠、妨碍他人正常使用公共泊车位、在道路或者其他公共场所私划泊车位的，由南岳区行政管理综合执法部门责令停止违法行为，有违法所得的，没收违法所得，并处每车位五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9713ae27cae4_27 := inBand 50000 100000
theorem rule_9713ae27cae4_27 (fen : Nat) :
    check_9713ae27cae4_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9713ae27cae4_27 49999, check_9713ae27cae4_27 50000, check_9713ae27cae4_27 100000, check_9713ae27cae4_27 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文
第二十九条　违反本条例第二十条第一款规定，未经批准野外用火，情节较轻的，由南岳区人民政府责令停止违法行为，给予警告，对个人并处二百元以上一千元以下罚款，对单位并处一万元以上三万元以下罚款；情节严重的，对个人并处一千元以上三千元以下罚款，对单位并处三万元以上五万元以下罚款。
违反第二款规定，在非指定地点吸烟，未破坏景观植被、地形地貌的，由南岳区人民政府责令改正，可以处五十元罚款；拒不改正的，处二百元罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9713ae27cae4_29 := inBand 20000 100000
theorem rule_9713ae27cae4_29 (fen : Nat) :
    check_9713ae27cae4_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9713ae27cae4_29 19999, check_9713ae27cae4_29 20000, check_9713ae27cae4_29 100000, check_9713ae27cae4_29 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文
第三十条　违反本条例第二十二条规定，未配置污水、废液沉淀处理设施或者直接排放污水、废液的，由南岳区行政管理综合执法部门责令改正，可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9713ae27cae4_30 := inBand 20000 100000
theorem rule_9713ae27cae4_30 (fen : Nat) :
    check_9713ae27cae4_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9713ae27cae4_30 19999, check_9713ae27cae4_30 20000, check_9713ae27cae4_30 100000, check_9713ae27cae4_30 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文
第二十八条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_691de0cbc7a1_28 := reached 20260301
theorem rule_691de0cbc7a1_28 (d : Nat) (h : check_691de0cbc7a1_28 d) (later : Nat) (le : d ≤ later) :
    check_691de0cbc7a1_28 later := reached_later h le
example : ¬ check_691de0cbc7a1_28 20260228 ∧ check_691de0cbc7a1_28 20260301 := by
  unfold check_691de0cbc7a1_28 reached
  decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第二十一条　市、县（市）、南岳区城乡规划主管部门应当会同城市管理部门编制户外广告设施专项规划，经本级人民政府批准后公布实施。
有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响桥梁、人行天桥、市政公用设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）遮挡绿化景观或者损毁绿化的；
（四）影响地下管线、高压电力架空线等设施设备安全的；
（五）在国家机关、文物保护单位和风景名胜区的建筑控制地带内的；
（六）利用危险建（构）筑物及其他危险设施的；
（七）占用消防通道、盲道和残疾人通道的；
（八）其他禁止设置户外广告的情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_756c57fa6d76_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_756c57fa6d76_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_756c57fa6d76_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_756c57fa6d76_21, and_assoc]
example : (check_756c57fa6d76_21 false false false false false false false false, check_756c57fa6d76_21 false false false false false false false true, check_756c57fa6d76_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第二十七条　禁止下列破坏城市环境卫生的行为：
（一）随地吐痰、吐口香糖，随地便溺；
（二）乱扔果皮、纸屑、烟蒂、槟榔等废弃物，乱倒生活污水；
（三）沿途抛撒冥纸、冥币或者在露天场地焚烧冥纸、冥币等祭祀品；
（四）从建筑物、车内向外抛掷杂物、废弃物；
（五）在城市道路、街道两侧、广场等公共场地从事家禽家畜屠宰、肉类和水产品加工等活动；
（六）在市、县（市、区）人民政府禁止的区域和时段内从事露天烧烤；
（七）擅自移动、拆除、破坏环境卫生设施或者改变其用途；
（八）其他破坏城市环境卫生的行为。
禁止行为 · 「禁止下列破坏城市环境卫生的行为：」
-/
def check_756c57fa6d76_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_756c57fa6d76_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_756c57fa6d76_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_756c57fa6d76_27, and_assoc]
example : (check_756c57fa6d76_27 false false false false false false false false, check_756c57fa6d76_27 false false false false false false false true, check_756c57fa6d76_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第三十八条　违反本条例第十一条规定，市容环境卫生责任人不履行市容环境卫生责任的，责令改正，对单位可以处五百元以上二千元以下罚款，对个人可以处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_756c57fa6d76_38 := inBand 50000 200000
theorem rule_756c57fa6d76_38 (fen : Nat) :
    check_756c57fa6d76_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_756c57fa6d76_38 49999, check_756c57fa6d76_38 50000, check_756c57fa6d76_38 200000, check_756c57fa6d76_38 200001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第三十九条　违反本条例第十三条第一款规定的，责令限期改正，逾期不改正的，处五百元以上一千元以下罚款。违反第二款规定，擅自堆放、吊挂、晾晒、张贴有碍市容的物品的，责令限期改正，逾期不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_756c57fa6d76_39 := inBand 50000 100000
theorem rule_756c57fa6d76_39 (fen : Nat) :
    check_756c57fa6d76_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_756c57fa6d76_39 49999, check_756c57fa6d76_39 50000, check_756c57fa6d76_39 100000, check_756c57fa6d76_39 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十条　违反本条例第十四条第一款规定，擅自在公共场地堆放物料、搭建建（构）筑物或者种植农作物的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可以对单位处五百元以上二千元以下罚款，对个人处二百元以上五百元以下罚款。违反第二款规定，损毁路面、公共设施的，责令改正，赔偿损失，可以处一千元以上五千元以下罚款；损毁公共绿地的，责令改正，赔偿损失，可以处损毁价值一倍以上二倍以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_756c57fa6d76_40 := inBand 50000 200000
theorem rule_756c57fa6d76_40 (fen : Nat) :
    check_756c57fa6d76_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_756c57fa6d76_40 49999, check_756c57fa6d76_40 50000, check_756c57fa6d76_40 200000, check_756c57fa6d76_40 200001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十一条　违反本条例第十五条第二款规定，擅自从事摆摊设点、兜售物品、招工揽活等经营活动的，责令改正，拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_756c57fa6d76_41 := inBand 5000 50000
theorem rule_756c57fa6d76_41 (fen : Nat) :
    check_756c57fa6d76_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_756c57fa6d76_41 4999, check_756c57fa6d76_41 5000, check_756c57fa6d76_41 50000, check_756c57fa6d76_41 50001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十二条　违反本条例第十六条规定，在店外经营、作业、堆物的，责令限期改正，逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_756c57fa6d76_42 := inBand 50000 200000
theorem rule_756c57fa6d76_42 (fen : Nat) :
    check_756c57fa6d76_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_756c57fa6d76_42 49999, check_756c57fa6d76_42 50000, check_756c57fa6d76_42 200000, check_756c57fa6d76_42 200001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十三条　违反本条例第十七条第二款规定，乱喷涂、刻画、张贴广告及宣传品的，责令清理，每处处五十元以上二百元以下罚款；造成设施损坏的，责令赔偿损失。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_756c57fa6d76_43 := inBand 5000 20000
theorem rule_756c57fa6d76_43 (fen : Nat) :
    check_756c57fa6d76_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_756c57fa6d76_43 4999, check_756c57fa6d76_43 5000, check_756c57fa6d76_43 20000, check_756c57fa6d76_43 20001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十四条　违反本条例第十八条第一款规定，机动车、非机动车不按规定在非机动车道、人行道上停放，驾驶人在现场的，责令其立即驶离；驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，可以将车辆拖离至指定场所，并应当及时告知车辆所有人，对机动车驾驶人可以处二百元罚款，对非机动车驾驶人可以处五十元罚款。违反第二款规定，阻挠、妨碍他人正常使用公共停车泊位或者私划停车泊位的，责令改正，每车位处五百元以上一千元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_756c57fa6d76_44 := inBand 50000 100000
theorem rule_756c57fa6d76_44 (fen : Nat) :
    check_756c57fa6d76_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_756c57fa6d76_44 49999, check_756c57fa6d76_44 50000, check_756c57fa6d76_44 100000, check_756c57fa6d76_44 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十五条　违反本条例第二十条第一款规定，占用城市道路作业的，责令改正，拒不改正的，处二千元以上一万元以下罚款。违反第二款规定，将污水、废液直接向路面排放的，责令改正，拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_756c57fa6d76_45 := inBand 200000 1000000
theorem rule_756c57fa6d76_45 (fen : Nat) :
    check_756c57fa6d76_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_756c57fa6d76_45 199999, check_756c57fa6d76_45 200000, check_756c57fa6d76_45 1000000, check_756c57fa6d76_45 1000001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十六条　违反本条例第二十一条第二款规定，有第（一）、（二）、（三）项情形之一的，责令限期拆除，恢复原状；逾期不拆除的，处二千元以上五千元以下罚款；有第（四）、（五）、（六）、（七）项情形之一的，责令限期拆除，恢复原状；逾期不拆除的，处五千元以上一万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_756c57fa6d76_46 := inBand 200000 500000
theorem rule_756c57fa6d76_46 (fen : Nat) :
    check_756c57fa6d76_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_756c57fa6d76_46 199999, check_756c57fa6d76_46 200000, check_756c57fa6d76_46 500000, check_756c57fa6d76_46 500001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十七条　违反本条例第二十七条第（一）、（二）、（三）项规定的，责令改正，可以处五十元以上一百元以下罚款；违反第（四）、（五）项规定的，责令改正，可以处二百元以上二千元以下罚款；违反第（六）项规定的，责令改正，没收烧烤工具和违法所得，并处五百元以上二千元以下罚款；违反第（七)项规定的，责令恢复原状、赔偿损失，可以并处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_756c57fa6d76_47 := inBand 5000 10000
theorem rule_756c57fa6d76_47 (fen : Nat) :
    check_756c57fa6d76_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_756c57fa6d76_47 4999, check_756c57fa6d76_47 5000, check_756c57fa6d76_47 10000, check_756c57fa6d76_47 10001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十八条　违反本条例第二十八条第二款规定，运输车辆遗撒物料的，责令当事人立即清除，当事人不能履行或者拒绝履行的，由城市管理部门代为清除，费用由当事人承担，可以并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_756c57fa6d76_48 := inBand 200000 1000000
theorem rule_756c57fa6d76_48 (fen : Nat) :
    check_756c57fa6d76_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_756c57fa6d76_48 199999, check_756c57fa6d76_48 200000, check_756c57fa6d76_48 1000000, check_756c57fa6d76_48 1000001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第四十九条　违反本条例第二十九条规定，对建筑施工单位夜间不按规定施工作业的，责令改正，拒不改正的，处五千元以上二万元以下罚款；对其他超标排放噪声的单位或者个人责令改正，拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_756c57fa6d76_49 := inBand 500000 2000000
theorem rule_756c57fa6d76_49 (fen : Nat) :
    check_756c57fa6d76_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_756c57fa6d76_49 499999, check_756c57fa6d76_49 500000, check_756c57fa6d76_49 2000000, check_756c57fa6d76_49 2000001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第五十一条　违反本条例第三十一条规定，焚烧垃圾、沥青、油毡、塑料、橡胶、皮革等产生有毒有害烟尘或者异味的，责令改正，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款；焚烧秸秆、枯枝、杂草、落叶等产生烟尘的，责令改正，可以处五百元以上一千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_756c57fa6d76_51 := inBand 1000000 5000000
theorem rule_756c57fa6d76_51 (fen : Nat) :
    check_756c57fa6d76_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_756c57fa6d76_51 999999, check_756c57fa6d76_51 1000000, check_756c57fa6d76_51 5000000, check_756c57fa6d76_51 5000001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第五十二条　违反本条例第三十三条第二款规定，随意倾倒、抛撒或者堆放生活垃圾的，责令改正，对单位处五千元以上一万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_756c57fa6d76_52 := inBand 500000 1000000
theorem rule_756c57fa6d76_52 (fen : Nat) :
    check_756c57fa6d76_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_756c57fa6d76_52 499999, check_756c57fa6d76_52 500000, check_756c57fa6d76_52 1000000, check_756c57fa6d76_52 1000001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第五十三条　违反本条例第三十四条第一款规定，将餐厨垃圾交由未依法取得餐厨垃圾收运、处置许可的单位或者个人处理的，责令限期改正，逾期不改正的，处二千元以上一万元以下罚款。违反第二款规定，超标排放油烟或者将油烟直接排入排水管网的，责令改正，处五千元以上二万元以下罚款，拒不改正的，责令停业；将油污直接排入排水管网的，责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_756c57fa6d76_53 := inBand 200000 1000000
theorem rule_756c57fa6d76_53 (fen : Nat) :
    check_756c57fa6d76_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_756c57fa6d76_53 199999, check_756c57fa6d76_53 200000, check_756c57fa6d76_53 1000000, check_756c57fa6d76_53 1000001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
原文
第三条　任何单位和个人不得擅自挖掘城市道路。确需挖掘施工的，建设单位或者个人应当按照规定办理城市道路挖掘审批手续，经市人民政府城市管理主管部门和公安机关交通管理部门批准后，方可挖掘施工。单次挖掘城市非主次干道面积未超过十平方米的，由建设单位或者个人向市人民政府城市管理主管部门备案后即可实施。在施工过程中需要移动位置、扩大面积、延长时间的，应当提前办理变更审批手续。
市人民政府城市管理主管部门、公安机关交通管理部门在城市道路挖掘施工审批过程中，应当对挖掘需求、施工方案、交通组织方案、道路修复方案、大型施工项目的地质勘探资料等内容进行审查，必要时可以组织住房和城乡建设主管部门、城市道路维护管理单位以及燃气、供电、供水、通信等管线单位进行现场勘查。
市人民政府城市管理主管部门、公安机关交通管理部门应当在受理城市道路挖掘申请后七个工作日内向申请单位或者个人反馈审批情况；在作出城市道路挖掘许可决定后三个工作日内，通过政府网站、新闻媒体、微信公众号等渠道公示挖掘施工时间、施工范围、施工方式等信息，主动接受社会监督。
埋设在城市道路下的管线发生故障需要紧急抢修的，可以先行挖掘抢修，并同时告知市人民政府城市管理主管部门、公安机关交通管理部门，在一个工作日内按照规定补办审批手续。
工作日数余量 · 「七个工作日内」
-/
def check_29b665f23472_3 := remaining .workday 7
theorem rule_29b665f23472_3 (used : Nat) :
    (∃ r : Int, check_29b665f23472_3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_29b665f23472_3 .workday 6, check_29b665f23472_3 .workday 7, check_29b665f23472_3 .workday 8, check_29b665f23472_3 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文
第九条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_59f11169e48f_9 := reached 20240501
theorem rule_59f11169e48f_9 (d : Nat) (h : check_59f11169e48f_9 d) (later : Nat) (le : d ≤ later) :
    check_59f11169e48f_9 later := reached_later h le
example : ¬ check_59f11169e48f_9 20240430 ∧ check_59f11169e48f_9 20240501 := by
  unfold check_59f11169e48f_9 reached
  decide

/- 《衡阳市慈善促进若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc
原文
第九条　本规定自2025年12月1日起施行。
施行日 · 「本规定自2025年12月1日起施行。」
-/
def check_972c0a77ac30_9 := reached 20251201
theorem rule_972c0a77ac30_9 (d : Nat) (h : check_972c0a77ac30_9 d) (later : Nat) (le : d ≤ later) :
    check_972c0a77ac30_9 later := reached_later h le
example : ¬ check_972c0a77ac30_9 20251130 ∧ check_972c0a77ac30_9 20251201 := by
  unfold check_972c0a77ac30_9 reached
  decide

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文
第二十五条　违反本条例规定，根据职责分工，由相应的行政主管部门按照下列规定处理：
（一）违反本条例第五条第三款规定，建设单位未采取扬尘污染防治措施的，责令改正，处一万元以上十万元以下罚款；
（二）违反本条例第七条规定，监理单位未履行扬尘污染防治监理责任的，责令改正，处二千元以上一万元以下罚款；
（三）违反本条例第八条、第九条、第十条规定，施工单位未采取扬尘污染防治措施的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治；
（四）违反本条例第十四条规定，物料堆场经营管理者未采取扬尘污染防治措施的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治；
（五）违反本条例第十七条第二款规定，资源综合利用处理场所经营管理者未采取扬尘污染防治措施的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_0fa6217eeb6c_25 := inBand 200000 1000000
theorem rule_0fa6217eeb6c_25 (fen : Nat) :
    check_0fa6217eeb6c_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0fa6217eeb6c_25 199999, check_0fa6217eeb6c_25 200000, check_0fa6217eeb6c_25 1000000, check_0fa6217eeb6c_25 1000001) =
    (false, true, true, false) := by decide

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文
第三十条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_0fa6217eeb6c_30 := reached 20201201
theorem rule_0fa6217eeb6c_30 (d : Nat) (h : check_0fa6217eeb6c_30 d) (later : Nat) (le : d ≤ later) :
    check_0fa6217eeb6c_30 later := reached_later h le
example : ¬ check_0fa6217eeb6c_30 20201130 ∧ check_0fa6217eeb6c_30 20201201 := by
  unfold check_0fa6217eeb6c_30 reached
  decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第十条　禁止下列影响公共秩序的不文明行为：
（一）从建（构）筑物内向外抛掷物品；
（二）占用道路或者道路两旁进行打牌、下棋、打球等娱乐、体育活动；
（三）违规摆摊设点、占道经营、店外售货；
（四）擅自设置地桩、地锁等其他阻碍机动车停放和通行的设施；
（五）在城区公共场所种植瓜果蔬菜，晾晒、堆放或者吊挂物品；
（六）占用道路或者其他公共区域搭建灵棚，抛撒、焚烧冥纸、冥币等祭祀物品；
（七）建筑施工、装饰装修、商业营销、广场歌舞等活动噪声超过国家标准；
（八）饲养宠物干扰他人正常生活，携带宠物出行未采取必要的安全和卫生措施，不及时清除粪便；
（九）在车站、机场和旅游景区强行揽客住宿、乘车；
（十）法律法规禁止的其他影响公共秩序的行为。
禁止行为 · 「禁止下列影响公共秩序的不文明行为：」
-/
def check_5c08062ae83b_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_5c08062ae83b_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_5c08062ae83b_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_5c08062ae83b_10, and_assoc]
example : (check_5c08062ae83b_10 false false false false false false false false false false, check_5c08062ae83b_10 false false false false false false false false false true, check_5c08062ae83b_10 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第十一条　禁止下列影响公共环境卫生的不文明行为：
（一）随地吐痰、吐口香糖，随地便溺；
（二）乱扔果皮、纸屑、烟蒂、槟榔渣等废弃物，乱倒生活污水、垃圾；
（三）在树木、路牌、电线杆、建（构）筑物以及其他设施上涂写、刻画或者随意张贴广告和宣传品等；
（四）在禁止吸烟场所或者排队等候队伍中吸烟（含电子烟等新型烟草制品）；
（五）在公共场所咳嗽、打喷嚏时不遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时不佩戴口罩；
（六）不配合疫情防控期间采取的临时性应急行政管理措施，违规进行聚会、聚餐等聚集性活动；
（七）法律法规禁止的其他影响公共卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的不文明行为：」
-/
def check_5c08062ae83b_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5c08062ae83b_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5c08062ae83b_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5c08062ae83b_11, and_assoc]
example : (check_5c08062ae83b_11 false false false false false false false, check_5c08062ae83b_11 false false false false false false true, check_5c08062ae83b_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第十二条　禁止下列影响道路交通秩序及安全的不文明行为：
（一）驾驶机动车不按交通信号行驶、随意变道、超速行驶、强行加塞，行经人行横道或者积水路段时不减速行驶，遇到行人正在通过时不停车礼让；
（二）驾驶机动车时，以手持方式使用移动电话，违规鸣笛和使用远光灯；
（三）违规停放机动车和非机动车，占用、堵塞盲道、人行道、消防通道、应急车道；
（四）从车辆中向车外抛撒物品；
（五）不避让执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆；
（六）驾驶、乘坐摩托车或者非机动车不按规定佩戴安全头盔；
（七）摩托车、非机动车不按交通信号行驶，加装遮阳伞、雨棚等影响交通安全的装置；
（八）行人不按信号灯指示通行，横过道路时不走人行横道或者过街设施，低头看手机或者接打电话；乱穿道路，跨越道路隔离设施；
（九）在机动车道内乞讨、兜售物品、散发宣传品等；
（十）出租车驾驶人拒载、议价、途中甩客、故意绕道行驶，未经乘客同意搭载其他乘客，不按规定使用计程计价设备、违规收费等；
（十一）互联网车辆租赁运营企业未有效履行投放、归集或者整理共享交通工具等管理职责；
（十二）法律法规禁止的其他影响道路交通秩序的行为。
禁止行为 · 「禁止下列影响道路交通秩序及安全的不文明行为：」
-/
def check_5c08062ae83b_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_5c08062ae83b_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_5c08062ae83b_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_5c08062ae83b_12, and_assoc]
example : (check_5c08062ae83b_12 false false false false false false false false false false false false, check_5c08062ae83b_12 false false false false false false false false false false false true, check_5c08062ae83b_12 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第十三条　禁止下列影响生态环境的不文明行为：
（一）踩踏、攀摘、毁损公共绿地花草、树木；
（二）露天焚烧垃圾等产生烟尘污染的物质；
（三）在禁止区域、禁止时段燃放烟花爆竹和露天烧烤食品；
（四）餐饮店未经净化直排油烟；
（五）随意丢弃药瓶、塑料泡沫、塑料袋、地膜等废弃物；
（六）法律、法规禁止的其他影响生态环境的行为。
禁止行为 · 「禁止下列影响生态环境的不文明行为：」
-/
def check_5c08062ae83b_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5c08062ae83b_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5c08062ae83b_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5c08062ae83b_13, and_assoc]
example : (check_5c08062ae83b_13 false false false false false false, check_5c08062ae83b_13 false false false false false true, check_5c08062ae83b_13 true false false false false false) =
    (false, true, true) := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第十四条　禁止下列影响网络安全和秩序的不文明行为：
（一）编造、发布和传播虚假、暴力、恐怖、迷信或者低俗淫秽信息；
（二）擅自泄露、传播涉及他人隐私的信息、视频、照片等；
（三）以拨打推销电话、发送广告信息等方式干扰他人正常生活；
（四）以发帖、跟帖、转发、评论等方式侮辱、诽谤或者胁迫他人；
（五）法律法规禁止的其他影响网络安全和秩序的行为。
禁止行为 · 「禁止下列影响网络安全和秩序的不文明行为：」
-/
def check_5c08062ae83b_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5c08062ae83b_14 (x1 x2 x3 x4 x5 : Bool) :
    check_5c08062ae83b_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5c08062ae83b_14, and_assoc]
example : (check_5c08062ae83b_14 false false false false false, check_5c08062ae83b_14 false false false false true, check_5c08062ae83b_14 true false false false false) =
    (false, true, true) := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第十五条　禁止下列影响校园及校园周边环境的不文明行为：
（一）在校园内吸烟（含电子烟等新型烟草制品）、饮酒；
（二）侮辱、谩骂、体罚学生；
（三）校园欺凌、校园暴力行为；
（四）向未成年人出售恐怖、迷信、低俗、色情类玩具、文具、饰品和出版物；
（五）法律法规禁止的其他影响校园及校园周边环境的行为。
禁止行为 · 「禁止下列影响校园及校园周边环境的不文明行为：」
-/
def check_5c08062ae83b_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5c08062ae83b_15 (x1 x2 x3 x4 x5 : Bool) :
    check_5c08062ae83b_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5c08062ae83b_15, and_assoc]
example : (check_5c08062ae83b_15 false false false false false, check_5c08062ae83b_15 false false false false true, check_5c08062ae83b_15 true false false false false) =
    (false, true, true) := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第二十八条　违反本条例第十条第九项规定，在车站、机场和旅游景区强行揽客住宿、乘车的，由公安、交通运输等有关主管部门根据职责分工责令改正；拒不改正的，处五十元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_5c08062ae83b_28 := inBand 5000 20000
theorem rule_5c08062ae83b_28 (fen : Nat) :
    check_5c08062ae83b_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5c08062ae83b_28 4999, check_5c08062ae83b_28 5000, check_5c08062ae83b_28 20000, check_5c08062ae83b_28 20001) =
    (false, true, true, false) := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第二十九条　违反本条例第十二条第十项规定，出租车驾驶人拒载、议价、途中甩客、故意绕道行驶，未经乘客同意搭载其他乘客，不按规定使用计程计价设备、违规收费等情形的，由交通运输主管部门责令改正，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_5c08062ae83b_29 := inBand 20000 50000
theorem rule_5c08062ae83b_29 (fen : Nat) :
    check_5c08062ae83b_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_5c08062ae83b_29 19999, check_5c08062ae83b_29 20000, check_5c08062ae83b_29 50000, check_5c08062ae83b_29 50001) =
    (false, true, true, false) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第二十一条　公共停车设施、向社会提供服务的专用停车设施的经营者，应当在设施投入使用前，向市、县（市）、南岳区人民政府城市管理主管部门备案，并提供营业执照、场地证明、泊位数量、设备清单、平面示意图、交通组织图以及法律、法规规定的其他资料。
本条例实施前已经投入使用的停车设施，经营者应当在本条例施行之日起六十日内，参照前款规定进行备案。
备案事项发生变化的，经营者应当在发生变化之日起十日内到原备案机关变更备案；终止经营的，应当提前十日告知备案机关，并及时向社会公布。
日数余量 · 「六十日内」
-/
def check_6354d1eb0403_21 := remaining .day 60
theorem rule_6354d1eb0403_21 (used : Nat) :
    (∃ r : Int, check_6354d1eb0403_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6354d1eb0403_21 .day 59, check_6354d1eb0403_21 .day 60, check_6354d1eb0403_21 .day 61, check_6354d1eb0403_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第三十一条　任何单位和个人不得有下列行为：
（一）擅自施划、撤除道路临时停车泊位，或者以设置地桩、地锁、挡车器等方式阻止、妨碍他人正常使用道路临时停车泊位；
（二）擅自改变公共停车设施、专用停车设施的用途，或者停止公共停车设施、专用停车设施使用；
（三）破坏道路临时停车泊位标志、标线和设备；
（四）法律、法规规定的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_6354d1eb0403_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6354d1eb0403_31 (x1 x2 x3 x4 : Bool) :
    check_6354d1eb0403_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6354d1eb0403_31, and_assoc]
example : (check_6354d1eb0403_31 false false false false, check_6354d1eb0403_31 false false false true, check_6354d1eb0403_31 true false false false) =
    (false, true, true) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第三十八条　违反本条例第二十四条第一款规定，建设单位以只售不租为由拒绝出租或者拒绝按月、按年等租期形式出租的，由城市管理主管部门责令限期改正;逾期未改正的，按照拒绝出租的车位处每车位一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6354d1eb0403_38 := inBand 1000000 5000000
theorem rule_6354d1eb0403_38 (fen : Nat) :
    check_6354d1eb0403_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6354d1eb0403_38 999999, check_6354d1eb0403_38 1000000, check_6354d1eb0403_38 5000000, check_6354d1eb0403_38 5000001) =
    (false, true, true, false) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第四十条　违反本条例第三十一条第一项规定，擅自施划、撤除道路临时停车泊位，或者阻止、妨碍他人正常使用道路临时停车泊位的，由城市管理主管部门、公安机关交通管理部门根据职责分工责令改正，处每车位五百元以上一千元以下罚款,有违法所得的，没收违法所得。
违反本条例第三十一条第二项规定，擅自改变公共停车设施、专用停车设施的用途，或者停止公共停车设施、专用停车设施使用的，由城市管理主管部门责令限期改正；逾期未改正的，处每车位每日一百元罚款。
违反本条例第三十一条第三项规定,破坏道路临时停车泊位标志、标线和设备的,由城市管理主管部门、公安机关交通管理部门根据职责分工责令改正,处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6354d1eb0403_40 := inBand 50000 100000
theorem rule_6354d1eb0403_40 (fen : Nat) :
    check_6354d1eb0403_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6354d1eb0403_40 49999, check_6354d1eb0403_40 50000, check_6354d1eb0403_40 100000, check_6354d1eb0403_40 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第四十一条　违反本条例第三十二条规定,擅自占用人行道、公共场地设置公共停车设施的,由城市管理主管部门责令限期改正；逾期未改正的，处每车位五百元以上一千元以下罚款,有违法所得的,没收违法所得。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6354d1eb0403_41 := inBand 50000 100000
theorem rule_6354d1eb0403_41 (fen : Nat) :
    check_6354d1eb0403_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6354d1eb0403_41 49999, check_6354d1eb0403_41 50000, check_6354d1eb0403_41 100000, check_6354d1eb0403_41 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第四十三条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_6354d1eb0403_43 := reached 20230501
theorem rule_6354d1eb0403_43 (d : Nat) (h : check_6354d1eb0403_43 d) (later : Nat) (le : d ≤ later) :
    check_6354d1eb0403_43 later := reached_later h le
example : ¬ check_6354d1eb0403_43 20230430 ∧ check_6354d1eb0403_43 20230501 := by
  unfold check_6354d1eb0403_43 reached
  decide

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文
第二十七条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_87b13c36a89b_27 := reached 20190501
theorem rule_87b13c36a89b_27 (d : Nat) (h : check_87b13c36a89b_27 d) (later : Nat) (le : d ≤ later) :
    check_87b13c36a89b_27 later := reached_later h le
example : ¬ check_87b13c36a89b_27 20190430 ∧ check_87b13c36a89b_27 20190501 := by
  unfold check_87b13c36a89b_27 reached
  decide

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文
第十八条　违反本条例第十二条第一款规定，在禁止吸烟场所吸烟的，由城市管理部门或者其委托的具有管理公共事务职能的组织责令改正，可以并处二十元以上五十元以下罚款；拒不改正的，处二百元罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_5f325bef89f7_18 := inBand 2000 5000
theorem rule_5f325bef89f7_18 (fen : Nat) :
    check_5f325bef89f7_18 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_5f325bef89f7_18 1999, check_5f325bef89f7_18 2000, check_5f325bef89f7_18 5000, check_5f325bef89f7_18 5001) =
    (false, true, true, false) := by decide

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文
第十九条　违反本条例第十三条第一款规定，饲养犬只未办理登记的，由公安机关责令限期改正；逾期不改正的，没收犬只，并处五百元罚款。
违反本条例第十三条第二款规定，犬只饲养者未按规定对犬只进行免疫接种的，由农业农村部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第十三条第三款规定，未用犬绳牵引犬只、未为犬只佩戴犬牌或者嘴套，或者携带犬只进入禁止场所的，由公安机关责令改正；拒不改正的，处五十元以上二百元以下罚款，并可以扣押犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_5f325bef89f7_19 := inBand 20000 100000
theorem rule_5f325bef89f7_19 (fen : Nat) :
    check_5f325bef89f7_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5f325bef89f7_19 19999, check_5f325bef89f7_19 20000, check_5f325bef89f7_19 100000, check_5f325bef89f7_19 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文
第二十三条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_5f325bef89f7_23 := reached 20200101
theorem rule_5f325bef89f7_23 (d : Nat) (h : check_5f325bef89f7_23 d) (later : Nat) (le : d ≤ later) :
    check_5f325bef89f7_23 later := reached_later h le
example : ¬ check_5f325bef89f7_23 20191231 ∧ check_5f325bef89f7_23 20200101 := by
  unfold check_5f325bef89f7_23 reached
  decide

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文
第十六条　违法建设有下列情形之一的，属于无法采取改正措施消除对规划实施影响的情形：
（一）未取得建设工程规划许可证，且不符合控制性详细规划的强制性内容或者超过建设用地规划条件确定的容积率、建筑高度、建筑密度的；
（二）超过建设工程规划许可证确定的建筑面积（计算容积率部分）或者建筑高度，且超出合理误差范围的；
（三）在已竣工验收的建设项目用地范围内擅自新（改、扩）建，或者利用建设项目擅自新（改、扩）建的；
（四）存在建筑安全隐患、影响相邻建筑安全，或者导致相邻建筑的通风、采光、日照无法满足国家和省有关强制性标准的；
（五）侵占现状以及规划确定的道路、消防通道、广场、公共绿地、河湖水面、地下工程、轨道交通设施、通讯设施或者压占城市管线、永久性测量标志等公共设施、公共场所用地的；
（六）其他应当认定为无法采取改正措施消除影响的。
任一情形 · 「违法建设有下列情形之一的，属于无法采取改正措施消除对规划实施影响的情形：」
-/
def check_bb257f50462f_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bb257f50462f_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bb257f50462f_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bb257f50462f_16, and_assoc]
example : (check_bb257f50462f_16 false false false false false false, check_bb257f50462f_16 false false false false false true, check_bb257f50462f_16 true false false false false false) =
    (false, true, true) := by decide

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文
第十七条　违法建设有下列情形之一的，应当认定为无法拆除的情形：
（一）拆除将影响合法建（构）筑物主体结构安全且无法采取结构安全措施的；
（二）现有拆除技术条件和地理环境无法实施拆除的；
（三）拆除将对公共利益造成重大损害的，或者将严重损害无过错利害关系人合法权益的；
（四）法律法规规定的其他无法拆除的情形。
任一情形 · 「违法建设有下列情形之一的，应当认定为无法拆除的情形：」
-/
def check_bb257f50462f_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bb257f50462f_17 (x1 x2 x3 x4 : Bool) :
    check_bb257f50462f_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bb257f50462f_17, and_assoc]
example : (check_bb257f50462f_17 false false false false, check_bb257f50462f_17 false false false true, check_bb257f50462f_17 true false false false) =
    (false, true, true) := by decide

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文
第二十八条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_bb257f50462f_28 := reached 20210501
theorem rule_bb257f50462f_28 (d : Nat) (h : check_bb257f50462f_28 d) (later : Nat) (le : d ≤ later) :
    check_bb257f50462f_28 later := reached_later h le
example : ¬ check_bb257f50462f_28 20210430 ∧ check_bb257f50462f_28 20210501 := by
  unfold check_bb257f50462f_28 reached
  decide

end LocalLaw.Supplement
