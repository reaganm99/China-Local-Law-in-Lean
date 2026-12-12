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

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文
第二十七条　违反本条例第十八条规定，生产经营者未在销售场所显著位置展示追溯码的，由市场监管部门责令限期改正，逾期不改正的，处五百元以上二千元以下罚款；生产经营者未如实提供追溯信息的，由市场监管、农业农村等部门按各自职责责令限期改正，逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_97f0a9cbc776_27 := inBand 50000 200000
theorem rule_97f0a9cbc776_27 (fen : Nat) :
    check_97f0a9cbc776_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_97f0a9cbc776_27 49999, check_97f0a9cbc776_27 50000, check_97f0a9cbc776_27 200000, check_97f0a9cbc776_27 200001) =
    (false, true, true, false) := by decide

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文
第二十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_97f0a9cbc776_28 := reached 20250501
theorem rule_97f0a9cbc776_28 (d : Nat) (h : check_97f0a9cbc776_28 d) (later : Nat) (le : d ≤ later) :
    check_97f0a9cbc776_28 later := reached_later h le
example : ¬ check_97f0a9cbc776_28 20250430 ∧ check_97f0a9cbc776_28 20250501 := by
  unfold check_97f0a9cbc776_28 reached
  decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第十三条　金华双龙风景名胜区内禁止进行下列行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被、地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）在景物或者设施上刻划、涂污；
（四）随意丢弃、倾倒、抛撒、堆放或者焚烧生活垃圾；
（五）倾倒、抛撒或者擅自堆放建筑垃圾；
（六）在明令禁止的区域游泳、游玩、攀爬；
（七）违反规定饲养家畜家禽；
（八）向水体排放污染物；
（九）非法采集野生植物或者破坏其生长环境，违法猎捕野生动物或者破坏其栖息地；
（十）烧荒、野炊，在禁火区内吸烟、生火或者燃香、烧纸、点烛；
（十一）其他破坏风景名胜资源、危害安全的行为。
禁止行为 · 「金华双龙风景名胜区内禁止进行下列行为：」
-/
def check_acbe2022b5f8_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_acbe2022b5f8_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_acbe2022b5f8_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_acbe2022b5f8_13, and_assoc]
example : (check_acbe2022b5f8_13 false false false false false false false false false false false, check_acbe2022b5f8_13 false false false false false false false false false false true, check_acbe2022b5f8_13 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第二十四条　违反本条例第十三条第五项规定，在金华双龙风景名胜区内倾倒、抛撒或者擅自堆放建筑垃圾的，由金华双龙风景名胜区管理机构责令改正，对个人处二百元以上一千元以下罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_acbe2022b5f8_24 := inBand 20000 100000
theorem rule_acbe2022b5f8_24 (fen : Nat) :
    check_acbe2022b5f8_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_acbe2022b5f8_24 19999, check_acbe2022b5f8_24 20000, check_acbe2022b5f8_24 100000, check_acbe2022b5f8_24 100001) =
    (false, true, true, false) := by decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第二十五条　违反本条例第十四条规定，未经审核同意，在金华双龙风景名胜区内举办大型游乐、演艺、游园等活动或者进行空中观光、滑翔、跳伞等活动的，由金华双龙风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_acbe2022b5f8_25 := inBand 5000000 10000000
theorem rule_acbe2022b5f8_25 (fen : Nat) :
    check_acbe2022b5f8_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_acbe2022b5f8_25 4999999, check_acbe2022b5f8_25 5000000, check_acbe2022b5f8_25 10000000, check_acbe2022b5f8_25 10000001) =
    (false, true, true, false) := by decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第二十六条　违反本条例第十七条第二款规定，毁损或者擅自移动、拆除边界标志、安全设施和指示标志、警示标识的，由金华双龙风景名胜区管理机构责令改正，处一百元以上一千元以下罚款；构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定进行处罚。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_acbe2022b5f8_26 := inBand 10000 100000
theorem rule_acbe2022b5f8_26 (fen : Nat) :
    check_acbe2022b5f8_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_acbe2022b5f8_26 9999, check_acbe2022b5f8_26 10000, check_acbe2022b5f8_26 100000, check_acbe2022b5f8_26 100001) =
    (false, true, true, false) := by decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第二十七条　违反本条例第十九条第一款规定，在金华双龙风景名胜区内擅自摆摊设点，或者在指定的地点、区域外揽客、兜售商品或者提供服务的，由金华双龙风景名胜区管理机构责令停止违法行为，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_acbe2022b5f8_27 := inBand 5000 20000
theorem rule_acbe2022b5f8_27 (fen : Nat) :
    check_acbe2022b5f8_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_acbe2022b5f8_27 4999, check_acbe2022b5f8_27 5000, check_acbe2022b5f8_27 20000, check_acbe2022b5f8_27 20001) =
    (false, true, true, false) := by decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第二十八条　违反本条例第二十条第二款规定，擅自进入未开发、未开放区域进行游览活动，或者擅自进行探险、攀岩等影响景区资源安全和人身安全活动的，由金华双龙风景名胜区管理机构责令停止违法行为，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_acbe2022b5f8_28 := inBand 5000 50000
theorem rule_acbe2022b5f8_28 (fen : Nat) :
    check_acbe2022b5f8_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_acbe2022b5f8_28 4999, check_acbe2022b5f8_28 5000, check_acbe2022b5f8_28 50000, check_acbe2022b5f8_28 50001) =
    (false, true, true, false) := by decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第三十条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_acbe2022b5f8_30 := reached 20220601
theorem rule_acbe2022b5f8_30 (d : Nat) (h : check_acbe2022b5f8_30 d) (later : Nat) (le : d ≤ later) :
    check_acbe2022b5f8_30 later := reached_later h le
example : ¬ check_acbe2022b5f8_30 20220531 ∧ check_acbe2022b5f8_30 20220601 := by
  unfold check_acbe2022b5f8_30 reached
  decide

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文
第十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_57f679e08763_18 := reached 20260101
theorem rule_57f679e08763_18 (d : Nat) (h : check_57f679e08763_18 d) (later : Nat) (le : d ≤ later) :
    check_57f679e08763_18 later := reached_later h le
example : ¬ check_57f679e08763_18 20251231 ∧ check_57f679e08763_18 20260101 := by
  unfold check_57f679e08763_18 reached
  decide

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文
第二十八条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_c1dca7bc2f89_28 := reached 20250701
theorem rule_c1dca7bc2f89_28 (d : Nat) (h : check_c1dca7bc2f89_28 d) (later : Nat) (le : d ≤ later) :
    check_c1dca7bc2f89_28 later := reached_later h le
example : ¬ check_c1dca7bc2f89_28 20250630 ∧ check_c1dca7bc2f89_28 20250701 := by
  unfold check_c1dca7bc2f89_28 reached
  decide

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文
第二十二条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等危害传统村落安全、破坏传统格局和历史风貌的行为；
（二）占用或者破坏保护发展规划确定保留的耕地、湿地、林地绿地、河塘水系、路桥涵垣等自然景观、历史环境要素；
（三）修建生产、加工、销售以及储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、商店、仓库等；
（四）其他违反传统村落保护发展规划的行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_caf39de3900f_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_caf39de3900f_22 (x1 x2 x3 x4 : Bool) :
    check_caf39de3900f_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_caf39de3900f_22, and_assoc]
