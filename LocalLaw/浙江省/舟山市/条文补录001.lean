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

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第十五条　犬龄满三个月后十五日内或者狂犬病免疫有效期届满前三十日内，养犬人应当携带犬只到农业农村行政主管部门确定的狂犬病免疫点接种狂犬病疫苗，并领取狂犬病免疫证明。
日数余量 · 「十五日内」
-/
def check_771c48d5516c_15 := remaining .day 15
theorem rule_771c48d5516c_15 (used : Nat) :
    (∃ r : Int, check_771c48d5516c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_771c48d5516c_15 .day 14, check_771c48d5516c_15 .day 15, check_771c48d5516c_15 .day 16, check_771c48d5516c_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第十九条　携带未在本市登记的犬只进入本市重点管理区的，应当符合本条例第十二条规定，并持有效的狂犬病免疫证明。
犬只逗留时间超过三个月的，养犬人应当自进入本市重点管理区之日起十五日内按照本条例规定办理犬只准养登记。
日数余量 · 「自进入本市重点管理区之日起十五日内」
-/
def check_771c48d5516c_19 := remaining .day 15
theorem rule_771c48d5516c_19 (used : Nat) :
    (∃ r : Int, check_771c48d5516c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_771c48d5516c_19 .day 14, check_771c48d5516c_19 .day 15, check_771c48d5516c_19 .day 16, check_771c48d5516c_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第二十条　养犬准养登记证、犬牌、犬只电子身份标识毁损或者灭失的，养犬人应当及时申请补发或者重新植入。
具有下列情形之一的，养犬人应当申请办理犬只准养登记变更或者注销手续：
（一）养犬人地址、联系方式等信息变更的，应当自变更之日起十五日内办理变更手续；
（二）放弃所饲养犬只的，应当将犬只送交犬只收容场所并办理注销手续；
（三）饲养的犬只死亡、失踪或者转让的，应当自犬只死亡、失踪或者转让之日起十五日内办理注销手续。
犬只被没收的，公安机关应当及时注销犬只准养登记。
日数余量 · 「自变更之日起十五日内」
-/
def check_771c48d5516c_20 := remaining .day 15
theorem rule_771c48d5516c_20 (used : Nat) :
    (∃ r : Int, check_771c48d5516c_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_771c48d5516c_20 .day 14, check_771c48d5516c_20 .day 15, check_771c48d5516c_20 .day 16, check_771c48d5516c_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第三十八条　违反本条例第十四条第二款规定，养犬单位未设置安全防护设施或者未安排专人管理的，由公安机关责令限期改正，处一千元以上三千元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_771c48d5516c_38 := inBand 100000 300000
theorem rule_771c48d5516c_38 (fen : Nat) :
    check_771c48d5516c_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_771c48d5516c_38 99999, check_771c48d5516c_38 100000, check_771c48d5516c_38 300000, check_771c48d5516c_38 300001) =
    (false, true, true, false) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第四十条　违反本条例第二十二条第一款、第三十二条第四项规定，养犬人或者从事犬只经营活动的单位和个人未能制止犬吠等干扰他人正常生活的，由公安机关给予警告；警告后仍未改正的，处二百元以上五百元以下罚款。
违反本条例第二十二条第二款规定，养犬人或者从事犬只经营的单位和个人虐待、遗弃犬只的，由综合行政执法部门责令改正，处五百元以上二千元以下罚款；单位和个人组织、参与“斗犬”等可能伤害犬只活动的，由公安机关处五百元以上二千元以下罚款，并可以没收犬只，对养犬人两年内不予办理犬只准养登记。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_771c48d5516c_40 := inBand 20000 50000
theorem rule_771c48d5516c_40 (fen : Nat) :
    check_771c48d5516c_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_771c48d5516c_40 19999, check_771c48d5516c_40 20000, check_771c48d5516c_40 50000, check_771c48d5516c_40 50001) =
    (false, true, true, false) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第四十二条　违反本条例第二十四条规定，携带犬只外出，有下列情形之一的，由综合行政执法部门责令改正，处五十元以上五百元以下罚款：
（一）未给犬只佩戴犬牌的；
（二）未由完全民事行为能力人束两米以内的牵引带牵领或者装入犬笼、犬袋的；
（三）在人多拥挤场合未采取有效措施控制犬只的；
（四）未避让老年人、残疾人、孕妇和儿童的；
（五）携带犬只乘坐电梯未采取有效措施防止犬只伤人的；
（六）携带犬只乘坐出租汽车、进入候船室、乘坐客运船舶未遵守规定的；
（七）携带犬只进入河道等水体的。
违反本条例第二十四条第一款第八项规定，未即时清除犬只在户外排泄的粪便的，由综合行政执法部门责令改正，处二十元以上五十元以下罚款。
违反本条例第二十四条第二款、第三款规定，未按照要求携带大型犬只外出或者携带单位饲养的犬只外出未将其装入犬笼、犬袋的，由综合行政执法部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_771c48d5516c_42 := inBand 5000 50000
theorem rule_771c48d5516c_42 (fen : Nat) :
    check_771c48d5516c_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_771c48d5516c_42 4999, check_771c48d5516c_42 5000, check_771c48d5516c_42 50000, check_771c48d5516c_42 50001) =
    (false, true, true, false) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第四十三条　违反本条例第二十五条规定，携带犬只进入禁止进入的场所的，由综合行政执法部门责令改正，给予警告；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_771c48d5516c_43 := inBand 20000 50000
theorem rule_771c48d5516c_43 (fen : Nat) :
    check_771c48d5516c_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_771c48d5516c_43 19999, check_771c48d5516c_43 20000, check_771c48d5516c_43 50000, check_771c48d5516c_43 50001) =
    (false, true, true, false) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第四十四条　违反本条例第二十七条第一款规定，养犬人不立即将被伤害人送至医疗机构诊治的，由公安机关没收犬只，对养犬个人处二百元以上五百元以下罚款，对养犬单位处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_771c48d5516c_44 := inBand 20000 50000
theorem rule_771c48d5516c_44 (fen : Nat) :
    check_771c48d5516c_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_771c48d5516c_44 19999, check_771c48d5516c_44 20000, check_771c48d5516c_44 50000, check_771c48d5516c_44 50001) =
    (false, true, true, false) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第四十五条　违反本条例第三十二条第一款第二项规定，从事犬只经营活动的单位和个人除犬只免疫、诊疗、训练、配种和交易需要外，擅自将犬只带出经营场所的，由综合行政执法部门责令改正，处五百元以上一千元以下罚款。
违反本条例第三十二条第一款第五项规定，未按照要求建立并保存病死犬只处理台账和记录的，由农业农村行政主管部门责令限期改正，处一千元以上二千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_771c48d5516c_45 := inBand 50000 100000
theorem rule_771c48d5516c_45 (fen : Nat) :
    check_771c48d5516c_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_771c48d5516c_45 49999, check_771c48d5516c_45 50000, check_771c48d5516c_45 100000, check_771c48d5516c_45 100001) =
    (false, true, true, false) := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文
