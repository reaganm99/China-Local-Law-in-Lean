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

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文
第二十七条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_99afa30fb275_27 := reached 20211201
theorem rule_99afa30fb275_27 (d : Nat) (h : check_99afa30fb275_27 d) (later : Nat) (le : d ≤ later) :
    check_99afa30fb275_27 later := reached_later h le
example : ¬ check_99afa30fb275_27 20211130 ∧ check_99afa30fb275_27 20211201 := by
  unfold check_99afa30fb275_27 reached
  decide

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文
第三十三条　本条例自2023年2月1日起施行。
施行日 · 「本条例自2023年2月1日起施行。」
-/
def check_e068ee31c40a_33 := reached 20230201
theorem rule_e068ee31c40a_33 (d : Nat) (h : check_e068ee31c40a_33 d) (later : Nat) (le : d ≤ later) :
    check_e068ee31c40a_33 later := reached_later h le
example : ¬ check_e068ee31c40a_33 20230131 ∧ check_e068ee31c40a_33 20230201 := by
  unfold check_e068ee31c40a_33 reached
  decide

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文
第二十条　高射炮、火箭发射装置、炮弹、火箭弹有下列情形之一的，应当报废：
（一）高射炮、火箭发射装置经维修仍达不到国家规定的技术标准和要求的；
（二）炮弹、火箭弹变形、过期、失效或者从2米以上高度掉落的；
（三）哑弹。
任一情形 · 「高射炮、火箭发射装置、炮弹、火箭弹有下列情形之一的，应当报废：」
-/
def check_b2d3751c88c0_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b2d3751c88c0_20 (x1 x2 x3 : Bool) :
    check_b2d3751c88c0_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b2d3751c88c0_20, and_assoc]
example : (check_b2d3751c88c0_20 false false false, check_b2d3751c88c0_20 false false true, check_b2d3751c88c0_20 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文
第二十六条　组织实施人工影响天气作业，应当具备下列条件：
（一）符合防灾、减灾的需要；
（二）有适宜的天气条件；
（三）有飞行管制部门批准使用的临时空域和作业时限；
（四）与飞行管制部门和市气象主管机构指挥中心保持通讯畅通；
（五）有符合规定的指挥、作业人员；
（六）高射炮、火箭发射装置技术状态良好，炮弹、火箭弹符合技术标准；
（七）避开人口稠密区和重要设施；
（八）法律、法规规定的其他条件。
全部条件 · 「组织实施人工影响天气作业，应当具备下列条件：」
-/
def check_b2d3751c88c0_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_b2d3751c88c0_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b2d3751c88c0_26 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_b2d3751c88c0_26, and_assoc]
example : (check_b2d3751c88c0_26 true true true true true true true true, check_b2d3751c88c0_26 true true true true true true true false, check_b2d3751c88c0_26 false true true true true true true true) =
    (true, false, false) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文
第八十条　除市人民政府外，未经地方性法规授权，任何机关不得制定地方性法规实施细则或者配套的具体规定。
地方性法规授权有关机关对专门事项制定实施细则或者配套的具体规定的，有关机关应当自地方性法规施行之日起六个月内制定，地方性法规对实施细则或者配套的具体规定制定期限另有规定的，从其规定。有关机关未能在期限内制定实施细则或者配套的具体规定的，应当向常务委员会说明情况。
市人民政府、经地方性法规授权可以制定地方性法规实施细则或者配套的具体规定的机关，应当自该实施细则或者具体规定发布之日起十五日内报常务委员会备案。实施细则或者配套的具体规定不适当、与所实施的地方性法规相抵触或者存在合法性问题的，常务委员会应当予以撤销。
日数余量 · 「自该实施细则或者具体规定发布之日起十五日内」
-/
def check_bfd4409ecff7_80 := remaining .day 15
theorem rule_bfd4409ecff7_80 (used : Nat) :
    (∃ r : Int, check_bfd4409ecff7_80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bfd4409ecff7_80 .day 14, check_bfd4409ecff7_80 .day 15, check_bfd4409ecff7_80 .day 16, check_bfd4409ecff7_80 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文
第十三条　禁止对旧址建筑实施下列行为：
（一）涂污、刻划或者损坏；
（二）设置广告、标语牌，悬挂、张贴宣传品；
（三）存放易燃、易爆、腐蚀性等危险品和堆放杂物；
（四）改变原有的立面造型、表面材质、色调，擅自添加设备或者构件；
（五）损毁、改建、添建或者拆除。
禁止行为 · 「禁止对旧址建筑实施下列行为：」
-/
def check_5b477d01b66e_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5b477d01b66e_13 (x1 x2 x3 x4 x5 : Bool) :
    check_5b477d01b66e_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5b477d01b66e_13, and_assoc]
example : (check_5b477d01b66e_13 false false false false false, check_5b477d01b66e_13 false false false false true, check_5b477d01b66e_13 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文
第十四条　在旧址保护范围内，禁止实施下列行为：
（一）挖沟、取土、打井及其他改变地形地貌的活动；
（二）存放易燃、易爆、腐蚀性等危险品；
（三）损坏、拆除或者擅自移动保护设施；
（四）倾倒垃圾和污水、焚烧、野炊；
（五）其他危害旧址安全或者破坏旧址历史风貌的行为。
禁止行为 · 「在旧址保护范围内，禁止实施下列行为：」
-/
def check_5b477d01b66e_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5b477d01b66e_14 (x1 x2 x3 x4 x5 : Bool) :
    check_5b477d01b66e_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5b477d01b66e_14, and_assoc]
example : (check_5b477d01b66e_14 false false false false false, check_5b477d01b66e_14 false false false false true, check_5b477d01b66e_14 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文
第十六条　在旧址重点保护区内，除应当遵守本条例第十四条、第十五条规定外，禁止实施下列行为：
（一）设置大型户外广告；
（二）搭建棚子、板房等破坏旧址历史风貌的设施；
（三）安装或者使用可能危及旧址安全的设施。
禁止行为 · 「在旧址重点保护区内，除应当遵守本条例第十四条、第十五条规定外，禁止实施下列行为：」
-/
def check_5b477d01b66e_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5b477d01b66e_16 (x1 x2 x3 : Bool) :
    check_5b477d01b66e_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5b477d01b66e_16, and_assoc]
example : (check_5b477d01b66e_16 false false false, check_5b477d01b66e_16 false false true, check_5b477d01b66e_16 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文
第二十五条　有下列情形之一的单位和个人，由市人民政府给予表彰、奖励：
（一）执行文物保护法律、法规，保护旧址成绩显著的；
（二）制止、检举破坏旧址行为的；
（三）旧址面临危险，抢救有功的；
（四）发现旧址及建筑构件，及时保护、报告或者上交的；
（五）为保护旧址做出其他贡献的。
任一情形 · 「有下列情形之一的单位和个人，由市人民政府给予表彰、奖励：」
-/
def check_5b477d01b66e_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5b477d01b66e_25 (x1 x2 x3 x4 x5 : Bool) :
    check_5b477d01b66e_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5b477d01b66e_25, and_assoc]
example : (check_5b477d01b66e_25 false false false false false, check_5b477d01b66e_25 false false false false true, check_5b477d01b66e_25 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文
第二十九条　违反本条例规定，在旧址重点保护区有下列行为之一的，由市文物行政主管部门按照下列规定处罚：
（一）搭建棚子、板房等破坏旧址历史风貌的设施的，责令改正，处以五百元以上一千元以下罚款；情节严重的，处以一千元以上二千元以下罚款。
（二）安装或者使用可能危及旧址安全的设施的，责令改正，处以五千元以上一万元以下罚款；造成严重后果的，处以一万元以上二万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_5b477d01b66e_29 := inBand 50000 100000
theorem rule_5b477d01b66e_29 (fen : Nat) :
    check_5b477d01b66e_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_5b477d01b66e_29 49999, check_5b477d01b66e_29 50000, check_5b477d01b66e_29 100000, check_5b477d01b66e_29 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第二十条　居民养犬应当具备下列条件：
（一）有完全民事行为能力；
（二）有固定的居住场所，且独户居住。
全部条件 · 「居民养犬应当具备下列条件：」
-/
def check_fe3a14d16910_20 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_fe3a14d16910_20 (x1 x2 : Bool) :
    check_fe3a14d16910_20 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_fe3a14d16910_20]
example : (check_fe3a14d16910_20 true true, check_fe3a14d16910_20 true false, check_fe3a14d16910_20 false true) =
    (true, false, false) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第二十二条　单位确因需要饲养护卫犬只的，应当具备下列条件：
（一）有独立承担民事责任的主体资格；
（二）饲养地不在对外办公或者经营场所及居民区；
（三）有确定的犬只管养人员；
（四）有犬笼、犬舍等圈养设施；
（五）有健全的养犬安全管理制度。
全部条件 · 「单位确因需要饲养护卫犬只的，应当具备下列条件：」
-/
def check_fe3a14d16910_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_fe3a14d16910_22 (x1 x2 x3 x4 x5 : Bool) :
    check_fe3a14d16910_22 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_fe3a14d16910_22, and_assoc]
example : (check_fe3a14d16910_22 true true true true true, check_fe3a14d16910_22 true true true true false, check_fe3a14d16910_22 false true true true true) =
    (true, false, false) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第二十五条　公安机关受理居民养犬申请，应当在三个工作日内决定是否予以登记。