example : (check_caf39de3900f_22 false false false false, check_caf39de3900f_22 false false false true, check_caf39de3900f_22 true false false false) =
    (false, true, true) := by decide

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文
第三十五条　违反本条例第二十三条第一款、第二款规定，在传统村落核心保护范围和建设控制地带内外装修、外装饰和修缮建筑物、构筑物，不符合传统村落保护发展规划要求，并与传统村落整体风貌不相协调的，由县（市、区）传统村落保护主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，对单位并处一万元以上五万元以下罚款，对个人并处一千元以上一万元以下罚款；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_caf39de3900f_35 := inBand 100000 1000000
theorem rule_caf39de3900f_35 (fen : Nat) :
    check_caf39de3900f_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_caf39de3900f_35 99999, check_caf39de3900f_35 100000, check_caf39de3900f_35 1000000, check_caf39de3900f_35 1000001) =
    (false, true, true, false) := by decide

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文
第三十六条　违反本条例第二十八条第一项规定，在传统建筑上刻划、涂污的，由县（市、区）传统村落保护主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处五十元罚款。
违反本条例第二十八条第二项规定，拆卸、转让传统建筑构件的，由县（市、区）传统村落保护主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，对单位并处五千元以上一万元以下罚款，对个人并处一千元以上五千元以下罚款；造成严重后果的，对单位并处一万元以上十万元以下罚款，对个人并处五千元以上五万元以下罚款。
违反本条例第二十八条第三项规定，擅自迁建、拆除传统建筑的，由县（市、区）传统村落保护主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，对单位并处一万元以上五万元以下罚款，对个人并处五千元以上二万元以下罚款；造成严重后果的，对单位并处五万元以上二十万元以下罚款，对个人并处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_caf39de3900f_36 := inBand 500000 1000000
theorem rule_caf39de3900f_36 (fen : Nat) :
    check_caf39de3900f_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_caf39de3900f_36 499999, check_caf39de3900f_36 500000, check_caf39de3900f_36 1000000, check_caf39de3900f_36 1000001) =
    (false, true, true, false) := by decide

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文
第三十七条　市、县（区）人民政府、有关部门、乡（镇）人民政府、街道办事处及其工作人员在传统村落保护中，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）未按照法定程序组织编制或者擅自修改传统村落保护发展规划的；
（二）不依法履行审批职责的；
（三）发现违法行为不依法查处的；
（四）不依法履行监督管理职责的；
（五）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「市、县（区）人民政府、有关部门、乡（镇）人民政府、街道办事处及其工作人员在传统村落保护中，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_caf39de3900f_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_caf39de3900f_37 (x1 x2 x3 x4 x5 : Bool) :
    check_caf39de3900f_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_caf39de3900f_37, and_assoc]
example : (check_caf39de3900f_37 false false false false false, check_caf39de3900f_37 false false false false true, check_caf39de3900f_37 true false false false false) =
    (false, true, true) := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文
第十五条　有下列情形之一的，养犬人应当凭养犬登记证向养犬主管部门办理养犬登记注销手续：
（一）饲养的犬只死亡或者丢失的，应当自犬只死亡或者丢失之日起十五日内办理；
（二）放弃饲养犬只的，应当自送交他人饲养或者自犬只被收容之日起十五日内办理。
犬只免疫有效期届满十五日前，畜牧兽医主管部门应当提醒养犬人及时对饲养的犬只进行狂犬病免疫接种。养犬人未在犬只免疫有效期届满前对犬只进行狂犬病免疫接种的，由养犬主管部门注销养犬登记。
日数余量 · 「自犬只死亡或者丢失之日起十五日内」
-/
def check_4b009fa80391_15 := remaining .day 15
theorem rule_4b009fa80391_15 (used : Nat) :
    (∃ r : Int, check_4b009fa80391_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4b009fa80391_15 .day 14, check_4b009fa80391_15 .day 15, check_4b009fa80391_15 .day 16, check_4b009fa80391_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文
第二十条　对佩戴犬牌的走失犬只，综合行政执法部门应当自犬只被收容之日起三个工作日内通知养犬人认领。养犬人应当自收到通知之日起三个工作日内到综合行政执法部门认领。
流浪犬、被弃养的犬只、因养犬人违反本规定被没收的犬只或者超过期限无人认领的犬只，经检疫合格的，可以由符合本规定第十条规定条件的个人领养。
收容的犬只无人领养的，由综合行政执法部门按照国家、省和本市的有关规定处理。
工作日数余量 · 「自犬只被收容之日起三个工作日内」
-/
def check_4b009fa80391_20 := remaining .workday 3
theorem rule_4b009fa80391_20 (used : Nat) :
    (∃ r : Int, check_4b009fa80391_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4b009fa80391_20 .workday 2, check_4b009fa80391_20 .workday 3, check_4b009fa80391_20 .workday 4, check_4b009fa80391_20 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文
第二十三条　违反本规定第八条第二款规定，养犬人未办理养犬登记的，责令限期改正，对个人养犬的，处五百元以上二千元以下罚款；对单位养犬的，处三千元以上五千元以下罚款。拒不改正的，由养犬主管部门没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4b009fa80391_23 := inBand 50000 200000
theorem rule_4b009fa80391_23 (fen : Nat) :
    check_4b009fa80391_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4b009fa80391_23 49999, check_4b009fa80391_23 50000, check_4b009fa80391_23 200000, check_4b009fa80391_23 200001) =
    (false, true, true, false) := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文
第二十五条　违反本规定第十一条第一款规定，养犬单位未设置安全防护设施或者未安排专人管理的，由养犬主管部门责令限期改正，处三千元以上五千元以下罚款；拒不改正的，没收犬只，吊销养犬登记证、收回犬牌。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_4b009fa80391_25 := inBand 300000 500000
theorem rule_4b009fa80391_25 (fen : Nat) :
    check_4b009fa80391_25 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_4b009fa80391_25 299999, check_4b009fa80391_25 300000, check_4b009fa80391_25 500000, check_4b009fa80391_25 500001) =
    (false, true, true, false) := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文
第二十六条　违反本规定第十六条第一项规定的，由养犬主管部门对养犬人处二十元以上五十元以下罚款。
违反本规定第十六条第二项至第五项规定的，由养犬主管部门对养犬人处二百元以上二千元以下罚款；情节严重的，没收犬只，吊销养犬登记证、收回犬牌，并处二千元以上五千元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_4b009fa80391_26 := inBand 2000 5000
theorem rule_4b009fa80391_26 (fen : Nat) :
    check_4b009fa80391_26 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_4b009fa80391_26 1999, check_4b009fa80391_26 2000, check_4b009fa80391_26 5000, check_4b009fa80391_26 5001) =
    (false, true, true, false) := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文