第十三条　在保护区内禁止实施下列行为：
（一）炸鱼、毒鱼、电鱼；
（二）使用供氧器具、智能潜水器具等辅助工具进行贝藻类潜水捕捞；
（三）狩猎，采拾鸟卵；
（四）直接向海域排放污染物；
（五）擅自移动、污损或者破坏界标、标牌和其他有关设施；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在保护区内禁止实施下列行为：」
-/
def check_8ea69aa23dd1_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8ea69aa23dd1_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8ea69aa23dd1_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8ea69aa23dd1_13, and_assoc]
example : (check_8ea69aa23dd1_13 false false false false false false, check_8ea69aa23dd1_13 false false false false false true, check_8ea69aa23dd1_13 true false false false false false) =
    (false, true, true) := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文
第三十八条　违反本条例第十三条第二项规定，使用供氧器具、智能潜水器具等辅助工具进行贝藻类潜水捕捞的，由保护区所在地县(区)渔业主管部门没收渔获物、辅助工具，并处五千元以上五万元以下的罚款;有违法所得的，没收违法所得。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_8ea69aa23dd1_38 := inBand 500000 5000000
theorem rule_8ea69aa23dd1_38 (fen : Nat) :
    check_8ea69aa23dd1_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8ea69aa23dd1_38 499999, check_8ea69aa23dd1_38 500000, check_8ea69aa23dd1_38 5000000, check_8ea69aa23dd1_38 5000001) =
    (false, true, true, false) := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文
第四十条　违反本条例第二十九条规定，由保护区所在地县(区)渔业主管部门按照下列规定予以处罚:
(一)未取得捕捞许可证捕捞贝藻类的，没收渔获物、捕捞工具和违法所得，并处五千元以上五万元以下的罚款;
(二)未按照捕捞许可证载明的种类、数量、可捕标准、方法、工具、区域和期限等要求捕捞贝藻类的，没收渔获物、捕捞工具和违法所得，可以并处三千元以上三万元以下的罚款;情节严重的，可以吊销捕捞许可证。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_8ea69aa23dd1_40 := inBand 500000 5000000
theorem rule_8ea69aa23dd1_40 (fen : Nat) :
    check_8ea69aa23dd1_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8ea69aa23dd1_40 499999, check_8ea69aa23dd1_40 500000, check_8ea69aa23dd1_40 5000000, check_8ea69aa23dd1_40 5000001) =
    (false, true, true, false) := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文
第四十一条　违反本条例第三十一条规定，由保护区所在地县(区)渔业主管部门按照下列规定予以处罚:
(一)未取得海钓许可证在保护区从事海钓活动的，没收渔获物、海钓工具和违法所得，并处二千元以上二万元以下的罚款;
(二)未经登记取得统一标识的船舶在保护区从事海钓活动的,没收渔获物、海钓工具和违法所得，并处五千元以上五万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8ea69aa23dd1_41 := inBand 200000 2000000
theorem rule_8ea69aa23dd1_41 (fen : Nat) :
    check_8ea69aa23dd1_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8ea69aa23dd1_41 199999, check_8ea69aa23dd1_41 200000, check_8ea69aa23dd1_41 2000000, check_8ea69aa23dd1_41 2000001) =
    (false, true, true, false) := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文
第四十三条　市及保护区所在地县（区）海洋行政主管部门、渔业行政主管部门、保护区管理机构和其他有关主管部门及其工作人员有下列情形之一的，由相关机关对直接负责的主管人员和其他直接责任人员依法予以处分：
（一）包庇造成保护区生态环境、海洋资源破坏行为的；
（二）未依法实施行政处罚、行政许可的；
（三）未按照本条例规定履行保护区管理职能的；
（四）有其他滥用职权、玩忽职守、徇私舞弊、弄虚作假行为的。
任一情形 · 「市及保护区所在地县（区）海洋行政主管部门、渔业行政主管部门、保护区管理机构和其他有关主管部门及其工作人员有下列情形之一的，由相关机关对直接负责的主管人员和其他直接责任人员依法予以处分：」
-/
def check_8ea69aa23dd1_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8ea69aa23dd1_43 (x1 x2 x3 x4 : Bool) :
    check_8ea69aa23dd1_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8ea69aa23dd1_43, and_assoc]
example : (check_8ea69aa23dd1_43 false false false false, check_8ea69aa23dd1_43 false false false true, check_8ea69aa23dd1_43 true false false false) =
    (false, true, true) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第三十条　因抢险救灾、突发事件处置等紧急情况需要，有关单位和个人根据险情可以先行处置，对树木（不含古树名木）进行砍伐或者临时占用公共绿地。在险情解除后两个工作日内应当向城市绿化行政主管部门补办相关手续。
工作日数余量 · 「两个工作日内」
-/
def check_c4dc3e24eb88_30 := remaining .workday 2
theorem rule_c4dc3e24eb88_30 (used : Nat) :
    (∃ r : Int, check_c4dc3e24eb88_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_c4dc3e24eb88_30 .workday 1, check_c4dc3e24eb88_30 .workday 2, check_c4dc3e24eb88_30 .workday 3, check_c4dc3e24eb88_30 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第三十二条　禁止下列损坏城市绿化及绿化设施的行为：
（一）以采摘、攀折、钉拴、刻划、缠绕等方式损坏绿化植物；
（二）进入设有明示禁止标志的绿地；
（三）在绿地内堆物、停车、摆摊设点、生火烧烤、采石取土、开垦种植、私搭乱建；
（四）往绿地内倾倒污水、垃圾和其他废弃物；
（五）在公园绿地水域内洗车、洗衣物；
（六）在设有明示禁止标志的绿地水域内游泳、垂钓；
（七）损坏树木支架、围栏、标牌、给排水设施等绿化设施；
（八）其他损坏城市绿化及绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及绿化设施的行为：」
-/
def check_c4dc3e24eb88_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c4dc3e24eb88_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c4dc3e24eb88_32 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c4dc3e24eb88_32, and_assoc]
example : (check_c4dc3e24eb88_32 false false false false false false false false, check_c4dc3e24eb88_32 false false false false false false false true, check_c4dc3e24eb88_32 true false false false false false false false) =
    (false, true, true) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第三十六条　违反本条例第二十二条规定，建设单位未进行绿化工程公示或者公示内容不完整的，由城市绿化行政主管部门责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c4dc3e24eb88_36 := inBand 50000 500000
theorem rule_c4dc3e24eb88_36 (fen : Nat) :
    check_c4dc3e24eb88_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c4dc3e24eb88_36 49999, check_c4dc3e24eb88_36 50000, check_c4dc3e24eb88_36 500000, check_c4dc3e24eb88_36 500001) =
    (false, true, true, false) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第三十七条　违反本条例第二十四条规定，养护管理责任人养护管理不当的，由城市绿化行政主管部门责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c4dc3e24eb88_37 := inBand 50000 500000
theorem rule_c4dc3e24eb88_37 (fen : Nat) :
    check_c4dc3e24eb88_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c4dc3e24eb88_37 49999, check_c4dc3e24eb88_37 50000, check_c4dc3e24eb88_37 500000, check_c4dc3e24eb88_37 500001) =
    (false, true, true, false) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第三十九条　违反本条例第二十七条规定，擅自占用公园绿地的，或者将公园绿地的管理用房和配套设施挪作他用的，由城市绿化行政主管部门责令限期改正，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c4dc3e24eb88_39 := inBand 50000 500000
