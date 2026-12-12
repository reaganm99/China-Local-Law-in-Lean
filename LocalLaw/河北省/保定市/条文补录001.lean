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

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文
第四十条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_06886133f445_40 := reached 20230501
theorem rule_06886133f445_40 (d : Nat) (h : check_06886133f445_40 d) (later : Nat) (le : d ≤ later) :
    check_06886133f445_40 later := reached_later h le
example : ¬ check_06886133f445_40 20230430 ∧ check_06886133f445_40 20230501 := by
  unfold check_06886133f445_40 reached
  decide

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文
第四十四条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_8fee1b776d0f_44 := reached 20190701
theorem rule_8fee1b776d0f_44 (d : Nat) (h : check_8fee1b776d0f_44 d) (later : Nat) (le : d ≤ later) :
    check_8fee1b776d0f_44 later := reached_later h le
example : ¬ check_8fee1b776d0f_44 20190630 ∧ check_8fee1b776d0f_44 20190701 := by
  unfold check_8fee1b776d0f_44 reached
  decide

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文
第二十六条　本规定自2023年12月12日起施行。
施行日 · 「本规定自2023年12月12日起施行。」
-/
def check_d4e44bd3c51c_26 := reached 20231212
theorem rule_d4e44bd3c51c_26 (d : Nat) (h : check_d4e44bd3c51c_26 d) (later : Nat) (le : d ≤ later) :
    check_d4e44bd3c51c_26 later := reached_later h le
example : ¬ check_d4e44bd3c51c_26 20231211 ∧ check_d4e44bd3c51c_26 20231212 := by
  unfold check_d4e44bd3c51c_26 reached
  decide

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文
第四十九条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_1191758c33a3_49 := reached 20240501
theorem rule_1191758c33a3_49 (d : Nat) (h : check_1191758c33a3_49 d) (later : Nat) (le : d ≤ later) :
    check_1191758c33a3_49 later := reached_later h le
example : ¬ check_1191758c33a3_49 20240430 ∧ check_1191758c33a3_49 20240501 := by
  unfold check_1191758c33a3_49 reached
  decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第十条　养犬管理工作中的行政执法部门，对养犬管理违法行为自作出行政处罚决定之日起十日内，将处罚结果抄送同级公安机关养犬管理部门。
日数余量 · 「自作出行政处罚决定之日起十日内」
-/
def check_6bfb76cfe082_10 := remaining .day 10
theorem rule_6bfb76cfe082_10 (used : Nat) :
    (∃ r : Int, check_6bfb76cfe082_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6bfb76cfe082_10 .day 9, check_6bfb76cfe082_10 .day 10, check_6bfb76cfe082_10 .day 11, check_6bfb76cfe082_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第十六条　单位和个人饲养的犬只应当按照下列时限到有资质的动物诊疗机构接受犬狂犬病免疫接种，并取得犬只免疫证明：
（一）幼犬出生满三个月之日起十五日内；
（二）已经接种犬狂犬病免疫的，有效期届满前；
（三）其他犬只自养犬人取得犬只之日起十五日内。
日数余量 · 「自养犬人取得犬只之日起十五日内」
-/
def check_6bfb76cfe082_16 := remaining .day 15
theorem rule_6bfb76cfe082_16 (used : Nat) :
    (∃ r : Int, check_6bfb76cfe082_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6bfb76cfe082_16 .day 14, check_6bfb76cfe082_16 .day 15, check_6bfb76cfe082_16 .day 16, check_6bfb76cfe082_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第十七条　个人养犬应当符合下列条件：
（一）具有完全民事行为能力；
（二）有固定的住所并独户（院）居住。
全部条件 · 「个人养犬应当符合下列条件：」
-/
def check_6bfb76cfe082_17 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_6bfb76cfe082_17 (x1 x2 : Bool) :
    check_6bfb76cfe082_17 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_6bfb76cfe082_17]
example : (check_6bfb76cfe082_17 true true, check_6bfb76cfe082_17 true false, check_6bfb76cfe082_17 false true) =
    (true, false, false) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第十八条　单位养犬应当符合下列条件：
（一）有合理用途；
（二）有犬笼、犬舍、围墙等圈养设施；
（三）有专门的饲养管理人员；
（四）有健全的养犬安全管理制度。
全部条件 · 「单位养犬应当符合下列条件：」
-/
def check_6bfb76cfe082_18 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6bfb76cfe082_18 (x1 x2 x3 x4 : Bool) :
    check_6bfb76cfe082_18 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6bfb76cfe082_18, and_assoc]
example : (check_6bfb76cfe082_18 true true true true, check_6bfb76cfe082_18 true true true false, check_6bfb76cfe082_18 false true true true) =
    (true, false, false) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第四十一条　对收留的犬只，犬只留检所应当建立犬只收留档案。