第二十七条　违反本规定第十七条规定，养犬人携带犬只进入犬只禁入公共场所以及政府具体划定并公布的犬只禁入区域的，由养犬主管部门责令改正，给予警告；警告后仍不改正的，处五百元以上二千元以下罚款；情节严重的，没收犬只，吊销养犬登记证、收回犬牌，并处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4b009fa80391_27 := inBand 50000 200000
theorem rule_4b009fa80391_27 (fen : Nat) :
    check_4b009fa80391_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4b009fa80391_27 49999, check_4b009fa80391_27 50000, check_4b009fa80391_27 200000, check_4b009fa80391_27 200001) =
    (false, true, true, false) := by decide

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文
第十四条　禁止擅自设置车挡、地桩、地锁或者其他障碍物占用公共停车泊位。
违反前款规定的，由公安机关交通管理部门或者综合行政执法部门按照各自职责责令限期改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_51bfe6fd98bd_14 := inBand 50000 500000
theorem rule_51bfe6fd98bd_14 (fen : Nat) :
    check_51bfe6fd98bd_14 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_51bfe6fd98bd_14 49999, check_51bfe6fd98bd_14 50000, check_51bfe6fd98bd_14 500000, check_51bfe6fd98bd_14 500001) =
    (false, true, true, false) := by decide

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文
第十七条　邮箱、报刊亭、公共自行车站点、电话亭、候车亭、垃圾桶、窨井盖、标志标牌、健身器械、花坛（带、台、栏）等公共设施应当保持整洁、完好，出现污损、毁坏的，设置或者管理单位应当及时整修或者拆除。
违反前款规定的，责令限期改正；逾期不改正的，对单位处五百元以上三千元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_51bfe6fd98bd_17 := inBand 50000 300000
theorem rule_51bfe6fd98bd_17 (fen : Nat) :
    check_51bfe6fd98bd_17 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_51bfe6fd98bd_17 49999, check_51bfe6fd98bd_17 50000, check_51bfe6fd98bd_17 300000, check_51bfe6fd98bd_17 300001) =
    (false, true, true, false) := by decide

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文
第二十条　经依法批准临时占用城市道路、广场、体育场等举办商业、公益等活动的，应当按照要求设置临时环境卫生设施。活动结束后应当及时拆除临时设施和清除废弃物，保持周围市容和环境卫生整洁。
违反前款规定的，责令限期改正，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_51bfe6fd98bd_20 := inBand 50000 500000
theorem rule_51bfe6fd98bd_20 (fen : Nat) :
    check_51bfe6fd98bd_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_51bfe6fd98bd_20 49999, check_51bfe6fd98bd_20 50000, check_51bfe6fd98bd_20 500000, check_51bfe6fd98bd_20 500001) =
    (false, true, true, false) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文
第二十九条　有下列情形之一的，有关单位和个人可以先行采取扶正、修剪、移植、砍伐树木或者临时占用城市绿地等措施消除险情，但应当在险情消除后的二个工作日内向城市绿化行政主管部门报告：
（一）因不可抗力造成树木倾倒，危及市政管线、交通设施、电力设施、建（构）筑物安全或者人身财产安全的；
（二）因抢险救灾或者处置突发事件等需要的；
（三）法律、法规规定的其他情形。
砍伐树木或者临时占用城市绿地的，按照规定补办相关手续。
工作日数余量 · 「二个工作日内」
-/
def check_76c62f684cd1_29 := remaining .workday 2
theorem rule_76c62f684cd1_29 (used : Nat) :
    (∃ r : Int, check_76c62f684cd1_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_76c62f684cd1_29 .workday 1, check_76c62f684cd1_29 .workday 2, check_76c62f684cd1_29 .workday 3, check_76c62f684cd1_29 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文
第三十一条　禁止下列损坏城市绿化及其设施的行为：
（一）依树盖房、搭棚；
（二）绿地内行驶停放车辆、野炊烧烤、饲养家禽、放牧；
（三）公园绿地水域内洗衣物和在禁钓区垂钓；
（四）进入设有明示禁入标志的绿地；
（五）破坏草坪、绿篱、花卉、树木；
（六）硬化行道树的树穴（树池）；
（七）绿地内私自搭架或者开垦种植；
（八）损坏城市绿化设施；
（九）其他损坏城市绿化的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_76c62f684cd1_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_76c62f684cd1_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_76c62f684cd1_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_76c62f684cd1_31, and_assoc]
example : (check_76c62f684cd1_31 false false false false false false false false false, check_76c62f684cd1_31 false false false false false false false false true, check_76c62f684cd1_31 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文
第三十五条　违反本条例第十九条第二款规定，建设单位在主体工程建成后的第一个绿化季节内未完成附属绿化工程的，依法由综合行政执法部门责令限期完成，按照未完成的绿地面积处每平方米二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_76c62f684cd1_35 := inBand 20000 100000
theorem rule_76c62f684cd1_35 (fen : Nat) :
    check_76c62f684cd1_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_76c62f684cd1_35 19999, check_76c62f684cd1_35 20000, check_76c62f684cd1_35 100000, check_76c62f684cd1_35 100001) =
    (false, true, true, false) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文
第三十六条　违反本条例第二十二条规定，城市绿化养护管理责任人未履行养护管理义务或者养护管理不当造成绿地严重损害的，依法由综合行政执法部门责令限期改正；逾期不改正的，按照被损害绿地面积，处每平方米五十元以上二百元以下罚款。
违反本条例第二十七条第一款规定，城市绿化养护管理责任人未按照养护技术规范修剪树木影响树木生长或者破坏绿化景观的，依法由综合行政执法部门责令停止违法行为，按照损失评估值赔偿，可以处损失评估值一倍以上三倍以下罚款；造成树木死亡的，依照本条例第三十八条规定予以处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_76c62f684cd1_36 := inBand 5000 20000
theorem rule_76c62f684cd1_36 (fen : Nat) :
    check_76c62f684cd1_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_76c62f684cd1_36 4999, check_76c62f684cd1_36 5000, check_76c62f684cd1_36 20000, check_76c62f684cd1_36 20001) =
    (false, true, true, false) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文