theorem rule_c4dc3e24eb88_39 (fen : Nat) :
    check_c4dc3e24eb88_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c4dc3e24eb88_39 49999, check_c4dc3e24eb88_39 50000, check_c4dc3e24eb88_39 500000, check_c4dc3e24eb88_39 500001) =
    (false, true, true, false) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第四十一条　违反本条例第三十二条规定，损坏城市绿化及绿化设施的，由城市绿化行政主管部门责令停止违法行为、限期恢复原状，可以处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_c4dc3e24eb88_41 := inBand 10000 100000
theorem rule_c4dc3e24eb88_41 (fen : Nat) :
    check_c4dc3e24eb88_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_c4dc3e24eb88_41 9999, check_c4dc3e24eb88_41 10000, check_c4dc3e24eb88_41 100000, check_c4dc3e24eb88_41 100001) =
    (false, true, true, false) := by decide

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文
第二十三条　市、县（区）交通运输主管部门应当建立健全投诉举报受理制度，公开投诉举报方式，及时受理投诉举报，并在受理之日起五个工作日内作出答复和处理；情况复杂的，经负责人批准，可以延长至二十日。
工作日数余量 · 「五个工作日内」
-/
def check_f6201bbfb285_23 := remaining .workday 5
theorem rule_f6201bbfb285_23 (used : Nat) :
    (∃ r : Int, check_f6201bbfb285_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f6201bbfb285_23 .workday 4, check_f6201bbfb285_23 .workday 5, check_f6201bbfb285_23 .workday 6, check_f6201bbfb285_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文
第二十八条　网约车车辆所有人违反本条例第十一条、第十七条规定，未按照规定安装车载卫星定位终端设备，或者未保持设备正常使用的，由交通运输主管部门责令改正，处五百元以上三千元以下罚款；情节严重的，并处暂扣十五日以下车辆营运证；情节特别严重的，由原许可机关并处吊销车辆营运证。
网约车车辆上喷刷巡游车外观，使用顶灯、计价器、营运状态标志等巡游车专用标识的，由交通运输主管部门责令改正；拒不改正的，没收非法专用标识，每辆车处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_f6201bbfb285_28 := inBand 50000 300000
theorem rule_f6201bbfb285_28 (fen : Nat) :
    check_f6201bbfb285_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_f6201bbfb285_28 49999, check_f6201bbfb285_28 50000, check_f6201bbfb285_28 300000, check_f6201bbfb285_28 300001) =
    (false, true, true, false) := by decide

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文
第三十条　出租汽车驾驶员违反本条例第十八条规定，有下列情形之一的，由交通运输主管部门责令改正，处二百元以上五百元以下罚款；情节严重的，并处暂扣十五日以下从业资格证；情节特别严重的，由原许可机关并处吊销从业资格证：
（一）接受电话召车任务或者网络预约后，无正当理由未按照承诺提供预约服务的；
（二）未按照规定使用出租汽车专用设备的；
（三）拒不接受检查、调查的。
出租汽车驾驶员侮辱或者殴打乘客、执法人员、公共场所管理人员，受到行政拘留处罚或者被追究刑事责任的，由原许可机关吊销其从业资格证。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_f6201bbfb285_30 := inBand 20000 50000
theorem rule_f6201bbfb285_30 (fen : Nat) :
    check_f6201bbfb285_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_f6201bbfb285_30 19999, check_f6201bbfb285_30 20000, check_f6201bbfb285_30 50000, check_f6201bbfb285_30 50001) =
    (false, true, true, false) := by decide

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文
第三十二条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_f6201bbfb285_32 := reached 20260601
theorem rule_f6201bbfb285_32 (d : Nat) (h : check_f6201bbfb285_32 d) (later : Nat) (le : d ≤ later) :
    check_f6201bbfb285_32 later := reached_later h le
example : ¬ check_f6201bbfb285_32 20260531 ∧ check_f6201bbfb285_32 20260601 := by
  unfold check_f6201bbfb285_32 reached
  decide

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文
第四十九条　违反本条例第十六条规定,擅自改变居家养老服务用房用途的,由自然资源和规划部门责令限期改正,没收违法所得,对个人处二千元以上二万元以下罚款,对单位处一万元以上十万元以下罚款。
擅自拆除居家养老服务用房的,由民政部门责令限期改正;逾期不改正的,处五万元以上五十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_85b183fcd6e9_49 := inBand 200000 2000000
theorem rule_85b183fcd6e9_49 (fen : Nat) :
    check_85b183fcd6e9_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_85b183fcd6e9_49 199999, check_85b183fcd6e9_49 200000, check_85b183fcd6e9_49 2000000, check_85b183fcd6e9_49 2000001) =
    (false, true, true, false) := by decide

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文
第五十三条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_85b183fcd6e9_53 := reached 20220101
theorem rule_85b183fcd6e9_53 (d : Nat) (h : check_85b183fcd6e9_53 d) (later : Nat) (le : d ≤ later) :
    check_85b183fcd6e9_53 later := reached_later h le
example : ¬ check_85b183fcd6e9_53 20211231 ∧ check_85b183fcd6e9_53 20220101 := by
  unfold check_85b183fcd6e9_53 reached
  decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第十七条　城市管理行政主管部门应当自受理大型户外广告设施设置许可申请之日起十五个工作日内作出准予许可或者不予许可的决定。在期限内不能作出决定的，经本行政机关负责人批准，可以延长十个工作日，并应当将延长期限的理由告知申请人。