公安机关受理单位养犬申请，应当对养犬的必要性及拟养犬只的品种及数量认真审查，在五个工作日内决定是否予以登记。
公安机关应当为准予登记的犬只植入电子身份标识，发放养犬登记证书和犬牌。对不予登记的，应当书面告知理由。
工作日数余量 · 「三个工作日内」
-/
def check_fe3a14d16910_25 := remaining .workday 3
theorem rule_fe3a14d16910_25 (used : Nat) :
    (∃ r : Int, check_fe3a14d16910_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_fe3a14d16910_25 .workday 2, check_fe3a14d16910_25 .workday 3, check_fe3a14d16910_25 .workday 4, check_fe3a14d16910_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第二十九条　养犬人在狂犬病免疫有效期届满后超过十日仍未对犬只进行免疫的，由公安机关注销养犬登记。
已登记犬只死亡或者失踪的，养犬人应当自所养犬只死亡或者失踪之日起三十日内办理注销登记。
养犬人放弃饲养犬只且无法自行安置的，应当自犬只送交留检机构之日起三十日内办理注销登记。
日数余量 · 「自所养犬只死亡或者失踪之日起三十日内」
-/
def check_fe3a14d16910_29 := remaining .day 30
theorem rule_fe3a14d16910_29 (used : Nat) :
    (∃ r : Int, check_fe3a14d16910_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fe3a14d16910_29 .day 29, check_fe3a14d16910_29 .day 30, check_fe3a14d16910_29 .day 31, check_fe3a14d16910_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第四十五条　经依法登记的流浪犬只，留检机构应当自犬只被收留之日起三个工作日内通知养犬人认领；养犬人自接到通知之日起七日内未认领或者无法找到养犬人的，按无主犬只处理。
工作日数余量 · 「自犬只被收留之日起三个工作日内」
-/
def check_fe3a14d16910_45 := remaining .workday 3
theorem rule_fe3a14d16910_45 (used : Nat) :
    (∃ r : Int, check_fe3a14d16910_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_fe3a14d16910_45 .workday 2, check_fe3a14d16910_45 .workday 3, check_fe3a14d16910_45 .workday 4, check_fe3a14d16910_45 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第四十六条　留检机构收留的没收犬只、养犬人送交的犬只和无主犬只，可以由符合条件的单位和个人认养；自收留之日起三十日内无人认养的，留检机构按照国家有关规定处理。
日数余量 · 「自收留之日起三十日内」
-/
def check_fe3a14d16910_46 := remaining .day 30
theorem rule_fe3a14d16910_46 (used : Nat) :
    (∃ r : Int, check_fe3a14d16910_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fe3a14d16910_46 .day 29, check_fe3a14d16910_46 .day 30, check_fe3a14d16910_46 .day 31, check_fe3a14d16910_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第五十六条　养犬人违反本条例规定未及时清理犬只排泄物的，由城管行政执法部门责令清除，并处以一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_fe3a14d16910_56 := inBand 10000 20000
theorem rule_fe3a14d16910_56 (fen : Nat) :
    check_fe3a14d16910_56 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_fe3a14d16910_56 9999, check_fe3a14d16910_56 10000, check_fe3a14d16910_56 20000, check_fe3a14d16910_56 20001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第五十八条　犬只伤人后，犬只饲养人或者管理人不立即将被伤害人送至医疗卫生机构诊治或者先行支付医疗费用的，由公安机关没收犬只，吊销养犬登记证书，对单位处以一千元以上五千元以下罚款，对个人处以五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fe3a14d16910_58 := inBand 100000 500000
theorem rule_fe3a14d16910_58 (fen : Nat) :
    check_fe3a14d16910_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fe3a14d16910_58 99999, check_fe3a14d16910_58 100000, check_fe3a14d16910_58 500000, check_fe3a14d16910_58 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第六十条　有下列情形之一的, 由公安机关没收犬只，吊销养犬登记证书：
（一）犬只有两次伤人记录的；
（二）犬只一次伤害两人以上的；
（三）犬只致人重伤或者死亡的；
（四）养犬人有三次违法养犬记录的。
任一情形 · 「有下列情形之一的,由公安机关没收犬只，吊销养犬登记证书：」
-/
def check_fe3a14d16910_60 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fe3a14d16910_60 (x1 x2 x3 x4 : Bool) :
    check_fe3a14d16910_60 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fe3a14d16910_60, and_assoc]
example : (check_fe3a14d16910_60 false false false false, check_fe3a14d16910_60 false false false true, check_fe3a14d16910_60 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第六十一条　养犬人违反本条例规定有下列行为之一的，由公安机关依据《中华人民共和国治安管理处罚法》的规定处罚：
（一）饲养犬只干扰他人正常生活的；
（二）驱使、放任犬只恐吓他人的；
（三）伪造、变造、倒卖养犬登记证书的；
（四）抗拒、阻挠行政执法人员执行公务的。
任一情形 · 「养犬人违反本条例规定有下列行为之一的，由公安机关依据《中华人民共和国治安管理处罚法》的规定处罚：」
-/
def check_fe3a14d16910_61 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fe3a14d16910_61 (x1 x2 x3 x4 : Bool) :
    check_fe3a14d16910_61 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fe3a14d16910_61, and_assoc]
example : (check_fe3a14d16910_61 false false false false, check_fe3a14d16910_61 false false false true, check_fe3a14d16910_61 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第六十三条　违反本条例规定流动售犬或者占道售犬的，由公安机关没收犬只，城管行政执法部门没收占道售犬设施,并由公安机关对违法人处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_fe3a14d16910_63 := inBand 50000 100000
theorem rule_fe3a14d16910_63 (fen : Nat) :
    check_fe3a14d16910_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_fe3a14d16910_63 49999, check_fe3a14d16910_63 50000, check_fe3a14d16910_63 100000, check_fe3a14d16910_63 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文
第二十三条　村庄公共区域内，禁止下列影响环境卫生的行为：
（一）擅自倾倒、抛撒建筑垃圾；
（二）随意倾倒、抛撒、填埋、堆放生活垃圾；
（三）随意倾倒、抛撒、堆放冰雪、秸秆、树枝；
（四）其他影响环境卫生的行为。
禁止行为 · 「村庄公共区域内，禁止下列影响环境卫生的行为：」
-/
def check_88a5f9195744_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_88a5f9195744_23 (x1 x2 x3 x4 : Bool) :
    check_88a5f9195744_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_88a5f9195744_23, and_assoc]
example : (check_88a5f9195744_23 false false false false, check_88a5f9195744_23 false false false true, check_88a5f9195744_23 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文
第二十七条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_88a5f9195744_27 := reached 20230801
theorem rule_88a5f9195744_27 (d : Nat) (h : check_88a5f9195744_27 d) (later : Nat) (le : d ≤ later) :
    check_88a5f9195744_27 later := reached_later h le
example : ¬ check_88a5f9195744_27 20230731 ∧ check_88a5f9195744_27 20230801 := by
  unfold check_88a5f9195744_27 reached
  decide

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文
第二十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_f34730251f66_22 := reached 20260501
theorem rule_f34730251f66_22 (d : Nat) (h : check_f34730251f66_22 d) (later : Nat) (le : d ≤ later) :
    check_f34730251f66_22 later := reached_later h le
example : ¬ check_f34730251f66_22 20260430 ∧ check_f34730251f66_22 20260501 := by
  unfold check_f34730251f66_22 reached
  decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文
第十七条　对符合下列条件的投诉，人社部门应当自接到投诉之日起五个工作日内依法受理，并于受理之日立案查处：
（一）违反劳动保障法律、法规的行为发生在二年内的；
（二）有明确的被投诉用人单位，且投诉人的合法权益受到侵害是被投诉用人单位违反劳动保障法律、法规的行为所造成的；
（三）属于劳动保障监察职责范围并由受理投诉的人社部门管辖的。
人社部门通过日常巡查等其他方式发现用人单位存在违反劳动保障法律法规行为的，应当自发现违法行为之日起五个工作日内立案查处。
工作日数余量 · 「自接到投诉之日起五个工作日内」
-/
def check_0827004afcca_17 := remaining .workday 5
theorem rule_0827004afcca_17 (used : Nat) :
    (∃ r : Int, check_0827004afcca_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0827004afcca_17 .workday 4, check_0827004afcca_17 .workday 5, check_0827004afcca_17 .workday 6, check_0827004afcca_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文
第二十六条　建设单位或者工程建设项目的总承包企业未按合同约定支付工程款，致使建设工程承包企业拖欠劳动者工资的，人社部门可以责令由建设单位或者工程建设项目的总承包企业先行垫付拖欠的劳动者工资，先行垫付的工资数额以合同约定的工程款为限。
工程建设项目的总承包企业违反法律规定发包、分包，人社部门可以责令违法发包、分包的工程建设项目的总承包企业预先支付拖欠的劳动者工资。
建设单位或者工程建设项目的总承包企业违反本条第一款、第二款规定，经人社部门责令改正而逾期未改正的，对建设单位或者工程建设项目的总承包企业处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0827004afcca_26 := inBand 500000 5000000
theorem rule_0827004afcca_26 (fen : Nat) :
    check_0827004afcca_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0827004afcca_26 499999, check_0827004afcca_26 500000, check_0827004afcca_26 5000000, check_0827004afcca_26 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文
第二十七条　用人单位不办理社会保险登记的，由人社部门责令限期改正；逾期不改正的，对用人单位处应缴社会保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处五百元以上三千元以下的罚款。
违反社会保险缴纳规定强迫劳动者承担用人单位缴纳社会保险费的，由人社部门责令退还，并处用人单位直接负责的主管人员和其他直接责任人员五千元以上二万元以下罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_0827004afcca_27 := inBand 50000 300000
theorem rule_0827004afcca_27 (fen : Nat) :
    check_0827004afcca_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_0827004afcca_27 49999, check_0827004afcca_27 50000, check_0827004afcca_27 300000, check_0827004afcca_27 300001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第十八条　经国家和省、市、县（市）人民政府公布的保护对象，直接列入保护名录。
市人民政府应当自保护名录确定之日起十五日内，向社会公布。保护名录应当载明保护对象的名称、区位、紫线范围、形成时间和历史价值等内容。
日数余量 · 「自保护名录确定之日起十五日内」
-/
def check_826390397154_18 := remaining .day 15
theorem rule_826390397154_18 (used : Nat) :
    (∃ r : Int, check_826390397154_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_826390397154_18 .day 14, check_826390397154_18 .day 15, check_826390397154_18 .day 16, check_826390397154_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第十九条　市、县（市）人民政府应当自保护名录公布之日起六十日内，在历史文化街区、历史文化风貌区核心保护范围的主要出入口，历史院落和历史建筑显著位置设置保护标志。
保护标志的设置应当与保护对象传统风貌协调一致。保护标志应当载明保护对象的名称、编号、区位、建成时间、历史价值、文化信息等内容，根据实际需要翻译成相应的外文，配备二维码等新型载体，方便公众查阅。
单位和个人不得涂改、损毁或者擅自设置、移动保护标志。
日数余量 · 「自保护名录公布之日起六十日内」
-/
def check_826390397154_19 := remaining .day 60
theorem rule_826390397154_19 (used : Nat) :
    (∃ r : Int, check_826390397154_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_826390397154_19 .day 59, check_826390397154_19 .day 60, check_826390397154_19 .day 61, check_826390397154_19 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第三十条　保护规划经依法批准后，组织编制机关应当在三十日内通过政府网站和主要新闻媒体向社会公布。
日数余量 · 「三十日内」
-/
def check_826390397154_30 := remaining .day 30
theorem rule_826390397154_30 (used : Nat) :
    (∃ r : Int, check_826390397154_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_826390397154_30 .day 29, check_826390397154_30 .day 30, check_826390397154_30 .day 31, check_826390397154_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第四十五条　对历史建筑应当实施原址保护，单位和个人不得损坏或者擅自迁移、拆除历史建筑。
因公共利益需要，无法实施原址保护、必须迁移异地保护或者拆除的，建设单位应当事先制定建设方案。迁移或者拆除历史建筑的，应当由市、县（市）资源规划部门会同同级文物部门，报省有关部门批准。
经批准迁移历史建筑的，对一类历史建筑和二类历史建筑应当实施整体迁移。由于技术或者其他原因无法对二类历史建筑实施整体迁移的除外。
经批准迁移或者拆除历史建筑的，建设单位应当做好测绘信息记录和档案资料保存，并自批准之日起三十日内报资源规划部门备案。
日数余量 · 「自批准之日起三十日内」
-/
def check_826390397154_45 := remaining .day 30
theorem rule_826390397154_45 (used : Nat) :
    (∃ r : Int, check_826390397154_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_826390397154_45 .day 29, check_826390397154_45 .day 30, check_826390397154_45 .day 31, check_826390397154_45 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第六十六条　违反本条例规定，有下列行为之一的，由资源规划部门责令改正，并处五万元以上二十万元以下罚款：
（一）改变一类历史建筑原有的立面造型、表面材质、色调、结构体系、平面布局和有特色的室内装饰的；
（二）改变二类历史建筑原有的立面造型、表面材质、色调和主要平面布局的；
（三）改变三类历史建筑原有的立面造型、表面材质和色调的。
任一情形 · 「违反本条例规定，有下列行为之一的，由资源规划部门责令改正，并处五万元以上二十万元以下罚款：」
-/
def check_826390397154_66 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_826390397154_66 (x1 x2 x3 : Bool) :
    check_826390397154_66 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_826390397154_66, and_assoc]
example : (check_826390397154_66 false false false, check_826390397154_66 false false true, check_826390397154_66 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第六十七条　违反本条例规定，维护和修缮历史院落或者历史建筑有特殊技术要求，维护和修缮单位不具备相应的技术能力，在维护和修缮中对历史院落或者历史建筑造成损坏的，由资源规划部门对维护和修缮单位责令限期恢复原状，处以十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_826390397154_67 := inBand 10000000 20000000
theorem rule_826390397154_67 (fen : Nat) :
    check_826390397154_67 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_826390397154_67 9999999, check_826390397154_67 10000000, check_826390397154_67 20000000, check_826390397154_67 20000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第六十八条　违反本条例规定，在历史建筑及其附属建筑设施内安装影响历史建筑使用寿命的设备的，由资源规划部门责令限期拆除，对单位处以二万元以上五万元以下罚款，对个人处以一万元以上二万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_826390397154_68 := inBand 2000000 5000000
theorem rule_826390397154_68 (fen : Nat) :
    check_826390397154_68 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_826390397154_68 1999999, check_826390397154_68 2000000, check_826390397154_68 5000000, check_826390397154_68 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第七十一条　本条例自2020年6月1日起施行。
施行日 · 「本条例自2020年6月1日起施行。」
-/
def check_826390397154_71 := reached 20200601
theorem rule_826390397154_71 (d : Nat) (h : check_826390397154_71 d) (later : Nat) (le : d ≤ later) :
    check_826390397154_71 later := reached_later h le
example : ¬ check_826390397154_71 20200531 ∧ check_826390397154_71 20200601 := by
  unfold check_826390397154_71 reached
  decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第十三条　建筑物、构筑物和其他设施应当保持整洁、完好，并与周围环境相协调。出现破旧、污损、残缺的，所有者、使用者或者管理者应当按照市、区、县（市）人民政府的规定进行清洗、粉刷和修缮。
禁止在建筑物门外、窗外、阳台外和屋顶等公共空间搭建鸽舍等设施。
违反本条第一款规定的，责令限期清洗、粉刷和修缮；违反本条第二款规定的，责令拆除。逾期未履行的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_3dc8d3147aba_13 := inBand 100000 300000
theorem rule_3dc8d3147aba_13 (fen : Nat) :
    check_3dc8d3147aba_13 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_3dc8d3147aba_13 99999, check_3dc8d3147aba_13 100000, check_3dc8d3147aba_13 300000, check_3dc8d3147aba_13 300001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第十四条　主要街路两侧的建筑物、构筑物和其他设施的所有者、使用者或者管理者应当保持建筑物、构筑物和其他设施的原有容貌，并不得实施下列行为：
（一）擅自改变原建设风格、色调；
（二）擅自进行门窗改建、外部装修或者封闭阳台；
（三）搭建外挂式保温阳台；
（四）在屋顶、阳台外和窗外设置不符合城市容貌标准的设施，堆放、吊挂影响城市容貌的物品；
（五）在建筑物外墙体表面裸露空调的内、外机连接线缆（管）、公用电视接收线等线缆。
违反本条第一款规定的，责令改正；违反第（二）、（三）项规定的，处以二千元以上五千元以下罚款；违反第（四）项规定的，处以一百元以上二百元以下罚款；违反第（五）项规定的，处以一千元以上二千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_3dc8d3147aba_14 := inBand 200000 500000
theorem rule_3dc8d3147aba_14 (fen : Nat) :
    check_3dc8d3147aba_14 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_3dc8d3147aba_14 199999, check_3dc8d3147aba_14 200000, check_3dc8d3147aba_14 500000, check_3dc8d3147aba_14 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第十五条　地铁、地下人防工程、地下商业街、地下停车场等的地面出入口设施应当符合城市容貌标准，出现破旧、污损的，有关责任单位应当及时修复、清洗。
违反本条前款规定的，责令改正；拒不改正的，按照每处处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3dc8d3147aba_15 := inBand 50000 100000
theorem rule_3dc8d3147aba_15 (fen : Nat) :
    check_3dc8d3147aba_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3dc8d3147aba_15 49999, check_3dc8d3147aba_15 50000, check_3dc8d3147aba_15 100000, check_3dc8d3147aba_15 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第十六条　单位和个人不得擅自在街路两侧和公共场地摆摊设点、堆放物料，搭建建筑物、构筑物或者其他设施。因特殊需要临时堆放物料和搭建建筑物、构筑物或者其他设施的，应当按照有关规定办理审批手续。有关主管部门在批准前，应当征得市、县（市）市容环卫部门同意。
街路及街路两侧的护栏、杆体、树木、绿篱、围墙等处，不得晾晒衣物或者吊挂物品，但临时在护栏、杆体、围墙悬挂公益宣传品除外。
在街路两侧及广场周边从事商业、服务业、制造加工、车辆清洗、维修等经营活动的单位和个人，不得进行店外经营、作业、展示商品或者摆放物品。
禁止在主要街路临街的门、窗玻璃上张贴、悬挂影响城市容貌的物品。
违反本条第一款规定的，责令停止违法行为，限期改正；对摆摊设点、堆放物料的，处以五十元以上二百元以下罚款；对搭建建筑物、构筑物或者其他设施的，处以二千元以上一万元以下罚款。违反本条第二款规定的，责令改正；拒不改正的，处以一百元罚款。违反本条第三款规定的，责令改正，处以二百元以上五百元以下罚款。违反本条第四款规定的，责令改正；拒不改正的，按照每处处以二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3dc8d3147aba_16 := inBand 5000 20000
theorem rule_3dc8d3147aba_16 (fen : Nat) :
    check_3dc8d3147aba_16 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3dc8d3147aba_16 4999, check_3dc8d3147aba_16 5000, check_3dc8d3147aba_16 20000, check_3dc8d3147aba_16 20001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第十七条　建设工程施工现场应当设置统一封闭性围挡设施，不得在场外堆放物料、机具等；施工现场出入口应当硬铺装；停工场地应当保持围挡设施整洁完好，及时整理并做必要覆盖。
施工单位应当对驶出施工现场的车辆轮胎进行冲洗，不得粘挂泥沙驶离工地。
建设工程竣工后应当及时清除废弃物料，拆除临时设施，铺装施工场地。
违反本条第一款规定的，责令限期改正；逾期未改正的，处以二千元以上五千元以下罚款。违反本条第二款规定的，按照每辆车处以五百元以上一千元以下罚款。违反本条第三款规定的，责令限期改正；逾期未改正的，处以二万元以上五万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_3dc8d3147aba_17 := inBand 200000 500000
theorem rule_3dc8d3147aba_17 (fen : Nat) :
    check_3dc8d3147aba_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_3dc8d3147aba_17 199999, check_3dc8d3147aba_17 200000, check_3dc8d3147aba_17 500000, check_3dc8d3147aba_17 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第二十一条　城市水域管理责任单位或者环境卫生责任人，应当加强水域容貌管理，并符合下列规定：
（一）水面保持清洁，及时清除垃圾、动物尸体、藻类等漂浮废物；
（二）滩涂保持整洁，无果皮、纸屑、烟蒂、包装物等废弃物；
（三）堤岸保持整洁完好，无破损，无垃圾污物；
（四）码头、利用岸线的水上浮动设施等容貌与周围景观相协调，不得堆放杂物或者在设施外体乱贴、乱画、乱挂、乱设广告，将各种废弃物排入水中；出现破旧、污损的，所有者、使用者或者管理者应当及时清洗、粉刷和修饰。
违反本条前款第（四）项规定的，责令改正；拒不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3dc8d3147aba_21 := inBand 20000 50000
theorem rule_3dc8d3147aba_21 (fen : Nat) :
    check_3dc8d3147aba_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3dc8d3147aba_21 19999, check_3dc8d3147aba_21 20000, check_3dc8d3147aba_21 50000, check_3dc8d3147aba_21 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第二十五条　户外设施设置人应当对户外设施进行日常检查和维护，出现差错、破损、倾斜、残缺、污损、褪色的，应当及时维护或者更新；霓虹灯、电子显示装置、灯箱形式的户外设施应当显示完整，出现断亮、残损的，应当及时修复或者更新。
违反本条前款规定的，责令限期改正，按照每处处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3dc8d3147aba_25 := inBand 20000 50000
theorem rule_3dc8d3147aba_25 (fen : Nat) :
    check_3dc8d3147aba_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3dc8d3147aba_25 19999, check_3dc8d3147aba_25 20000, check_3dc8d3147aba_25 50000, check_3dc8d3147aba_25 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第二十七条　区、县（市）市容环卫部门应当在街路、广场等人流密集场所设置公共信息栏；机场、火车站、地铁站、长途汽车客运站、客运码头、劳务市场等公共场所的经营者或者管理者，物业服务企业、社区物业服务机构，应当在本服务区内适当场所设置公共信息栏，供单位和个人发布信息，并负责管理和保洁。
单位和个人不得在建筑物、构筑物及其他设施，居民住宅楼道，树木和地面上乱喷涂、乱涂写、乱刻画、乱张贴。
违反本条第二款规定的，责令清除，按照每处处以二百元以上五百元以下罚款；在喷涂、刻画、张贴的内容中公布通信工具号码的，经核实后，通知通信部门按照有关规定处理。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3dc8d3147aba_27 := inBand 20000 50000
theorem rule_3dc8d3147aba_27 (fen : Nat) :
    check_3dc8d3147aba_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3dc8d3147aba_27 19999, check_3dc8d3147aba_27 20000, check_3dc8d3147aba_27 50000, check_3dc8d3147aba_27 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第三十二条　机动车运输砂石、泥浆、粪便、渣土等散体、流体物料或者垃圾的，应当覆盖、密闭，不得遗撒、泄漏。
违反本条前款规定的，责令改正，按照污染道路长度每延长米处以一百元以上二百元以下罚款；拒不接受处理的可以暂扣车辆。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_3dc8d3147aba_32 := inBand 10000 20000
theorem rule_3dc8d3147aba_32 (fen : Nat) :
    check_3dc8d3147aba_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_3dc8d3147aba_32 9999, check_3dc8d3147aba_32 10000, check_3dc8d3147aba_32 20000, check_3dc8d3147aba_32 20001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第三十三条　城市日常生活垃圾实行分类投放、收集、运输、处理。
单位、个体经营者、居民应当按照规定投放生活垃圾。
违反本条第二款规定的，责令自行清除，并处以五十元以上二百元以下罚款;情节严重的，处以二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3dc8d3147aba_33 := inBand 5000 20000
theorem rule_3dc8d3147aba_33 (fen : Nat) :
    check_3dc8d3147aba_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3dc8d3147aba_33 4999, check_3dc8d3147aba_33 5000, check_3dc8d3147aba_33 20000, check_3dc8d3147aba_33 20001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第三十五条　餐厨废弃物产生者应当遵守下列规定：
（一）按照规定到市容环卫部门申报；
（二）使用统一配置的专用收集容器，不得将餐厨废弃物排入公共排水设施、湖泊、河道、公共厕所和其他生活垃圾收集设施中；
（三）将餐厨废弃物交给取得餐厨废弃物收集、运输特许经营权的单位或者个人处理。
违反本条第一项规定的，责令申报；拒不申报的，处以五百元以上一千元以下罚款。违反本条第二项、第三项规定的，按照有关法规规定处罚。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3dc8d3147aba_35 := inBand 50000 100000
theorem rule_3dc8d3147aba_35 (fen : Nat) :
    check_3dc8d3147aba_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3dc8d3147aba_35 49999, check_3dc8d3147aba_35 50000, check_3dc8d3147aba_35 100000, check_3dc8d3147aba_35 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第三十六条　从事餐厨废弃物收集、运输、处置活动应当取得许可，按照规定收集、运输、处置餐厨废弃物，保证收集、运输车辆密闭、完好和整洁，并将餐厨废弃物运送到指定的处置场所。
餐厨废弃物收集、运输由市、区、县（市）财政给予补贴。具体标准由市、县（市）市容环卫部门会同同级财政部门制定，报本级人民政府批准后执行。
违反本条第一款规定，未经许可从事餐厨废弃物经营性收集、运输、处置活动的，责令停止违法行为，没收违法所得，并对单位处以一万元以上三万元以下罚款；对未经许可从事餐厨废弃物经营性收集、运输活动的个人处以二千元以上五千元以下罚款，对未经许可从事餐厨废弃物经营性处置活动的个人处以三千元以上一万元以下罚款；收集运输车辆密闭不严，造成滴漏、撒落的，责令改正，处以一千元以上三千元以下罚款；未将餐厨废弃物运送到指定处置场所的，责令改正，处以五千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3dc8d3147aba_36 := inBand 1000000 3000000
theorem rule_3dc8d3147aba_36 (fen : Nat) :
    check_3dc8d3147aba_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3dc8d3147aba_36 999999, check_3dc8d3147aba_36 1000000, check_3dc8d3147aba_36 3000000, check_3dc8d3147aba_36 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第三十八条　医疗机构、疗养院、屠宰场（厂）、生物制品企业等单位产生的生活垃圾，应当委托具有资质的运输单位运送，并由经许可的医疗生活垃圾处理单位进行无害化处理。
违反本条前款规定的，责令改正，处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_3dc8d3147aba_38 := inBand 1000000 2000000
theorem rule_3dc8d3147aba_38 (fen : Nat) :
    check_3dc8d3147aba_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_3dc8d3147aba_38 999999, check_3dc8d3147aba_38 1000000, check_3dc8d3147aba_38 2000000, check_3dc8d3147aba_38 2000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第三十九条　建筑垃圾排放、运输和处置的单位，应当经市、县（市）市容环卫部门批准，取得《建筑垃圾排放处置证》、《建筑垃圾准运证》和《建筑垃圾消纳处置证》后，方可从事经营活动。
违反本条前款规定，擅自排放建筑垃圾的，责令改正，处以一万元以上三万元以下罚款；擅自运输建筑垃圾的，处以每车五百元以上二千元以下罚款；擅自消纳建筑垃圾的，责令停止违法行为，处以三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3dc8d3147aba_39 := inBand 1000000 3000000
theorem rule_3dc8d3147aba_39 (fen : Nat) :
    check_3dc8d3147aba_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3dc8d3147aba_39 999999, check_3dc8d3147aba_39 1000000, check_3dc8d3147aba_39 3000000, check_3dc8d3147aba_39 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第四十条　施工单位应当将建筑垃圾交给经核准从事建筑垃圾运输的单位运输。
施工单位应当按照运输车辆的核定载量装载建筑垃圾，超高、超载、密闭不严的运输车辆不得驶出工地。
违反本条第一款规定的，责令改正，处以三万元以上十万元以下罚款。违反本条第二款规定的，责令改正，处以五千元以上二万元以下罚款；拒不改正的，可以暂扣装载机械。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_3dc8d3147aba_40 := inBand 3000000 10000000
theorem rule_3dc8d3147aba_40 (fen : Nat) :
    check_3dc8d3147aba_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_3dc8d3147aba_40 2999999, check_3dc8d3147aba_40 3000000, check_3dc8d3147aba_40 10000000, check_3dc8d3147aba_40 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第四十一条　运输建筑垃圾的单位在运输建筑垃圾前，应当到市、县（市）市容环卫部门领取运输卡，并按照运输卡标注的时间、路线运输。
运输建筑垃圾不得沿街撒落或者随意倾卸。
建筑垃圾储运消纳单位应当配备防污染的设施，保持场地设施完好、整洁，不得受纳工业垃圾、生活垃圾和有毒有害的垃圾。
违反本条第一款规定的，责令改正，按照每车处以五百元罚款。违反本条第二款规定的，责令改正，对沿街撒落的，按照污染道路长度每延长米处以一百元以上二百元以下罚款；对随意倾卸的，按照每车处以二千元以上五千元以下罚款。违反本条第三款规定的，责令改正，处以五千元以上一万元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_3dc8d3147aba_41 := inBand 10000 20000
theorem rule_3dc8d3147aba_41 (fen : Nat) :
    check_3dc8d3147aba_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_3dc8d3147aba_41 9999, check_3dc8d3147aba_41 10000, check_3dc8d3147aba_41 20000, check_3dc8d3147aba_41 20001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第四十六条　单位和个人不得有下列影响环境卫生的行为：
（一）随地吐痰、便溺和乱扔果皮、纸屑、烟蒂、饮料罐、包装物、口香糖等废弃物；
（二）随地乱倒垃圾、污水、残土、冰雪、粪便，乱扔动物尸体；
（三）随地填埋、焚烧垃圾或者其他废弃物；
（四）擅自经营露天烧烤等室外餐饮活动；
（五）居住区内和占用城市道路、广场从事车辆维修清洗、废品收购、门窗制作等经营加工活动；
（六）随地屠宰禽畜；
（七）高空抛撒废弃物；
（八）从机动车内向外抛弃废弃物；
（九）影响环境卫生的其他行为。
违反本条前款第（一）项规定的，责令自行清除；拒不清除的，处以五十元罚款。违反第（二）项规定的，责令自行清除，处以五十元以上二百元以下罚款；情节严重的，处以二百元以上一千元以下罚款。违反第（三）项规定的，责令改正，处以五十元以上二百元以下罚款。违反第（四）项规定的，责令改正，处以二百元以上一千元以下罚款；造成地面污染的，责令改正。违反第（五）项规定的，责令改正，处以五百元以上二千元以下罚款。违反第（六）项规定的，责令改正；有违法所得的，处以违法经营额一倍以下罚款，情节严重的，处以违法经营额一倍以上三倍以下罚款。违反第（七）项规定的，处以二百元以上五百元以下罚款。违反第（八）项规定的，处以一百元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3dc8d3147aba_46 := inBand 50000 200000
theorem rule_3dc8d3147aba_46 (fen : Nat) :
    check_3dc8d3147aba_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3dc8d3147aba_46 49999, check_3dc8d3147aba_46 50000, check_3dc8d3147aba_46 200000, check_3dc8d3147aba_46 200001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第五十四条　市、区、县（市）市容环卫部门应当根据建设计划设置公共厕所，逐步改造既有旱厕，重点发展水冲式公共厕所。
公共厕所设施及卫生条件应当符合国家标准，设置明显的、符合规定的标志，并配备完善的服务设施，按照规定时间开放。
车站、码头、商场、宾馆、饭店、旅游景区和社会窗口服务单位等公共场所的厕所应当免费对外开放。
违反本条第三款规定的，责令限期改正；逾期未改正的，处以三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_3dc8d3147aba_54 := inBand 300000 500000
theorem rule_3dc8d3147aba_54 (fen : Nat) :
    check_3dc8d3147aba_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_3dc8d3147aba_54 299999, check_3dc8d3147aba_54 300000, check_3dc8d3147aba_54 500000, check_3dc8d3147aba_54 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第五十五条　市容环卫部门应当在人行道、广场、公共电汽车站台等公共区域，按照标准设置果皮箱。
公园、旅游景点、居住区、火车站、地铁站和长途汽车客运站的管理单位，应当按照标准设置垃圾收集容器和果皮箱；公共电汽车的经营单位应当在公共电汽车始末站，按照标准设置垃圾收集容器和果皮箱。
建筑工地和临时搭建用房，应当自行设置符合规定要求的生活垃圾和粪便收集容器。
举行大型户外活动的单位，应当在活动地点设置临时垃圾收集容器和移动式公厕。
违反本条第二款规定的，责令限期改正，按照每少配备一个垃圾收集容器处以五百元罚款。违反本条第三款、第四款规定的，责令限期改正，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3dc8d3147aba_55 := inBand 50000 100000
theorem rule_3dc8d3147aba_55 (fen : Nat) :
    check_3dc8d3147aba_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3dc8d3147aba_55 49999, check_3dc8d3147aba_55 50000, check_3dc8d3147aba_55 100000, check_3dc8d3147aba_55 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第五十六条　因政府征收房屋项目需要拆除环境卫生设施的，应当选择适当位置还建、补建。
其他建设项目需要拆除环境卫生设施的，应当同时提出还建、补建方案，并经市、县（市）市容环卫部门批准。
任何单位和个人不得擅自占用、封闭、损毁、迁移、拆除环境卫生设施或者改变其用途。
违反本条第二款规定的，责令改正或者按价赔偿，并处以一万元以上五万元以下罚款。违反本条第三款规定，擅自占用、封闭、损毁、迁移、拆除环境卫生设施的，责令恢复原状或者按价赔偿，并处以一千元以上五千元以下罚款；未经批准，擅自改变环境卫生设施用途的，责令限期改正，并处以环境卫生设施造价二倍的罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3dc8d3147aba_56 := inBand 1000000 5000000
theorem rule_3dc8d3147aba_56 (fen : Nat) :
    check_3dc8d3147aba_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3dc8d3147aba_56 999999, check_3dc8d3147aba_56 1000000, check_3dc8d3147aba_56 5000000, check_3dc8d3147aba_56 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第六十一条　镇和乡人民政府所在地建成区内的市场、摊区应当按照镇、乡人民政府的规定设置。居民和村民应当在指定的地点从事经营活动，不得乱堆、乱摆、乱放。
违反本条前款规定的，处以二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_3dc8d3147aba_61 := inBand 2000 10000
theorem rule_3dc8d3147aba_61 (fen : Nat) :
    check_3dc8d3147aba_61 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_3dc8d3147aba_61 1999, check_3dc8d3147aba_61 2000, check_3dc8d3147aba_61 10000, check_3dc8d3147aba_61 10001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第六十三条　镇人民政府应当根据布局规划设置公共厕所，在街路两侧、公共广场设置垃圾收集容器。
工厂、学校、商店、集贸市场、医院、饭店、旅馆、长途汽车客运站、码头、文化娱乐场馆、公园和旅游景点等场所的经营管理单位，应当设置垃圾收集容器。
违反本条第二款规定的，责令改正；拒不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3dc8d3147aba_63 := inBand 20000 50000
theorem rule_3dc8d3147aba_63 (fen : Nat) :
    check_3dc8d3147aba_63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3dc8d3147aba_63 19999, check_3dc8d3147aba_63 20000, check_3dc8d3147aba_63 50000, check_3dc8d3147aba_63 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第六十五条　镇、乡人民政府应当制定镇和乡人民政府所在地建成区的环境卫生作业规范，组织清扫道路，收集、运送居民和村民产生的生活垃圾。
居民、村民应当按照镇、乡人民政府指定的时间、地点投放生活垃圾。单位产生的垃圾应当自行收集，并运送到镇、乡人民政府指定的地点。
违反本条第二款规定的，责令改正；对居民、村民可以处以二十元罚款，对单位可以处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3dc8d3147aba_65 := inBand 20000 50000
theorem rule_3dc8d3147aba_65 (fen : Nat) :
    check_3dc8d3147aba_65 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3dc8d3147aba_65 19999, check_3dc8d3147aba_65 20000, check_3dc8d3147aba_65 50000, check_3dc8d3147aba_65 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第六十七条　镇建成区内饲养家禽家畜的，应当实行圈养，并不得使粪便、污水外流。
镇、村内经营性、规模化饲养家禽家畜的，逐步实行饲养区与居住区分离。
违反本条第一款规定的，责令改正，处以二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_3dc8d3147aba_67 := inBand 2000 10000
theorem rule_3dc8d3147aba_67 (fen : Nat) :
    check_3dc8d3147aba_67 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_3dc8d3147aba_67 1999, check_3dc8d3147aba_67 2000, check_3dc8d3147aba_67 10000, check_3dc8d3147aba_67 10001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第六十八条　居民和村民应当维护镇、村环境卫生，不得向江河湖泊、道路及道路两侧沟渠倾倒垃圾和其他废弃物，在道路上堆放、焚烧秸秆、落叶或者生活垃圾。
对违反本条前款规定的镇居民，责令改正；拒不改正的，处以二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_3dc8d3147aba_68 := inBand 2000 10000
theorem rule_3dc8d3147aba_68 (fen : Nat) :
    check_3dc8d3147aba_68 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_3dc8d3147aba_68 1999, check_3dc8d3147aba_68 2000, check_3dc8d3147aba_68 10000, check_3dc8d3147aba_68 10001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第二十条　有下列情形之一的，组织编制机关可以修改控制性详细规划：
（一）因总体规划修改导致控制性详细规划相应修改的；
（二）因有关专项规划、行业规划、城市设计的编制，需要完善控制性详细规划的；
（三）因重大基础设施、公共服务设施建设或者国家、省重点工程项目需要修改的；
（四）经评估确需修改的；
（五）城乡规划的审批机关认为应当修改的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关可以修改控制性详细规划：」
-/
def check_74a9f6ad62ef_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_74a9f6ad62ef_20 (x1 x2 x3 x4 x5 : Bool) :
    check_74a9f6ad62ef_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_74a9f6ad62ef_20, and_assoc]
example : (check_74a9f6ad62ef_20 false false false false false, check_74a9f6ad62ef_20 false false false false true, check_74a9f6ad62ef_20 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第三十三条　在城市、镇规划区内利用依法取得国有土地使用权的土地进行建设，有下列情形之一的，建设单位在办理相关土地审批或者登记手续前，应当向城乡规划主管部门申请核发或者变更建设用地规划许可证：
（一）需要改变土地有偿使用合同约定或者土地使用权划拨批准文件规定的土地建设用途的；
（二）利用以划拨方式取得国有土地使用权的土地新建不符合划拨条件的建设项目的；
（三）利用以出让方式取得国有土地使用权的土地新建建设项目，需要改变土地出让合同规定的容积率等出让条件的；
（四）其他需要改变原建设用地规划许可证确定的规划条件的。
任一情形 · 「在城市、镇规划区内利用依法取得国有土地使用权的土地进行建设，有下列情形之一的，建设单位在办理相关土地审批或者登记手续前，应当向城乡规划主管部门申请核发或者变更建设用地规划许可证：」
-/
def check_74a9f6ad62ef_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_74a9f6ad62ef_33 (x1 x2 x3 x4 : Bool) :
    check_74a9f6ad62ef_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_74a9f6ad62ef_33, and_assoc]
example : (check_74a9f6ad62ef_33 false false false false, check_74a9f6ad62ef_33 false false false true, check_74a9f6ad62ef_33 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第三十七条　乡村建设规划许可证按照下列程序办理：
（一）建设单位或者个人持申请书、村民委员会签署的书面意见等有关材料，向乡、镇人民政府或者街道办事处提出申请。
（二）乡、镇人民政府或者街道办事处应当自受理之日起五个工作日内提出初审意见，报城乡规划主管部门。
（三）城乡规划主管部门应当自收到乡、镇人民政府或者街道办事处报送材料之日起十个工作日内作出审查决定，对符合乡、村庄规划的，出具规划设计要求；对不符合乡、村庄规划的，作出不予许可决定并说明理由。
（四）建设单位或者个人领取规划设计要求后，应当在规定时间内委托具有相应资质的设计单位进行设计，将建设工程设计方案报城乡规划主管部门审核。城乡规划主管部门应当在十个工作日内作出审核决定。对符合规划要求的，核发乡村建设规划许可证及附件、附图；对不符合规划要求的，退回申请人改正。
农村村民进行住宅建设选用城乡规划主管部门公布的农村村民住宅通用设计图的，不需要履行建设工程设计方案审核程序。
工作日数余量 · 「自受理之日起五个工作日内」
-/
def check_74a9f6ad62ef_37 := remaining .workday 5
theorem rule_74a9f6ad62ef_37 (used : Nat) :
    (∃ r : Int, check_74a9f6ad62ef_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_74a9f6ad62ef_37 .workday 4, check_74a9f6ad62ef_37 .workday 5, check_74a9f6ad62ef_37 .workday 6, check_74a9f6ad62ef_37 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第五十一条　建设工程竣工后，建设单位应当持具有相应测绘资质单位出具的建设工程竣工测绘报告等相关材料和图件，向城乡规划主管部门申请办理建设工程竣工规划核实。城乡规划主管部门应当自收到核实申请之日起十五日内完成核实，对符合规划条件的，出具建设工程竣工规划核实确认书，对不符合规划条件的，依法予以处理。
未取得建设工程竣工规划核实确认书的，建设单位或者个人不得组织竣工验收、将建设工程投入使用，相关部门不得予以竣工验收备案。
建设单位应当在竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料，并按照国家有关档案管理的规定，及时向有关部门移交建设项目档案。
日数余量 · 「自收到核实申请之日起十五日内」
-/
def check_74a9f6ad62ef_51 := remaining .day 15
theorem rule_74a9f6ad62ef_51 (used : Nat) :
    (∃ r : Int, check_74a9f6ad62ef_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_74a9f6ad62ef_51 .day 14, check_74a9f6ad62ef_51 .day 15, check_74a9f6ad62ef_51 .day 16, check_74a9f6ad62ef_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第六十六条　建设项目未经规划核实或者经核实不符合规划条件，建设单位组织竣工验收或者擅自投入使用的，由建设工程所在地市、县（市）城乡规划主管部门责令改正，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_74a9f6ad62ef_66 := inBand 5000000 10000000
theorem rule_74a9f6ad62ef_66 (fen : Nat) :
    check_74a9f6ad62ef_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_74a9f6ad62ef_66 4999999, check_74a9f6ad62ef_66 5000000, check_74a9f6ad62ef_66 10000000, check_74a9f6ad62ef_66 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第六十九条　未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设，有下列情形之一的，由建设工程所在地市、县（市）城乡规划主管部门责令限期拆除，无法实施拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下罚款：
（一）违反城乡规划主管部门作出责令停止建设、进行整改的决定，继续进行建设的；
（二）对城乡规划实施造成影响的建设工程，逾期不履行城乡规划主管部门作出的限期改正决定的；
（三）在法律、法规规定禁止建设的区域建设或者违反城乡规划有关禁止建设的强制性规定的；
（四）非法占用城市规划公园、绿地、道路、停车场、广场、高压供电走廊、压占各种地下管线和消防通道进行建设的；
（五）妨碍公共安全、公共卫生、城市交通、市容景观和侵占公共用地的；
（六）违反城乡规划和相关国家标准、规范的强制性内容，无法采取改正措施消除对城乡规划实施的影响的。
任一情形 · 「未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设，有下列情形之一的，由建设工程所在地市、县（市）城乡规划主管部门责令限期拆除，无法实施拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下罚款：」
-/
def check_74a9f6ad62ef_69 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_74a9f6ad62ef_69 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_74a9f6ad62ef_69 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_74a9f6ad62ef_69, and_assoc]
example : (check_74a9f6ad62ef_69 false false false false false false, check_74a9f6ad62ef_69 false false false false false true, check_74a9f6ad62ef_69 true false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第二十三条　在城市公共供水水源取水设施安全保护区内，禁止下列行为：
（一）占用、损毁或者未经城市公共供水企业同意移动、拆除取水设施；
（二）建造与水利、城市公共供水工程无关的建筑物、构筑物；
（三）爆破、打井、采掘、挖窑、墓葬、采砂和取土；
（四）垂钓、捕鱼、养殖、狩猎、放牧、垦种、旅游、游泳、划船、戏水；
（五）其他危及取水设施安全的行为。
禁止行为 · 「在城市公共供水水源取水设施安全保护区内，禁止下列行为：」
-/
def check_5631913bfe46_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5631913bfe46_23 (x1 x2 x3 x4 x5 : Bool) :
    check_5631913bfe46_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5631913bfe46_23, and_assoc]
example : (check_5631913bfe46_23 false false false false false, check_5631913bfe46_23 false false false false true, check_5631913bfe46_23 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第五十条　违反本条例规定，供水设施维护单位有下列行为之一的，由城市供水主管部门责令改正，处以一万元以上五万元以下罚款：
（1） 未按照国家有关技术标准和规范，对所负责的供水设施进行定期检查、及时维修的；
（二）供水设施发生故障未及时抢修的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5631913bfe46_50 := inBand 1000000 5000000
theorem rule_5631913bfe46_50 (fen : Nat) :
    check_5631913bfe46_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5631913bfe46_50 999999, check_5631913bfe46_50 1000000, check_5631913bfe46_50 5000000, check_5631913bfe46_50 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第五十二条　违反本条例规定，在城市公共供水水源取水设施安全保护区内有下列行为之一的，由城市供水主管部门按照下列规定处罚：
（一）占用、损毁或者未经城市供水企业同意移动、拆除取水设施的，责令改正，处以一万元以上十万元以下罚款；
（二）爆破、打井、采掘、挖窑、墓葬、取土的，责令停止违法行为，采取补救措施，处以一万元以上五万元以下罚款；
（三）捕鱼、狩猎、放牧、垦种、划船、戏水的，责令停止违法行为，处以五千元以上一万元以下罚款。
任一情形 · 「违反本条例规定，在城市公共供水水源取水设施安全保护区内有下列行为之一的，由城市供水主管部门按照下列规定处罚：」
-/
def check_5631913bfe46_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5631913bfe46_52 (x1 x2 x3 : Bool) :
    check_5631913bfe46_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5631913bfe46_52, and_assoc]
example : (check_5631913bfe46_52 false false false, check_5631913bfe46_52 false false true, check_5631913bfe46_52 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第五十三条　违反本条例规定，未经供水单位同意，有下列行为之一的，由城市供水主管部门给予警告，责令限期改正；逾期未改正或者造成严重后果的，对单位处以一万元以上五万元以下罚款，对个人处以三千元以上三万元以下罚款：
（一）占用、移动供水设施及其附属设施、电力等配套设施的；
（二）启闭供水设施阀门的；
（三）穿越供水设施敷设工程管线的；
（四）改建、改装二次供水设施的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5631913bfe46_53 := inBand 1000000 5000000
theorem rule_5631913bfe46_53 (fen : Nat) :
    check_5631913bfe46_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5631913bfe46_53 999999, check_5631913bfe46_53 1000000, check_5631913bfe46_53 5000000, check_5631913bfe46_53 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第五十四条　违反本条例规定，二次供水设施维护单位有下列行为之一的，由城市供水主管部门责令改正，并按照下列规定予以处罚：
（一）未定期对各类储水设施清洗消毒的，处以三万元罚款；
（二）未将水质检测结果在住宅或者电梯显著位置进行公示的，处以五千元以上一万元以下罚款。
任一情形 · 「违反本条例规定，二次供水设施维护单位有下列行为之一的，由城市供水主管部门责令改正，并按照下列规定予以处罚：」
-/
def check_5631913bfe46_54 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5631913bfe46_54 (x1 x2 : Bool) :
    check_5631913bfe46_54 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5631913bfe46_54]
example : (check_5631913bfe46_54 false false, check_5631913bfe46_54 false true, check_5631913bfe46_54 true false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第五十五条　违反本条例规定，有下列行为之一的，由城市供水主管部门按照下列规定予以处罚：
（一）将供热、工业生产用水、再生水、污水、排水等管道系统与城市供水管网连接的，责令改正，处以三万元以上五万元以下罚款。
（二）将消防用水等非居民用户用水管道与二次供水管道相连接或者共用一个贮水池（箱），将洗浴等非居民用户用水管道与二次供水管道直接相连接的，责令改正，处以一万元以上五万元以下罚款。
（三）在计量器具周围设置障碍物、占压物，或者阻止、妨碍供水单位查看、检定、更换计量器具的，给予警告，责令限期改正；逾期未改正的，对单位处以五千元以上三万元以下罚款，对个人处以五百元以上两千元以下罚款。
（四）单位专用供水管道的计量器具，未安装在城市公共供水主干管道与单位专用管道的连接处且未予以整改的，责令城市公共供水企业限期整改；逾期未整改的，对城市公共供水企业处以一万元以上三万元以下罚款；用水单位不配合整改的，对用水单位处以一万元以上三万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_5631913bfe46_55 := inBand 3000000 5000000
theorem rule_5631913bfe46_55 (fen : Nat) :
    check_5631913bfe46_55 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_5631913bfe46_55 2999999, check_5631913bfe46_55 3000000, check_5631913bfe46_55 5000000, check_5631913bfe46_55 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第五十六条　违反本条例规定，洗浴、洗车等非居民用户用水，影响居民生活用水时，其经营场所产权所有者、经营者、二次供水设施维护单位，未配合供水单位设置专用供水管道的，由城市供水主管部门责令限期整改；逾期未整改的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5631913bfe46_56 := inBand 1000000 3000000
theorem rule_5631913bfe46_56 (fen : Nat) :
    check_5631913bfe46_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5631913bfe46_56 999999, check_5631913bfe46_56 1000000, check_5631913bfe46_56 3000000, check_5631913bfe46_56 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第十八条　申请经营权应当具备下列条件：
（一）具有相应购车资金或者符合营运要求的车辆、船只；
（二）具有符合营运要求的场站设施；
（三）具有健全的营运服务、安全、养护和保修等方面的管理制度；
（四）具有相应的管理机构、管理人员和驾驶员；
（五）具有合理、可行的经营方案；
（六）法律、法规规定的其他条件。
全部条件 · 「申请经营权应当具备下列条件：」
-/
def check_b5fb1aad4ce3_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_b5fb1aad4ce3_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b5fb1aad4ce3_18 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_b5fb1aad4ce3_18, and_assoc]
example : (check_b5fb1aad4ce3_18 true true true true true true, check_b5fb1aad4ce3_18 true true true true true false, check_b5fb1aad4ce3_18 false true true true true true) =
    (true, false, false) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第二十二条　公交企业在经营期限内合并、分立或者变更法定代表人、企业名称的，应当在办理变更工商登记手续后7个工作日内书面告知市交通运输行政主管部门。
工作日数余量 · 「7个工作日内」
-/
def check_b5fb1aad4ce3_22 := remaining .workday 7
theorem rule_b5fb1aad4ce3_22 (used : Nat) :
    (∃ r : Int, check_b5fb1aad4ce3_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b5fb1aad4ce3_22 .workday 6, check_b5fb1aad4ce3_22 .workday 7, check_b5fb1aad4ce3_22 .workday 8, check_b5fb1aad4ce3_22 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第二十三条　经营权授予期限届满经营者需要继续经营的，应当在届满前9个月，向市交通运输行政主管部门提出延续经营权申请。
市交通运输行政主管部门受理申请后，对符合本条例规定条件的，应当在经营期限届满6个月前批准延续经营权，重新签订经营权授予协议，核发《经营许可证》。不予批准延续经营权的，市交通运输行政主管部门应当在作出不予批准决定之日起7个工作日内，告知申请人不予批准的理由。
工作日数余量 · 「7个工作日内」
-/
def check_b5fb1aad4ce3_23 := remaining .workday 7
theorem rule_b5fb1aad4ce3_23 (used : Nat) :
    (∃ r : Int, check_b5fb1aad4ce3_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b5fb1aad4ce3_23 .workday 6, check_b5fb1aad4ce3_23 .workday 7, check_b5fb1aad4ce3_23 .workday 8, check_b5fb1aad4ce3_23 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第三十条　公交企业新增、更新、减少车辆或者船只，临时增加、替换车辆或者船只的，应当符合经营权授予协议，并在情况发生之日起7个工作日内报市交通运输行政主管部门、市公安机关交通管理部门备案。
工作日数余量 · 「7个工作日内」
-/
def check_b5fb1aad4ce3_30 := remaining .workday 7
theorem rule_b5fb1aad4ce3_30 (used : Nat) :
    (∃ r : Int, check_b5fb1aad4ce3_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b5fb1aad4ce3_30 .workday 6, check_b5fb1aad4ce3_30 .workday 7, check_b5fb1aad4ce3_30 .workday 8, check_b5fb1aad4ce3_30 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第四十条　鼓励公交企业购置清洁能源车辆或者对现有车辆进行清洁能源改造。
公交企业购置清洁能源车辆或者对现有车辆进行清洁能源更新改造的，应当在购置或者改造后7个工作日内，书面告知市交通运输行政主管部门。
公交企业应当建立相应的安全管理制度和操作规程，配备相应的检测仪器和安全、技术、检修人员。
车辆使用清洁能源的技术改造及维修、检测，应当委托具有资质的企业实施。
公交企业应当组织清洁能源车辆驾驶员、安全技术人员参加有关部门的操作和安全知识培训，并持证上岗。
工作日数余量 · 「7个工作日内」
-/
def check_b5fb1aad4ce3_40 := remaining .workday 7
theorem rule_b5fb1aad4ce3_40 (used : Nat) :
    (∃ r : Int, check_b5fb1aad4ce3_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b5fb1aad4ce3_40 .workday 6, check_b5fb1aad4ce3_40 .workday 7, check_b5fb1aad4ce3_40 .workday 8, check_b5fb1aad4ce3_40 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第四十二条　任何单位和个人不得有下列行为：
（一）损坏、侵占公共汽车、电车和轮渡船客运服务设施；
（二）覆盖或者涂改公共汽车、电车站牌、标志牌及客运交通标志；
（三）在站台和停车场范围内停放其他车辆、设置摊点、摆放物品等；
（四）其他影响公共汽车、电车和轮渡船营运的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_b5fb1aad4ce3_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5fb1aad4ce3_42 (x1 x2 x3 x4 : Bool) :
    check_b5fb1aad4ce3_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5fb1aad4ce3_42, and_assoc]
example : (check_b5fb1aad4ce3_42 false false false false, check_b5fb1aad4ce3_42 false false false true, check_b5fb1aad4ce3_42 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第四十九条　交通运输行政主管部门和公交企业应当建立投诉举报制度，公开投诉举报方式，及时受理乘客、驾驶员投诉。
交通运输行政主管部门和公交企业应当自受理投诉之日起15个工作日内调查处理完毕，同时答复投诉人;依法应当由其他管理部门调查处理的,及时移送有关管理部门。
工作日数余量 · 「自受理投诉之日起15个工作日内」
-/
def check_b5fb1aad4ce3_49 := remaining .workday 15
theorem rule_b5fb1aad4ce3_49 (used : Nat) :
    (∃ r : Int, check_b5fb1aad4ce3_49 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_b5fb1aad4ce3_49 .workday 14, check_b5fb1aad4ce3_49 .workday 15, check_b5fb1aad4ce3_49 .workday 16, check_b5fb1aad4ce3_49 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第五十一条　公交企业和驾驶员、乘务员、水手等有下列情形之一的，由市交通运输行政主管部门给予表彰或者奖励：
（一）在营运、服务过程中作出突出贡献的；
（二）在抢险、救灾等特殊客运任务中做出突出贡献的；
（三）拾金不昧、见义勇为、救死扶伤等事迹突出的；
（四）参与行业文明创建、社会公益活动事迹突出的。
任一情形 · 「公交企业和驾驶员、乘务员、水手等有下列情形之一的，由市交通运输行政主管部门给予表彰或者奖励：」
-/
def check_b5fb1aad4ce3_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5fb1aad4ce3_51 (x1 x2 x3 x4 : Bool) :
    check_b5fb1aad4ce3_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5fb1aad4ce3_51, and_assoc]
example : (check_b5fb1aad4ce3_51 false false false false, check_b5fb1aad4ce3_51 false false false true, check_b5fb1aad4ce3_51 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第五十五条　公交企业违反本条例规定，有下列情形之一的，由交通运输行政主管部门收回经营权，吊销《线路（航线）许可证》：
（一）擅自转让经营权的；
（二）两年考核不合格的；
（三）审验过程中发现经营资质发生变化，达不到本条例规定条件的；
（四）擅自停业、歇业的；
（五）终止营运未按照规定书面告知市交通运输行政主管部门的；
（六）公交企业未按照经营权授予协议购置符合规定标准的车辆、船只投入营运的；
（七）因经营管理不善，造成重大社会影响的。
任一情形 · 「公交企业违反本条例规定，有下列情形之一的，由交通运输行政主管部门收回经营权，吊销《线路（航线）许可证》：」
-/
def check_b5fb1aad4ce3_55 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b5fb1aad4ce3_55 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b5fb1aad4ce3_55 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b5fb1aad4ce3_55, and_assoc]
example : (check_b5fb1aad4ce3_55 false false false false false false false, check_b5fb1aad4ce3_55 false false false false false false true, check_b5fb1aad4ce3_55 true false false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第五十七条　公交企业违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令改正，处以3000元以上5000元以下罚款：
（一）未对安全员、驾驶员发现的安全问题及时进行整改，或者整改不合格进行营运的；
（二）未委托具有资质企业实施清洁能源车辆的技术改造、维修和检测的；
（三）未按照规定定期对车辆进行维修保养和检测的；
（四）未设有符合标准的灭火器、安全锤、救生衣等安全设备和救生设备的；
（五）将车辆、船只交给不具备公共汽车、电车和轮渡船客运服务资格人员驾驶的；
（六）轮渡船超过定员载客的。
任一情形 · 「公交企业违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令改正，处以3000元以上5000元以下罚款：」
-/
def check_b5fb1aad4ce3_57 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b5fb1aad4ce3_57 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b5fb1aad4ce3_57 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b5fb1aad4ce3_57, and_assoc]
example : (check_b5fb1aad4ce3_57 false false false false false false, check_b5fb1aad4ce3_57 false false false false false true, check_b5fb1aad4ce3_57 true false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第五十八条　公交企业违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令限期改正，处以2000元以上3000元以下罚款：
（一）未定期对从业人员进行职业道德、专业技能和安全教育培训的；
（二）合并、分立或者变更法定代表人、企业名称未按照规定书面告知市交通运输行政主管部门的；
（三）未制定营运计划的；
（四）未按照规定的线路（航线）、时间、站点（码头）、班次、车辆(船只)营运的；
（五）未执行价格管理部门核准票价的；
（六）未为驾驶员办理《驾驶员服务监督卡》的；
（七）新增、更新、减少车辆或者船只，临时增加、替换车辆或者船只未按照规定报市交通运输行政主管部门备案的；
（八）未按照规定接受市交通运输行政主管部门对营运公共汽车、电车、轮渡船和《营运证》进行审验的；
（九）购置清洁能源车辆或者对现有车辆使用清洁能源进行更新改造未按照规定书面告知市交通运输行政主管部门的；
（十）未建立清洁能源车辆的安全管理制度和操作规程，配备相应的检测仪器和安全、技术、检修人员的；
（十一）未组织清洁能源车辆驾驶员、安全技术人员参加有关部门的操作和安全知识培训的。
任一情形 · 「公交企业违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令限期改正，处以2000元以上3000元以下罚款：」
-/
def check_b5fb1aad4ce3_58 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_b5fb1aad4ce3_58 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_b5fb1aad4ce3_58 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_b5fb1aad4ce3_58, and_assoc]
example : (check_b5fb1aad4ce3_58 false false false false false false false false false false false, check_b5fb1aad4ce3_58 false false false false false false false false false false true, check_b5fb1aad4ce3_58 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第五十九条　公交企业违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令整改，处以1000元以上2000元以下罚款：
（一）未将制定的营运计划报市交通运输行政主管部门备案的；
（二）未按照规定记录、报告营运、安全情况，保管运营、安全记录的；
（三）未按照规定标明线路营运标志、线路走向图、运价标准、服务投诉电话号码和禁烟标志的;
（四）未按照行业卫生标准保持运营车辆内外整洁的；
（五）遇有抢险救灾、突发事件等特殊情况，未服从市交通运输行政主管部门统一调度的；
（六）车体、门窗、座椅、扶手等破损的；
（七）未按照规定统一安装和使用卫星定位系统、城市通智能卡等电子服务系统，或者擅自改装、拆卸、改变使用性能的；
（八）未组织制定客运安全事故应急救援预案的。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_b5fb1aad4ce3_59 := inBand 100000 200000
theorem rule_b5fb1aad4ce3_59 (fen : Nat) :
    check_b5fb1aad4ce3_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_b5fb1aad4ce3_59 99999, check_b5fb1aad4ce3_59 100000, check_b5fb1aad4ce3_59 200000, check_b5fb1aad4ce3_59 200001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第六十条　驾驶员违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令改正，处以200元以上500元以下罚款：
（一）未按照规定的线路、站点、班次、时间营运,依次进站、停靠，或者拒载、捡客、越站、超时等客、敞门运行的;
（二）载客加油、加气的；
（三）未按照规定使用统一安装的卫星定位系统、城市通智能卡等电子服务设施，或者擅自改装、拆卸、改变使用性能的。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_b5fb1aad4ce3_60 := inBand 20000 50000
theorem rule_b5fb1aad4ce3_60 (fen : Nat) :
    check_b5fb1aad4ce3_60 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b5fb1aad4ce3_60 19999, check_b5fb1aad4ce3_60 20000, check_b5fb1aad4ce3_60 50000, check_b5fb1aad4ce3_60 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第六十一条　驾驶员违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令改正，处以100元以上200元以下罚款：
（一）未携带《营运证》、佩戴《驾驶员服务监督卡》的；
（二）未开启电子报站设备或者车载显示屏，电子报站设备发生故障时未进行口语报站的；
（三）未执行免费、优惠乘车规定的；
（四）未备有付费凭据的；
（五）冬季室外温度低于零下10℃时未开启暖风设施，或者夏季室外温度高于零上26℃时，空调车辆未开启空调设施的；
（六）车辆发生故障不能继续行驶的，未安排乘客换乘同线路后续车辆，或者属于末车，未即时通知所在公交企业安排其他车辆继续运营的。
任一情形 · 「驾驶员违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令改正，处以100元以上200元以下罚款：」
-/
def check_b5fb1aad4ce3_61 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b5fb1aad4ce3_61 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b5fb1aad4ce3_61 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b5fb1aad4ce3_61, and_assoc]
example : (check_b5fb1aad4ce3_61 false false false false false false, check_b5fb1aad4ce3_61 false false false false false true, check_b5fb1aad4ce3_61 true false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第十八条　在居民居住区内禁止下列行为：
（一）随意排放或者利用居民楼内烟道排放饮食服务业等经营活动产生的油烟；
（二）露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害、恶臭气体的物质；
（三）分装、存放、销售产生有毒有害、恶臭气体的物质；
（四）露天烧烤食品。
禁止行为 · 「在居民居住区内禁止下列行为：」
-/
def check_bc0254bd9d34_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bc0254bd9d34_18 (x1 x2 x3 x4 : Bool) :
    check_bc0254bd9d34_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bc0254bd9d34_18, and_assoc]
example : (check_bc0254bd9d34_18 false false false false, check_bc0254bd9d34_18 false false false true, check_bc0254bd9d34_18 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第三十条　违反本条例规定，未办理环境影响审批手续，擅自从事经营活动的，由环保部门责令限期补办手续，逾期拒不补办的，处以五百元以上三万元以下罚款。
罚款区间 · 「五百元以上三万元以下罚款」
-/
def check_bc0254bd9d34_30 := inBand 50000 3000000
theorem rule_bc0254bd9d34_30 (fen : Nat) :
    check_bc0254bd9d34_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 2950000 :=
  offset_iff 50000 3000000 fen (by decide)
example : (check_bc0254bd9d34_30 49999, check_bc0254bd9d34_30 50000, check_bc0254bd9d34_30 3000000, check_bc0254bd9d34_30 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第三十一条　违反本条例规定，防治污染的设施未与主体工程同时设计、同时施工、同时投产使用，擅自开工建设的，由环保部门责令停止生产、使用，限期改正；逾期拒不改正的，处以一千元以上五万元以下罚款。
罚款区间 · 「一千元以上五万元以下罚款」
-/
def check_bc0254bd9d34_31 := inBand 100000 5000000
theorem rule_bc0254bd9d34_31 (fen : Nat) :
    check_bc0254bd9d34_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_bc0254bd9d34_31 99999, check_bc0254bd9d34_31 100000, check_bc0254bd9d34_31 5000000, check_bc0254bd9d34_31 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第三十二条　违反本条例规定，擅自拆除或者闲置使用除尘、消音、净化等环保设施的，由环保部门责令限期修复，重新安装使用，并可以处以一千元以上五万元以下罚款。
罚款区间 · 「一千元以上五万元以下罚款」
-/
def check_bc0254bd9d34_32 := inBand 100000 5000000
theorem rule_bc0254bd9d34_32 (fen : Nat) :
    check_bc0254bd9d34_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_bc0254bd9d34_32 99999, check_bc0254bd9d34_32 100000, check_bc0254bd9d34_32 5000000, check_bc0254bd9d34_32 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第三十三条　违反本条例规定，未领取排污许可证排放污染物的，责令停止排污，限期补办排污许可证，处以一万元以上五万元以下罚款；未按照排污许可证的规定排放污染物的，责令停止违法行为，限期改正，处以五千元以上二万元以下罚款；逾期拒不改正的，吊销排污许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bc0254bd9d34_33 := inBand 1000000 5000000
theorem rule_bc0254bd9d34_33 (fen : Nat) :
    check_bc0254bd9d34_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bc0254bd9d34_33 999999, check_bc0254bd9d34_33 1000000, check_bc0254bd9d34_33 5000000, check_bc0254bd9d34_33 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第三十四条　违反本条例规定，排污单位未办理排污申报登记手续或者年审手续的，由环保部门责令改正，并处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_bc0254bd9d34_34 := inBand 50000 500000
theorem rule_bc0254bd9d34_34 (fen : Nat) :
    check_bc0254bd9d34_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_bc0254bd9d34_34 49999, check_bc0254bd9d34_34 50000, check_bc0254bd9d34_34 500000, check_bc0254bd9d34_34 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第三十六条　违反本条例规定，有下列行为之一的，由环保部门责令停止违法行为，限期改正；逾期拒不改正的，处以五千元以上五万元以下罚款：
（一）在集中供热管网覆盖区域内新建燃煤锅炉或者已建的燃煤锅炉逾期未进行改造入网或者未使用清洁能源；
（二）在集中供热管网覆盖区域以外，新建居住小区或者其他建筑未使用清洁能源或者洁净煤技术产品。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_bc0254bd9d34_36 := inBand 500000 5000000
theorem rule_bc0254bd9d34_36 (fen : Nat) :
    check_bc0254bd9d34_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_bc0254bd9d34_36 499999, check_bc0254bd9d34_36 500000, check_bc0254bd9d34_36 5000000, check_bc0254bd9d34_36 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第三十七条　违反本条例规定，有下列行为之一的，由环保部门或者其他依法行使监督管理权的部门，责令停止违法行为，限期改正，给予警告或者处以三百元以上三千元以下罚款；逾期拒不改正的，责令停产停业：
（一）司炉人员违反操作规程；
（二）随意排放或者利用居民楼内烟道排放饮食服务业等经营活动产生的油烟；
（三）露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害、恶臭气体物质；
（四）分装、存放、销售产生有毒有害、恶臭气体物质；
（五）露天烧烤食品；
（六）锅炉房、水泵房、换热站和中央空调等，未按照要求采取隔声、减振、防辐射等措施；
（七）倾倒液化石油气残液或者废机油、废油脂。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_bc0254bd9d34_37 := inBand 30000 300000
theorem rule_bc0254bd9d34_37 (fen : Nat) :
    check_bc0254bd9d34_37 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_bc0254bd9d34_37 29999, check_bc0254bd9d34_37 30000, check_bc0254bd9d34_37 300000, check_bc0254bd9d34_37 300001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第三十九条　违反本条例规定，有下列行为之一的，由环保部门责令改正，并可以处以二千元以上一万元以下罚款；拒不改正的，责令停产停业：
（一）二十二时至次日六时文化娱乐场所、饮食服务业，以及工程施工、工程拆除、非居民住宅装修，使用音响或者产生噪声设备的；
（二）在居民居住区开办污染环境的废品收购站及从事污染环境的废品贮存、处置活动的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_bc0254bd9d34_39 := inBand 200000 1000000
theorem rule_bc0254bd9d34_39 (fen : Nat) :
    check_bc0254bd9d34_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_bc0254bd9d34_39 199999, check_bc0254bd9d34_39 200000, check_bc0254bd9d34_39 1000000, check_bc0254bd9d34_39 1000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第四十条　违反本条例规定，二十二时至次日六时进行露天娱乐等活动，或者在已竣工交付使用的房屋进行室内娱乐活动、居民住宅装修，使用音响或者产生噪声设备的；在室外使用高噪声的方法从事商业经营活动的，由公安部门给予警告或者处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_bc0254bd9d34_40 := inBand 20000 50000
theorem rule_bc0254bd9d34_40 (fen : Nat) :
    check_bc0254bd9d34_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_bc0254bd9d34_40 19999, check_bc0254bd9d34_40 20000, check_bc0254bd9d34_40 50000, check_bc0254bd9d34_40 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第四十一条　违反本条例规定，在居民居住区存放煤炭、煤矸石、煤渣、煤灰、砂石、灰土等物料，未采取防尘措施，造成环境污染的，由环保部门责令停止违法行为，限期改正，给予警告或者处以三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_bc0254bd9d34_41 := inBand 300000 3000000
theorem rule_bc0254bd9d34_41 (fen : Nat) :
    check_bc0254bd9d34_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_bc0254bd9d34_41 299999, check_bc0254bd9d34_41 300000, check_bc0254bd9d34_41 3000000, check_bc0254bd9d34_41 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第四十三条　有关行政管理部门工作人员违反本条例规定有下列情形之一的，由其所在单位或者上级主管部门、监察机关依法对直接负责的主管人员和其他直接责任人员，给予行政处分：
（一）开发、改造居民居住区时未按照环境保护要求分开规划建设的；
（二）对居民居住区、商住综合楼和住宅楼内禁止开办的项目作出许可决定的；
（三）违法办理审批的；
（四）对违法行为未及时查处造成环境污染的；
（五）未依法履行管理职责的其他行为。
任一情形 · 「有关行政管理部门工作人员违反本条例规定有下列情形之一的，由其所在单位或者上级主管部门、监察机关依法对直接负责的主管人员和其他直接责任人员，给予行政处分：」
-/
def check_bc0254bd9d34_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bc0254bd9d34_43 (x1 x2 x3 x4 x5 : Bool) :
    check_bc0254bd9d34_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bc0254bd9d34_43, and_assoc]
example : (check_bc0254bd9d34_43 false false false false false, check_bc0254bd9d34_43 false false false false true, check_bc0254bd9d34_43 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文
第十一条　城市排水与污水处理设施建设项目，以及需要与已建成的城市排水与污水处理设施相连接的新建、改建、扩建建设工程，城乡规划主管部门在依法核发建设用地规划许可证时，应当就排水设计方案是否符合城市排水与污水处理规划和相关标准征求城市排水主管部门的意见。
城市排水主管部门应当在两个工作日内提出意见。
工作日数余量 · 「两个工作日内」
-/
def check_36aa82c3d685_11 := remaining .workday 2
theorem rule_36aa82c3d685_11 (used : Nat) :
    (∃ r : Int, check_36aa82c3d685_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_36aa82c3d685_11 .workday 1, check_36aa82c3d685_11 .workday 2, check_36aa82c3d685_11 .workday 3, check_36aa82c3d685_11 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文
第三十五条　违反本条例有下列行为之一的，由城市排水主管部门责令改正；拒不改正的，对建设单位按照下列规定处罚：
（一)自建排水设施擅自接入公共排水管网的，处以十万元以上三十万元以下罚款；
（二)自建排水设施未按照相关技术要求接入公共排水管网的，处以五万元以上二十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_36aa82c3d685_35 := inBand 10000000 30000000
theorem rule_36aa82c3d685_35 (fen : Nat) :
    check_36aa82c3d685_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_36aa82c3d685_35 9999999, check_36aa82c3d685_35 10000000, check_36aa82c3d685_35 30000000, check_36aa82c3d685_35 30000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文
第三十六条　违反本条例损害城市排水设施安全的，由城市排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，按照下列规定处罚：
（一）堵塞检查井、雨水井、排水管道进出口，掩埋、穿凿、损毁城市排水设施及排水泵站配套电缆，向城市排水设施倾倒垃圾、渣土、施工泥浆等废弃物或者排放易燃易爆、有毒有害、油污等物质，建设占压城市排水设施的建筑物、构筑物或者其他设施的，对单位处以十万元以上三十万元以下罚款，对个人处以二万元以上十万元以下罚款；
（二）圈占、覆盖检查井、雨水井、排水管道进出口，在城市排水设施安全防护区范围内滥垦滥种、截流取水、明火作业或者堆放物料、杂物，在城市排水管网垂直地面上种植影响管网安全的树种、敷设线杆、安装广告牌基桩，擅自启闭城市排水设施闸门，穿越城市排水管网、检查井、雨水井敷设工程管线的，对单位处以三万元以上五万元以下罚款，对个人处以五千元以上三万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_36aa82c3d685_36 := inBand 10000000 30000000
theorem rule_36aa82c3d685_36 (fen : Nat) :
    check_36aa82c3d685_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_36aa82c3d685_36 9999999, check_36aa82c3d685_36 10000000, check_36aa82c3d685_36 30000000, check_36aa82c3d685_36 30000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第十六条　公园绿地的绿化用地面积占其总用地面积的比例，应当不低于百分之七十。
已建成的公园的绿地率未达到前款规定标准的，应当采取措施增加绿地，并不得新建、扩建各类建筑物、构筑物。 
已建成的公园的地下空间禁止商业性开发。
违反本条第二款规定的，责令限期改正，恢复原状，并对建设单位处以两万元以上五万元以下罚款。
罚款区间 · 「两万元以上五万元以下罚款」
-/
def check_89070957948b_16 := inBand 2000000 5000000
theorem rule_89070957948b_16 (fen : Nat) :
    check_89070957948b_16 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_89070957948b_16 1999999, check_89070957948b_16 2000000, check_89070957948b_16 5000000, check_89070957948b_16 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第二十五条　城市绿化工程建设单位应当在领取施工许可证前按照有关规定办理工程质量监督手续。
违反本条前款规定的，责令限期改正，逾期不改正的，对建设单位处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_89070957948b_25 := inBand 100000 500000
theorem rule_89070957948b_25 (fen : Nat) :
    check_89070957948b_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_89070957948b_25 99999, check_89070957948b_25 100000, check_89070957948b_25 500000, check_89070957948b_25 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第四十一条　禁止下列损坏城市绿化及其设施的行为：
（一）践踏草坪、攀折花木、乱钉乱画、晾晒物品、拴绳挂物等；
（二）刻扒树皮、挖掘树根等；
（三）在城市绿地内饲养家禽、遛放宠物、种植农作物；
（四）在城市绿地内挖坑取土、焚烧物品、野餐、烧烤；
（五）在城市绿地内或者树池倾倒和堆放垃圾、含融雪剂的冰雪等影响植物生长的物质；
（六）在城市绿地内或者依托树木设置广告、搭建建筑物、构筑物；
（七）损坏建筑小品、雕塑、围栏、挡墙等绿化设施；
（八）其他损害城市绿化的行为。
违反本条前款第一项规定的，责令改正或者采取其他补救措施，处以五十元以上一百元以下罚款。违反第三项规定的，责令改正或者采取其他补救措施，处以一百元以上五百元以下罚款。违反第四项规定的，责令改正或者采取其他补救措施，处以二百元以上一千元以下罚款。违反第二、五项规定的，责令改正，处以五百元以上一千元以下罚款。违反第六、七项规定的，责令限期改正，恢复原状，处以一千元以上五千元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_89070957948b_41 := inBand 5000 10000
theorem rule_89070957948b_41 (fen : Nat) :
    check_89070957948b_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_89070957948b_41 4999, check_89070957948b_41 5000, check_89070957948b_41 10000, check_89070957948b_41 10001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第四十三条　禁止擅自占用、挖掘城市绿地。因城市建设或者其他特殊情况，需要临时占用、挖掘城市绿地的，应当经市、县（市）城市绿化主管部门批准，并缴纳绿地占用、挖掘赔偿费。
市、县（市）城市绿化主管部门应当自受理申请之日起十个工作日内做出审批决定；不予批准的，应当书面说明理由。
违反本条第一款规定的，责令限期改正，恢复原状，处以所占绿地面积应缴绿地占用、挖掘赔偿费一倍以上三倍以下罚款。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_89070957948b_43 := remaining .workday 10
theorem rule_89070957948b_43 (used : Nat) :
    (∃ r : Int, check_89070957948b_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_89070957948b_43 .workday 9, check_89070957948b_43 .workday 10, check_89070957948b_43 .workday 11, check_89070957948b_43 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第四十六条　开发利用绿地地下空间的，应当符合有关建设规范，确保地下设施上缘留有符合植物生长要求的覆土层，不得影响树木正常生长和绿地的使用功能。
违反本条前款规定的，责令改正，并对建设单位处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_89070957948b_46 := inBand 2000000 5000000
theorem rule_89070957948b_46 (fen : Nat) :
    check_89070957948b_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_89070957948b_46 1999999, check_89070957948b_46 2000000, check_89070957948b_46 5000000, check_89070957948b_46 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第四十七条　因树木生长影响线缆、交通设施、高架线等公共设施安全的，线缆或者交通设施管理等单位应当在城市绿化主管部门指导、监督下修剪。
违反本条前款规定的，责令改正，并处以每株五百元以上一千元以下罚款；造成树木死亡的，处以树木赔偿费三倍以上五倍以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_89070957948b_47 := inBand 50000 100000
theorem rule_89070957948b_47 (fen : Nat) :
    check_89070957948b_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_89070957948b_47 49999, check_89070957948b_47 50000, check_89070957948b_47 100000, check_89070957948b_47 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第四十九条　施工单位应当按照树木移植技术规程进行移植。
违反本条前款规定的，责令改正，并对施工单位处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_89070957948b_49 := inBand 500000 1000000
theorem rule_89070957948b_49 (fen : Nat) :
    check_89070957948b_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_89070957948b_49 499999, check_89070957948b_49 500000, check_89070957948b_49 1000000, check_89070957948b_49 1000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第五十条　禁止砍伐古树名木及古树后续资源。
不得擅自砍伐其他树木。
符合下列情形之一的，经市、县（市）城市绿化主管部门批准，应当及时砍伐：
（一）已经死亡的；
（二）严重倾斜阻碍交通或者危及公共安全的；
（三）发生病虫害无法治愈的；
（四）更新、改造、城市建设需要且无移植价值的。
违反本条第一款规定的，责令停止违法行为，并处以每株五万元以上二十万元以下罚款；违反本条第二款规定的，责令改正，并处以树木赔偿费三倍以上五倍以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_89070957948b_50 := inBand 5000000 20000000
theorem rule_89070957948b_50 (fen : Nat) :
    check_89070957948b_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_89070957948b_50 4999999, check_89070957948b_50 5000000, check_89070957948b_50 20000000, check_89070957948b_50 20000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第五十七条　城市绿化主管部门、城市管理行政执法部门应当设立举报电话，接受举报投诉。接到投诉举报后应当在五个工作日内完成核查、处理，并将处理情况反馈举报投诉人。
工作日数余量 · 「五个工作日内」
-/
def check_89070957948b_57 := remaining .workday 5
theorem rule_89070957948b_57 (used : Nat) :
    (∃ r : Int, check_89070957948b_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_89070957948b_57 .workday 4, check_89070957948b_57 .workday 5, check_89070957948b_57 .workday 6, check_89070957948b_57 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文
第二十二条　在城市轨道交通保护区内开展下列作业的，作业单位应当按照有关规定制定城市轨道交通安全防护方案，经城市轨道交通经营单位同意后，依法办理相关手续并对作业影响区域进行动态监测。
（一）新建、改建、扩建或者拆除建筑物、构筑物；
（二）挖掘、爆破、地基加固、打井、基坑施工、桩基础施工、钻探、灌浆、喷锚、地下顶进作业；
（三）敷设或者搭架管线、吊装等架空作业；
（四）取土、采石、采砂、疏浚河道；
（五）大面积增加或者减少建筑物、构筑物载荷的活动；
（六）电焊、气焊和使用明火等具有火灾危险作业。
上述作业可能影响城市轨道交通安全的，作业单位还应当制定消除或者降低影响的措施，组织专家对设计、施工方案进行论证或者委托有资质的单位进行安全评估，产生的费用由作业单位承担。
城市轨道交通经营单位应当自收到作业单位安全防护方案之日起七个工作日内作出书面答复。论证或者安全评估期间不计入城市轨道交通经营单位答复期限。
城市轨道交通经营单位答复不同意安全防护方案或者超过答复期限未作出答复的，作业单位可以根据管理职责向市住房和城乡建设主管部门或者市交通运输主管部门申请调解。
工作日数余量 · 「自收到作业单位安全防护方案之日起七个工作日内」
-/
def check_8bb90a4ad258_22 := remaining .workday 7
theorem rule_8bb90a4ad258_22 (used : Nat) :
    (∃ r : Int, check_8bb90a4ad258_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_8bb90a4ad258_22 .workday 6, check_8bb90a4ad258_22 .workday 7, check_8bb90a4ad258_22 .workday 8, check_8bb90a4ad258_22 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文
第四十一条　禁止下列危害城市轨道交通设施的行为：
（一）干扰城市轨道交通无线电业务正常进行，或者对控制城市轨道交通列车运行的无线电频率产生有害干扰；
（二）损坏隧道、轨道、路基、高架、车站、通风亭、变电站、管线、护栏护网等设施；
（三）损坏电缆、车辆、机电、自动售检票等设备，或者干扰通信信号、供电、防护监视等系统；
（四）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（五）伪造、损坏、移动、遮盖安全、消防、疏散导向等标志、监测设施以及安全防护设备；
（六）法律、法规规定的其他危害城市轨道交通设施的行为。
禁止行为 · 「禁止下列危害城市轨道交通设施的行为：」
-/
def check_8bb90a4ad258_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8bb90a4ad258_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8bb90a4ad258_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8bb90a4ad258_41, and_assoc]
example : (check_8bb90a4ad258_41 false false false false false false, check_8bb90a4ad258_41 false false false false false true, check_8bb90a4ad258_41 true false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文
第四十九条　违反本条例规定，作业单位有下列行为之一的，由住房和城乡建设或者交通运输主管部门根据管理职责，按照下列规定处罚：
（一）违反本条例第二十一条规定，在特别保护区内进行与城市轨道交通工程无关的建设活动的，责令停止施工、消除影响，并处以五万元以上十万元以下罚款。
（二）违反本条例第二十二条第一款规定，未制定城市轨道交通安全防护方案，责令改正；逾期未改正的，处以五千元以上三万元以下罚款。
（三）违反本条例第二十三条第二款规定，未按照城市轨道交通安全防护方案开展作业，处以五千元以上三万元以下罚款。违反本条例第二十三条第二款规定，出现危及或者可能危及城市轨道交通安全情形，未停止施工，采取补救措施消除影响的，责令改正，并对单位处以二万元以上十万元以下罚款，对个人处以一千元以上一万元以下罚款；造成危害轨道交通安全后果的，对单位处以十万元以上二十万元以下罚款，对个人处以一万元以上三万元以下罚款。
（四）违反本条例第二十三条第三款规定，作业结束后，未进行施工影响评估的，责令改正；逾期未改正的，处以三千元以上一万元以下罚款。
（五）违反本条例第二十三条第三款规定，施工影响评估结果认定影响轨道交通安全，未采取措施限期消除影响的，责令改正，并对单位处以二万元以上十万元以下罚款，对个人处以一千元以上三万元以下罚款；造成轨道交通设施损害的，依法承担民事责任。
（六）违反本条例第二十四条规定，拒绝接受城市轨道交通经营单位对保护区作业现场进行查看的，责令改正；逾期未改正的，处以五千元以上三万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_8bb90a4ad258_49 := inBand 5000000 10000000
theorem rule_8bb90a4ad258_49 (fen : Nat) :
    check_8bb90a4ad258_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8bb90a4ad258_49 4999999, check_8bb90a4ad258_49 5000000, check_8bb90a4ad258_49 10000000, check_8bb90a4ad258_49 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文
第五十二条　违反本条例规定，有下列行为之一的，由城市轨道交通经营单位按照下列规定处罚：
违反本条例第三十一条第一款第三项至五项规定，逃避安全检查携带禁止携带物品，已经乘车的，责令其下车，并处以五十元以上二百元以下罚款。
（二）违反本条例第三十三条第一项规定，乱扔果皮、纸屑、包装物等废弃物的，责令自行清除；拒不清除的，或者随地吐痰、吐口香糖、便溺，处以五十元以上一百元以下罚款。
（三）违反本条例第三十三条第二项规定，任意涂写、刻画、张贴的，责令清除，处以每处二百元以上五百元以下罚款。擅自悬挂物品的，责令改正；拒不改正的，处以一百元罚款。
（四）违反本条例第三十三条第三项规定的，责令停止违法行为，限期改正；逾期未改正或者继续违法行为的，处以五十元以上二百元以下罚款。
（五）违反本条例第三十三条第四项至七项规定的，责令改正，给予警告；拒不改正的，处以五十元以上一百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_8bb90a4ad258_52 := inBand 20000 50000
theorem rule_8bb90a4ad258_52 (fen : Nat) :
    check_8bb90a4ad258_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_8bb90a4ad258_52 19999, check_8bb90a4ad258_52 20000, check_8bb90a4ad258_52 50000, check_8bb90a4ad258_52 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文
第五十六条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_8bb90a4ad258_56 := reached 20231001
theorem rule_8bb90a4ad258_56 (d : Nat) (h : check_8bb90a4ad258_56 d) (later : Nat) (le : d ≤ later) :
    check_8bb90a4ad258_56 later := reached_later h le
example : ¬ check_8bb90a4ad258_56 20230930 ∧ check_8bb90a4ad258_56 20231001 := by
  unfold check_8bb90a4ad258_56 reached
  decide

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文
第八条　市公安机关交通管理部门应当会同有关部门对道路停车泊位开展年度评估工作，根据道路停车泊位施划方案、评估结果、公众需求、道路交通状况、周边停车场设置等情况对道路停车泊位进行调整，并向社会公示。
有下列情形之一的，市公安机关交通管理部门应当撤除或者调整道路停车泊位：
（一）道路交通状况发生变化，已影响车辆、行人正常通行的；
（二）道路周边的公共停车场已能满足停车需要的；
（三）道路状况发生变化不适合停放车辆的；
（四）应当撤除或者调整道路停车泊位的其他情形。
任一情形 · 「有下列情形之一的，市公安机关交通管理部门应当撤除或者调整道路停车泊位：」
-/
def check_cad4bcf4d01a_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cad4bcf4d01a_8 (x1 x2 x3 x4 : Bool) :
    check_cad4bcf4d01a_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cad4bcf4d01a_8, and_assoc]
example : (check_cad4bcf4d01a_8 false false false false, check_cad4bcf4d01a_8 false false false true, check_cad4bcf4d01a_8 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文
第十二条　收费道路停车泊位有下列情形之一的，免收停车泊位费：
（一）机动车停放时间三十分钟以内的；
（二）停放执行任务的军车、警车、消防车、救护车、救灾抢险车，进行作业的环境卫生专用车、市政设施养护维修专用车以及残疾人驾驶的残疾人专用车等特殊车辆的；
（三）法律、法规规定的其他情形。
任一情形 · 「收费道路停车泊位有下列情形之一的，免收停车泊位费：」
-/
def check_cad4bcf4d01a_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cad4bcf4d01a_12 (x1 x2 x3 : Bool) :
    check_cad4bcf4d01a_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cad4bcf4d01a_12, and_assoc]
example : (check_cad4bcf4d01a_12 false false false, check_cad4bcf4d01a_12 false false true, check_cad4bcf4d01a_12 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第十四条　城市道路建设工程竣工验收后应当办理建管交接。
城市道路建设工程办理建管交接时，应当具备下列条件：
（一）已履行工程竣工备案程序；
（二）道路及附属设施完好、齐全、整洁；
（三）施工机械设备、物料、工程暂设、临时围挡等全部撤离现场。
全部条件 · 「城市道路建设工程办理建管交接时，应当具备下列条件：」
-/
def check_764f5b15458f_14 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_764f5b15458f_14 (x1 x2 x3 : Bool) :
    check_764f5b15458f_14 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_764f5b15458f_14, and_assoc]
example : (check_764f5b15458f_14 true true true, check_764f5b15458f_14 true true false, check_764f5b15458f_14 false true true) =
    (true, false, false) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第十六条　市住房和城乡建设主管部门收到建设单位提交的建管交接申请材料后，应当在十五个工作日内会同市城管、水务等部门进行审查。符合条件的，应当在七个工作日内完成建管交接；不符合条件的，责令限期改正，改正后履行建管交接程序。
工作日数余量 · 「十五个工作日内」
-/
def check_764f5b15458f_16 := remaining .workday 15
theorem rule_764f5b15458f_16 (used : Nat) :
    (∃ r : Int, check_764f5b15458f_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_764f5b15458f_16 .workday 14, check_764f5b15458f_16 .workday 15, check_764f5b15458f_16 .workday 16, check_764f5b15458f_16 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第三十条　在城市道路范围内不得有下列行为：
（一）搅拌水泥砂浆、混凝土及其他拌合物，打砸硬物，排放污染腐蚀物；
（二）从事各类生产、维修、冲洗车辆及经营加工活动；
（三）机动车违反规定占压人行道；
（四）移动或者损毁道路设施；
（五）其他侵占、损坏城市道路行为。
禁止行为 · 「在城市道路范围内不得有下列行为：」
-/
def check_764f5b15458f_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_764f5b15458f_30 (x1 x2 x3 x4 x5 : Bool) :
    check_764f5b15458f_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_764f5b15458f_30, and_assoc]
example : (check_764f5b15458f_30 false false false false false, check_764f5b15458f_30 false false false false true, check_764f5b15458f_30 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第五十二条　地下管线设置完工后，主、次干道横向挖掘的，应当在当日回填修复；主、次干道纵向挖掘和支路横向挖掘的，应当在三日内回填修复；支路纵向挖掘的，应当在五日内回填修复；采取特殊工艺回填修复的，应当按照城管部门认定的时限回填修复。
日数余量 · 「三日内」
-/
def check_764f5b15458f_52 := remaining .day 3
theorem rule_764f5b15458f_52 (used : Nat) :
    (∃ r : Int, check_764f5b15458f_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_764f5b15458f_52 .day 2, check_764f5b15458f_52 .day 3, check_764f5b15458f_52 .day 4, check_764f5b15458f_52 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第五十四条　在城市桥梁安全保护区范围内禁止下列行为：
（一）从事采砂、取土、爆破等危及城市桥梁安全的作业或者活动；
（二）堆放、储存易燃易爆或者其他危险物品；
（三）在桥梁上垂钓、堆放物品以及在桥梁护栏上拴绳挂物等；
（四）其他危及城市桥梁安全的行为。
禁止行为 · 「在城市桥梁安全保护区范围内禁止下列行为：」
-/
def check_764f5b15458f_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_764f5b15458f_54 (x1 x2 x3 x4 : Bool) :
    check_764f5b15458f_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_764f5b15458f_54, and_assoc]
example : (check_764f5b15458f_54 false false false false, check_764f5b15458f_54 false false false true, check_764f5b15458f_54 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第六十条　违反本条例规定，道路建设工程未依法领取施工许可证擅自施工的，由住房和城乡建设主管部门责令停止施工，限期改正，对建设单位处以工程合同价款的百分之一以上百分之二以下的罚款；对施工单位处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_764f5b15458f_60 := inBand 500000 3000000
theorem rule_764f5b15458f_60 (fen : Nat) :
    check_764f5b15458f_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_764f5b15458f_60 499999, check_764f5b15458f_60 500000, check_764f5b15458f_60 3000000, check_764f5b15458f_60 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第六十一条　违反本条例规定，有下列情形之一的，由集中行使城市管理行政处罚权的行政执法机关按照下列规定处罚：
（一）井盖丢失未在六个小时内补齐，检查井破损未在二十四个小时内修复的，责令限期改正，对管护责任单位处以五百元以上一千元以下的罚款。
（二）在城市道路范围内搅拌水泥砂浆及其他拌合物、打砸硬物、排放污染腐蚀物、冲洗车辆的，责令限期改正，并处以二百元以上三千元以下的罚款。
（三）在城市道路范围内从事生产、维修、加工活动的，移动、损毁道路设施的，责令限期改正，并处以五千元以上一万元以下的罚款。
（四）履带车、铁轮车或者超重、超高、超长车通过城市道路未采取安全防护措施的，处以一千元以上五千元以下的罚款。
（五）未经批准占用城市道路的，责令限期自行清除，逾期不清除的，处以五百元以上三千元以下的罚款。
（六）未按照批准的位置、面积、时限占用城市道路的，责令限期改正，并处以五百元以上一千元以下的罚款。
（七）未按照批准的结构、用途占用城市道路的，责令限期改正，并处以五千元以上一万元以下的罚款。
（八）占用城市道路建筑施工未按照规定围挡、对建筑工地周边城市道路和其他公共设施未进行有效防护的，责令限期改正，并处以一千元以上五千元以下的罚款。
（九）建筑工程竣工后，未按照规定清除现场、修复因施工损坏的道路和其他市政公用设施、铺装新建建筑物临街裸露地面的，责令限期改正，并按每平方米一百元以上五百元以下处以罚款。
（十）未经批准挖掘城市道路的，责令限期补办手续，并按照挖掘面积每平方米处以二百元以上五百元以下罚款，最高不得超过二万元。
（十一）紧急抢修城市地下管线未按照规定补办挖掘道路批准手续的，责令限期补办手续，并处以一千元以上三千元以下的罚款。
（十二）未按照批准的位置、面积、时限挖掘城市道路的，责令限期改正，并处以一千元以上三千元以下的罚款。
（十三）挖掘城市道路现场未设封闭围挡设施、安全警示标志和公告牌，挖道施工材料未按照批准位置堆放，弃土清运未日产日清，影响通道畅通的，责令限期改正，并处以一千元以上五千元以下的罚款。
罚款区间 · 「二百元以上三千元以下的罚款」
-/
def check_764f5b15458f_61 := inBand 20000 300000
theorem rule_764f5b15458f_61 (fen : Nat) :
    check_764f5b15458f_61 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_764f5b15458f_61 19999, check_764f5b15458f_61 20000, check_764f5b15458f_61 300000, check_764f5b15458f_61 300001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第六十二条　违反本条例规定，有下列情形之一的，由集中行使城市管理行政处罚权的行政执法机关责令限期改正；逾期未改正的，可以暂扣施工设备和工具，并对挖道单位处以一千元以上五千元以下的罚款：
（一）挖掘城市道路未分段挖掘、分段施工的。
（二）挖掘城市道路未先割后挖的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_764f5b15458f_62 := inBand 100000 500000
theorem rule_764f5b15458f_62 (fen : Nat) :
    check_764f5b15458f_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_764f5b15458f_62 99999, check_764f5b15458f_62 100000, check_764f5b15458f_62 500000, check_764f5b15458f_62 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第六十三条　违反本条例规定，在城市桥梁安全保护区范围内有下列情形之一的，由集中行使城市管理行政处罚权的行政执法机关责令限期改正，并处以一千元以上五千元以下的罚款：
（一）从事采砂、取土、爆破等危及城市桥梁安全的作业或者活动。
（二）堆放、储存易燃易爆或者其他危险物品。
（三）在桥梁上堆放物品以及在桥梁护栏上拴绳挂物等。
（四）其他危及城市桥梁安全的行为。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_764f5b15458f_63 := inBand 100000 500000
theorem rule_764f5b15458f_63 (fen : Nat) :
    check_764f5b15458f_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_764f5b15458f_63 99999, check_764f5b15458f_63 100000, check_764f5b15458f_63 500000, check_764f5b15458f_63 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第六十四条　违反本条例规定，未经批准擅自在城市桥梁及其附属设施上架设管线的，由集中行使城市管理行政处罚权的行政执法机关责令其停止违法行为，并处以五千元以上二万元以下的罚款；造成桥梁设施损坏的，应当依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_764f5b15458f_64 := inBand 500000 2000000
theorem rule_764f5b15458f_64 (fen : Nat) :
    check_764f5b15458f_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_764f5b15458f_64 499999, check_764f5b15458f_64 500000, check_764f5b15458f_64 2000000, check_764f5b15458f_64 2000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文
第七条　城市道路建设、管廊建设、地铁建设等大范围施工作业，建设单位或者管理单位应当科学规划作业时限及作业范围，需要对相关城市道路限制交通的，应当在施工前十五日向市公安交通管理部门提出申请。
施工作业未能在限制交通时限内完成，需要继续限制交通的，建设单位或者管理单位应当在时限届满前及时向市公安交通管理部门提出延长限制交通时限的申请，并向社会公开延期事由。
市公安交通管理部门应当自受理之日起十日内作出是否限制交通或者延长限制交通时限的决定。
市公安交通管理部门发现未经批准擅自占用道路施工的，应当告知道路管理部门依法处理。擅自施工行为影响道路交通安全活动的，市公安机关交通管理部门可以责令停止违法行为，迅速恢复交通。
施工作业结束后，建设单位或者管理单位应当及时清理占用现场，恢复城市道路原状。
日数余量 · 「自受理之日起十日内」
-/
def check_1f4e67c5cacd_7 := remaining .day 10
theorem rule_1f4e67c5cacd_7 (used : Nat) :
    (∃ r : Int, check_1f4e67c5cacd_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1f4e67c5cacd_7 .day 9, check_1f4e67c5cacd_7 .day 10, check_1f4e67c5cacd_7 .day 11, check_1f4e67c5cacd_7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文
第八条　大型群众性活动，大型文化、体育和商贸活动等需要对相关城市道路临时限制交通的，组织单位或者相关部门应当在举办活动前十五日向市公安交通管理部门提出申请。
市公安交通管理部门应当自受理之日起十日内作出是否限制交通的决定。
日数余量 · 「自受理之日起十日内」
-/
def check_1f4e67c5cacd_8 := remaining .day 10
theorem rule_1f4e67c5cacd_8 (used : Nat) :
    (∃ r : Int, check_1f4e67c5cacd_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1f4e67c5cacd_8 .day 9, check_1f4e67c5cacd_8 .day 10, check_1f4e67c5cacd_8 .day 11, check_1f4e67c5cacd_8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文
第五十二条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_a8eb9c3d8121_52 := reached 20251101
theorem rule_a8eb9c3d8121_52 (d : Nat) (h : check_a8eb9c3d8121_52 d) (later : Nat) (le : d ≤ later) :
    check_a8eb9c3d8121_52 later := reached_later h le
example : ¬ check_a8eb9c3d8121_52 20251031 ∧ check_a8eb9c3d8121_52 20251101 := by
  unfold check_a8eb9c3d8121_52 reached
  decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第十条　申请取得客运经营许可的，应当符合国家规定的条件，向市、县（市）交通运输部门提出申请，并提交国家规定的材料。
市、县（市）交通运输部门应当自受理申请之日起十五个工作日内，作出许可或者不予许可决定。准予许可的，应当自作出许可决定之日起三个工作日内，向申请人颁发客运经营许可证件；不予许可的，应当书面通知申请人并说明理由。
客运经营许可有效期限为八年。有效期限届满，需要延续经营的，应当依照《中华人民共和国行政许可法》有关规定办理延续手续。
工作日数余量 · 「自受理申请之日起十五个工作日内」
-/
def check_cde91cab2cd8_10 := remaining .workday 15
theorem rule_cde91cab2cd8_10 (used : Nat) :
    (∃ r : Int, check_cde91cab2cd8_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_cde91cab2cd8_10 .workday 14, check_cde91cab2cd8_10 .workday 15, check_cde91cab2cd8_10 .workday 16, check_cde91cab2cd8_10 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第十一条　申请取得巡游车客运经营许可前，应当取得巡游车车辆经营权。
本条例施行后新增的巡游车车辆经营权，由市、县（市）交通运输部门，采取客运经营服务质量招标投标方式择优配置。
市、县（市）交通运输部门应当自巡游车车辆经营权配置之日起七个工作日内，向中标人发放巡游车车辆经营权证明，并与其签订经营协议。
工作日数余量 · 「自巡游车车辆经营权配置之日起七个工作日内」
-/
def check_cde91cab2cd8_11 := remaining .workday 7
theorem rule_cde91cab2cd8_11 (used : Nat) :
    (∃ r : Int, check_cde91cab2cd8_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_cde91cab2cd8_11 .workday 6, check_cde91cab2cd8_11 .workday 7, check_cde91cab2cd8_11 .workday 8, check_cde91cab2cd8_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第十六条　申请取得车辆道路运输证的巡游车车辆，应当符合下列条件：
（一）符合安全和环保标准，有关参数、性能等要求符合交通运输部门的规定；
（二）符合交通运输部门规定的车型和车体颜色；
（三）喷印或者张贴巡游车企业名称、监督电话、符合规定的租价标签等；
（四）安装符合规定的计程计价设备、具有行驶记录和应急报警功能的智能服务车载设备、标志灯、空车待租标志；
（五）法律、法规规定的其他条件。
全部条件 · 「申请取得车辆道路运输证的巡游车车辆，应当符合下列条件：」
-/
def check_cde91cab2cd8_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_cde91cab2cd8_16 (x1 x2 x3 x4 x5 : Bool) :
    check_cde91cab2cd8_16 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_cde91cab2cd8_16, and_assoc]
example : (check_cde91cab2cd8_16 true true true true true, check_cde91cab2cd8_16 true true true true false, check_cde91cab2cd8_16 false true true true true) =
    (true, false, false) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第十七条　申请取得车辆道路运输证的网约车车辆，应当符合下列条件：
（一）具有本市机动车号牌；
（二）使用性质登记为预约出租客运；
（三）车体采用单一颜色；
（四）安装符合国家标准的嵌入式具有行驶记录功能的车辆卫星定位装置、应急报警装置；
（五）张贴交通运输部门规定的标志、标识；
（六）技术性能符合交通运输部门的规定；
（七）法律、法规规定的其他条件。
全部条件 · 「申请取得车辆道路运输证的网约车车辆，应当符合下列条件：」
-/
def check_cde91cab2cd8_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_cde91cab2cd8_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cde91cab2cd8_17 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_cde91cab2cd8_17, and_assoc]
example : (check_cde91cab2cd8_17 true true true true true true true, check_cde91cab2cd8_17 true true true true true true false, check_cde91cab2cd8_17 false true true true true true true) =
    (true, false, false) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第十九条　市、县（市）交通运输部门应当自受理车辆道路运输证申请之日起七个工作日内完成审核，并对车辆及其相关设备等进行现场核验，为符合规定条件的车辆核发车辆道路运输证。
巡游车车辆道路运输证有效期限应当与车辆经营权期限一致。
网约车车辆道路运输证有效期限，自发证之日起至机动车行驶证初次注册日期满八年之日止。
网约车车辆道路运输证有效期限届满时，退出网约车经营。
工作日数余量 · 「自受理车辆道路运输证申请之日起七个工作日内」
-/
def check_cde91cab2cd8_19 := remaining .workday 7
theorem rule_cde91cab2cd8_19 (used : Nat) :
    (∃ r : Int, check_cde91cab2cd8_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_cde91cab2cd8_19 .workday 6, check_cde91cab2cd8_19 .workday 7, check_cde91cab2cd8_19 .workday 8, check_cde91cab2cd8_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第二十条　有下列情形之一的，由原许可机关注销巡游车车辆道路运输证：
（一）巡游车经营者终止经营；
（二）车辆经营权被依法收回；
（三）车辆退出客运经营；
（四）车辆道路运输证有效期限届满未延续；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，由原许可机关注销巡游车车辆道路运输证：」
-/
def check_cde91cab2cd8_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cde91cab2cd8_20 (x1 x2 x3 x4 x5 : Bool) :
    check_cde91cab2cd8_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cde91cab2cd8_20, and_assoc]
example : (check_cde91cab2cd8_20 false false false false false, check_cde91cab2cd8_20 false false false false true, check_cde91cab2cd8_20 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第二十一条　有下列情形之一的，由原许可机关注销网约车车辆道路运输证：
（一）网约车平台公司终止经营；
（二）车辆退出客运经营；
（三）车辆所有权发生转移；
（四）车辆所有权为个人的，驾驶员从业资格依法被撤销、撤回、注销，或者从业资格证依法被吊销；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，由原许可机关注销网约车车辆道路运输证：」
-/
def check_cde91cab2cd8_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cde91cab2cd8_21 (x1 x2 x3 x4 x5 : Bool) :
    check_cde91cab2cd8_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cde91cab2cd8_21, and_assoc]
example : (check_cde91cab2cd8_21 false false false false false, check_cde91cab2cd8_21 false false false false true, check_cde91cab2cd8_21 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第二十三条　符合下列条件的驾驶员可以向市交通运输部门提出参加驾驶员从业资格考试的申请，并提交相关材料：
（一）取得C1以上机动车驾驶证，并具有三年以上驾驶经历；
（二）年龄不超过六十五周岁；
（三）无交通肇事犯罪、危险驾驶犯罪、暴力犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（四）法律、法规规定的其他条件。
市交通运输部门受理申请后，对符合条件的，应当安排申请人参加驾驶员从业资格考试；对考试成绩合格的，应当自公布考试成绩之日起十日内核发驾驶员从业资格证。
日数余量 · 「自公布考试成绩之日起十日内」
-/
def check_cde91cab2cd8_23 := remaining .day 10
theorem rule_cde91cab2cd8_23 (used : Nat) :
    (∃ r : Int, check_cde91cab2cd8_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cde91cab2cd8_23 .day 9, check_cde91cab2cd8_23 .day 10, check_cde91cab2cd8_23 .day 11, check_cde91cab2cd8_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第四十一条　交通运输部门和巡游车经营企业、网约车平台公司应当建立投诉举报制度，公开投诉举报电话、通信地址和电子邮箱，接受乘客、驾驶员或者经营者投诉和社会监督。
交通运输部门和巡游车经营企业、网约车平台公司应当自受理投诉之日起十日内调查处理完毕，情况复杂的，应当在三十日内处理完毕，并答复投诉人；依法应当由其他部门调查处理的，及时移送有关部门。
交通运输部门可以向巡游车经营者或者网约车平台公司发出调查通知，相关人员应当在规定的期限内到交通运输部门接受调查。
日数余量 · 「自受理投诉之日起十日内」
-/
def check_cde91cab2cd8_41 := remaining .day 10
theorem rule_cde91cab2cd8_41 (used : Nat) :
    (∃ r : Int, check_cde91cab2cd8_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cde91cab2cd8_41 .day 9, check_cde91cab2cd8_41 .day 10, check_cde91cab2cd8_41 .day 11, check_cde91cab2cd8_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第四十四条　经营者和驾驶员有下列情形之一的，市、县（市）交通运输部门可以给予表彰或者奖励：
（一）参与行业文明创建、优质服务活动事迹突出的；
（二）在抢险、救灾等特殊客运任务中做出突出贡献的；
（三）拾金不昧、见义勇为、救死扶伤等事迹突出的；
（四）维护公共利益、社会稳定和参与社会公益活动事迹突出的。
任一情形 · 「经营者和驾驶员有下列情形之一的，市、县（市）交通运输部门可以给予表彰或者奖励：」
-/
def check_cde91cab2cd8_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cde91cab2cd8_44 (x1 x2 x3 x4 : Bool) :
    check_cde91cab2cd8_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cde91cab2cd8_44, and_assoc]
example : (check_cde91cab2cd8_44 false false false false, check_cde91cab2cd8_44 false false false true, check_cde91cab2cd8_44 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第四十六条　违反本条例规定，有下列行为之一的，由交通运输部门责令改正，按照下列规定予以处罚：
（一）未取得巡游车客运经营许可，从事或者变相从事巡游车经营活动，每辆车处以五千元以上二万元以下罚款；
（二）未取得网约车客运经营许可，从事或者变相从事网约车经营活动，予以警告，处以一万元以上三万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由交通运输部门责令改正，按照下列规定予以处罚：」
-/
def check_cde91cab2cd8_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_cde91cab2cd8_46 (x1 x2 : Bool) :
    check_cde91cab2cd8_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_cde91cab2cd8_46]
example : (check_cde91cab2cd8_46 false false, check_cde91cab2cd8_46 false true, check_cde91cab2cd8_46 true false) =
    (false, true, true) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第四十八条　违反本条例规定，巡游车经营者有下列情形之一的，由交通运输部门责令改正，吊销车辆道路运输证：
（一）擅自转让车辆经营权；
（二）以分摊购车款等方式向驾驶员转嫁经营风险；
（三）巡游车驾驶员营运中出现服务质量问题，造成重大负面影响。
任一情形 · 「违反本条例规定，巡游车经营者有下列情形之一的，由交通运输部门责令改正，吊销车辆道路运输证：」
-/
def check_cde91cab2cd8_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cde91cab2cd8_48 (x1 x2 x3 : Bool) :
    check_cde91cab2cd8_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cde91cab2cd8_48, and_assoc]
example : (check_cde91cab2cd8_48 false false false, check_cde91cab2cd8_48 false false true, check_cde91cab2cd8_48 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第五十条　违反本条例规定，巡游车经营企业或者网约车平台公司有下列情形之一的，由交通运输部门责令改正，按照下列规定予以处罚：
（一）未按照规定定期对车辆进行维护、检测，处以一千元以上二千元以下罚款。
（二）未为驾驶员办理从业资格注册，处以二百元以上五百元以下罚款。
（三）将车辆交给未取得从业资格的人员进行营运，处以三千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款。
（四）巡游车经营企业未建立节能环保车辆的安全管理制度和操作规程，配备相应的检测仪器和安全、技术、检修人员，处以二千元以上三千元以下罚款。
（五）巡游车智能服务车载设备发生故障，不能正常使用时，巡游车经营企业未按照规定及时安排维修，处以一百元以上五百元以下罚款。
（六）巡游车经营企业未及时领购和发放巡游客运出租汽车发票、建立发票流向登记簿或者借用、串用发票，处以一千元以上二千元以下罚款。
（七）巡游车经营企业将巡游车交给未办理服务监督卡的人员进行营运，处以一千元以上三千元以下罚款。
（八）巡游车经营企业克扣、截留巡游车驾驶员政策性补贴，处以克扣、截留金额二倍罚款。
（九）网约车平台公司未按照公布的运价规则结算运费，处以一千元以上二千元以下罚款。
（十）网约车平台公司未如实提供网约车发票，处以五十元以上一百元以下罚款。
巡游车个体经营者有本条前款第一项、第三项、第七项、第八项规定情形的，依照本条前款第一项、第三项、第七项、第八项规定处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_cde91cab2cd8_50 := inBand 20000 50000
theorem rule_cde91cab2cd8_50 (fen : Nat) :
    check_cde91cab2cd8_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_cde91cab2cd8_50 19999, check_cde91cab2cd8_50 20000, check_cde91cab2cd8_50 50000, check_cde91cab2cd8_50 50001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第五十一条　违反本条例规定，客运出租汽车驾驶员在营运中有下列情形之一的，由交通运输部门责令改正，按照下列规定予以处罚：
（一）未使用计价器收费，拒绝载客，途中甩客、倒换乘客乘坐的车辆，未经乘客同意绕道行驶或者合载，议价，将巡游车交给未办理服务监督卡的人员驾驶，处以五百元以上一千元以下罚款；
（二）使用未经检定或者检定不合格的计价器，未执行定价标准，破坏、拆卸、改装统一安装的智能服务车载设备，将巡游车交给无从业资格的人员驾驶，处以一千元以上二千元以下罚款；
（三）破坏计价器准确度，处以三千元以上五千元以下罚款；
（四）未如实打印或者按照乘客要求如实给付有效发票，在客流集散地停车待租时未依次候客、载客，服从管理人员指挥，处以二百元以上五百元以下罚款；
（五）转借、串用发票，以自定营运目的地等方式挑选乘客，乘客同意合载时未与乘客协议租价，以叫喊、推拉、举牌、拦截等方式招揽乘客，处以三百元以上五百元以下罚款；
（六）私自在车体外部和车厢内部设置粘贴物，处以五十元以上一百元以下罚款；
（七）未按照网络平台规划路线或者乘客要求的路线行驶，每次违法行为处以五十元以上二百元以下罚款；
（八）网约车驾驶员通过网络平台支付系统以外的方式收费，处以二百元以上五百元以下罚款。
巡游车驾驶员有本条前款第一项至第六项违法行为，情节严重的，交通运输部门应当对其延期注册一至六个月。
网约车驾驶员有本条第一款第七项和第八项违法行为，情节严重的，交通运输部门应当对其延期注册一至六个月。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_cde91cab2cd8_51 := inBand 50000 100000
theorem rule_cde91cab2cd8_51 (fen : Nat) :
    check_cde91cab2cd8_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_cde91cab2cd8_51 49999, check_cde91cab2cd8_51 50000, check_cde91cab2cd8_51 100000, check_cde91cab2cd8_51 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第五十二条　违反本条例规定，巡游车经营企业、网约车平台公司，未按照规定接受交通运输部门对客运出租汽车车辆查验的，或者接到调查通知后，未在规定期限内到交通运输部门接受调查或者答复投诉人的，由交通运输部门责令改正，处以一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_cde91cab2cd8_52 := inBand 100000 200000
theorem rule_cde91cab2cd8_52 (fen : Nat) :
    check_cde91cab2cd8_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_cde91cab2cd8_52 99999, check_cde91cab2cd8_52 100000, check_cde91cab2cd8_52 200000, check_cde91cab2cd8_52 200001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文
第二十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_4e8c88a4fc02_25 := reached 20240101
theorem rule_4e8c88a4fc02_25 (d : Nat) (h : check_4e8c88a4fc02_25 d) (later : Nat) (le : d ≤ later) :
    check_4e8c88a4fc02_25 later := reached_later h le
example : ¬ check_4e8c88a4fc02_25 20231231 ∧ check_4e8c88a4fc02_25 20240101 := by
  unfold check_4e8c88a4fc02_25 reached
  decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文
第八条　建设单位在本市行政区域内进行工程建设，应当依法领取施工许可证。按照国务院规定的权限和程序批准开工报告的建筑工程以及工程投资额在30万元以下或者建筑面积在300平方米以下的小型建筑工程不需领取施工许可证。
应当取得而未依法取得施工许可证的建设工程，建设单位不得开工建设；施工单位不得进行施工。
违反本条二款规定的，责令停止施工，限期改正，对建设单位处以工程合同价款1%以上2%以下的罚款，对直接负责的主管人员和其他直接责任人员处以单位罚款数额5%以上10%以下的罚款；对施工单位处以5000元以上3万元以下的罚款。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def check_8b7cb6ae18ec_8 := inBand 500000 3000000
theorem rule_8b7cb6ae18ec_8 (fen : Nat) :
    check_8b7cb6ae18ec_8 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8b7cb6ae18ec_8 499999, check_8b7cb6ae18ec_8 500000, check_8b7cb6ae18ec_8 3000000, check_8b7cb6ae18ec_8 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文
第十四条　发包单位和承包单位应当在规定时间内，按照招标文件和中标通知书规定的承包范围、工期、质量和价款等实体性内容为依据订立书面合同;不得再行订立背离合同实质性内容的其他协议。
非招标建设工程应当订立书面合同。
发包单位和承包单位应当在合同签订、补充和变更后5日内将合同文本报市或者县（市）建设行政主管部门备案。
违反本条一款规定的，责令改正，可以处以中标项目金额0.5%以上1%以下的罚款。
违反本条三款规定的，责令限期补办备案手续，逾期未补办的，处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_8b7cb6ae18ec_14 := inBand 1000000 3000000
theorem rule_8b7cb6ae18ec_14 (fen : Nat) :
    check_8b7cb6ae18ec_14 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8b7cb6ae18ec_14 999999, check_8b7cb6ae18ec_14 1000000, check_8b7cb6ae18ec_14 3000000, check_8b7cb6ae18ec_14 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文
第二十四条　建筑工程分包，应当依法订立书面分包合同，并由总承包单位在合同签订后7日内向工程所在地的市或者县（市）建设行政主管部门备案。分包合同发生重大变更的，总承包单位应当自变更后7日内将变更协议送原备案机关备案。
总承包单位应当按照合同约定及时结清并支付分包价款，分包工程承包单位应当按照劳动合同约定及时全额兑付劳动者工资。
总承包单位、分包工程承包单位可以就分包合同的履行要求对方提供履约担保或者付款担保。
违反本条一款规定的，责令限期补办备案手续，逾期未补办的，处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_8b7cb6ae18ec_24 := inBand 1000000 3000000
theorem rule_8b7cb6ae18ec_24 (fen : Nat) :
    check_8b7cb6ae18ec_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8b7cb6ae18ec_24 999999, check_8b7cb6ae18ec_24 1000000, check_8b7cb6ae18ec_24 3000000, check_8b7cb6ae18ec_24 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第十一条　房地产经纪机构应当自领取营业执照之日起三十日内，通过房地产经纪网上管理和服务平台办理备案。
本条例实施前已经领取营业执照或者依法已经书面备案的房地产经纪机构，应当按照市住房和城乡建设主管部门规定的期限通过房地产经纪网上管理和服务平台办理备案。
日数余量 · 「自领取营业执照之日起三十日内」
-/
def check_149080b38a14_11 := remaining .day 30
theorem rule_149080b38a14_11 (used : Nat) :
    (∃ r : Int, check_149080b38a14_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_149080b38a14_11 .day 29, check_149080b38a14_11 .day 30, check_149080b38a14_11 .day 31, check_149080b38a14_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第十九条　有下列情形之一，房地产经纪机构应当撤销展示或者发布的房源信息：
（一）委托交易房屋已出售或者出租的；
（二）委托人已取消房屋交易委托的；
（三）超过委托交易期限的。
任一情形 · 「有下列情形之一，房地产经纪机构应当撤销展示或者发布的房源信息：」
-/
def check_149080b38a14_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_149080b38a14_19 (x1 x2 x3 : Bool) :
    check_149080b38a14_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_149080b38a14_19, and_assoc]
example : (check_149080b38a14_19 false false false, check_149080b38a14_19 false false true, check_149080b38a14_19 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第二十八条　房地产经纪机构和房地产经纪从业人员不得有下列行为：
（一）代收或者代保管存量房买卖资金；
（二）代收定金或者评估费；
（三）强制提供代办服务；
（四）捆绑收费或者收取未提供服务的费用；
（五）提供或者与其他机构合作提供首付贷、高评高贷等违法违规的金融产品和服务；
（六）自行或者与他人串通以虚假购房人身份与售房人签订房地产经纪服务合同恶意占用房源；
（七）隐瞒真实的房屋交易信息，低价收进高价卖出房屋赚取差价；
（八）提供或者发布不实房源信息；
（九）租用、借用房地产经纪人或者房地产经纪人协理职业资格证书从事房地产经纪活动；
（十）法律、法规和部门规章禁止的其他行为。
禁止行为 · 「房地产经纪机构和房地产经纪从业人员不得有下列行为：」
-/
def check_149080b38a14_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_149080b38a14_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_149080b38a14_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_149080b38a14_28, and_assoc]
example : (check_149080b38a14_28 false false false false false false false false false false, check_149080b38a14_28 false false false false false false false false false true, check_149080b38a14_28 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第二十九条　房地产经纪机构和房地产经纪从业人员在网络交易平台发布房源信息的，网络交易平台经营者应当通过房地产经纪网上管理和服务平台，核验房源信息发布主体资格和房源必要信息。
房源信息发布人要求撤销所发布的房源信息的，网络交易平台经营者应当在一个工作日内予以撤销。
工作日数余量 · 「一个工作日内」
-/
def check_149080b38a14_29 := remaining .workday 1
theorem rule_149080b38a14_29 (used : Nat) :
    (∃ r : Int, check_149080b38a14_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_149080b38a14_29 .workday 0, check_149080b38a14_29 .workday 1, check_149080b38a14_29 .workday 2, check_149080b38a14_29 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第三十九条　违反本条例规定，房地产经纪机构有下列行为之一的，由住房和城乡建设主管部门予以警告，责令限期改正；逾期未改正的，处二万元以上五万元以下罚款：
（一）未按照规定办理备案的；
（2） 签订的房地产经纪服务合同、存量房买卖合同、房屋租赁合同未进行网签备案的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_149080b38a14_39 := inBand 2000000 5000000
theorem rule_149080b38a14_39 (fen : Nat) :
    check_149080b38a14_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_149080b38a14_39 1999999, check_149080b38a14_39 2000000, check_149080b38a14_39 5000000, check_149080b38a14_39 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第四十条　违反本条例规定，房地产经纪机构有下列行为之一的，由住房和城乡建设主管部门予以警告，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）未在经营场所醒目位置公示相关内容或者公示内容不全的；
（二）未与委托人签订房源核验委托书，或者未进行房源核验的；
（三）未取得委托人书面同意，擅自对外展示或者发布房源信息的；
（四）提供或者发布不实房源信息；
（五）房地产经纪服务合同和存量房买卖合同、房屋租赁合同经合同当事人协商解除，或者经人民法院、仲裁机构生效法律文书确认解除、无效或者撤销，拒不注销合同网签备案的；
（六）房地产经纪从业人员未以执业的房地产经纪机构名义发布房源信息的；
（七）在签订房地产经纪服务合同前，未向委托人书面告知存量房买卖资金监管政策、方式、时间和其他按照国家规定应当告知事项的；
（八）房地产经纪服务合同未由从事该宗业务的一名房地产经纪人或者两名房地产经纪人协理签名的；
（九）租用、借用房地产经纪人或者房地产经纪人协理职业资格证书从事房地产经纪活动的；
（十）未实名登记的房地产经纪从业人员承接房地产经纪业务的。
房地产经纪从业人员有前款第二至第十项规定行为之一的，由住房和城乡建设主管部门予以警告，责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_149080b38a14_40 := inBand 1000000 3000000
theorem rule_149080b38a14_40 (fen : Nat) :
    check_149080b38a14_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_149080b38a14_40 999999, check_149080b38a14_40 1000000, check_149080b38a14_40 3000000, check_149080b38a14_40 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第四十一条　违反本条例规定，有下列行为之一的，由住房和城乡建设主管部门予以警告，责令限期改正，并对房地产经纪机构处二万元以上五万元以下罚款，对房地产经纪从业人员处一万元罚款：
（一）强迫或者变相强迫贷款购房人选择其指定的商业银行办理贷款的；
（二）收取清费押金的；
（三）代收定金或者评估费的；
（四）提供或者与其他机构合作提供首付贷、高评高贷等违法违规的金融产品和服务的；
（五）自行或者与他人串通以虚假购房人身份与售房人签订房地产经纪服务合同恶意占用房源的；
（六）隐瞒真实的房屋交易信息，低价收进高价卖出房屋赚取差价的；
（七）强制提供代办服务的；
（八）捆绑收费或者收取未提供服务的费用的。
任一情形 · 「违反本条例规定，有下列行为之一的，由住房和城乡建设主管部门予以警告，责令限期改正，并对房地产经纪机构处二万元以上五万元以下罚款，对房地产经纪从业人员处一万元罚款：」
-/
def check_149080b38a14_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_149080b38a14_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_149080b38a14_41 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_149080b38a14_41, and_assoc]
example : (check_149080b38a14_41 false false false false false false false false, check_149080b38a14_41 false false false false false false false true, check_149080b38a14_41 true false false false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文
第三十二条　违反本条例第十五条第一款、第二款规定，房屋装饰装修违法变动房屋建筑主体或者承重结构的，由住房和城乡建设主管部门责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5c720787244a_32 := inBand 5000000 10000000
theorem rule_5c720787244a_32 (fen : Nat) :
    check_5c720787244a_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5c720787244a_32 4999999, check_5c720787244a_32 5000000, check_5c720787244a_32 10000000, check_5c720787244a_32 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文
第三十四条　违反本条例第二十一条第二款、第二十三条规定，房屋安全鉴定机构有下列情形的，由住房和城乡建设主管部门按照下列规定予以处罚：
（一）出具虚假鉴定报告，造成严重后果的，处十万元以上二十万元以下罚款；
（二）未将危险房屋鉴定报告报送区县（市）住房和城乡建设主管部门的，责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_5c720787244a_34 := inBand 10000000 20000000
theorem rule_5c720787244a_34 (fen : Nat) :
    check_5c720787244a_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_5c720787244a_34 9999999, check_5c720787244a_34 10000000, check_5c720787244a_34 20000000, check_5c720787244a_34 20000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文
第三十五条　违反本条例第二十四条第二款、第二十八条规定，房屋使用安全责任人对危险房屋未及时采取维修加固、拆除等安全处置措施的，或者在区县（市）人民政府对危险房屋进行改造前未采取必要管护措施的，由住房和城乡建设主管部门责令限期改正；逾期未改正的，对单位处五万元以上十万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5c720787244a_35 := inBand 5000000 10000000
theorem rule_5c720787244a_35 (fen : Nat) :
    check_5c720787244a_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5c720787244a_35 4999999, check_5c720787244a_35 5000000, check_5c720787244a_35 10000000, check_5c720787244a_35 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文
第十五条　在技术交易活动中，禁止下列行为：
（一）非法垄断技术和妨碍技术进步；
（二）侵犯他人专利权、技术秘密以及其他科技成果权；
（三）虚假宣传；
（四）串通投标；
（五）以欺诈、胁迫等手段签订技术合同；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_4bb0702fabce_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4bb0702fabce_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4bb0702fabce_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4bb0702fabce_15, and_assoc]
example : (check_4bb0702fabce_15 false false false false false false, check_4bb0702fabce_15 false false false false false true, check_4bb0702fabce_15 true false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文
第二十六条　技术合同认定登记机构应当在受理认定登记申请之日起30日内完成认定登记事项。符合认定登记条件的，发给技术合同认定登记证明；不符合条件的，不予认定登记并说明理由。
当事人对不予认定登记有异议，可以向市科学技术行政部门申请复核。
日数余量 · 「30日内」
-/
def check_4bb0702fabce_26 := remaining .day 30
theorem rule_4bb0702fabce_26 (used : Nat) :
    (∃ r : Int, check_4bb0702fabce_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4bb0702fabce_26 .day 29, check_4bb0702fabce_26 .day 30, check_4bb0702fabce_26 .day 31, check_4bb0702fabce_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文
第十一条　本规定自2021年1月1日起施行。
施行日 · 「本规定自2021年1月1日起施行。」
-/
def check_f3464ab0702f_11 := reached 20210101
theorem rule_f3464ab0702f_11 (d : Nat) (h : check_f3464ab0702f_11 d) (later : Nat) (le : d ≤ later) :
    check_f3464ab0702f_11 later := reached_later h le
example : ¬ check_f3464ab0702f_11 20201231 ∧ check_f3464ab0702f_11 20210101 := by
  unfold check_f3464ab0702f_11 reached
  decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文
第二十五条　经营性公共停车场的经营者，应当依法办理工商、税务等手续，在取得营业执照之日起十五日内向市公安机关交通管理部门备案，并提交下列材料：
（一）营业执照；
（二）停车场相关图则；
（三）场地产权证明；
（四）竣工验收合格证明。
经营性公共停车场终止营业的，其经营者应当自注销登记之日起十五日内，向市公安机关交通管理部门办理备案手续。
日数余量 · 「自注销登记之日起十五日内」
-/
def check_5bb1250bb6e6_25 := remaining .day 15
theorem rule_5bb1250bb6e6_25 (used : Nat) :
    (∃ r : Int, check_5bb1250bb6e6_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5bb1250bb6e6_25 .day 14, check_5bb1250bb6e6_25 .day 15, check_5bb1250bb6e6_25 .day 16, check_5bb1250bb6e6_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文
第二十六条　免费公共停车场、配建的专用停车场管理者，应当在停车场投入使用之日起十五日内向市公安机关交通管理部门备案，并提交除第二十五条第一款第（一）项以外的有关材料。
日数余量 · 「十五日内」
-/
def check_5bb1250bb6e6_26 := remaining .day 15
theorem rule_5bb1250bb6e6_26 (used : Nat) :
    (∃ r : Int, check_5bb1250bb6e6_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5bb1250bb6e6_26 .day 14, check_5bb1250bb6e6_26 .day 15, check_5bb1250bb6e6_26 .day 16, check_5bb1250bb6e6_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文
第三十六条　市公安机关交通管理部门应当根据道路交通状况、周边停车场增设情况，对道路停车泊位每年至少评估一次，及时调整并向社会公示。
有下列情形之一的，市公安机关交通管理部门应当撤除道路停车泊位：
（一）道路交通状况发生变化，已影响车辆、行人正常通行的；
（二）道路周边的公共停车场已能满足停车需要的；
（三）道路状况发生变化不适合停放车辆的；
（四）在道路改造、维修、挖掘期间的。
任一情形 · 「有下列情形之一的，市公安机关交通管理部门应当撤除道路停车泊位：」
-/
def check_5bb1250bb6e6_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5bb1250bb6e6_36 (x1 x2 x3 x4 : Bool) :
    check_5bb1250bb6e6_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5bb1250bb6e6_36, and_assoc]
example : (check_5bb1250bb6e6_36 false false false false, check_5bb1250bb6e6_36 false false false true, check_5bb1250bb6e6_36 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文
第四十八条　违反本条例有下列情形之一的，由自然资源和规划管理部门按照下列规定处罚：
（一）未按照停车场配建标准配建、增建停车场的，责令限期补建；在规定期限内未补建的，处以应配建停车场建设工程造价五倍以上十倍以下罚款。
（二）停车场未经竣工规划核实或者经核实不符合规划条件，建设单位组织竣工验收或者擅自投入使用的，责令改正，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5bb1250bb6e6_48 := inBand 5000000 10000000
theorem rule_5bb1250bb6e6_48 (fen : Nat) :
    check_5bb1250bb6e6_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5bb1250bb6e6_48 4999999, check_5bb1250bb6e6_48 5000000, check_5bb1250bb6e6_48 10000000, check_5bb1250bb6e6_48 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文
第十条　在松花江新发饮用水水源保护区内，除有关法律法规规定的禁止行为外，还禁止实施下列行为：
（一）堆放化工、危险化学品、矿物油类原料；
（二）破坏或者非抚育和更新性质的采伐水源涵养林、水土保持林以及破坏与水源保护相关的其他植被。
禁止行为 · 「在松花江新发饮用水水源保护区内，除有关法律法规规定的禁止行为外，还禁止实施下列行为：」
-/
def check_56d712278cb2_10 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_56d712278cb2_10 (x1 x2 : Bool) :
    check_56d712278cb2_10 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_56d712278cb2_10]
example : (check_56d712278cb2_10 false false, check_56d712278cb2_10 false true, check_56d712278cb2_10 true false) =
    (false, true, true) := by decide

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文
第十一条　在松花江新发饮用水水源一级保护区内，除有关法律法规规定的禁止行为外，还禁止实施下列行为：
（一）农业种植、经济林种植；
（二）使用化肥；
（三）从事围网养殖、坑塘养殖、肥水养殖；
（四）从事餐饮、露营、野炊、放牧、捕鱼、洗刷物品或者其他可能污染饮用水水体的活动。
禁止行为 · 「在松花江新发饮用水水源一级保护区内，除有关法律法规规定的禁止行为外，还禁止实施下列行为：」
-/
def check_56d712278cb2_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_56d712278cb2_11 (x1 x2 x3 x4 : Bool) :
    check_56d712278cb2_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_56d712278cb2_11, and_assoc]
example : (check_56d712278cb2_11 false false false false, check_56d712278cb2_11 false false false true, check_56d712278cb2_11 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文
第三十一条　违反本条例规定有下列行为之一的，由生态环境主管部门按照下列规定处罚：
（一）擅自拆除、覆盖、移动、改动，或者损坏饮用水水源保护区地理界标、警示标志、隔离防护设施或者监控监测设备的，责令改正，对单位处五千元以上二万元以下的罚款；对个人处一千元以上五千元以下的罚款。
（二）在松花江新发饮用水水源保护区内堆放化工、危险化学品、矿物油类原料的，责令停止违法行为，处二万元以上二十万元以下的罚款。
（三）在松花江新发饮用水水源一级保护区内从事农业种植的，限期改正，对单位处二万元以上十万元以下的罚款；对个人处二千元以上二万元以下的罚款。
（四）在松花江新发饮用水水源一级保护区内从事围网养殖、坑塘养殖、肥水养殖的，责令停止违法行为，处二万元以上十万元以下的罚款。
（五）在松花江新发饮用水水源一级保护区内从事餐饮或者组织进行露营、野炊、放牧、捕鱼、洗刷物品或者其他可能污染饮用水水体的活动的，责令停止违法行为，处二万元以上十万元以下的罚款；个人在水源一级保护区内露营、野炊、放牧、捕鱼、洗刷物品或者从事其他可能污染饮用水水体的活动的，责令停止违法行为，处一百元以上五百元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_56d712278cb2_31 := inBand 500000 2000000
theorem rule_56d712278cb2_31 (fen : Nat) :
    check_56d712278cb2_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_56d712278cb2_31 499999, check_56d712278cb2_31 500000, check_56d712278cb2_31 2000000, check_56d712278cb2_31 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