第三十九条　违反本条例第三十一条规定，损坏城市绿化及其设施的，依法由综合行政执法部门责令停止侵害、恢复原状，可以依照下列规定处罚款：
（一）有第一项至第五项、第九项规定行为的，处一百元以上一千元以下罚款；
（二）有第六项、七项规定行为的，处五百元以上五千元以下罚款；
（三）有第八项规定行为的，处重置价一倍以上三倍以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_76c62f684cd1_39 := inBand 10000 100000
theorem rule_76c62f684cd1_39 (fen : Nat) :
    check_76c62f684cd1_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_76c62f684cd1_39 9999, check_76c62f684cd1_39 10000, check_76c62f684cd1_39 100000, check_76c62f684cd1_39 100001) =
    (false, true, true, false) := by decide

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文
第十一条　从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位，应当遵守《中华人民共和国生态环境法典》的规定，并履行下列义务：
（一）在施工现场出口处设置车辆冲洗设施并配套设置排水、泥浆沉淀设施，施工车辆不得带泥上路行驶，施工现场道路以及出口周边五十米以内的道路不得存留建筑垃圾和泥土；
（二）施工现场出入口、主要道路、加工区等采取硬化处理措施，确因生态和耕种等原因不能硬化的，应当采取其他有效措施进行抑尘；
（三）城市建成区建设项目和建筑面积二万平方米以上的非城市建成区建设项目的施工现场出入口，应当安装监控车辆出场冲洗情况及车辆车牌号码视频监控设备。
违反前款第一项至第三项规定之一的，由住房城乡建设、交通运输、水行政等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治，并可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_ff0cf2901f4f_11 := inBand 1000000 10000000
theorem rule_ff0cf2901f4f_11 (fen : Nat) :
    check_ff0cf2901f4f_11 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ff0cf2901f4f_11 999999, check_ff0cf2901f4f_11 1000000, check_ff0cf2901f4f_11 10000000, check_ff0cf2901f4f_11 10000001) =
    (false, true, true, false) := by decide

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文
第十五条　非道路移动机械实施编码登记和环保标牌管理制度，具体办法由市人民政府根据国家有关规定制定并公布。
非道路移动机械的所有人应当按照具体办法规定，向生态环境主管部门报送编码登记信息，悬挂环保标牌。
违反第二款规定，未报送编码登记信息的，由生态环境主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。未悬挂环保标牌作业使用的，由生态环境主管部门责令改正；拒不改正的，处每台非道路移动机械一百元罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_ff0cf2901f4f_15 := inBand 20000 200000
theorem rule_ff0cf2901f4f_15 (fen : Nat) :
    check_ff0cf2901f4f_15 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ff0cf2901f4f_15 19999, check_ff0cf2901f4f_15 20000, check_ff0cf2901f4f_15 200000, check_ff0cf2901f4f_15 200001) =
    (false, true, true, false) := by decide

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文
第二十二条　生态环境主管部门应当会同有关部门，按照有关规定建立健全本行政区域大气环境质量监测网和大气污染源监控网，并监督监测设备正常运行。
占地面积一万平方米以上或者总工期三个月以上的市政基础设施及城市轨道交通工程，应当按照有关规定安装、使用大气污染物排放自动监测设备，与监管部门的监控设备联网，保证监测设备正常运行。
违反本条第二款规定，未按照规定安装、使用大气污染物排放自动监测设备或者未按照规定与监管部门的监控设备联网，并保证监测设备正常运行的，由生态环境、住房城乡建设、交通运输等主管部门按照职责责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_ff0cf2901f4f_22 := inBand 2000000 20000000
theorem rule_ff0cf2901f4f_22 (fen : Nat) :
    check_ff0cf2901f4f_22 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ff0cf2901f4f_22 1999999, check_ff0cf2901f4f_22 2000000, check_ff0cf2901f4f_22 20000000, check_ff0cf2901f4f_22 20000001) =
    (false, true, true, false) := by decide

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文
第二十六条　生态环境主管部门和其他负有大气污染防治监督管理职责的部门及其工作人员，有下列情形之一的，由有权机关依法给予处理：
（一）包庇大气生态环境违法行为的；
（二）未依法实施行政处罚、行政许可的；
（三）对超标排放污染物、采用逃避监管的方式排放污染物、造成大气环境事故等行为，发现或者接到举报未及时查处造成恶劣影响的；
（四）篡改、伪造或者指使篡改、伪造监测数据的；
（五）未及时将涉嫌生态环境犯罪的相关材料移送司法机关和不配合检察机关依法提起公益诉讼的；
（六）其他滥用职权、玩忽职守、徇私舞弊、弄虚作假的行为。
任一情形 · 「生态环境主管部门和其他负有大气污染防治监督管理职责的部门及其工作人员，有下列情形之一的，由有权机关依法给予处理：」
-/
def check_ff0cf2901f4f_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ff0cf2901f4f_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ff0cf2901f4f_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ff0cf2901f4f_26, and_assoc]
example : (check_ff0cf2901f4f_26 false false false false false false, check_ff0cf2901f4f_26 false false false false false true, check_ff0cf2901f4f_26 true false false false false false) =
    (false, true, true) := by decide

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文
第三十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_cf9ac6fcf076_32 := reached 20240501
theorem rule_cf9ac6fcf076_32 (d : Nat) (h : check_cf9ac6fcf076_32 d) (later : Nat) (le : d ≤ later) :
    check_cf9ac6fcf076_32 later := reached_later h le
example : ¬ check_cf9ac6fcf076_32 20240430 ∧ check_cf9ac6fcf076_32 20240501 := by
  unfold check_cf9ac6fcf076_32 reached
  decide

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文
第三十八条　违反本条例第十五条规定，未经批准擅自拆除居家养老服务设施的，由民政部门责令限期改正，恢复原状，已领取补贴资金的责令退还；逾期不改正的，处五万元以上五十万元以下罚款，情节严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1c4d12b4644d_38 := inBand 5000000 50000000
theorem rule_1c4d12b4644d_38 (fen : Nat) :
    check_1c4d12b4644d_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1c4d12b4644d_38 4999999, check_1c4d12b4644d_38 5000000, check_1c4d12b4644d_38 50000000, check_1c4d12b4644d_38 50000001) =
    (false, true, true, false) := by decide

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文
第四十条　市、县（市、区）人民政府及其有关部门和乡（镇）人民政府、街道办事处的工作人员在居家养老服务工作中有下列行为之一的，由有权机关进行处理，对负有责任的主管人员和直接责任人员依法给予处分：
（一）未按照本条例规定履行居家养老服务工作职责的；
（二）侵害老年人合法权益的；
（三）未按照规定处理举报、投诉的；
（四）其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「市、县（市、区）人民政府及其有关部门和乡（镇）人民政府、街道办事处的工作人员在居家养老服务工作中有下列行为之一的，由有权机关进行处理，对负有责任的主管人员和直接责任人员依法给予处分：」
-/
def check_1c4d12b4644d_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c4d12b4644d_40 (x1 x2 x3 x4 : Bool) :
    check_1c4d12b4644d_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c4d12b4644d_40, and_assoc]
example : (check_1c4d12b4644d_40 false false false false, check_1c4d12b4644d_40 false false false true, check_1c4d12b4644d_40 true false false false) =
    (false, true, true) := by decide

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文
第四十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_1c4d12b4644d_42 := reached 20230101
theorem rule_1c4d12b4644d_42 (d : Nat) (h : check_1c4d12b4644d_42 d) (later : Nat) (le : d ≤ later) :
    check_1c4d12b4644d_42 later := reached_later h le