依据犬只信息能确定养犬人的，应当通知养犬人；符合返还条件的，通知养犬人，养犬人应当在接到通知之日起十五日内凭有效证件认领，犬只认领人应当承担犬只收留期间的饲养费、诊疗费等必要费用；养犬人无正当理由逾期不认领的，视为弃养。
对弃养犬、流浪犬、无主犬、没收的犬只，经指定的动物诊疗机构健康检查，符合领养条件的，可由符合养犬条件的单位和个人领养。
领养的犬只，应当按照本条例规定办理犬只免疫和养犬登记手续。
收留、领养的犬只不得用于经营性活动，不得以寄养、代为管理等方式交由他人饲养。
日数余量 · 「十五日内」
-/
def check_6bfb76cfe082_41 := remaining .day 15
theorem rule_6bfb76cfe082_41 (used : Nat) :
    (∃ r : Int, check_6bfb76cfe082_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6bfb76cfe082_41 .day 14, check_6bfb76cfe082_41 .day 15, check_6bfb76cfe082_41 .day 16, check_6bfb76cfe082_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第四十六条　养犬人违反本条例规定，有下列行为的，由公安机关按照下列规定处理：
（一）未按规定办理养犬登记、年检的，责令改正，处一百元罚款；拒不改正的，没收犬只；
（二）未按规定变更、注销或者补办手续的，责令改正，处一百元罚款；
（三）提供虚假材料或者信息骗取养犬登记证的，撤销养犬登记证，处二百元罚款；
（四）在禁养区域养犬的，责令改正，处二百元以上五百元以下罚款；逾期拒不改正的，没收犬只；
（五）放任犬只自行出户，或者携带犬只外出未对犬只佩戴犬牌、嘴罩，未用束犬绳(链)牵领或者束犬绳(链)不合标准的，处警告，并处五十元以上二百元以下罚款；
（六）饲养或者销售烈性犬、大型犬的，处一千元以上二千元以下罚款，没收犬只；
（七）虐待、遗弃犬只的，没收犬只，并处二百元以上五百元以下罚款；
（八）组织、参与斗犬活动的，没收犬只，并处五百元以上一千元以下罚款；
（九）携带犬只进入本条例规定的禁止进入场所的，责令改正，处五十元罚款；拒不改正的，处每只五百元罚款；
（十）犬只伤害他人的，养犬人为个人的处一千元以上二千元以下罚款，养犬人为单位的，处三千元以上五千元以下罚款；造成严重后果的，没收犬只，五年内不得养犬，养犬人为个人的，处三千元以上五千元以下罚款，养犬人为单位的，处五千元以上一万元以下罚款；
（十一）文物保护、危险物品存放地、重点仓储等单位，未对饲养的烈性犬、大型犬拴养或者笼养；携带犬只出户未佩戴犬牌、嘴罩，未用束犬绳（链）牵领或者未装入犬笼的，处一千元以上二千元以下罚款；
（十二）领养人销售或者转赠所领养犬只的，没收犬只，并处一百元以上二百元以下罚款；
（十三）伪造、变造或者买卖养犬登记证、免疫证的,买卖或者使用伪造、变造的养犬登记证、免疫证的，依照《中华人民共和国治安管理处罚法》的有关规定，处十日以上十五日以下拘留，可以并处一千元以下罚款；情节较轻的，处五日以上十日以下拘留，可以并处五百元以下罚款；
（十四）饲养犬只干扰他人正常生活的，依照《中华人民共和国治安管理处罚法》的有关规定，处警告；警告后不改正的，或者放任犬只恐吓他人的，处二百元以上五百元以下罚款；
（十五）驱使犬只伤害他人的，依照《中华人民共和国治安管理处罚法》的有关规定，处五日以上十日以下拘留，并处二百元以上五百元以下罚款;情节较轻的，处五日以下拘留或者五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_6bfb76cfe082_46 := inBand 5000 20000
theorem rule_6bfb76cfe082_46 (fen : Nat) :
    check_6bfb76cfe082_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6bfb76cfe082_46 4999, check_6bfb76cfe082_46 5000, check_6bfb76cfe082_46 20000, check_6bfb76cfe082_46 20001) =
    (false, true, true, false) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第四十七条　重点管理区内违反本条例规定，有下列行为的，由公安机关按照下列规定处理：
（一）超出限养数量养犬的，责令改正；逾期拒不改正的，没收犬只；
（二）开办犬只养殖场的，没收犬只和违法所得，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_6bfb76cfe082_47 := inBand 500000 1000000
theorem rule_6bfb76cfe082_47 (fen : Nat) :
    check_6bfb76cfe082_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6bfb76cfe082_47 499999, check_6bfb76cfe082_47 500000, check_6bfb76cfe082_47 1000000, check_6bfb76cfe082_47 1000001) =
    (false, true, true, false) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第四十八条　违反本条例规定，有下列行为的，由农业农村部门按照下列规定处理：
（一）未按规定对饲养的犬只进行犬狂犬病免疫接种的，依照《中华人民共和国动物防疫法》的有关规定，责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由委托的动物诊疗机构代为犬只进行犬狂犬病免疫接种，所需费用由违法行为人承担；
（二）养犬人、犬只诊疗机构未将犬只尸体送交相关机构进行无害化处理的，依照《中华人民共和国动物防疫法》的有关规定，责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款；
（三）动物诊疗机构拒绝为犬只植入电子标识的，责令改正；拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6bfb76cfe082_48 := inBand 100000 500000
theorem rule_6bfb76cfe082_48 (fen : Nat) :
    check_6bfb76cfe082_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6bfb76cfe082_48 99999, check_6bfb76cfe082_48 100000, check_6bfb76cfe082_48 500000, check_6bfb76cfe082_48 500001) =
    (false, true, true, false) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第四十九条　违反本条例规定，有下列行为的，由城市管理综合行政执法部门按照下列规定处理：
（一）在重点管理区携带犬只出户，未对犬只产生的粪便即时清除的，责令清除;拒不清除的，处以一百元以上二百元以下罚款；
（二）在重点管理区驱使、放任犬只在公共水域洗澡、游泳的，责令立即改正；拒不改正的，处一百元以上二百元以下罚款；
（三）在犬只交易市场外摆摊设点交易犬只的，责令改正；拒不改正的，处五十元以上一百元以下的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_6bfb76cfe082_49 := inBand 5000 10000
theorem rule_6bfb76cfe082_49 (fen : Nat) :
    check_6bfb76cfe082_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_6bfb76cfe082_49 4999, check_6bfb76cfe082_49 5000, check_6bfb76cfe082_49 10000, check_6bfb76cfe082_49 10001) =
    (false, true, true, false) := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第五十三条　本条例正式施行后，养犬人已经饲养的犬只属于禁养范围的，应当在三十日内将犬只自行处置。
日数余量 · 「三十日内」
-/
def check_6bfb76cfe082_53 := remaining .day 30
theorem rule_6bfb76cfe082_53 (used : Nat) :
    (∃ r : Int, check_6bfb76cfe082_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6bfb76cfe082_53 .day 29, check_6bfb76cfe082_53 .day 30, check_6bfb76cfe082_53 .day 31, check_6bfb76cfe082_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文
第五十五条　违反本条例规定，在预先保护期内损坏、擅自迁移、拆除预先保护对象的，由县级人民政府指定的部门责令限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处五万元以上十万元以下的罚款，对个人处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_58cdca8ade8f_55 := inBand 5000000 10000000
theorem rule_58cdca8ade8f_55 (fen : Nat) :
    check_58cdca8ade8f_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_58cdca8ade8f_55 4999999, check_58cdca8ade8f_55 5000000, check_58cdca8ade8f_55 10000000, check_58cdca8ade8f_55 10000001) =
    (false, true, true, false) := by decide

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文
第五十六条　违反本条例规定，擅自设置、移动、涂改或者损毁历史文化街区、名镇、名村、传统村落、历史文化风貌区、历史建筑保护标志的，由市、县住房和城乡建设主管部门或指定的保护主管部门责令限期改正，逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_58cdca8ade8f_56 := inBand 1000000 5000000
theorem rule_58cdca8ade8f_56 (fen : Nat) :
    check_58cdca8ade8f_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_58cdca8ade8f_56 999999, check_58cdca8ade8f_56 1000000, check_58cdca8ade8f_56 5000000, check_58cdca8ade8f_56 5000001) =
    (false, true, true, false) := by decide

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文
第六十条　本条例自2023年12月8日起施行。
施行日 · 「本条例自2023年12月8日起施行。」
-/
def check_58cdca8ade8f_60 := reached 20231208
theorem rule_58cdca8ade8f_60 (d : Nat) (h : check_58cdca8ade8f_60 d) (later : Nat) (le : d ≤ later) :
    check_58cdca8ade8f_60 later := reached_later h le