城乡规划等相关部门应当在相应期限内作出许可或者不予许可的决定，并由城市管理行政主管部门统一送达。
工作日数余量 · 「自受理大型户外广告设施设置许可申请之日起十五个工作日内」
-/
def check_ac2e5769b9c7_17 := remaining .workday 15
theorem rule_ac2e5769b9c7_17 (used : Nat) :
    (∃ r : Int, check_ac2e5769b9c7_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ac2e5769b9c7_17 .workday 14, check_ac2e5769b9c7_17 .workday 15, check_ac2e5769b9c7_17 .workday 16, check_ac2e5769b9c7_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第十八条　举办文化、旅游、体育、公益活动或者商品交易会、展销会、开业庆典等活动需要设置临时性大型户外广告设施的，设置人应当在活动举办前向城市管理行政主管部门提出申请，并提交下列材料：
（一）临时性户外广告设置申请表；
（二）营业执照或者其他主体资格证明文件；
（三）临时性大型户外广告设置的区域、位置、形式、期限等书面说明；
（四）设施制作说明和安全措施方案。
城市管理行政主管部门应当在受理申请后将相关材料转交城乡规划等相关部门审核，并在受理之日起五个工作日内作出准予许可或者不予许可的决定。
工作日数余量 · 「五个工作日内」
-/
def check_ac2e5769b9c7_18 := remaining .workday 5
theorem rule_ac2e5769b9c7_18 (used : Nat) :
    (∃ r : Int, check_ac2e5769b9c7_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ac2e5769b9c7_18 .workday 4, check_ac2e5769b9c7_18 .workday 5, check_ac2e5769b9c7_18 .workday 6, check_ac2e5769b9c7_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第二十一条　设置非大型户外广告设施、招牌的，应当在设置之日起十个工作日内向城市管理行政主管部门办理备案手续，并提交下列材料：
（一）设置备案表；
（二）营业执照或者其他主体资格证明文件；
（三）载体权属证明、载体的所有权人或者管理人书面同意证明；
（四）设置位置示意图及效果图；
（五）设施建造、制作说明和安全措施方案。
工作日数余量 · 「十个工作日内」
-/
def check_ac2e5769b9c7_21 := remaining .workday 10
theorem rule_ac2e5769b9c7_21 (used : Nat) :
    (∃ r : Int, check_ac2e5769b9c7_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ac2e5769b9c7_21 .workday 9, check_ac2e5769b9c7_21 .workday 10, check_ac2e5769b9c7_21 .workday 11, check_ac2e5769b9c7_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第二十二条　利用户外广告设施和其他载体设置户外广告的，应当在设置之日起十个工作日内，将设置后的整体效果图报送城市管理行政主管部门备案。
利用其他载体设置户外广告的，还应当提交载体权属证明、载体的所有权人或者管理人书面同意证明。
工作日数余量 · 「十个工作日内」
-/
def check_ac2e5769b9c7_22 := remaining .workday 10
theorem rule_ac2e5769b9c7_22 (used : Nat) :
    (∃ r : Int, check_ac2e5769b9c7_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ac2e5769b9c7_22 .workday 9, check_ac2e5769b9c7_22 .workday 10, check_ac2e5769b9c7_22 .workday 11, check_ac2e5769b9c7_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第二十六条　户外广告和招牌设置人应当对其设置的户外广告设施、招牌承担安全管理责任，定期进行安全检测或者检查。遇台风、大风、暴雨（雪）等灾害性天气的，设置人应当及时采取可靠的安全防范措施。
大型户外广告设施设置满十二个月的，应当由具有检测能力的单位每年进行不少于一次的安全检测。单体面积超过三十平方米的大型户外广告设施设置人应当在完成安全检测后五个工作日内向作出准予许可决定的城市管理行政主管部门提交安全检测报告。
对安全检测或者检查不合格的户外广告设施和招牌，设置人应当立即整修或者拆除。
工作日数余量 · 「五个工作日内」
-/
def check_ac2e5769b9c7_26 := remaining .workday 5
theorem rule_ac2e5769b9c7_26 (used : Nat) :
    (∃ r : Int, check_ac2e5769b9c7_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ac2e5769b9c7_26 .workday 4, check_ac2e5769b9c7_26 .workday 5, check_ac2e5769b9c7_26 .workday 6, check_ac2e5769b9c7_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第三十二条　违反本条例第十六条、第二十条规定，未经城市管理行政主管部门同意擅自设置或者变更许可内容设置大型户外广告设施的，由综合行政执法部门责令限期整改或者拆除。对擅自设置大型户外广告设施的，处一万元以上五万元以下罚款；对擅自变更许可内容的，可以处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ac2e5769b9c7_32 := inBand 1000000 5000000
theorem rule_ac2e5769b9c7_32 (fen : Nat) :
    check_ac2e5769b9c7_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ac2e5769b9c7_32 999999, check_ac2e5769b9c7_32 1000000, check_ac2e5769b9c7_32 5000000, check_ac2e5769b9c7_32 5000001) =
    (false, true, true, false) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第三十三条　违反本条例第十八条、第二十条规定，未经城市管理行政主管部门同意擅自设置或者变更许可内容设置临时性大型户外广告设施的，由综合行政执法部门责令限期整改或者拆除。对擅自设置临时性大型户外广告设施的，处五千元以上二万元以下罚款；对擅自变更许可内容的，可以处一千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ac2e5769b9c7_33 := inBand 500000 2000000
theorem rule_ac2e5769b9c7_33 (fen : Nat) :
    check_ac2e5769b9c7_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ac2e5769b9c7_33 499999, check_ac2e5769b9c7_33 500000, check_ac2e5769b9c7_33 2000000, check_ac2e5769b9c7_33 2000001) =
    (false, true, true, false) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第三十四条　违反本条例第二十一条、第二十二条规定，设置非大型户外广告设施和招牌、利用户外广告设施和其他载体设置户外广告未按规定备案的，由综合行政执法部门责令限期备案；逾期未备案的，处三百元以上一千元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_ac2e5769b9c7_34 := inBand 30000 100000
theorem rule_ac2e5769b9c7_34 (fen : Nat) :
    check_ac2e5769b9c7_34 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_ac2e5769b9c7_34 29999, check_ac2e5769b9c7_34 30000, check_ac2e5769b9c7_34 100000, check_ac2e5769b9c7_34 100001) =
    (false, true, true, false) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第三十五条　违反本条例第二十三条规定，设置非大型户外广告设施和招牌未按要求及时完成整改的，由综合行政执法部门责令限期拆除。对设置非大型户外广告设施的，处一千元以上一万元以下罚款；对设置招牌的，处二百元以上二千元以下罚款。
利用户外广告设施和其他载体设置户外广告未按要求及时完成整改的，由综合行政执法部门责令限期改正，处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_ac2e5769b9c7_35 := inBand 20000 200000
theorem rule_ac2e5769b9c7_35 (fen : Nat) :
    check_ac2e5769b9c7_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ac2e5769b9c7_35 19999, check_ac2e5769b9c7_35 20000, check_ac2e5769b9c7_35 200000, check_ac2e5769b9c7_35 200001) =
    (false, true, true, false) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第三十七条　违反本条例第二十七条规定，未在规定时间内自行拆除并将载体恢复原状的，由综合行政执法部门责令改正；逾期未改正的，对设置人处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_ac2e5769b9c7_37 := inBand 100000 500000
theorem rule_ac2e5769b9c7_37 (fen : Nat) :
    check_ac2e5769b9c7_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ac2e5769b9c7_37 99999, check_ac2e5769b9c7_37 100000, check_ac2e5769b9c7_37 500000, check_ac2e5769b9c7_37 500001) =
    (false, true, true, false) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第三十八条　违反本条例第二十八条规定，未在规定时间内自行拆除招牌并将载体恢复原状的，由综合行政执法部门责令限期改正；逾期未改正的，对设置人处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_ac2e5769b9c7_38 := inBand 20000 200000
theorem rule_ac2e5769b9c7_38 (fen : Nat) :
    check_ac2e5769b9c7_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ac2e5769b9c7_38 19999, check_ac2e5769b9c7_38 20000, check_ac2e5769b9c7_38 200000, check_ac2e5769b9c7_38 200001) =
    (false, true, true, false) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第三十九条　城市管理行政主管部门和其他行政主管部门及其工作人员在户外广告和招牌设置管理中有下列情形之一的，对直接负责的主管人员和其他人员，由所在单位、上级主管部门或者有关机关依法处理：