example : ¬ check_1c4d12b4644d_42 20221231 ∧ check_1c4d12b4644d_42 20230101 := by
  unfold check_1c4d12b4644d_42 reached
  decide

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文
第三十三条　违反本条例第十条第三项规定，在公共交通工具、室内公共场所和其他禁止吸烟的公共场所内吸烟的，由卫生主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
前款规定的公共场所的经营管理单位对违反规定的吸烟行为不予劝阻、制止，不及时报告的，由卫生主管部门予以警告，可以处五百元以上五千元以下罚款；其中，互联网上网服务营业场所经营单位对其营业场所内的吸烟行为不予制止的，由公安机关、文化行政部门依照《互联网上网服务营业场所管理条例》的规定予以处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_801df106f9dd_33 := inBand 5000 20000
theorem rule_801df106f9dd_33 (fen : Nat) :
    check_801df106f9dd_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_801df106f9dd_33 4999, check_801df106f9dd_33 5000, check_801df106f9dd_33 20000, check_801df106f9dd_33 20001) =
    (false, true, true, false) := by decide

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文
第三十五条　违反本条例第十二条第七项规定，从建筑物、构筑物内向外抛洒物品的，由综合行政执法部门责令改正，可以处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_801df106f9dd_35 := inBand 5000 20000
theorem rule_801df106f9dd_35 (fen : Nat) :
    check_801df106f9dd_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_801df106f9dd_35 4999, check_801df106f9dd_35 5000, check_801df106f9dd_35 20000, check_801df106f9dd_35 20001) =
    (false, true, true, false) := by decide

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文
第三十五条　违反本条例第二十五条第三款规定，未执行生态补水方案规定的，由水行政主管部门责令限期改正，逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_9e23f9250b2d_35 := inBand 1000000 10000000
theorem rule_9e23f9250b2d_35 (fen : Nat) :
    check_9e23f9250b2d_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9e23f9250b2d_35 999999, check_9e23f9250b2d_35 1000000, check_9e23f9250b2d_35 10000000, check_9e23f9250b2d_35 10000001) =
    (false, true, true, false) := by decide

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文
第三十六条　违反本条例规定，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不符合行政许可条件准予行政许可的；
（二）依法应当公开水环境保护信息而未公开的；
（三）接到对污染水环境行为的举报或者其他部门移送的水环境违法案件，未依法查处或者泄露举报人信息的；
（四）违法实施行政处罚或者违法采取行政强制措施的；
（五）其他不依法履行本条例规定职责的。
任一情形 · 「违反本条例规定，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9e23f9250b2d_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9e23f9250b2d_36 (x1 x2 x3 x4 x5 : Bool) :
    check_9e23f9250b2d_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9e23f9250b2d_36, and_assoc]
example : (check_9e23f9250b2d_36 false false false false false, check_9e23f9250b2d_36 false false false false true, check_9e23f9250b2d_36 true false false false false) =
    (false, true, true) := by decide

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文
第二十三条　违反本条例第十七条第一款规定，损坏或者擅自挖掘、拆除、改动、占用海绵城市设施的，由负责该设施监管的住房城乡建设、交通运输、水利等主管部门按照职责责令限期恢复或者采取其他补救措施；逾期未改正的，处五千元以上五万元以下罚款。
违反本条例第十七条第二款规定，征得同意后拆除、改动、占用海绵城市设施，未及时恢复原海绵城市设施或者未在同一地块、项目内新建原有同类功能的海绵城市设施的，由负责该设施监管的住房城乡建设、交通运输、水利等主管部门按照职责责令限期恢复或者采取其他补救措施；逾期未改正的，处五百元以上五千元以下罚款；情节严重的，处五千元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_bc4afa78558e_23 := inBand 50000 500000
theorem rule_bc4afa78558e_23 (fen : Nat) :
    check_bc4afa78558e_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_bc4afa78558e_23 49999, check_bc4afa78558e_23 50000, check_bc4afa78558e_23 500000, check_bc4afa78558e_23 500001) =
    (false, true, true, false) := by decide

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文
第二十六条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_bc4afa78558e_26 := reached 20240301
theorem rule_bc4afa78558e_26 (d : Nat) (h : check_bc4afa78558e_26 d) (later : Nat) (le : d ≤ later) :
    check_bc4afa78558e_26 later := reached_later h le
example : ¬ check_bc4afa78558e_26 20240229 ∧ check_bc4afa78558e_26 20240301 := by
  unfold check_bc4afa78558e_26 reached
  decide

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文
第十二条　从事火腿生产活动，禁止下列行为：
（一）使用不符合相关原料标准的猪后腿；
（二）超范围、超限量、超保质期使用食品添加剂，或者添加食品添加剂以外的化学物质以及其他可能危害人体健康的物质；
（三）虚假标注原料种类、原料来源、生产工艺，欺骗、误导消费者；
（四）未采用全程控温控湿技术，在每年立冬至次年立春以外时间投料腌制火腿的；
（五）违反法律、法规规定的其他禁止性行为。
禁止行为 · 「从事火腿生产活动，禁止下列行为：」
-/
def check_35b2ebe6b803_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_35b2ebe6b803_12 (x1 x2 x3 x4 x5 : Bool) :
    check_35b2ebe6b803_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_35b2ebe6b803_12, and_assoc]
example : (check_35b2ebe6b803_12 false false false false false, check_35b2ebe6b803_12 false false false false true, check_35b2ebe6b803_12 true false false false false) =
    (false, true, true) := by decide

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文
第三十条　违反本条例第二十四条第二款规定，由市场监督管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_35b2ebe6b803_30 := inBand 100000 1000000
theorem rule_35b2ebe6b803_30 (fen : Nat) :
    check_35b2ebe6b803_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_35b2ebe6b803_30 99999, check_35b2ebe6b803_30 100000, check_35b2ebe6b803_30 1000000, check_35b2ebe6b803_30 1000001) =
    (false, true, true, false) := by decide

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文
第三十一条　违反本条例第二十五条第二款第一项规定，由市场监督管理部门责令改正，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款；有违法所得的，并处没收违法所得。
违反本条例第二十五条第二款第二项规定，由市场监督管理部门责令改正，没收伪造、变造的等级标识以及所使用的工具，处二万元以上十万元以下罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_35b2ebe6b803_31 := inBand 100000 500000
theorem rule_35b2ebe6b803_31 (fen : Nat) :
    check_35b2ebe6b803_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_35b2ebe6b803_31 99999, check_35b2ebe6b803_31 100000, check_35b2ebe6b803_31 500000, check_35b2ebe6b803_31 500001) =
    (false, true, true, false) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第九条　物业服务区域具备《浙江省物业管理条例》规定的首次业主大会会议筹备条件的，建设单位应当在十日内向所在地街道办事处或者乡（镇）人民政府提出筹备首次业主大会会议报告，并报送筹备首次业主大会会议所需的资料。