example : ¬ check_58cdca8ade8f_60 20231207 ∧ check_58cdca8ade8f_60 20231208 := by
  unfold check_58cdca8ade8f_60 reached
  decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第二十五条　申请城市公共汽车运营权的客运企业应当具备下列条件：
（一）具有企业法人资格；
（二）具有良好的银行资信、财务状况及相应的偿债能力；
（三）具有符合要求的运营车辆或者相应的车辆购置资金；
（四）具有健全的客运服务、行车安全等方面的运营管理制度和安全监督管理机制；
（五）具有合理、可行的城市公共汽车客运经营方案；
（六）具有相应数量的技术、财务、经营等专业技术人员；
（七）法律、法规规定的其他条件。
全部条件 · 「申请城市公共汽车运营权的客运企业应当具备下列条件：」
-/
def check_5d78b5f33c4b_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_5d78b5f33c4b_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5d78b5f33c4b_25 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_5d78b5f33c4b_25, and_assoc]
example : (check_5d78b5f33c4b_25 true true true true true true true, check_5d78b5f33c4b_25 true true true true true true false, check_5d78b5f33c4b_25 false true true true true true true) =
    (true, false, false) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第四十二条　有下列情形之一的，乘客可以拒绝支付车费：
（一）运营车辆未按规定公布运营收费标准的；
（二）无法提供车票凭证或者车票凭证不符合规定的；
（三）不按核准的收费标准收费的。
任一情形 · 「有下列情形之一的，乘客可以拒绝支付车费：」
-/
def check_5d78b5f33c4b_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5d78b5f33c4b_42 (x1 x2 x3 : Bool) :
    check_5d78b5f33c4b_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5d78b5f33c4b_42, and_assoc]
example : (check_5d78b5f33c4b_42 false false false, check_5d78b5f33c4b_42 false false true, check_5d78b5f33c4b_42 true false false) =
    (false, true, true) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第五十四条　市、县级人民政府交通运输主管部门应当建立城市公共汽车客运服务质量监督的公众参与机制。定期发放乘客意见表，聘请第三方定期对城市公共汽车客运整体情况进行满意度调查，并向社会公布调查结果。
市、县级人民政府交通运输主管部门和城市公共汽车客运企业应当分别建立城市公共汽车客运服务投诉受理制度并向社会公布，通过公布监督投诉电话、电子邮箱、网络平台等方式，接受公众对城市公共汽车客运服务和管理的建议和投诉，及时核查和处理投诉事项。对于使用真实姓名并提供联系方式的建议人、投诉人，应当在七个工作日内答复相关处理情况。
工作日数余量 · 「七个工作日内」
-/
def check_5d78b5f33c4b_54 := remaining .workday 7
theorem rule_5d78b5f33c4b_54 (used : Nat) :
    (∃ r : Int, check_5d78b5f33c4b_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_5d78b5f33c4b_54 .workday 6, check_5d78b5f33c4b_54 .workday 7, check_5d78b5f33c4b_54 .workday 8, check_5d78b5f33c4b_54 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第五十六条　违反本条例规定，城市公共汽车客运企业转让、出租或者变相转让、出租城市公共汽车客运线路运营权的，由市、县级人民政府交通运输主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；情节严重的，依法取消相关线路的特许经营权。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5d78b5f33c4b_56 := inBand 1000000 3000000
theorem rule_5d78b5f33c4b_56 (fen : Nat) :
    check_5d78b5f33c4b_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5d78b5f33c4b_56 999999, check_5d78b5f33c4b_56 1000000, check_5d78b5f33c4b_56 3000000, check_5d78b5f33c4b_56 3000001) =
    (false, true, true, false) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第五十七条　未取得线路运营权、未与市、县级人民政府交通运输主管部门签订城市公共汽车客运线路特许经营协议，擅自从事城市公共汽车客运线路运营的，由市、县级人民政府交通运输主管部门责令停止运营，并处二万元以上三万元以下罚款。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_5d78b5f33c4b_57 := inBand 2000000 3000000
theorem rule_5d78b5f33c4b_57 (fen : Nat) :
    check_5d78b5f33c4b_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_5d78b5f33c4b_57 1999999, check_5d78b5f33c4b_57 2000000, check_5d78b5f33c4b_57 3000000, check_5d78b5f33c4b_57 3000001) =
    (false, true, true, false) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第五十九条　违反本条例规定，城市公共汽车客运企业有下列行为之一的，由市、县级人民政府交通运输主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款：
（一）未定期对运营车辆及其安全设施设备进行检测、维护、更新的；
（二）未在运营车辆和场站显著位置设置安全警示标志、安全疏散示意图和安全应急设备的；
（三）聘用不具备本条例规定条件的人员担任驾驶员、乘务员的；
（四）未按照规定对相关从业人员进行培训的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_5d78b5f33c4b_59 := inBand 500000 1000000
theorem rule_5d78b5f33c4b_59 (fen : Nat) :
    check_5d78b5f33c4b_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5d78b5f33c4b_59 499999, check_5d78b5f33c4b_59 500000, check_5d78b5f33c4b_59 1000000, check_5d78b5f33c4b_59 1000001) =
    (false, true, true, false) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第六十条　违反本条例规定，城市公共汽车客运企业有下列行为之一的，由市、县级人民政府交通运输主管部门责令限期改正，处一千元以上三千元以下罚款；情节严重的，终止相关线路特许经营协议：
（一）不按照确定的线路、站点、班次和时间运营的；
（二）拒绝享受优惠待遇的乘客乘车的。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_5d78b5f33c4b_60 := inBand 100000 300000
theorem rule_5d78b5f33c4b_60 (fen : Nat) :
    check_5d78b5f33c4b_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_5d78b5f33c4b_60 99999, check_5d78b5f33c4b_60 100000, check_5d78b5f33c4b_60 300000, check_5d78b5f33c4b_60 300001) =
    (false, true, true, false) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第四十六条　因抢险救灾等紧急情况需要修剪、砍伐树木或者临时占用公共绿地的，相关单位或者个人可以先行处理，并在抢险救灾等紧急情况结束之日起五个工作日内报告园林绿化主管部门，补办相关手续。
因交通、生产等事故损毁城市绿地树木花草或者绿化设施的，应当恢复原状或者赔偿损失。
工作日数余量 · 「五个工作日内」
-/
def check_c0c1300d0bb2_46 := remaining .workday 5
theorem rule_c0c1300d0bb2_46 (used : Nat) :
    (∃ r : Int, check_c0c1300d0bb2_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c0c1300d0bb2_46 .workday 4, check_c0c1300d0bb2_46 .workday 5, check_c0c1300d0bb2_46 .workday 6, check_c0c1300d0bb2_46 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第五十九条　违反本条例规定，养护管理责任人未及时对死亡树木进行清理并补植的，或者对损坏园林绿化设施未及时修复或更换的，由园林绿化主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_c0c1300d0bb2_59 := inBand 20000 200000
theorem rule_c0c1300d0bb2_59 (fen : Nat) :
    check_c0c1300d0bb2_59 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c0c1300d0bb2_59 19999, check_c0c1300d0bb2_59 20000, check_c0c1300d0bb2_59 200000, check_c0c1300d0bb2_59 200001) =
    (false, true, true, false) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第六十二条　违反本条例规定，有下列行为之一的，由园林绿化主管部门责令停止违法行为、限期改正、赔偿损失，可处罚款；造成树木死亡的，处树木基准价值五倍以上十倍以下的罚款。