（一）未按照规定实施行政许可的；
（二）未依法履行监督管理职责的；
（三）未依法处理举报、投诉的；
（四）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「城市管理行政主管部门和其他行政主管部门及其工作人员在户外广告和招牌设置管理中有下列情形之一的，对直接负责的主管人员和其他人员，由所在单位、上级主管部门或者有关机关依法处理：」
-/
def check_ac2e5769b9c7_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ac2e5769b9c7_39 (x1 x2 x3 x4 : Bool) :
    check_ac2e5769b9c7_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ac2e5769b9c7_39, and_assoc]
example : (check_ac2e5769b9c7_39 false false false false, check_ac2e5769b9c7_39 false false false true, check_ac2e5769b9c7_39 true false false false) =
    (false, true, true) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第四十一条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_ac2e5769b9c7_41 := reached 20190501
theorem rule_ac2e5769b9c7_41 (d : Nat) (h : check_ac2e5769b9c7_41 d) (later : Nat) (le : d ≤ later) :
    check_ac2e5769b9c7_41 later := reached_later h le
example : ¬ check_ac2e5769b9c7_41 20190430 ∧ check_ac2e5769b9c7_41 20190501 := by
  unfold check_ac2e5769b9c7_41 reached
  decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第三十三条　违反本条例第九条第一项规定，在建筑物、构筑物、电杆、树木或者其他设施上任意刻画、涂写和张贴、挂置宣传物品，由综合行政执法部门责令限期清除；逾期不清除的，处五十元以上三百元以下罚款。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_93f0a4f444e3_33 := inBand 5000 30000
theorem rule_93f0a4f444e3_33 (fen : Nat) :
    check_93f0a4f444e3_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_93f0a4f444e3_33 4999, check_93f0a4f444e3_33 5000, check_93f0a4f444e3_33 30000, check_93f0a4f444e3_33 30001) =
    (false, true, true, false) := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第三十五条　违反本条例第九条第五项规定，在市、县（区）人民政府公告确定的水库、山塘、景观河道内洗涤、游泳、捕（钓）鱼的，由综合行政执法部门责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_93f0a4f444e3_35 := inBand 5000 20000
theorem rule_93f0a4f444e3_35 (fen : Nat) :
    check_93f0a4f444e3_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_93f0a4f444e3_35 4999, check_93f0a4f444e3_35 5000, check_93f0a4f444e3_35 20000, check_93f0a4f444e3_35 20001) =
    (false, true, true, false) := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第三十六条　违反本条例第十条第一项规定，在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放、悬挂危及安全的物品的，由综合行政执法部门责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_93f0a4f444e3_36 := inBand 5000 50000
theorem rule_93f0a4f444e3_36 (fen : Nat) :
    check_93f0a4f444e3_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_93f0a4f444e3_36 4999, check_93f0a4f444e3_36 5000, check_93f0a4f444e3_36 50000, check_93f0a4f444e3_36 50001) =
    (false, true, true, false) := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第三十七条　违反本条例第十条第五项规定，携犬只出户时不牵领或者由无民事行为能力人牵领的，由综合行政执法部门责令改正，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_93f0a4f444e3_37 := inBand 5000 50000
theorem rule_93f0a4f444e3_37 (fen : Nat) :
    check_93f0a4f444e3_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_93f0a4f444e3_37 4999, check_93f0a4f444e3_37 5000, check_93f0a4f444e3_37 50000, check_93f0a4f444e3_37 50001) =
    (false, true, true, false) := by decide

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文
第三十九条　违反本条例第二十三条规定,未经风景区管理机构审核,在风景区内进行第一项至第四项活动之一的,由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施,没收违法所得,并处五万元以上十万元以下罚款;情节严重的,并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c9b5e131215f_39 := inBand 5000000 10000000
theorem rule_c9b5e131215f_39 (fen : Nat) :
    check_c9b5e131215f_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c9b5e131215f_39 4999999, check_c9b5e131215f_39 5000000, check_c9b5e131215f_39 10000000, check_c9b5e131215f_39 10000001) =
    (false, true, true, false) := by decide

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文
第四十条　违反本条例第三十五条第三项规定,以化缘、开光、套红绳、烧高香等方式诱导、胁迫旅游者施舍的,由风景区管理机构责令停止违法行为,没收违法所得和非法财物,并处一千元以上一万元以下罚款。有违反治安管理行为的,依法给予治安管理处罚。
违反本条例第三十五条第六项规定,在明令禁止的区域放生、钓鱼、洗涤、游泳、游玩、攀爬、摄影、摄像的,由风景区管理机构责令停止违法行为,可以处五十元以上二百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c9b5e131215f_40 := inBand 100000 1000000
theorem rule_c9b5e131215f_40 (fen : Nat) :
    check_c9b5e131215f_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c9b5e131215f_40 99999, check_c9b5e131215f_40 100000, check_c9b5e131215f_40 1000000, check_c9b5e131215f_40 1000001) =
    (false, true, true, false) := by decide

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文
第十七条　有关国家机关及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违法对海岛民宿进行检查、收费或者处罚；
（二）违法增设开办海岛民宿限制性条件；
（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有关国家机关及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_2c5f88ec1d8a_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2c5f88ec1d8a_17 (x1 x2 x3 : Bool) :
    check_2c5f88ec1d8a_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2c5f88ec1d8a_17, and_assoc]
example : (check_2c5f88ec1d8a_17 false false false, check_2c5f88ec1d8a_17 false false true, check_2c5f88ec1d8a_17 true false false) =
    (false, true, true) := by decide

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文
第三十六条　违反本条例第二十一条第一款规定，从事船舶污染物接收服务的单位未依法备案的，由港口行政主管部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_490b523c692c_36 := inBand 1000000 3000000
theorem rule_490b523c692c_36 (fen : Nat) :
    check_490b523c692c_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_490b523c692c_36 999999, check_490b523c692c_36 1000000, check_490b523c692c_36 3000000, check_490b523c692c_36 3000001) =
    (false, true, true, false) := by decide

/- 《舟山市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
原文
第十六条　婚庆、殡葬服务提供者违反本规定第十二条第一款规定提供燃放服务，或者为非法燃放烟花爆竹提供协助或者便利的，由公安机关给予警告或者通报批评，并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_e0cfd87f881b_16 := inBand 20000 100000
theorem rule_e0cfd87f881b_16 (fen : Nat) :
    check_e0cfd87f881b_16 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e0cfd87f881b_16 19999, check_e0cfd87f881b_16 20000, check_e0cfd87f881b_16 100000, check_e0cfd87f881b_16 100001) =
    (false, true, true, false) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第十六条　业主大会筹备组应当做好以下工作：