占业主总人数百分之五以上的业主认为物业服务区域具备《浙江省物业管理条例》规定的首次业主大会会议筹备条件的，可以向街道办事处或者乡（镇）人民政府提出筹备首次业主大会会议报告。
街道办事处或者乡（镇）人民政府会同物业主管部门确认物业服务区域具备《浙江省物业管理条例》规定的首次业主大会会议筹备条件的，应当自收到报告之日起两个月内指导业主成立业主大会筹备组。
业主大会筹备组由业主推举的代表和建设单位、街道办事处或者乡（镇）人民政府、居（村）民委员会的代表组成，成员人数为七至十一人的单数，其中业主所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处或者乡（镇）人民政府代表担任。筹备组成员名单应当自筹备组成立之日起三日内公告。
日数余量 · 「十日内」
-/
def check_9d30557dfcb1_9 := remaining .day 10
theorem rule_9d30557dfcb1_9 (used : Nat) :
    (∃ r : Int, check_9d30557dfcb1_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9d30557dfcb1_9 .day 9, check_9d30557dfcb1_9 .day 10, check_9d30557dfcb1_9 .day 11, check_9d30557dfcb1_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第十九条　业主委员会委员、候补委员具有下列情形之一的，其职务自行终止：
（一）不再是本物业服务区域的业主的；
（二）因疾病或者其他原因不能正常履行职责的；
（三）因犯罪被限制人身自由的；
（四）法律、法规及管理规约规定的其他情形。
在知悉业主委员会委员、候补委员职务自行终止情形后的七日内，业主委员会应当予以公告。
业主委员会不履行前款规定的职责的，由所在地居（村）民委员会督促履行。
日数余量 · 「七日内」
-/
def check_9d30557dfcb1_19 := remaining .day 7
theorem rule_9d30557dfcb1_19 (used : Nat) :
    (∃ r : Int, check_9d30557dfcb1_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_9d30557dfcb1_19 .day 6, check_9d30557dfcb1_19 .day 7, check_9d30557dfcb1_19 .day 8, check_9d30557dfcb1_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第二十四条　物业管理委员会由街道办事处或者乡（镇）人民政府、居（村）民委员会、建设单位各指派一名代表和业主代表组成，委员人数应当为五至十一人的单数，其中业主所占比例不得低于委员会总人数的二分之一。已经成立业主大会的，建设单位可以不再指派人员参加。
物业管理委员会设主任一名，副主任若干名。主任由街道办事处或者乡（镇）人民政府指派的代表担任。街道办事处、乡（镇）人民政府应当自物业管理委员会成立之日起三日内公布其委员名单。
日数余量 · 「自物业管理委员会成立之日起三日内」
-/
def check_9d30557dfcb1_24 := remaining .day 3
theorem rule_9d30557dfcb1_24 (used : Nat) :
    (∃ r : Int, check_9d30557dfcb1_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9d30557dfcb1_24 .day 2, check_9d30557dfcb1_24 .day 3, check_9d30557dfcb1_24 .day 4, check_9d30557dfcb1_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第二十五条　物业管理委员会会议由主任或者由主任委托的副主任召集和主持，三分之一以上委员提出召开物业管理委员会会议的，主任应当组织召开会议。
会议应当有二分之一以上委员且二分之一以上业主代表委员参加，业主代表委员应当本人参加会议。
物业管理委员会按照本条例第二十三条确定的事项应当由三分之二以上委员且三分之二业主代表委员同意。会议结束后三日内，物业管理委员会应当将会议情况以及确定事项公示十个工作日。
日数余量 · 「三日内」
-/
def check_9d30557dfcb1_25 := remaining .day 3
theorem rule_9d30557dfcb1_25 (used : Nat) :
    (∃ r : Int, check_9d30557dfcb1_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9d30557dfcb1_25 .day 2, check_9d30557dfcb1_25 .day 3, check_9d30557dfcb1_25 .day 4, check_9d30557dfcb1_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第二十九条　物业服务人不得有下列行为：
（一）挪用、侵占或者擅自处分业主共用物业及其收益；
（二）采取停止供电、供水、供热、供燃气等方式催交物业费；
（三）泄露业主信息或者将业主信息用于与物业服务无关的活动；
（四）法律、法规禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_9d30557dfcb1_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9d30557dfcb1_29 (x1 x2 x3 x4 : Bool) :
    check_9d30557dfcb1_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9d30557dfcb1_29, and_assoc]
example : (check_9d30557dfcb1_29 false false false false, check_9d30557dfcb1_29 false false false true, check_9d30557dfcb1_29 true false false false) =
    (false, true, true) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第三十四条　物业服务合同终止的，原物业服务人应当在约定期限或者自合同终止之日起十五日内退出物业服务区域，配合新物业服务人做好查验、交接等相关工作，并向业主委员会、决定自行管理的业主或者其指定的人移交下列资料和财物：
（一）建设单位依法移交的物业承接查验资料；
（二）物业管理用房和属于业主共用的场地、设施设备；
（三）物业经营性收益的结余、预收的物业费；
（四）公共水电分摊费用交纳记录，物业共用部分运行、维修、更新、改造和养护的有关资料；
（五）应当移交的其他资料和财物。
交接各方应当对物业服务区域内电梯、消防、技防、道闸系统等共用设施设备的使用维护现状给予确认，因原物业服务人管理、使用不当造成无法正常使用的，应当由其组织修复或者承担相应责任。
所在地县级物业主管部门、居（村）民委员会应当加强对交接工作的监督。
日数余量 · 「自合同终止之日起十五日内」
-/
def check_9d30557dfcb1_34 := remaining .day 15
theorem rule_9d30557dfcb1_34 (used : Nat) :
    (∃ r : Int, check_9d30557dfcb1_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9d30557dfcb1_34 .day 14, check_9d30557dfcb1_34 .day 15, check_9d30557dfcb1_34 .day 16, check_9d30557dfcb1_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第四十二条　共用部位或者共用设施设备发生下列危及房屋安全或者人身财产安全的紧急情况时，物业服务人或者业主委员会、物业管理委员会应当立即组织应急维修：
（一）消防设施发生故障的；
（二）电梯发生故障的；
（三）水泵、水箱（池）发生故障的；
（四）外墙墙面、建筑附属构件有脱落危险的；
（五）屋顶或者外墙渗漏，严重影响房屋使用的；
（六）专用排水设施坍塌、堵塞、爆裂的；
（七）其他紧急情况。
发生前款所列紧急情况，需要立即对共用部位、共用设施设备进行维修或者更新的，物业服务人或者相关业主可以提出建议和维修方案。建议事项和维修方案经所在地的街道办事处、乡（镇）人民政府或者受其委托的居（村）民委员会证明核实，并经业主委员会依法讨论通过后提出申请的，所在地物业主管部门应当在三个工作日内予以拨付物业维修资金。
维修完工后，业主委员会应当组织验收；所在地的街道办事处、乡（镇）人民政府应当及时确认工程完成情况，并将工程完成情况报所在地县（市、区）消防救援、城乡建设等相应主管部门备案，由相应主管部门对维修完成情况进行监督检查。
工作日数余量 · 「三个工作日内」
-/
def check_9d30557dfcb1_42 := remaining .workday 3
theorem rule_9d30557dfcb1_42 (used : Nat) :
    (∃ r : Int, check_9d30557dfcb1_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9d30557dfcb1_42 .workday 2, check_9d30557dfcb1_42 .workday 3, check_9d30557dfcb1_42 .workday 4, check_9d30557dfcb1_42 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第四十四条　违反本条例第十二条第一款规定，建设单位未按照要求承担首次业主大会会议筹备经费的，由物业主管部门责令限期改正；逾期不改正的，予以通报批评，并可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9d30557dfcb1_44 := inBand 1000000 5000000
theorem rule_9d30557dfcb1_44 (fen : Nat) :
    check_9d30557dfcb1_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9d30557dfcb1_44 999999, check_9d30557dfcb1_44 1000000, check_9d30557dfcb1_44 5000000, check_9d30557dfcb1_44 5000001) =
    (false, true, true, false) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第四十五条　违反本条例第十八条第一项至第六项规定，业主委员会委员、候补委员实施相关禁止性行为的，由物业主管部门责令改正，处一千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9d30557dfcb1_45 := inBand 100000 1000000
theorem rule_9d30557dfcb1_45 (fen : Nat) :
    check_9d30557dfcb1_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9d30557dfcb1_45 99999, check_9d30557dfcb1_45 100000, check_9d30557dfcb1_45 1000000, check_9d30557dfcb1_45 1000001) =
    (false, true, true, false) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第四十六条　违反本条例第二十六条第一款规定，建设单位未按照要求配置物业管理用房的，由物业主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_9d30557dfcb1_46 := inBand 10000000 50000000
theorem rule_9d30557dfcb1_46 (fen : Nat) :
    check_9d30557dfcb1_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_9d30557dfcb1_46 9999999, check_9d30557dfcb1_46 10000000, check_9d30557dfcb1_46 50000000, check_9d30557dfcb1_46 50000001) =
    (false, true, true, false) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第四十七条　违反本条例第二十九条第一项规定，物业服务人挪用、侵占或者擅自处分业主共用物业收益的，由物业主管部门处五万元以上二十万元以下罚款。
违反本条例第二十九条第二项规定，物业服务人采取停止供电、供水、供热、供燃气等方式催交物业费的，由物业主管部门责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_9d30557dfcb1_47 := inBand 5000000 20000000
theorem rule_9d30557dfcb1_47 (fen : Nat) :
    check_9d30557dfcb1_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9d30557dfcb1_47 4999999, check_9d30557dfcb1_47 5000000, check_9d30557dfcb1_47 20000000, check_9d30557dfcb1_47 20000001) =
    (false, true, true, false) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第四十八条　违反本条例第三十条第一项至第三项规定，物业服务人未按照要求公开或者更新有关信息的，由物业主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9d30557dfcb1_48 := inBand 500000 3000000
theorem rule_9d30557dfcb1_48 (fen : Nat) :
    check_9d30557dfcb1_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9d30557dfcb1_48 499999, check_9d30557dfcb1_48 500000, check_9d30557dfcb1_48 3000000, check_9d30557dfcb1_48 3000001) =
    (false, true, true, false) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第四十九条　违反本条例第三十四条第一款规定，物业服务人不按照要求退出物业服务区域或者移交有关资料和财物的，由物业主管部门责令限期改正；逾期不改正的，予以通报批评，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9d30557dfcb1_49 := inBand 1000000 10000000