（一）擅自占用绿化带，增设出入口的，处所占绿地价值三倍以上五倍以下的罚款；
（二）在绿地内野炊、堆放杂物、焚烧物品的，处三百元以上五百元以下的罚款；
（三）践踏绿地、停放车辆碾压绿地，钉、拴、刻划、攀折树木、剥损树皮，损伤树木花草的，处三百元以上五百元以下的罚款；
（四）损坏树木支架、栏杆、花坛、座椅、园灯、建筑小品、给排水等绿化设施的，处五百元以上一千元以下的罚款；
（五）在树木上设置广告牌、标语牌、牵拉绳索、架设电线、捆绑电缆，以树承重的，处二百元以上五百元以下的罚款；
（六）在绿地内饲养家畜家禽以及进行耕种的，硬化或者圈占小区绿地的，处二百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_c0c1300d0bb2_62 := inBand 50000 100000
theorem rule_c0c1300d0bb2_62 (fen : Nat) :
    check_c0c1300d0bb2_62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c0c1300d0bb2_62 49999, check_c0c1300d0bb2_62 50000, check_c0c1300d0bb2_62 100000, check_c0c1300d0bb2_62 100001) =
    (false, true, true, false) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第六十五条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_c0c1300d0bb2_65 := reached 20220601
theorem rule_c0c1300d0bb2_65 (d : Nat) (h : check_c0c1300d0bb2_65 d) (later : Nat) (le : d ≤ later) :
    check_c0c1300d0bb2_65 later := reached_later h le
example : ¬ check_c0c1300d0bb2_65 20220531 ∧ check_c0c1300d0bb2_65 20220601 := by
  unfold check_c0c1300d0bb2_65 reached
  decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第二十二条　沿街店铺经营者应当保持店容店貌整洁，不得有下列行为：
（一）超出门、窗和墙体外立面进行店外经营、作业、展示、宣传、推广商品或者服务；
（二）在店外堆放、吊挂、晾晒物品影响城市市容的；
（三）放置物品占用盲道、影响通行；
（四）法律、法规规定的其他影响城市市容的行为。
禁止行为 · 「沿街店铺经营者应当保持店容店貌整洁，不得有下列行为：」
-/
def check_85481e54e05b_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_85481e54e05b_22 (x1 x2 x3 x4 : Bool) :
    check_85481e54e05b_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_85481e54e05b_22, and_assoc]
example : (check_85481e54e05b_22 false false false false, check_85481e54e05b_22 false false false true, check_85481e54e05b_22 true false false false) =
    (false, true, true) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第四十一条　任何单位和个人应当维护城市环境卫生，禁止下列行为：
（一）随地吐痰、便溺；
（二）乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、包装袋等废弃物；
（三）乱倒污水，乱丢电池、荧光灯管、电子显示屏等有毒、有害物品；
（四）焚烧树叶、垃圾或者其他物品；
（五）在街巷和居住区从事商业性屠宰家畜家禽和加工肉类、水产品等活动；
（六）在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地；
（七）沿街散发商品广告、传单，擅自占道加工、制作、修理；
（八）影响环境卫生的其他行为。
禁止行为 · 「任何单位和个人应当维护城市环境卫生，禁止下列行为：」
-/
def check_85481e54e05b_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_85481e54e05b_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_85481e54e05b_41 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_85481e54e05b_41, and_assoc]
example : (check_85481e54e05b_41 false false false false false false false false, check_85481e54e05b_41 false false false false false false false true, check_85481e54e05b_41 true false false false false false false false) =
    (false, true, true) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第四十三条　违反本条例规定，在市、县级人民政府规定的街道的临街建筑物的阳台外、窗外，堆放、吊挂影响城市市容的物品的，除责令纠正违法行为、采取补救措施外，可以处警告并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_85481e54e05b_43 := inBand 5000 20000
theorem rule_85481e54e05b_43 (fen : Nat) :
    check_85481e54e05b_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_85481e54e05b_43 4999, check_85481e54e05b_43 5000, check_85481e54e05b_43 20000, check_85481e54e05b_43 20001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第四十四条　违反本条例规定，架空管线不符合城市容貌标准的，责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
违反本条例规定，管线所有权人、管理人未尽到维护管理责任的，责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_85481e54e05b_44 := inBand 500000 1000000
theorem rule_85481e54e05b_44 (fen : Nat) :
    check_85481e54e05b_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_85481e54e05b_44 499999, check_85481e54e05b_44 500000, check_85481e54e05b_44 1000000, check_85481e54e05b_44 1000001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第四十五条　违反本条例规定，擅自在城市道路两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施，影响市容的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可按占地面积每平方米处十元以上五十元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_85481e54e05b_45 := inBand 1000 5000
theorem rule_85481e54e05b_45 (fen : Nat) :
    check_85481e54e05b_45 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_85481e54e05b_45 999, check_85481e54e05b_45 1000, check_85481e54e05b_45 5000, check_85481e54e05b_45 5001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第四十六条　违反本条例规定，未向市容和环境卫生行政主管部门备案，擅自在城市道路两侧和公共场地摆设摊点，或者未按备案的时间、地点和范围从事有关经营活动的，责令停止经营；拒不停止经营的，每次处以二十元以上一百元以下的罚款。
罚款区间 · 「二十元以上一百元以下的罚款」
-/
def check_85481e54e05b_46 := inBand 2000 10000
theorem rule_85481e54e05b_46 (fen : Nat) :
    check_85481e54e05b_46 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_85481e54e05b_46 1999, check_85481e54e05b_46 2000, check_85481e54e05b_46 10000, check_85481e54e05b_46 10001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第四十八条　违反本条例规定，超出门、窗和墙体外立面进行店外经营、作业、展示、宣传、推广商品或者服务的；在店外堆放、吊挂、晾晒物品影响城市市容的；放置物品占用盲道、影响通行的，责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_85481e54e05b_48 := inBand 20000 50000
theorem rule_85481e54e05b_48 (fen : Nat) :
    check_85481e54e05b_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_85481e54e05b_48 19999, check_85481e54e05b_48 20000, check_85481e54e05b_48 50000, check_85481e54e05b_48 50001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第四十九条　违反本条例规定，破坏、擅自拆除、移动或者停用城市环境卫生设施或者改变环境卫生设施用途的，责令恢复原状或者赔偿损失，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_85481e54e05b_49 := inBand 500000 1000000