（一）确认业主身份、业主人数及其所有的专有部分建筑面积；
（二）确定首次业主大会会议召开的时间、地点、形式、内容及会议表决规则；
（三）制定业主委员会候选人产生办法、业主委员会选举办法，确定业主委员会委员候选人名单；
（四）拟订业主大会议事规则、管理规约、本物业管理区域内建筑物及其附属设施的维修资金使用管理办法等草案；
（五）制定筹备经费开支预算方案；
（六）召开首次业主大会会议的其他准备工作。
前款所列内容应当在首次业主大会会议召开十五日前以书面形式在物业管理区域内显著位置公告。业主对公告内容有异议的，筹备组应当记录并作出答复。
筹备组应当自成立之日起九十日内完成筹备工作，组织召开首次业主大会会议。业主大会成立后，筹备组自动解散。
日数余量 · 「自成立之日起九十日内」
-/
def check_74c4a0b62f43_16 := remaining .day 90
theorem rule_74c4a0b62f43_16 (used : Nat) :
    (∃ r : Int, check_74c4a0b62f43_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_74c4a0b62f43_16 .day 89, check_74c4a0b62f43_16 .day 90, check_74c4a0b62f43_16 .day 91, check_74c4a0b62f43_16 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第二十四条　业主委员会会议应当有半数以上委员出席，并制作会议记录，出席会议的委员应当在会议记录上签名。
业主委员会作出的决定应当经全体委员半数以上签名同意，并自作出决定之日起三日内在物业管理区域内显著位置公告。未按规定公告的，由街道办事处、乡（镇）人民政府责令限期改正。
业主委员会委员不得委托代理人参加会议。
业主委员会超越职权、滥用职权作出的决定造成损失的，签名同意该决定的委员须承担与其过错相应的责任。
日数余量 · 「自作出决定之日起三日内」
-/
def check_74c4a0b62f43_24 := remaining .day 3
theorem rule_74c4a0b62f43_24 (used : Nat) :
    (∃ r : Int, check_74c4a0b62f43_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_74c4a0b62f43_24 .day 2, check_74c4a0b62f43_24 .day 3, check_74c4a0b62f43_24 .day 4, check_74c4a0b62f43_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第二十五条　业主委员会委员和专职工作人员不得有下列行为：
（一）侵占、挪用业主共有财物；
（二）擅自泄露业主信息；
（三）阻挠、妨碍业主大会和业主委员会行使职权；
（四）利用职务之便，索取、收受物业服务企业或者与其履职有利害关系的单位和个人的利益或者报酬；
（五）弄虚作假，隐瞒事实，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（六）擅自使用业主大会、业主委员会印章；
（七）其他违反法律、法规和业主大会议事规则、管理规约，侵害业主合法权益的行为。
禁止行为 · 「业主委员会委员和专职工作人员不得有下列行为：」
-/
def check_74c4a0b62f43_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_74c4a0b62f43_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_74c4a0b62f43_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_74c4a0b62f43_25, and_assoc]
example : (check_74c4a0b62f43_25 false false false false false false false, check_74c4a0b62f43_25 false false false false false false true, check_74c4a0b62f43_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第二十六条　业主大会可以在议事规则或者管理规约中规定，具有下列情形之一的，业主委员会委员、候补委员职务终止，由业主委员会予以公告：
（一）因物业转让、灭失等原因不再是业主的；
（二）因疾病或者犯罪被限制人身自由等原因丧失履行职责能力的；
（三）违反本条例第二十五条禁止性规定的；
（四）以书面形式向业主大会或者业主委员会提出辞职之日起满三十日的；
（五）一年内无故缺席两次以上业主委员会会议或者一年内累计缺席业主委员会会议三分之一以上次数的；
（六）法律、法规规定的其他情形。
任一情形 · 「业主大会可以在议事规则或者管理规约中规定，具有下列情形之一的，业主委员会委员、候补委员职务终止，由业主委员会予以公告：」
-/
def check_74c4a0b62f43_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_74c4a0b62f43_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_74c4a0b62f43_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_74c4a0b62f43_26, and_assoc]
example : (check_74c4a0b62f43_26 false false false false false false, check_74c4a0b62f43_26 false false false false false true, check_74c4a0b62f43_26 true false false false false false) =
    (false, true, true) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第二十七条　业主委员会任期届满六十日前，应当组织召开业主大会会议进行换届选举。规定时间内未组织的，街道办事处、乡（镇）人民政府应当予以督促；逾期仍未组织的，可以由所在地社区居（村）民委员会组织换届选举。
业主委员会应当自任期届满之日起十日内，将其保管的有关印章、财务凭证、档案文件等资料和属于业主共有的财物移交新一届业主委员会；新一届业主委员会尚未产生的，移交给社区居（村）民委员会代为保管。
日数余量 · 「自任期届满之日起十日内」
-/
def check_74c4a0b62f43_27 := remaining .day 10
theorem rule_74c4a0b62f43_27 (used : Nat) :
    (∃ r : Int, check_74c4a0b62f43_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_74c4a0b62f43_27 .day 9, check_74c4a0b62f43_27 .day 10, check_74c4a0b62f43_27 .day 11, check_74c4a0b62f43_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第四十条　物业服务企业应当自物业服务合同签订之日起三十日内将物业服务合同报物业所在地县（区）物业管理行政主管部门备案。
物业服务企业将物业管理区域内的部分专项服务委托给专业性服务组织或者其他第三人的，应当在物业管理区域内显著位置公示，并就该部分专项服务事项向业主负责。物业服务企业应当对专业性服务组织或者其他第三人的服务进行监督管理。
物业服务企业不得将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人。
日数余量 · 「自物业服务合同签订之日起三十日内」
-/
def check_74c4a0b62f43_40 := remaining .day 30
theorem rule_74c4a0b62f43_40 (used : Nat) :
    (∃ r : Int, check_74c4a0b62f43_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_74c4a0b62f43_40 .day 29, check_74c4a0b62f43_40 .day 30, check_74c4a0b62f43_40 .day 31, check_74c4a0b62f43_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第四十三条　物业服务企业应当严格遵守法律、法规和物业服务合同的约定，提供相应的服务，并不得有下列行为：
（一）违反物业服务合同约定降低物业服务标准；
（二）未经业主大会同意提高物业服务收费标准；
（三）未经业主大会同意或者物业服务合同中无相关约定，处分属于业主共有的财产；
（四）未经业主大会同意或者物业服务合同中无相关约定，将物业服务费用、公共水电分摊费用、汽车停放费用等捆绑收费。
禁止行为 · 「物业服务企业应当严格遵守法律、法规和物业服务合同的约定，提供相应的服务，并不得有下列行为：」
-/
def check_74c4a0b62f43_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_74c4a0b62f43_43 (x1 x2 x3 x4 : Bool) :
    check_74c4a0b62f43_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_74c4a0b62f43_43, and_assoc]
example : (check_74c4a0b62f43_43 false false false false, check_74c4a0b62f43_43 false false false true, check_74c4a0b62f43_43 true false false false) =
    (false, true, true) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第五十七条　业主转让或者出租物业时，应当将管理规约内容、物业服务费标准等事项告知受让人或者承租人。物业产权转让时，双方当事人应当对物业服务费的结算情况在转让合同中明确约定。
受让方应当在办理产权转让手续后三十日内，将物业产权转移情况、业主姓名、联系方式等信息告知物业服务企业和业主委员会。
日数余量 · 「三十日内」
-/
def check_74c4a0b62f43_57 := remaining .day 30
theorem rule_74c4a0b62f43_57 (used : Nat) :
    (∃ r : Int, check_74c4a0b62f43_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_74c4a0b62f43_57 .day 29, check_74c4a0b62f43_57 .day 30, check_74c4a0b62f43_57 .day 31, check_74c4a0b62f43_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第六十一条　建设单位有下列情形之一的，由物业管理行政主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款：
（一）违反本条例第十一条规定，提供的物业服务用房未达到规定要求的；
（二）违反本条例第三十九条第一款规定，未按照要求另行选聘前期物业服务企业的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_74c4a0b62f43_61 := inBand 3000000 10000000
theorem rule_74c4a0b62f43_61 (fen : Nat) :
    check_74c4a0b62f43_61 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_74c4a0b62f43_61 2999999, check_74c4a0b62f43_61 3000000, check_74c4a0b62f43_61 10000000, check_74c4a0b62f43_61 10000001) =
    (false, true, true, false) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第六十二条　业主委员会委员和专职工作人员有下列情形之一的，由物业管理行政主管部门责令限期改正，并处五千元以上一万元以下罚款：
（一）违反本条例第二十五条第三项规定，阻挠、妨碍业主大会和业主委员会行使职权的；
（二）违反本条例第二十五条第五项规定，弄虚作假，隐瞒事实，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料的；
（三）违反本条例第二十五条第六项规定，擅自使用业主大会、业主委员会印章的。
任一情形 · 「业主委员会委员和专职工作人员有下列情形之一的，由物业管理行政主管部门责令限期改正，并处五千元以上一万元以下罚款：」
-/
def check_74c4a0b62f43_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_74c4a0b62f43_62 (x1 x2 x3 : Bool) :
    check_74c4a0b62f43_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_74c4a0b62f43_62, and_assoc]
example : (check_74c4a0b62f43_62 false false false, check_74c4a0b62f43_62 false false true, check_74c4a0b62f43_62 true false false) =
    (false, true, true) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第六十三条　违反本条例第三十八条第三款规定，建设单位和物业服务企业在承接查验过程中共同侵害业主利益的，由物业管理行政主管部门责令限期改正，分别处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_74c4a0b62f43_63 := inBand 5000000 10000000
theorem rule_74c4a0b62f43_63 (fen : Nat) :
    check_74c4a0b62f43_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_74c4a0b62f43_63 4999999, check_74c4a0b62f43_63 5000000, check_74c4a0b62f43_63 10000000, check_74c4a0b62f43_63 10000001) =
    (false, true, true, false) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第六十四条　违反本条例第四十一条第二款规定，物业服务企业未按照要求公布相关收支情况的，由物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_74c4a0b62f43_64 := inBand 1000000 10000000