theorem rule_9d30557dfcb1_49 (fen : Nat) :
    check_9d30557dfcb1_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9d30557dfcb1_49 999999, check_9d30557dfcb1_49 1000000, check_9d30557dfcb1_49 10000000, check_9d30557dfcb1_49 10000001) =
    (false, true, true, false) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第十六条　乘客应当按照电梯安全注意事项和警示标识正确、文明使用电梯，不得有下列行为：
（一）使用明示处于禁止使用状态下的电梯；
（二）采用非安全手段开启电梯层门、轿厢门；
（三）在电梯内嬉戏、打闹、蹦跳或者在运行的自动扶梯、自动人行道上逆行以及在其出入口滞留；
（四）破坏电梯安全警示标识、视频监控设施、报警装置、电梯专用操作按钮、电梯零部件等设施；
（五）其他危及人身安全或者影响电梯安全运行的行为。
禁止行为 · 「乘客应当按照电梯安全注意事项和警示标识正确、文明使用电梯，不得有下列行为：」
-/
def check_d935fa7b2b65_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d935fa7b2b65_16 (x1 x2 x3 x4 x5 : Bool) :
    check_d935fa7b2b65_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d935fa7b2b65_16, and_assoc]
example : (check_d935fa7b2b65_16 false false false false false, check_d935fa7b2b65_16 false false false false true, check_d935fa7b2b65_16 true false false false false) =
    (false, true, true) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第二十五条　违反本条例第九条第一款规定，制造单位未向特种设备安全监督管理部门开放相关装置接口的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_d935fa7b2b65_25 := inBand 500000 3000000
theorem rule_d935fa7b2b65_25 (fen : Nat) :
    check_d935fa7b2b65_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_d935fa7b2b65_25 499999, check_d935fa7b2b65_25 500000, check_d935fa7b2b65_25 3000000, check_d935fa7b2b65_25 3000001) =
    (false, true, true, false) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第二十七条　违反本条例第十三条第一款第七项规定，电梯管理责任人对停用电梯未按规定设置停用标识或者未采取安全防护措施的，由特种设备安全监督管理部门责令限期改正，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
违反本条例第十三条第一款第一项、第三项、第四项、第八项和第九项的规定，电梯管理责任人未履行相关义务的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_d935fa7b2b65_27 := inBand 3000000 10000000
theorem rule_d935fa7b2b65_27 (fen : Nat) :
    check_d935fa7b2b65_27 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_d935fa7b2b65_27 2999999, check_d935fa7b2b65_27 3000000, check_d935fa7b2b65_27 10000000, check_d935fa7b2b65_27 10000001) =
    (false, true, true, false) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第二十八条　违反本条例第十七条第一款第一项规定，电梯维护保养单位未履行相关义务的，由特种设备安全监督管理部门处一万元以上十万元以下罚款。
违反本条例第十七条第一款第二项、第四项、第五项、第八项规定，电梯维护保养单位未履行相关义务的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d935fa7b2b65_28 := inBand 1000000 10000000
theorem rule_d935fa7b2b65_28 (fen : Nat) :
    check_d935fa7b2b65_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d935fa7b2b65_28 999999, check_d935fa7b2b65_28 1000000, check_d935fa7b2b65_28 10000000, check_d935fa7b2b65_28 10000001) =
    (false, true, true, false) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第三十条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_d935fa7b2b65_30 := reached 20180101
theorem rule_d935fa7b2b65_30 (d : Nat) (h : check_d935fa7b2b65_30 d) (later : Nat) (le : d ≤ later) :
    check_d935fa7b2b65_30 later := reached_later h le
example : ¬ check_d935fa7b2b65_30 20171231 ∧ check_d935fa7b2b65_30 20180101 := by
  unfold check_d935fa7b2b65_30 reached
  decide

/- 《金华市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
原文
第十二条　违反本规定第三条第一款、第二款和第四条规定，在禁止燃放烟花爆竹的区域、地点内燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b039450a4050_12 := inBand 10000 50000
theorem rule_b039450a4050_12 (fen : Nat) :
    check_b039450a4050_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b039450a4050_12 9999, check_b039450a4050_12 10000, check_b039450a4050_12 50000, check_b039450a4050_12 50001) =
    (false, true, true, false) := by decide

/- 《金华市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
原文
第十四条　违反本规定第十条规定，未履行书面告知义务发生燃放烟花爆竹行为的，由公安机关予以警告，可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b039450a4050_14 := inBand 10000 50000
theorem rule_b039450a4050_14 (fen : Nat) :
    check_b039450a4050_14 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b039450a4050_14 9999, check_b039450a4050_14 10000, check_b039450a4050_14 50000, check_b039450a4050_14 50001) =
    (false, true, true, false) := by decide

/- 《金华市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
原文
第十五条　负有禁止销售、燃放烟花爆竹管理职责的单位及其工作人员，有下列行为之一的，由有权机关按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）不履行禁止销售燃放烟花爆竹管理职责的；
（二）不受理、不及时核查处理举报的；
（三）未依法查处违法销售燃放烟花爆竹行为的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「负有禁止销售、燃放烟花爆竹管理职责的单位及其工作人员，有下列行为之一的，由有权机关按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_b039450a4050_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b039450a4050_15 (x1 x2 x3 x4 : Bool) :
    check_b039450a4050_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b039450a4050_15, and_assoc]
example : (check_b039450a4050_15 false false false false, check_b039450a4050_15 false false false true, check_b039450a4050_15 true false false false) =
    (false, true, true) := by decide