theorem rule_85481e54e05b_49 (fen : Nat) :
    check_85481e54e05b_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_85481e54e05b_49 499999, check_85481e54e05b_49 500000, check_85481e54e05b_49 1000000, check_85481e54e05b_49 1000001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第五十一条　违反本条例规定，管理单位、个人或者作业者未及时清除渣土、淤泥、枝叶等杂物、废弃物，影响城市市容和环境卫生的，责令限期改正；逾期不改正的，处每平方米十元以上五十元以下罚款。建筑土方、工程渣土、建筑垃圾未及时清运，或者未采用密闭式防尘网遮盖的，依照《中华人民共和国大气污染防治法》第一百一十五条的规定处罚。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_85481e54e05b_51 := inBand 1000 5000
theorem rule_85481e54e05b_51 (fen : Nat) :
    check_85481e54e05b_51 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_85481e54e05b_51 999, check_85481e54e05b_51 1000, check_85481e54e05b_51 5000, check_85481e54e05b_51 5001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第五十二条　违反本条例规定，未对责任区内的粪便按照规定时间、地点和方式倾倒的，对负责清理的单位或者个人予以警告，责令改正，不足一吨处五十元以上二百元以下罚款；超过一吨的，按每吨处一百元以上五百元以下罚款。
城市市容和环境卫生责任人对责任区内的积雪，应当及时清扫和铲除，违反规定的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_85481e54e05b_52 := inBand 10000 50000
theorem rule_85481e54e05b_52 (fen : Nat) :
    check_85481e54e05b_52 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_85481e54e05b_52 9999, check_85481e54e05b_52 10000, check_85481e54e05b_52 50000, check_85481e54e05b_52 50001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第五十三条　违反本条例规定，在市区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜的，予以警告，责令限期处理；逾期不处理的，予以没收，并处每只二十元以上一百元以下罚款。
对宠物在道路和其他公共场所产生的粪便，饲养人未及时清除的，责令清除；拒不清除的，处五十元以上二百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_85481e54e05b_53 := inBand 2000 10000
theorem rule_85481e54e05b_53 (fen : Nat) :
    check_85481e54e05b_53 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_85481e54e05b_53 1999, check_85481e54e05b_53 2000, check_85481e54e05b_53 10000, check_85481e54e05b_53 10001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第五十五条　违反本条例规定，随地吐痰、便溺，乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、包装袋等废弃物，乱倒污水，乱丢电池、荧光灯管、电子显示屏等有毒、有害物品的，责令改正，处二十元以上五十元以下罚款。
沿街散发商品广告、传单，擅自占道加工、制作、修理的，责令改正。拒不改正的，处二百元以上一千元以下罚款。
在街巷和居住区从事商业性屠宰家畜家禽和加工肉类、水产品等活动的，责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_85481e54e05b_55 := inBand 2000 5000
theorem rule_85481e54e05b_55 (fen : Nat) :
    check_85481e54e05b_55 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_85481e54e05b_55 1999, check_85481e54e05b_55 2000, check_85481e54e05b_55 5000, check_85481e54e05b_55 5001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第五十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_85481e54e05b_59 := reached 20260101
theorem rule_85481e54e05b_59 (d : Nat) (h : check_85481e54e05b_59 d) (later : Nat) (le : d ≤ later) :
    check_85481e54e05b_59 later := reached_later h le
example : ¬ check_85481e54e05b_59 20251231 ∧ check_85481e54e05b_59 20260101 := by
  unfold check_85481e54e05b_59 reached
  decide

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文
第四十四条　本条例自2024年12月30日起施行。
施行日 · 「本条例自2024年12月30日起施行。」
-/
def check_37a0abc9ece6_44 := reached 20241230
theorem rule_37a0abc9ece6_44 (d : Nat) (h : check_37a0abc9ece6_44 d) (later : Nat) (le : d ≤ later) :
    check_37a0abc9ece6_44 later := reached_later h le
example : ¬ check_37a0abc9ece6_44 20241229 ∧ check_37a0abc9ece6_44 20241230 := by
  unfold check_37a0abc9ece6_44 reached
  decide

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文
第四十四条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由市、县级人民政府综合执法部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县级人民政府综合执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a1c784951de7_44 := inBand 500000 5000000
theorem rule_a1c784951de7_44 (fen : Nat) :
    check_a1c784951de7_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a1c784951de7_44 499999, check_a1c784951de7_44 500000, check_a1c784951de7_44 5000000, check_a1c784951de7_44 5000001) =
    (false, true, true, false) := by decide

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文
第四十五条　违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由县级人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下罚款；对个人处五百元以上二千元以下罚款。
在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由所在地乡（镇）人民政府或者街道办事处责令改正，可以处五百元以上二千元以下罚款。
违反本条例规定，在禁止燃放的的时段和区域燃放烟花爆竹的，由公安机关依法予以处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a1c784951de7_45 := inBand 1000000 10000000
theorem rule_a1c784951de7_45 (fen : Nat) :
    check_a1c784951de7_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a1c784951de7_45 999999, check_a1c784951de7_45 1000000, check_a1c784951de7_45 10000000, check_a1c784951de7_45 10000001) =
    (false, true, true, false) := by decide

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文
第三十六条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_269d24d62c1c_36 := reached 20241101
theorem rule_269d24d62c1c_36 (d : Nat) (h : check_269d24d62c1c_36 d) (later : Nat) (le : d ≤ later) :
    check_269d24d62c1c_36 later := reached_later h le
example : ¬ check_269d24d62c1c_36 20241031 ∧ check_269d24d62c1c_36 20241101 := by
  unfold check_269d24d62c1c_36 reached
  decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文
第二十八条　在工业遗产保护范围内，禁止下列破坏或者危害工业遗产的行为：
（一）在工业遗产或者保护设施上涂污、刻划、张贴、攀登；
（二）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施；
（三）违规采矿、采砂、采石、取土、打井、挖建沟渠池塘改变地形地貌的行为；
（四）擅自迁移、拆除工业遗产；
（五）其他有损工业遗产保护的行为。
禁止行为 · 「在工业遗产保护范围内，禁止下列破坏或者危害工业遗产的行为：」
-/
def check_0f896e9abd33_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0f896e9abd33_28 (x1 x2 x3 x4 x5 : Bool) :
    check_0f896e9abd33_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0f896e9abd33_28, and_assoc]
example : (check_0f896e9abd33_28 false false false false false, check_0f896e9abd33_28 false false false false true, check_0f896e9abd33_28 true false false false false) =
    (false, true, true) := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文