theorem rule_74c4a0b62f43_64 (fen : Nat) :
    check_74c4a0b62f43_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_74c4a0b62f43_64 999999, check_74c4a0b62f43_64 1000000, check_74c4a0b62f43_64 10000000, check_74c4a0b62f43_64 10000001) =
    (false, true, true, false) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第六十五条　违反本条例第五十条第一款第三项规定，将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房上方的，由物业管理行政主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
违反本条例第五十条第一款第五项规定，擅自占用物业管理区域内的公共过道、楼梯间等其他共用部位、共用设施设备的，由物业行政主管部门责令限期改正；逾期不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_74c4a0b62f43_65 := inBand 100000 1000000
theorem rule_74c4a0b62f43_65 (fen : Nat) :
    check_74c4a0b62f43_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_74c4a0b62f43_65 99999, check_74c4a0b62f43_65 100000, check_74c4a0b62f43_65 1000000, check_74c4a0b62f43_65 1000001) =
    (false, true, true, false) := by decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文
第二十三条　瓶装燃气经营者有下列情形之一的，由城市管理部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款：
（一）违反本规定第六条第二款规定，未按要求建立并使用瓶装燃气信息管理系统的；
（二）违反本规定第十条第一款规定，未按要求配送瓶装燃气的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d280b65c46e7_23 := inBand 500000 2000000
theorem rule_d280b65c46e7_23 (fen : Nat) :
    check_d280b65c46e7_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d280b65c46e7_23 499999, check_d280b65c46e7_23 500000, check_d280b65c46e7_23 2000000, check_d280b65c46e7_23 2000001) =
    (false, true, true, false) := by decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文
第二十五条　瓶装燃气经营者有下列情形之一的，由城市管理部门责令改正，处一万元以上三万元以下罚款：
（一）违反本规定第十五条第一款规定，未对用气环境、燃气设施进行安全检查的；
（二）违反本规定第十五条第二款、第三款规定，发现应当停止供气或者不得供气的情形仍继续供气的；
（三）违反本规定第十九条第三款规定，向未设置专用厨房的船舶配送瓶装燃气的。
任一情形 · 「瓶装燃气经营者有下列情形之一的，由城市管理部门责令改正，处一万元以上三万元以下罚款：」
-/
def check_d280b65c46e7_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d280b65c46e7_25 (x1 x2 x3 : Bool) :
    check_d280b65c46e7_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d280b65c46e7_25, and_assoc]
example : (check_d280b65c46e7_25 false false false, check_d280b65c46e7_25 false false true, check_d280b65c46e7_25 true false false) =
    (false, true, true) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第十九条　电梯使用单位应当依法办理电梯使用登记。电梯使用单位发生变更的，自变更之日起三十日内向市场监督管理部门办理变更登记。