/- 《金华市租赁厂房消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
原文
第十二条　本规定自2025年1月19日起施行。
施行日 · 「本规定自2025年1月19日起施行。」
-/
def check_742a06ddc224_12 := reached 20250119
theorem rule_742a06ddc224_12 (d : Nat) (h : check_742a06ddc224_12 d) (later : Nat) (le : d ≤ later) :
    check_742a06ddc224_12 later := reached_later h le
example : ¬ check_742a06ddc224_12 20250118 ∧ check_742a06ddc224_12 20250119 := by
  unfold check_742a06ddc224_12 reached
  decide

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文
第二十七条　违反本条例规定，有下列行为之一的，由文化和旅游主管部门责令改正，给予警告；拒不改正或者造成严重后果的，对单位处二千元以上二万元以下罚款，对个人处二百元以上二千元以下罚款：
（一）涂污、破坏、损毁、侵占红色资源的；
（二）歪曲、丑化、亵渎、否定红色资源的；
（三）擅自设置、移动、涂污、篡改、损毁保护标识的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c75a32c3a4b7_27 := inBand 200000 2000000
theorem rule_c75a32c3a4b7_27 (fen : Nat) :
    check_c75a32c3a4b7_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c75a32c3a4b7_27 199999, check_c75a32c3a4b7_27 200000, check_c75a32c3a4b7_27 2000000, check_c75a32c3a4b7_27 2000001) =
    (false, true, true, false) := by decide

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文
第二十八条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_c75a32c3a4b7_28 := reached 20230701
theorem rule_c75a32c3a4b7_28 (d : Nat) (h : check_c75a32c3a4b7_28 d) (later : Nat) (le : d ≤ later) :
    check_c75a32c3a4b7_28 later := reached_later h le
example : ¬ check_c75a32c3a4b7_28 20230630 ∧ check_c75a32c3a4b7_28 20230701 := by
  unfold check_c75a32c3a4b7_28 reached
  decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文
第三十三条　禁止下列危害或者可能危害轨道交通设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、管线、护栏护网、护坡、排水沟等设施；
（二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等系统；
（三）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（四）损坏、移动、遮盖安全标志、监测设备以及安全防护设施；
（五）其他危害或者可能危害轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列危害或者可能危害轨道交通设施设备安全的行为：」
-/
def check_f0df844969d1_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f0df844969d1_33 (x1 x2 x3 x4 x5 : Bool) :
    check_f0df844969d1_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f0df844969d1_33, and_assoc]
example : (check_f0df844969d1_33 false false false false false, check_f0df844969d1_33 false false false false true, check_f0df844969d1_33 true false false false false) =
    (false, true, true) := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文
第三十四条　禁止下列危害或者可能危害轨道交通运营安全的行为：
（一）拦截列车、阻断运输；
（二）故意阻碍车门、站台门开启或者关闭，强行上下车；
（三）擅自进入驾驶室、隧道、轨道或者其他禁入区域；
（四）攀爬、翻越或者钻越围墙、护栏、护网、闸机、列车、站台门等；
（五）擅自操作有警示标志的按钮、开关等装置，非紧急状态下动用应急或者安全装置；
（六）在轨道交通车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（七）在轨道上放置、丢弃障碍物，向轨道、列车、通风亭（井）、接触轨（网）等轨道交通设施设备投掷物品；
（八）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（九）在地面或者高架线路两侧各一百米范围内升放风筝、孔明灯、气球等低空飘浮物体和无人机、航空模型等低空飞行器；
（十）在车站、列车车厢、通风亭（井）等轨道交通设施内吸烟、用火；
（十一）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（十二）其他危害或者可能危害轨道交通运营安全的行为。
禁止行为 · 「禁止下列危害或者可能危害轨道交通运营安全的行为：」
-/
def check_f0df844969d1_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_f0df844969d1_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_f0df844969d1_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_f0df844969d1_34, and_assoc]
example : (check_f0df844969d1_34 false false false false false false false false false false false false, check_f0df844969d1_34 false false false false false false false false false false false true, check_f0df844969d1_34 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文
第四十一条　轨道交通运营单位违反本条例规定，有下列行为之一的，由市交通运输主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款：
（一）违反第十一条规定，运行图未报市交通运输主管部门备案的；
（二）违反第十三条第二项至第十项规定，未履行为乘客提供良好乘车环境的相关义务的；
（三）违反第十四条规定，未按照要求向乘客提供运营服务和安全应急等信息的；
（四）违反第十八条第一款规定，未在车站醒目位置公示禁止、限制携带的物品目录的；
（五）违反第二十一条规定，未公开投诉、建议受理方式或者未按照规定处理乘客投诉的；
（六）违反第三十九条第三款规定，采取封站、暂停运营措施未向市交通运输主管部门报告的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_f0df844969d1_41 := inBand 200000 1000000
theorem rule_f0df844969d1_41 (fen : Nat) :
    check_f0df844969d1_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f0df844969d1_41 199999, check_f0df844969d1_41 200000, check_f0df844969d1_41 1000000, check_f0df844969d1_41 1000001) =
    (false, true, true, false) := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文
第四十二条　违反本条例第十九条第五项、第六项规定的，由轨道交通运营单位进行劝阻和制止；拒不改正的，由交通运输主管部门处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_f0df844969d1_42 := inBand 2000 20000
theorem rule_f0df844969d1_42 (fen : Nat) :
    check_f0df844969d1_42 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_f0df844969d1_42 1999, check_f0df844969d1_42 2000, check_f0df844969d1_42 20000, check_f0df844969d1_42 20001) =
    (false, true, true, false) := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文
第四十三条　建设（作业）单位或者个人在轨道交通安全保护区内从事施工（作业）活动，违反本条例规定，有下列情形之一的，由交通运输部门按照职责责令改正，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款；情节严重的，对个人处五千元以上二万元以下罚款，对单位处五万元以上二十万元以下罚款：
（一）违反第三十条规定，依法不需要办理许可的施工（作业）活动未在施工（作业）前就轨道交通安全防护方案征得轨道交通运营单位同意的；
（二）违反第三十一条第二款规定，未按照轨道交通安全防护方案施工（作业）的，或者未按照规定对施工（作业）影响区域进行动态安全监测的；
（三）违反第三十一条第三款规定，施工（作业）过程中出现危及或者可能危及轨道交通安全的情形，未立即停止施工（作业），采取措施消除妨害的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f0df844969d1_43 := inBand 100000 500000
theorem rule_f0df844969d1_43 (fen : Nat) :
    check_f0df844969d1_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f0df844969d1_43 99999, check_f0df844969d1_43 100000, check_f0df844969d1_43 500000, check_f0df844969d1_43 500001) =
    (false, true, true, false) := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文
第四十七条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_f0df844969d1_47 := reached 20211001
theorem rule_f0df844969d1_47 (d : Nat) (h : check_f0df844969d1_47 d) (later : Nat) (le : d ≤ later) :
    check_f0df844969d1_47 later := reached_later h le
example : ¬ check_f0df844969d1_47 20210930 ∧ check_f0df844969d1_47 20211001 := by
  unfold check_f0df844969d1_47 reached
  decide

end LocalLaw.Supplement