第三十九条　违反本条例规定，在工业遗产保护范围内，有下列行为之一的，由文物行政主管部门责令其改正；拒不改正的，处二百元以上五百元以下罚款；情节严重的，处五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任：
（一）在工业遗产或者保护设施上涂污、刻划、张贴、攀登；
（二）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施；
（三）其他有损工业遗产保护行为的。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_0f896e9abd33_39 := inBand 20000 50000
theorem rule_0f896e9abd33_39 (fen : Nat) :
    check_0f896e9abd33_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_0f896e9abd33_39 19999, check_0f896e9abd33_39 20000, check_0f896e9abd33_39 50000, check_0f896e9abd33_39 50001) =
    (false, true, true, false) := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文
第四十条　违反本条例规定，在工业遗产保护范围内，擅自取土、打井、挖建沟渠池塘改变地形地貌的，由文物行政主管部门责令改正；情节较轻的，对单位处一万元以上二万元以下的罚款，对个人处一千元以上二千元以下的罚款；情节较重的，对单位处二万元以上五万元以下的罚款，对个人处二千元以上五千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_0f896e9abd33_40 := inBand 1000000 2000000
theorem rule_0f896e9abd33_40 (fen : Nat) :
    check_0f896e9abd33_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_0f896e9abd33_40 999999, check_0f896e9abd33_40 1000000, check_0f896e9abd33_40 2000000, check_0f896e9abd33_40 2000001) =
    (false, true, true, false) := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文
第四十一条　违反本条例规定，在工业遗产保护范围内，擅自采矿、采砂、采石的，由文物行政主管部门责令改正；情节较轻的，对单位处二万元以上五万元以下的罚款，对个人处二千元以上五千元以下的罚款；情节较重的，对单位处五万元以上十万元以下的罚款，对个人处五千元以上一万元以下的罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_0f896e9abd33_41 := inBand 2000000 5000000
theorem rule_0f896e9abd33_41 (fen : Nat) :
    check_0f896e9abd33_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0f896e9abd33_41 1999999, check_0f896e9abd33_41 2000000, check_0f896e9abd33_41 5000000, check_0f896e9abd33_41 5000001) =
    (false, true, true, false) := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文
第四十七条　本条例自2018年7月1日起施行。
施行日 · 「本条例自2018年7月1日起施行。」
-/
def check_0f896e9abd33_47 := reached 20180701
theorem rule_0f896e9abd33_47 (d : Nat) (h : check_0f896e9abd33_47 d) (later : Nat) (le : d ≤ later) :
    check_0f896e9abd33_47 later := reached_later h le
example : ¬ check_0f896e9abd33_47 20180630 ∧ check_0f896e9abd33_47 20180701 := by
  unfold check_0f896e9abd33_47 reached
  decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第十八条　经营快递业务的企业或者其分支机构根据业务需要，可以在乡镇（街道）、村（社区）、院校等特定区域开办快递末端网点，并应当自开办之日起二十日内向所在地邮政管理部门备案。
支持有资质的共配企业设立末端共配网点，并承担法律责任。
经营快递业务的企业、分支机构及备案末端网点经营者，应当采取有效措施保障用户合法权益，承担快递服务质量和安全责任。
日数余量 · 「自开办之日起二十日内」
-/
def check_21a3c99fbc5d_18 := remaining .day 20
theorem rule_21a3c99fbc5d_18 (used : Nat) :
    (∃ r : Int, check_21a3c99fbc5d_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_21a3c99fbc5d_18 .day 19, check_21a3c99fbc5d_18 .day 20, check_21a3c99fbc5d_18 .day 21, check_21a3c99fbc5d_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第三十二条　有下列情形之一的，智能快件箱运营企业不得开放智能快件箱接收交寄物品的功能：
（一）监控设备未运行或者被遮挡的；
（二）交寄物品、交寄行为被遮挡的；
（三）国家规定涉及安全保障的其他情形。
任一情形 · 「有下列情形之一的，智能快件箱运营企业不得开放智能快件箱接收交寄物品的功能：」
-/
def check_21a3c99fbc5d_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_21a3c99fbc5d_32 (x1 x2 x3 : Bool) :
    check_21a3c99fbc5d_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_21a3c99fbc5d_32, and_assoc]
example : (check_21a3c99fbc5d_32 false false false, check_21a3c99fbc5d_32 false false true, check_21a3c99fbc5d_32 true false false) =
    (false, true, true) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第四十八条　违反本条例规定，经营快递业务的企业或者其分支机构开办快递末端网点，未向所在地邮政管理部门备案的，由邮政管理部门责令改正，可以处五千元以上一万元以下罚款；情节严重的，处两万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_21a3c99fbc5d_48 := inBand 500000 1000000
theorem rule_21a3c99fbc5d_48 (fen : Nat) :
    check_21a3c99fbc5d_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_21a3c99fbc5d_48 499999, check_21a3c99fbc5d_48 500000, check_21a3c99fbc5d_48 1000000, check_21a3c99fbc5d_48 1000001) =
    (false, true, true, false) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第四十九条　违反本条例规定，经营快递业务的企业未制定包装操作规范或者操作规范未按要求备案的，由邮政管理部门责令限期改正，可以处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_21a3c99fbc5d_49 := inBand 300000 1000000
theorem rule_21a3c99fbc5d_49 (fen : Nat) :
    check_21a3c99fbc5d_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_21a3c99fbc5d_49 299999, check_21a3c99fbc5d_49 300000, check_21a3c99fbc5d_49 1000000, check_21a3c99fbc5d_49 1000001) =
    (false, true, true, false) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第五十一条　违反本条例规定，经营快递业务的企业存在抛扔、踩踏等野蛮分拣行为的，由邮政管理部门责令改正，处三千元以上一万元以下罚款；情节严重的，由邮政管理部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_21a3c99fbc5d_51 := inBand 300000 1000000
theorem rule_21a3c99fbc5d_51 (fen : Nat) :
    check_21a3c99fbc5d_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_21a3c99fbc5d_51 299999, check_21a3c99fbc5d_51 300000, check_21a3c99fbc5d_51 1000000, check_21a3c99fbc5d_51 1000001) =
    (false, true, true, false) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第五十二条　违反本条例规定，经营快递业务的企业违反快递服务标准、严重损害用户利益的，由邮政管理部门责令改正，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_21a3c99fbc5d_52 := inBand 500000 3000000
theorem rule_21a3c99fbc5d_52 (fen : Nat) :
    check_21a3c99fbc5d_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_21a3c99fbc5d_52 499999, check_21a3c99fbc5d_52 500000, check_21a3c99fbc5d_52 3000000, check_21a3c99fbc5d_52 3000001) =
    (false, true, true, false) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第五十三条　违反本条例规定，智能快件箱运营企业开放智能快件箱接收交寄物品功能，有下列情形之一的，由邮政管理部门处五千元以上一万元以下的罚款；情节严重的处一万元以上三万元以下的罚款：