电梯使用单位变更时，应当按照规定移交完整的电梯安全技术档案等相关资料。
日数余量 · 「自变更之日起三十日内」
-/
def check_c08b5b96b71b_19 := remaining .day 30
theorem rule_c08b5b96b71b_19 (used : Nat) :
    (∃ r : Int, check_c08b5b96b71b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c08b5b96b71b_19 .day 29, check_c08b5b96b71b_19 .day 30, check_c08b5b96b71b_19 .day 31, check_c08b5b96b71b_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第二十条　电梯使用单位应当履行下列安全管理责任:
（一）按照安全技术规范的规定组织电梯检验、检测；因台风、雷击、火灾、水灾等灾害，电梯遭受影响的，应当在灾害结束后五日内组织检验或者检测；
（二）按照国家有关规定配备具有特种设备安全管理人员资格的电梯安全管理人员；
（三）完善电梯安全管理相关制度，建立完整、真实的电梯安全技术档案；
（四）在电梯轿厢内、出入口或者其他显著位置公布有效的特种设备使用标志、安全使用说明、安全注意事项、安全警示标志、应急救援电话和维护保养信息；
（五）公众聚集场所的电梯和住宅小区新安装的电梯，应当配备视频监控设施，实行实时监控；
（六）对维护保养作业进行现场监督，配合做好现场安全工作；
（七）保持电梯层门、轿厢内干净整洁，自动扶梯梯级无异物，电梯井道、底坑、机房等干燥、无渗漏水，自动扶梯紧急停止装置可靠有效；
（八）对电梯使用情况进行日常巡查，引导和监督乘用人正确使用电梯，及时劝阻非正常使用电梯的行为；
（九）法律、法规、规章以及安全技术规范规定的其他要求。
日数余量 · 「五日内」
-/
def check_c08b5b96b71b_20 := remaining .day 5
theorem rule_c08b5b96b71b_20 (used : Nat) :
    (∃ r : Int, check_c08b5b96b71b_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c08b5b96b71b_20 .day 4, check_c08b5b96b71b_20 .day 5, check_c08b5b96b71b_20 .day 6, check_c08b5b96b71b_20 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第二十二条　电梯停止使用的，电梯使用单位应当采取有效的安全防护措施，设置警示标志；电梯恢复使用前，电梯使用单位应当进行检查。
电梯拟停用时间超过一年的，电梯使用单位应当自停用之日起三十日内告知电梯所在地市场监督管理部门。重新启用的，电梯使用单位应当按照有关规定提出检验要求，经检验合格后方可启用，并告知电梯所在地市场监督管理部门。
日数余量 · 「自停用之日起三十日内」
-/
def check_c08b5b96b71b_22 := remaining .day 30
theorem rule_c08b5b96b71b_22 (used : Nat) :
    (∃ r : Int, check_c08b5b96b71b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c08b5b96b71b_22 .day 29, check_c08b5b96b71b_22 .day 30, check_c08b5b96b71b_22 .day 31, check_c08b5b96b71b_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第二十四条　电梯维护保养应当由电梯制造单位或者依法取得相应许可的安装、改造、修理单位进行。
在电梯检验合格有效期内，变更电梯维护保养单位的，使用单位应当自变更之日起三十日内向电梯检验机构办理特种设备使用标志变更手续。
日数余量 · 「自变更之日起三十日内」
-/
def check_c08b5b96b71b_24 := remaining .day 30
theorem rule_c08b5b96b71b_24 (used : Nat) :
    (∃ r : Int, check_c08b5b96b71b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c08b5b96b71b_24 .day 29, check_c08b5b96b71b_24 .day 30, check_c08b5b96b71b_24 .day 31, check_c08b5b96b71b_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第二十七条　电梯检验、检测机构应当在接到电梯使用单位的定期检验、检测要求后，按照安全技术规范及时对电梯进行检验、检测，并在完成检验、检测工作后的五个工作日内出具检验、检测报告。
工作日数余量 · 「五个工作日内」
-/
def check_c08b5b96b71b_27 := remaining .workday 5
theorem rule_c08b5b96b71b_27 (used : Nat) :
    (∃ r : Int, check_c08b5b96b71b_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c08b5b96b71b_27 .workday 4, check_c08b5b96b71b_27 .workday 5, check_c08b5b96b71b_27 .workday 6, check_c08b5b96b71b_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第四十条　建设单位有下列情形之一的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款:
（一）违反本条例第十四条第一款规定，新安装的电梯机房内未安装空气调节器的；
（二）违反本条例第十四条第二款规定，新安装的载人（货）电梯未实现电梯轿厢和井道公共移动通信网络信号有效覆盖的；
（三）违反本条例第十五条规定，新安装的电梯未按照规定配备电梯运行监测装置或者统一接口的；
（四）违反本条例第十七条第二款规定，全装修住宅在竣工验收前，未按要求对电梯进行检验的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c08b5b96b71b_40 := inBand 1000000 5000000
theorem rule_c08b5b96b71b_40 (fen : Nat) :
    check_c08b5b96b71b_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c08b5b96b71b_40 999999, check_c08b5b96b71b_40 1000000, check_c08b5b96b71b_40 5000000, check_c08b5b96b71b_40 5000001) =
    (false, true, true, false) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第四十一条　电梯安装、改造、修理单位有下列情形之一的，由市场监督管理部门依照下列规定予以处罚:
（一）违反本条例第十二条第三款规定，转委托或者变相转委托电梯安装、改造、修理业务的，责令改正，处三万元以上十万元以下罚款；
（二）违反本条例第十六条规定，未按要求采取围蔽、警示等必要的安全防护措施的，责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_c08b5b96b71b_41 := inBand 3000000 10000000
theorem rule_c08b5b96b71b_41 (fen : Nat) :
    check_c08b5b96b71b_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_c08b5b96b71b_41 2999999, check_c08b5b96b71b_41 3000000, check_c08b5b96b71b_41 10000000, check_c08b5b96b71b_41 10000001) =
    (false, true, true, false) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第四十三条　违反本条例第二十一条第一款第六项规定，电梯乘用人未采取安全防护、防洒漏措施运送装修材料或者大件物品的，由市场监督管理部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c08b5b96b71b_43 := inBand 20000 100000
theorem rule_c08b5b96b71b_43 (fen : Nat) :
    check_c08b5b96b71b_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c08b5b96b71b_43 19999, check_c08b5b96b71b_43 20000, check_c08b5b96b71b_43 100000, check_c08b5b96b71b_43 100001) =
    (false, true, true, false) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第四十四条　违反本条例第二十九条第一款规定，电梯维护保养单位未按要求实施救援和报告应急救援情况的，由市场监督管理部门责令改正，处一万元以上十万元以下罚款。
违反本条例第三十条第一款规定，其他电梯维护保养单位无正当事由，拒不服从调度指令的，由市场监督管理部门予以通报批评。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c08b5b96b71b_44 := inBand 1000000 10000000
theorem rule_c08b5b96b71b_44 (fen : Nat) :
    check_c08b5b96b71b_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c08b5b96b71b_44 999999, check_c08b5b96b71b_44 1000000, check_c08b5b96b71b_44 10000000, check_c08b5b96b71b_44 10000001) =
    (false, true, true, false) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第四十六条　违反本条例第三十六条规定，电梯安装、改造、修理、维护保养等单位以及检验、检测机构设置技术障碍，影响电梯安全运行和监督管理的，由市场监督管理部门责令改正，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_c08b5b96b71b_46 := inBand 5000000 20000000
theorem rule_c08b5b96b71b_46 (fen : Nat) :
    check_c08b5b96b71b_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c08b5b96b71b_46 4999999, check_c08b5b96b71b_46 5000000, check_c08b5b96b71b_46 20000000, check_c08b5b96b71b_46 20000001) =
    (false, true, true, false) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第四十九条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_c08b5b96b71b_49 := reached 20240701
theorem rule_c08b5b96b71b_49 (d : Nat) (h : check_c08b5b96b71b_49 d) (later : Nat) (le : d ≤ later) :
    check_c08b5b96b71b_49 later := reached_later h le
example : ¬ check_c08b5b96b71b_49 20240630 ∧ check_c08b5b96b71b_49 20240701 := by
  unfold check_c08b5b96b71b_49 reached
  decide

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文
第四十七条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_f721f1f9ba54_47 := reached 20200301
theorem rule_f721f1f9ba54_47 (d : Nat) (h : check_f721f1f9ba54_47 d) (later : Nat) (le : d ≤ later) :
    check_f721f1f9ba54_47 later := reached_later h le
example : ¬ check_f721f1f9ba54_47 20200229 ∧ check_f721f1f9ba54_47 20200301 := by
  unfold check_f721f1f9ba54_47 reached
  decide

end LocalLaw.Supplement