（一）监控设备未运行或者被遮挡的；
（二）交寄物品、交寄行为被遮挡的；
（三）国家规定涉及安全保障的其他情形。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_21a3c99fbc5d_53 := inBand 500000 1000000
theorem rule_21a3c99fbc5d_53 (fen : Nat) :
    check_21a3c99fbc5d_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_21a3c99fbc5d_53 499999, check_21a3c99fbc5d_53 500000, check_21a3c99fbc5d_53 1000000, check_21a3c99fbc5d_53 1000001) =
    (false, true, true, false) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第五十五条　违反本条例规定，经营快递业务的企业未按规定处理用户投诉，或者未按规定配合邮政管理部门处理用户申诉的，由邮政管理部门责令改正，处三千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_21a3c99fbc5d_55 := inBand 300000 1000000
theorem rule_21a3c99fbc5d_55 (fen : Nat) :
    check_21a3c99fbc5d_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_21a3c99fbc5d_55 299999, check_21a3c99fbc5d_55 300000, check_21a3c99fbc5d_55 1000000, check_21a3c99fbc5d_55 1000001) =
    (false, true, true, false) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第六十一条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_21a3c99fbc5d_61 := reached 20221001
theorem rule_21a3c99fbc5d_61 (d : Nat) (h : check_21a3c99fbc5d_61 d) (later : Nat) (le : d ≤ later) :
    check_21a3c99fbc5d_61 later := reached_later h le
example : ¬ check_21a3c99fbc5d_61 20220930 ∧ check_21a3c99fbc5d_61 20221001 := by
  unfold check_21a3c99fbc5d_61 reached
  decide

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文
第二十四条　热线工作机构应当建立健全分级督办机制，承办单位有下列情形之一的，列入督办范围：
（一）职责范围内的诉求工单拒不签收的；
（二）诉求人多次反映同一诉求事项未解决的；
（三）多个诉求人集中反映同一类诉求事项未解决的；
（四）多次办理，诉求人对办理结果仍不满意的；
（五）诉求事项办理不力造成负面影响的；
（六）其他需要督办的情形。
任一情形 · 「热线工作机构应当建立健全分级督办机制，承办单位有下列情形之一的，列入督办范围：」
-/
def check_4ef4e43f5313_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4ef4e43f5313_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4ef4e43f5313_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4ef4e43f5313_24, and_assoc]
example : (check_4ef4e43f5313_24 false false false false false false, check_4ef4e43f5313_24 false false false false false true, check_4ef4e43f5313_24 true false false false false false) =
    (false, true, true) := by decide

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文
第四十三条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_4ef4e43f5313_43 := reached 20221101
theorem rule_4ef4e43f5313_43 (d : Nat) (h : check_4ef4e43f5313_43 d) (later : Nat) (le : d ≤ later) :
    check_4ef4e43f5313_43 later := reached_later h le
example : ¬ check_4ef4e43f5313_43 20221031 ∧ check_4ef4e43f5313_43 20221101 := by
  unfold check_4ef4e43f5313_43 reached
  decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第四十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_2d968b67fcb9_44 := reached 20240501
theorem rule_2d968b67fcb9_44 (d : Nat) (h : check_2d968b67fcb9_44 d) (later : Nat) (le : d ≤ later) :
    check_2d968b67fcb9_44 later := reached_later h le
example : ¬ check_2d968b67fcb9_44 20240430 ∧ check_2d968b67fcb9_44 20240501 := by
  unfold check_2d968b67fcb9_44 reached
  decide

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文
第三十六条　违反本条例规定，在河道管理范围内建设住宅、商业用房、办公用房、厂房等与河道保护和水工程运行管理无关建筑物的，由市、县级人民政府水行政主管部门责令其停止违法行为，限期拆除违法建筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，处一万元以上三万元以下的罚款；情节严重的，处三万元以上五万元以下的罚款；情节特别严重的，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_75e68386fdae_36 := inBand 1000000 3000000
theorem rule_75e68386fdae_36 (fen : Nat) :
    check_75e68386fdae_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_75e68386fdae_36 999999, check_75e68386fdae_36 1000000, check_75e68386fdae_36 3000000, check_75e68386fdae_36 3000001) =
    (false, true, true, false) := by decide

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文
第三十九条　违反本条例规定，在水库设计洪水位以下进行危害防洪、供水、水资源保护、水力发电、灌溉等建设活动的，由市、县级人民政府水行政主管部门责令其纠正违法行为，采取补救措施，可以并处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_75e68386fdae_39 := inBand 2000000 5000000
theorem rule_75e68386fdae_39 (fen : Nat) :
    check_75e68386fdae_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_75e68386fdae_39 1999999, check_75e68386fdae_39 2000000, check_75e68386fdae_39 5000000, check_75e68386fdae_39 5000001) =
    (false, true, true, false) := by decide

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文
第四十条　违反本条例规定，非管理人员操作河道上的涵闸闸门或者干扰河道管理单位正常工作的；降雨雪等造成河道堤顶泥泞禁止通行期间车辆通行的，由市、县级人民政府水行政主管部门责令其停止违法行为，可以并处二百元以上五百元以下的罚款;造成工程设施损害的，应当赔偿损失。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_75e68386fdae_40 := inBand 20000 50000
theorem rule_75e68386fdae_40 (fen : Nat) :
    check_75e68386fdae_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_75e68386fdae_40 19999, check_75e68386fdae_40 20000, check_75e68386fdae_40 50000, check_75e68386fdae_40 50001) =
    (false, true, true, false) := by decide

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文
第四十二条　违反本条例规定，侵占、毁坏、擅自移动堤防管理房、界桩、公示牌、堤防里程桩、堤顶（坝顶、闸代桥）限重限宽限高等河道相关设施，各类防汛设施，水文水质监测、测量和控制设施，以及其它相关环保、通信、照明、河岸地质监测等设施的，由县级水行政主管部门责令其限期改正，赔偿损失，可以处五百元以上一千元以下的罚款；后果严重的，可以处经济损失的三倍以上五倍以下的罚款，最高罚款不得超过五万元。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_75e68386fdae_42 := inBand 50000 100000
theorem rule_75e68386fdae_42 (fen : Nat) :
    check_75e68386fdae_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_75e68386fdae_42 49999, check_75e68386fdae_42 50000, check_75e68386fdae_42 100000, check_75e68386fdae_42 100001) =
    (false, true, true, false) := by decide

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文
第四十四条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_75e68386fdae_44 := reached 20200701
theorem rule_75e68386fdae_44 (d : Nat) (h : check_75e68386fdae_44 d) (later : Nat) (le : d ≤ later) :
    check_75e68386fdae_44 later := reached_later h le
example : ¬ check_75e68386fdae_44 20200630 ∧ check_75e68386fdae_44 20200701 := by
  unfold check_75e68386fdae_44 reached
  decide

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文
第十九条　在清西陵保护范围内，禁止下列行为：
（一）未经批准，进行其他建设工程或者爆破、钻探、挖掘等作业；
（二）未经批准，使用无人机或者其他飞行器低空飞行、拍摄；
（三）打井、挖渠、挖砂、取土、埋坟立碑；
（四）生产、经营、存放、携带危及文物安全的易燃、易爆和腐蚀性物品；
（五）吸烟、乱丢火种、燃放烟花爆竹、祭祀用火。
禁止行为 · 「在清西陵保护范围内，禁止下列行为：」
-/
def check_4166e0b9b397_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4166e0b9b397_19 (x1 x2 x3 x4 x5 : Bool) :
    check_4166e0b9b397_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4166e0b9b397_19, and_assoc]
example : (check_4166e0b9b397_19 false false false false false, check_4166e0b9b397_19 false false false false true, check_4166e0b9b397_19 true false false false false) =
    (false, true, true) := by decide

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文
第二十条　在建设控制地带内，禁止下列行为：
（一）新建、改建、扩建的建筑物、构筑物、道路管线和其他工程建设影响历史风貌和自然环境；
（二）村镇建设违反清西陵总体规划。
禁止行为 · 「在建设控制地带内，禁止下列行为：」
-/
def check_4166e0b9b397_20 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4166e0b9b397_20 (x1 x2 : Bool) :
    check_4166e0b9b397_20 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4166e0b9b397_20]
example : (check_4166e0b9b397_20 false false, check_4166e0b9b397_20 false true, check_4166e0b9b397_20 true false) =
    (false, true, true) := by decide

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文
第二十一条　禁止下列污染地表水体和地下水体的行为：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（三）向水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水；
（四）向水体排放含有不符合国家有关放射性污染防治规定和标准的低放射性物质的废水；
（五）向水体排放未经消毒处理且不符合国家有关标准的含病原体的污水；
（六）向水体倾倒、排放工业废渣、城镇垃圾和其他废弃物；
（七）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（八）在河流、渠道、淀库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物；
（九）利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物；
（十）有关法律法规规定的其他污染水体的行为。
禁止行为 · 「禁止下列污染地表水体和地下水体的行为：」
-/
def check_78435a9a53f3_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_78435a9a53f3_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_78435a9a53f3_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_78435a9a53f3_21, and_assoc]
example : (check_78435a9a53f3_21 false false false false false false false false false false, check_78435a9a53f3_21 false false false false false false false false false true, check_78435a9a53f3_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染。逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。情节较轻的，处十万元以上三十万元以下的罚款；情节较重的，处三十万元以上一百万元以下的罚款。情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二）向水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水；
（三）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_78435a9a53f3_42 := inBand 10000000 30000000
theorem rule_78435a9a53f3_42 (fen : Nat) :
    check_78435a9a53f3_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_78435a9a53f3_42 9999999, check_78435a9a53f3_42 10000000, check_78435a9a53f3_42 30000000, check_78435a9a53f3_42 30000001) =
    (false, true, true, false) := by decide

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文
第四十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染。逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。情节较轻的，处二万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款；情节特别严重的，处十万元以上二十万元以下的罚款：
（一）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（二）向水体排放含有不符合国家有关放射性污染防治规定和标准的低放射性物质的废水；
（三）向水体排放未经消毒处理且不符合国家有关标准的含病原体的污水；
（四）向水体倾倒、排放工业废渣、城镇垃圾和其他废弃物；
（五）在河流、渠道、淀库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_78435a9a53f3_43 := inBand 2000000 5000000
theorem rule_78435a9a53f3_43 (fen : Nat) :
    check_78435a9a53f3_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_78435a9a53f3_43 1999999, check_78435a9a53f3_43 2000000, check_78435a9a53f3_43 5000000, check_78435a9a53f3_43 5000001) =
    (false, true, true, false) := by decide

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文
第四十八条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_78435a9a53f3_48 := reached 20190701
theorem rule_78435a9a53f3_48 (d : Nat) (h : check_78435a9a53f3_48 d) (later : Nat) (le : d ≤ later) :
    check_78435a9a53f3_48 later := reached_later h le
example : ¬ check_78435a9a53f3_48 20190630 ∧ check_78435a9a53f3_48 20190701 := by
  unfold check_78435a9a53f3_48 reached
  decide

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文
第十四条　在白石山景区内禁止下列行为：
（一）攀折林木花草；
（二）损毁或者擅自移动景区内设立的界碑及标志牌；
（三）倒卖景区门票，在指定地点、区域外揽客、兜售商品等影响景区管理秩序的行为；
（四）开山、采石、挖土、取沙、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的行为；
（五）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（六）刻划、涂污文物古迹、景物或者设施；
（七）携带火种进入核心景区；
（八）乱扔垃圾；
（九）砍伐或者损毁古树名木；
（十）捕猎野生动物和采集珍贵野生植物；
（十一）其他破坏生态和景观的行为。
禁止行为 · 「在白石山景区内禁止下列行为：」
-/
def check_0fd1376cb0b7_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_0fd1376cb0b7_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_0fd1376cb0b7_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_0fd1376cb0b7_14, and_assoc]
example : (check_0fd1376cb0b7_14 false false false false false false false false false false false, check_0fd1376cb0b7_14 false false false false false false false false false false true, check_0fd1376cb0b7_14 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文
第十九条　违反本条例规定，在禁牧区域内放养羊、牛等草食性牲畜的，由市、县级人民政府自然资源主管部门责令其停止违法行为，拒不改正的，可以按每只羊处以三十元以上五十元以下罚款，每头牛、马、骡、驴等较大型草食性牲畜处以六十元以上一百元以下罚款。
致使森林、林木受到毁坏的，依法赔偿损失，补种毁坏株数一倍以上三倍以下的树木。拒不补种树木或者补种不符合国家有关规定的，由县级人民政府自然资源主管部门组织代为补种，所需费用由违法者支付。
罚款区间 · 「三十元以上五十元以下罚款」
-/
def check_c6b513582776_19 := inBand 3000 5000
theorem rule_c6b513582776_19 (fen : Nat) :
    check_c6b513582776_19 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (check_c6b513582776_19 2999, check_c6b513582776_19 3000, check_c6b513582776_19 5000, check_c6b513582776_19 5001) =
    (false, true, true, false) := by decide

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文
第二十五条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_c6b513582776_25 := reached 20200701
theorem rule_c6b513582776_25 (d : Nat) (h : check_c6b513582776_25 d) (later : Nat) (le : d ≤ later) :
    check_c6b513582776_25 later := reached_later h le
example : ¬ check_c6b513582776_25 20200630 ∧ check_c6b513582776_25 20200701 := by
  unfold check_c6b513582776_25 reached
  decide

end LocalLaw.Supplement
