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

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文
第三十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_53de64e33115_35 := reached 20250101
theorem rule_53de64e33115_35 (d : Nat) (h : check_53de64e33115_35 d) (later : Nat) (le : d ≤ later) :
    check_53de64e33115_35 later := reached_later h le
example : ¬ check_53de64e33115_35 20241231 ∧ check_53de64e33115_35 20250101 := by
  unfold check_53de64e33115_35 reached
  decide

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文
第五十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_0a599f01b7f1_50 := reached 20240501
theorem rule_0a599f01b7f1_50 (d : Nat) (h : check_0a599f01b7f1_50 d) (later : Nat) (le : d ≤ later) :
    check_0a599f01b7f1_50 later := reached_later h le
example : ¬ check_0a599f01b7f1_50 20240430 ∧ check_0a599f01b7f1_50 20240501 := by
  unfold check_0a599f01b7f1_50 reached
  decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第二十八条　热用户用热应当向供热企业提出申请。供热企业应当在收到用热申请后七日内对申请人的用热设施进行现场查勘，符合供热条件的，与申请人签订供用热合同并办理供用热手续。对不符合供热条件的，应当提出整改措施，整改后符合供热条件的应当予以办理供用热手续。
变更用热面积、用热量以及其他用热登记事项的，热用户应当向供热企业申请办理变更手续。供热企业应当在收到热用户的变更申请后及时办理相关变更手续。 
日数余量 · 「七日内」
-/
def check_bc7809cddabc_28 := remaining .day 7
theorem rule_bc7809cddabc_28 (used : Nat) :
    (∃ r : Int, check_bc7809cddabc_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bc7809cddabc_28 .day 6, check_bc7809cddabc_28 .day 7, check_bc7809cddabc_28 .day 8, check_bc7809cddabc_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第三十条　热用户停止或者恢复用热的，应当于当年10月15日前书面告知供热企业或者供热企业委托的物业服务企业，供热企业或者物业服务企业应当在七日内为热用户办理停止或者恢复用热手续。未按照规定办理相关手续的，上年报停热用户在当年11月10日前未交纳全额热费的视为继续报停，上年报停热用户于当年11月10日前交纳全额热费的视为要求开通用热。
供热企业不得因部分热用户欠交热费，停止向其他已交纳热费的热用户供热或者降低供热标准。
日数余量 · 「七日内」
-/
def check_bc7809cddabc_30 := remaining .day 7
theorem rule_bc7809cddabc_30 (used : Nat) :
    (∃ r : Int, check_bc7809cddabc_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bc7809cddabc_30 .day 6, check_bc7809cddabc_30 .day 7, check_bc7809cddabc_30 .day 8, check_bc7809cddabc_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第四十一条　供热企业接到热用户投诉后，应当按照下列规定处理：
（一）对涉及供热设施漏气、漏水的投诉，应当在接到投诉后一小时内到达现场处理,并提供维修服务。
（二）对涉及供热温度等有关供热质量的投诉，在采暖期开始后的十日内，应当在接到投诉后五小时内到达现场处理；在采暖期的其他时间，应当在接到投诉后二小时内到达现场处理。
日数余量 · 「十日内」
-/
def check_bc7809cddabc_41 := remaining .day 10
theorem rule_bc7809cddabc_41 (used : Nat) :
    (∃ r : Int, check_bc7809cddabc_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_bc7809cddabc_41 .day 9, check_bc7809cddabc_41 .day 10, check_bc7809cddabc_41 .day 11, check_bc7809cddabc_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第四十七条　热用户有下列情形之一，造成安装采暖设施房间的温度低于达标温度的，应自行承担责任：
（一）房屋室内楼层净高超过规范要求的；
（二）擅自改动室内供热设施的；
（三）装饰装修或者以其他方式遮挡室内供热设施影响供热效果的；
（四）自行设计、建设的室内采暖设施与供热系统不匹配的；
（五）应当自行承担责任的其他情形。
任一情形 · 「热用户有下列情形之一，造成安装采暖设施房间的温度低于达标温度的，应自行承担责任：」
-/
def check_bc7809cddabc_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bc7809cddabc_47 (x1 x2 x3 x4 x5 : Bool) :
    check_bc7809cddabc_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bc7809cddabc_47, and_assoc]
example : (check_bc7809cddabc_47 false false false false false, check_bc7809cddabc_47 false false false false true, check_bc7809cddabc_47 true false false false false) =
    (false, true, true) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第五十一条　违反本条例规定，供热企业擅自中断或者停止供热、停业的，由供热主管部门给予警告，责令限期改正，并处十万元以上五十万元以下罚款；情节严重的，吊销供热经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_bc7809cddabc_51 := inBand 10000000 50000000
theorem rule_bc7809cddabc_51 (fen : Nat) :
    check_bc7809cddabc_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_bc7809cddabc_51 9999999, check_bc7809cddabc_51 10000000, check_bc7809cddabc_51 50000000, check_bc7809cddabc_51 50000001) =
    (false, true, true, false) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第五十二条　违反本条例规定，供热企业擅自推迟供热、提前结束供热或者拒绝热用户直接交纳热费的，由供热主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bc7809cddabc_52 := inBand 1000000 5000000
theorem rule_bc7809cddabc_52 (fen : Nat) :
    check_bc7809cddabc_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bc7809cddabc_52 999999, check_bc7809cddabc_52 1000000, check_bc7809cddabc_52 5000000, check_bc7809cddabc_52 5000001) =
    (false, true, true, false) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第五十四条　违反本条例规定，利用地热能供热未按照规定申请批准或者未按照国家和省相关技术规范建设、运行的，由水行政主管部门责令停止违法行为，限期改正，并可处二万元以上十万元以下罚款；逾期不改正的，由水行政主管部门组织拆除或者封闭，所需费用由违法者承担。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_bc7809cddabc_54 := inBand 2000000 10000000
theorem rule_bc7809cddabc_54 (fen : Nat) :
    check_bc7809cddabc_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_bc7809cddabc_54 1999999, check_bc7809cddabc_54 2000000, check_bc7809cddabc_54 10000000, check_bc7809cddabc_54 10000001) =
    (false, true, true, false) := by decide

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第五十五条　违反本条例第三十八条规定，单位和个人有危害供热设施行为的，由供热主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处三万元以上十万元以下罚款，对个人处五千元以下罚款；造成损失的，依法承担赔偿责任；构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_bc7809cddabc_55 := inBand 3000000 10000000
theorem rule_bc7809cddabc_55 (fen : Nat) :
    check_bc7809cddabc_55 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_bc7809cddabc_55 2999999, check_bc7809cddabc_55 3000000, check_bc7809cddabc_55 10000000, check_bc7809cddabc_55 10000001) =
    (false, true, true, false) := by decide

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文
第三十三条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_6fca230784dc_33 := reached 20230301
theorem rule_6fca230784dc_33 (d : Nat) (h : check_6fca230784dc_33 d) (later : Nat) (le : d ≤ later) :
    check_6fca230784dc_33 later := reached_later h le
example : ¬ check_6fca230784dc_33 20230228 ∧ check_6fca230784dc_33 20230301 := by
  unfold check_6fca230784dc_33 reached
  decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第九条　实行狂犬病免疫制度。农业农村部门应当按照合理布局、方便接种的原则设置犬只免疫网点，组织狂犬病免疫接种工作。
养犬人应当在以下时限将犬只送至犬只免疫网点接受狂犬病免疫接种，取得狂犬病免疫证明：
（一）幼犬自出生满三个月之日起十五日内；
（二）已经免疫的犬只在免疫间隔期满前；
（三）其他犬只，自养犬人取得犬只之日起十五日内。
日数余量 · 「自出生满三个月之日起十五日内」
-/
def check_617c9c77aa82_9 := remaining .day 15
theorem rule_617c9c77aa82_9 (used : Nat) :
    (∃ r : Int, check_617c9c77aa82_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_617c9c77aa82_9 .day 14, check_617c9c77aa82_9 .day 15, check_617c9c77aa82_9 .day 16, check_617c9c77aa82_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第十条　实行养犬登记制度。公安机关应当向社会公布养犬登记办理地点和网络平台。
养犬人应当自取得狂犬病免疫证明之日起十五日内，携带犬只到公安机关公布的地点或者网络平台办理养犬登记。办理养犬登记应当提交下列材料：
（一）养犬人身份证明；
（二）犬只狂犬病免疫证明；
（三）养犬人房产证明或者房屋租赁合同；
（四）登记机关要求的其他材料。
日数余量 · 「自取得狂犬病免疫证明之日起十五日内」
-/
def check_617c9c77aa82_10 := remaining .day 15
theorem rule_617c9c77aa82_10 (used : Nat) :
    (∃ r : Int, check_617c9c77aa82_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_617c9c77aa82_10 .day 14, check_617c9c77aa82_10 .day 15, check_617c9c77aa82_10 .day 16, check_617c9c77aa82_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第十一条　公安机关收到养犬人提交的养犬登记材料，应当在一个工作日内审查完毕。经审查合格的，予以登记，并发放养犬登记证和犬只标识牌；对审查不合格的，不予登记，应当说明理由，并告知申请人十日内将犬只自行处置或者送到犬只收容救助留检场所。
养犬登记证、犬只标识牌毁损、遗失的，养犬人应当在十五日内补办；禁止伪造、变造、买卖养犬登记证和犬只标识牌。
工作日数余量 · 「一个工作日内」
-/
def check_617c9c77aa82_11 := remaining .workday 1
theorem rule_617c9c77aa82_11 (used : Nat) :
    (∃ r : Int, check_617c9c77aa82_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_617c9c77aa82_11 .workday 0, check_617c9c77aa82_11 .workday 1, check_617c9c77aa82_11 .workday 2, check_617c9c77aa82_11 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第十七条　实行犬只收容救助制度。县区人民政府应当设立或者通过购买服务方式委托第三方设立犬只收容救助留检场所。犬只收容救助留检场所收容救助留检流浪、走失、送交的犬只。
犬只收容救助留检场所应当建立收容救助留检犬只信息平台，设置犬只登记信息免费查询等功能。对有登记信息的走失犬只，应当自被收容之日起三日内通知养犬人认领；无法通知或者未登记的，应当在三日内发布招领公告。养犬人认领犬只的，应当承担犬只在收容救助留检场所期间产生的费用。
收容救助的犬只可以由符合养犬条件的养犬人领养。
鼓励社会团体依法参与犬只救助活动。
日数余量 · 「自被收容之日起三日内」
-/
def check_617c9c77aa82_17 := remaining .day 3
theorem rule_617c9c77aa82_17 (used : Nat) :
    (∃ r : Int, check_617c9c77aa82_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_617c9c77aa82_17 .day 2, check_617c9c77aa82_17 .day 3, check_617c9c77aa82_17 .day 4, check_617c9c77aa82_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第二十三条　违反本条例规定，有下列行为之一的，由公安机关予以处罚:
（一）不按照规定办理养犬登记的，责令限期改正，并处每只二百元罚款；逾期未改正的，处每只一千元罚款。
（二）不按照规定申请办理延续登记或者不按照规定补办、变更、注销养犬登记证、补办犬只标识牌的，责令限期改正；逾期未改正的，处每只五百元罚款。
（三）饲养烈性犬、大型犬的，没收犬只，并处每只二千元罚款。
（四）放任犬只自行出户或者携带犬只出户未束牵引带的，处五十元以上一百元以下的罚款。
（五）遗弃、虐待犬只的，责令改正，并处二百元以上五百元以下的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_617c9c77aa82_23 := inBand 5000 10000
theorem rule_617c9c77aa82_23 (fen : Nat) :
    check_617c9c77aa82_23 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_617c9c77aa82_23 4999, check_617c9c77aa82_23 5000, check_617c9c77aa82_23 10000, check_617c9c77aa82_23 10001) =
    (false, true, true, false) := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第二十四条　违反本条例规定，未即时清除犬只粪便的，由城市管理部门处五十元以上一百元以下的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_617c9c77aa82_24 := inBand 5000 10000
theorem rule_617c9c77aa82_24 (fen : Nat) :
    check_617c9c77aa82_24 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_617c9c77aa82_24 4999, check_617c9c77aa82_24 5000, check_617c9c77aa82_24 10000, check_617c9c77aa82_24 10001) =
    (false, true, true, false) := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第二十七条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_617c9c77aa82_27 := reached 20220301
theorem rule_617c9c77aa82_27 (d : Nat) (h : check_617c9c77aa82_27 d) (later : Nat) (le : d ≤ later) :
    check_617c9c77aa82_27 later := reached_later h le
example : ¬ check_617c9c77aa82_27 20220228 ∧ check_617c9c77aa82_27 20220301 := by
  unfold check_617c9c77aa82_27 reached
  decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文
第六十四条　负责地方性法规实施的单位，应当自制定、修改的地方性法规实施满一年之日起三十日内，向市人民代表大会常务委员会书面报告地方性法规实施情况。
日数余量 · 「自制定、修改的地方性法规实施满一年之日起三十日内」
-/
def check_fa0e2ee84748_64 := remaining .day 30
theorem rule_fa0e2ee84748_64 (used : Nat) :
    (∃ r : Int, check_fa0e2ee84748_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fa0e2ee84748_64 .day 29, check_fa0e2ee84748_64 .day 30, check_fa0e2ee84748_64 .day 31, check_fa0e2ee84748_64 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文
第十五条　地下管线工程开工前，地下管线建设单位应当向自然资源和规划主管部门申请规划验线，自然资源和规划主管部门应当在三个工作日内完成现场验线，验线合格后方可开工建设。
工作日数余量 · 「三个工作日内」
-/
def check_8097b877f607_15 := remaining .workday 3
theorem rule_8097b877f607_15 (used : Nat) :
    (∃ r : Int, check_8097b877f607_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_8097b877f607_15 .workday 2, check_8097b877f607_15 .workday 3, check_8097b877f607_15 .workday 4, check_8097b877f607_15 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文
第三十九条　违反本条例第十五条规定，地下管线工程未申请规划验线或者规划验线不合格，擅自开工建设的，由自然资源和规划主管部门责令停止建设，限期改正，补办相关手续；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_8097b877f607_39 := inBand 1000000 3000000
theorem rule_8097b877f607_39 (fen : Nat) :
    check_8097b877f607_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8097b877f607_39 999999, check_8097b877f607_39 1000000, check_8097b877f607_39 3000000, check_8097b877f607_39 3000001) =
    (false, true, true, false) := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文
第四十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_8097b877f607_43 := reached 20240101
theorem rule_8097b877f607_43 (d : Nat) (h : check_8097b877f607_43 d) (later : Nat) (le : d ≤ later) :
    check_8097b877f607_43 later := reached_later h le
example : ¬ check_8097b877f607_43 20231231 ∧ check_8097b877f607_43 20240101 := by
  unfold check_8097b877f607_43 reached
  decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第二十条　城乡规划报送审批前，规划组织编制机关应当在政府（部门）网站、主要新闻媒体、规划展示场所将城乡规划草案予以公告，并采取论证会、听证会等方式征求专家和公众的意见。公告时间不得少于三十日。
规划组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
规划组织编制机关应当在城乡规划获得批准后三十日内，向社会公布规划的主要内容和图纸，法律、法规规定不得公布的内容除外。公布时间不得少于三十日。
日数余量 · 「三十日内」
-/
def check_9565b474d907_20 := remaining .day 30
theorem rule_9565b474d907_20 (used : Nat) :
    (∃ r : Int, check_9565b474d907_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9565b474d907_20 .day 29, check_9565b474d907_20 .day 30, check_9565b474d907_20 .day 31, check_9565b474d907_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第五十三条　任何单位和个人有权对城乡规划的制定、修改、实施、监督检查提出意见建议，有权投诉、举报违反城乡规划的行为。城乡规划主管部门、城乡规划执法部门和镇（乡）人民政府、街道办事处应当建立违法建设举报制度，并向社会公布违法建设举报电话、电子邮箱等。
有关部门和镇（乡）人民政府、街道办事处应当自接到违法建设投诉、举报之日起三日内组织核查、处理，处理决定或者处理结果及时反馈投诉人、举报人，并对投诉人、举报人的身份信息予以保密。对不属于其职责范围内的事项，应当及时移送负有监督管理职责的有关部门，并告知投诉人、举报人。
日数余量 · 「自接到违法建设投诉、举报之日起三日内」
-/
def check_9565b474d907_53 := remaining .day 3
theorem rule_9565b474d907_53 (used : Nat) :
    (∃ r : Int, check_9565b474d907_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9565b474d907_53 .day 2, check_9565b474d907_53 .day 3, check_9565b474d907_53 .day 4, check_9565b474d907_53 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第五十七条　建设单位和个人违反本条例第四十三条第一款规定的，由城乡规划执法部门责令停止施工，限期改正，补办相关手续；逾期不改正的，处一万元以上三万元以下罚款。
建设单位和个人违反本条例第四十一条第二款、第四十三条第二款规定的，由城乡规划执法部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9565b474d907_57 := inBand 1000000 3000000
theorem rule_9565b474d907_57 (fen : Nat) :
    check_9565b474d907_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9565b474d907_57 999999, check_9565b474d907_57 1000000, check_9565b474d907_57 3000000, check_9565b474d907_57 3000001) =
    (false, true, true, false) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第五十八条　本条例自2019年 1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_9565b474d907_58 := reached 20190101
theorem rule_9565b474d907_58 (d : Nat) (h : check_9565b474d907_58 d) (later : Nat) (le : d ≤ later) :
    check_9565b474d907_58 later := reached_later h le
example : ¬ check_9565b474d907_58 20181231 ∧ check_9565b474d907_58 20190101 := by
  unfold check_9565b474d907_58 reached
  decide

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文
第二十条　城市绿化工程建设单位在工程设计使用年限内对建设工程质量负责。
城市绿化工程竣工验收合格之日起三十日内，建设单位应当在绿地明显位置设置永久性标牌，公示绿地平面图、绿地面积等内容。
日数余量 · 「三十日内」
-/
def check_599dd72c644a_20 := remaining .day 30
theorem rule_599dd72c644a_20 (used : Nat) :
    (∃ r : Int, check_599dd72c644a_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_599dd72c644a_20 .day 29, check_599dd72c644a_20 .day 30, check_599dd72c644a_20 .day 31, check_599dd72c644a_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文
第二十六条　城市绿地内禁止下列行为：
（一）钉刺、刻划树木，剥损树皮、掘取树根，攀折花木、采摘果实，在树木上拴系绳索、捆绑电缆等；
（二）向树穴、树池、绿化带内倾倒热水、油污、化学物品等有毒有害物质，硬化树穴、树池等；
（三）踩踏草坪、窃取花草；
（四）在绿地内开垦种植、饲养动物、焚烧物品、倾倒或者填埋垃圾等；
（五）擅自在绿地内挖坑取土、停放车辆、堆放物品、搭棚建房等；
（六）损坏树木支架、栏杆、花坛、座椅、照明等设施；
（七）违反相关标准和技术规范修剪、移植树木花草；
（八）其他损害城市绿化及绿化设施的行为。
禁止行为 · 「城市绿地内禁止下列行为：」
-/
def check_599dd72c644a_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_599dd72c644a_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_599dd72c644a_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_599dd72c644a_26, and_assoc]
example : (check_599dd72c644a_26 false false false false false false false false, check_599dd72c644a_26 false false false false false false false true, check_599dd72c644a_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文
第三十条　因抢险救灾等紧急情况需要砍伐树木或者临时占用绿地的，相关单位或者个人可以先行处理，并在抢险救灾等紧急情况结束之日起三个工作日内补办相关手续。
因生产、交通等事故原因损毁城市绿地树木花草或者绿化设施的，应当恢复原状或者赔偿损失。
工作日数余量 · 「三个工作日内」
-/
def check_599dd72c644a_30 := remaining .workday 3
theorem rule_599dd72c644a_30 (used : Nat) :
    (∃ r : Int, check_599dd72c644a_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_599dd72c644a_30 .workday 2, check_599dd72c644a_30 .workday 3, check_599dd72c644a_30 .workday 4, check_599dd72c644a_30 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文
第三十六条　违反本条例第十五条规定，工程建设项目附属绿化工程未在主体工程投入使用后第二个年度绿化季节完成的，责令限期完成；逾期不完成的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_599dd72c644a_36 := inBand 1000000 5000000
theorem rule_599dd72c644a_36 (fen : Nat) :
    check_599dd72c644a_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_599dd72c644a_36 999999, check_599dd72c644a_36 1000000, check_599dd72c644a_36 5000000, check_599dd72c644a_36 5000001) =
    (false, true, true, false) := by decide

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文
第三十八条　违反本条例第二十八条第一款规定，擅自占用城市绿化用地的，责令限期退还，恢复原状，可以并处一万元以上十万元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_599dd72c644a_38 := inBand 1000000 10000000
theorem rule_599dd72c644a_38 (fen : Nat) :
    check_599dd72c644a_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_599dd72c644a_38 999999, check_599dd72c644a_38 1000000, check_599dd72c644a_38 10000000, check_599dd72c644a_38 10000001) =
    (false, true, true, false) := by decide

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文
第三十九条　违反本条例第二十八条第二款规定，临时占用期满，未能清场退地并恢复原状的，可以按照所占绿化用地面积处以每平方米一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_599dd72c644a_39 := inBand 10000 50000
theorem rule_599dd72c644a_39 (fen : Nat) :
    check_599dd72c644a_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_599dd72c644a_39 9999, check_599dd72c644a_39 10000, check_599dd72c644a_39 50000, check_599dd72c644a_39 50001) =
    (false, true, true, false) := by decide

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文
第四十五条　任何单位或者个人不得有下列行为：
（一）随地吐痰或者便溺；
（二）乱扔果皮、纸屑、烟蒂、口香糖、塑料袋、饮料瓶（盒）等废弃物；
（三）随意倾倒或者排放污水、粪便；
（四）随意焚烧落叶、垃圾、祭祀物品或者其他废弃物；
（五）其他影响城镇环境卫生的行为。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_8a8b041c14cb_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8a8b041c14cb_45 (x1 x2 x3 x4 x5 : Bool) :
    check_8a8b041c14cb_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8a8b041c14cb_45, and_assoc]
example : (check_8a8b041c14cb_45 false false false false false, check_8a8b041c14cb_45 false false false false true, check_8a8b041c14cb_45 true false false false false) =
    (false, true, true) := by decide

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文
第四十八条　违反本条例规定，有下列行为之一的，由城市管理行政主管部门或者其他负有监督管理职责的部门责令其停止违法行为，采取补救措施，并按照下列规定予以处罚：
（一）未经批准或者未按照批准的要求占用城镇道路和公共场地搭建建筑物、构筑物或者设置其他设施的，可以处二万元以下的罚款；
（二）占用城镇道路摆摊设点、装卸货物的，沿街门店的经营者超出门窗或者外墙摆卖商品、占道作业的，允许设置的经营性商亭超出亭体摆卖商品的，便民摊点超出划定区域摆卖商品、占道作业的，可以处一百元以上一千元以下的罚款；
（三）在城镇道路以及城镇道路两侧建筑物的顶部、墙体外、阳（平）台外、窗外堆放、吊挂、晾晒有碍城镇容貌或者影响他人安全的物品的，可以处一百元以上二百元以下的罚款；
（四）未经批准或者未按照批准的位置、面积、期限挖掘城镇道路或者未及时清理现场并恢复城镇道路原状的，可以处二万元以下的罚款；
（五）未及时对城镇道路上丢失、破损、移位的井盖、沟盖、雨箅等设施进行补装、更换、正位的，未及时清理路面杂物的，可以对有关责任单位处二万元以下的罚款；
（六）露天强弱电线缆未按照规定限期入地、暂不能入地未进行扎束凌乱悬挂的，可以对产权人或者管理人处一千元以上五千元以下的罚款；
（七）未经批准或者未按照批准的要求设置大型户外广告的，可以处二千元以上二万元以下的罚款；
（八）在建筑物、构筑物的外墙、楼道以及公共设施、路面、立杆、树木等物体表面张贴、涂写、刻画或者未经批准张挂、张贴宣传品的，可以对张贴、涂写、刻画人处一百元以上一千元以下的罚款，对发布人处两千元以上两万元以下的罚款；
（九）在户外公共场所散发商业广告、传单等宣传品的，可以对散发人处二百元以上二千元以下的罚款，对发布人处两千元以上两万元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理行政主管部门或者其他负有监督管理职责的部门责令其停止违法行为，采取补救措施，并按照下列规定予以处罚：」
-/
def check_8a8b041c14cb_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8a8b041c14cb_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8a8b041c14cb_48 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8a8b041c14cb_48, and_assoc]
example : (check_8a8b041c14cb_48 false false false false false false false false false, check_8a8b041c14cb_48 false false false false false false false false true, check_8a8b041c14cb_48 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文
第二十二条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_a34fb5399ec2_22 := reached 20200101
theorem rule_a34fb5399ec2_22 (d : Nat) (h : check_a34fb5399ec2_22 d) (later : Nat) (le : d ≤ later) :
    check_a34fb5399ec2_22 later := reached_later h le
example : ¬ check_a34fb5399ec2_22 20191231 ∧ check_a34fb5399ec2_22 20200101 := by
  unfold check_a34fb5399ec2_22 reached
  decide

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_309a301c4f9c_30 := reached 20230101
theorem rule_309a301c4f9c_30 (d : Nat) (h : check_309a301c4f9c_30 d) (later : Nat) (le : d ≤ later) :
    check_309a301c4f9c_30 later := reached_later h le
example : ¬ check_309a301c4f9c_30 20221231 ∧ check_309a301c4f9c_30 20230101 := by
  unfold check_309a301c4f9c_30 reached
  decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文
第三十五条　违反本条例第十八条第一款、第二款、第五款规定的，由生态环境主管部门责令停止违法行为，采取治理措施，消除污染，处以罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。违反本条例第十八条第一款、第二款规定的，处二万元以上二十万元以下的罚款；违反本条例第十八条第五款规定的，处十万元以上一百万元以下的罚款。
违反本条例第十八条第四款规定的，由城镇排水主管部门责令其停止违法行为，限期采取治理措施，处五万元以上五十万元以下的罚款；造成损害的，依法承担赔偿责任。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0556c9396557_35 := inBand 2000000 20000000
theorem rule_0556c9396557_35 (fen : Nat) :
    check_0556c9396557_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0556c9396557_35 1999999, check_0556c9396557_35 2000000, check_0556c9396557_35 20000000, check_0556c9396557_35 20000001) =
    (false, true, true, false) := by decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文
第三十六条　违反本条例第二十八条第三款、第五款、第六款、第七款规定的，由生态环境主管部门或者其他负有监督管理职责的部门责令停止违法行为，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款。
违反本条例第二十八条第四款规定的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_0556c9396557_36 := inBand 2000000 10000000
theorem rule_0556c9396557_36 (fen : Nat) :
    check_0556c9396557_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0556c9396557_36 1999999, check_0556c9396557_36 2000000, check_0556c9396557_36 10000000, check_0556c9396557_36 10000001) =
    (false, true, true, false) := by decide

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文
第十六条　违反本条例规定，酒店、宾馆以及从事庆典、婚庆、殡仪服务的单位和个人，在禁止燃放烟花爆竹的区域、场所和时间，为服务对象提供燃放烟花爆竹相关服务的，由公安部门责令停止违法行为，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_2939248d8d4e_16 := inBand 100000 500000
theorem rule_2939248d8d4e_16 (fen : Nat) :
    check_2939248d8d4e_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2939248d8d4e_16 99999, check_2939248d8d4e_16 100000, check_2939248d8d4e_16 500000, check_2939248d8d4e_16 500001) =
    (false, true, true, false) := by decide

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文
第十七条　违反本条例规定，未经许可举办焰火晚会以及其他大型焰火燃放活动，或者焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安部门责令停止燃放，对责任单位处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_2939248d8d4e_17 := inBand 1000000 5000000
theorem rule_2939248d8d4e_17 (fen : Nat) :
    check_2939248d8d4e_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2939248d8d4e_17 999999, check_2939248d8d4e_17 1000000, check_2939248d8d4e_17 5000000, check_2939248d8d4e_17 5000001) =
    (false, true, true, false) := by decide

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文
第二十条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_2939248d8d4e_20 := reached 20200101
theorem rule_2939248d8d4e_20 (d : Nat) (h : check_2939248d8d4e_20 d) (later : Nat) (le : d ≤ later) :
    check_2939248d8d4e_20 later := reached_later h le
example : ¬ check_2939248d8d4e_20 20191231 ∧ check_2939248d8d4e_20 20200101 := by
  unfold check_2939248d8d4e_20 reached
  decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第十一条　业主委员会任期届满，其权利自动终止。
业主委员会任期届满九十日前，应当组织召开业主大会会议进行换届，选举新一届业主委员会。新一届业主委员会自原业主委员会任期届满后履行职责。
业主委员会任期届满前三十日，尚未召开业主大会会议产生新一届业主委员会的，物业所在地街道办事处或者乡镇人民政府应当组织换届。
原业主委员会任期届满之日起十日内，应当及时将业主委员会印章、档案资料以及属于全体业主所有的财物等一并移交给新一届业主委员会。不按时移交的，由街道办事处或者乡镇人民政府责令交回；拒不移交的，可以提请公安机关协助移交；造成损失的，依法追究相应责任。
日数余量 · 「十日内」
-/
def check_1eda1e2d04f7_11 := remaining .day 10
theorem rule_1eda1e2d04f7_11 (used : Nat) :
    (∃ r : Int, check_1eda1e2d04f7_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1eda1e2d04f7_11 .day 9, check_1eda1e2d04f7_11 .day 10, check_1eda1e2d04f7_11 .day 11, check_1eda1e2d04f7_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第十三条　业主委员会成员应当遵守法律法规和管理规约，不得有下列行为：
（一）阻扰、抗拒业主大会行使职权；
（二）挪用、侵占业主共有财产；
（三）索要、收受建设单位、物业服务人或者有利害关系业主提供的利益或者报酬；
（四）利用职务之便要求物业服务人减免物业费或者其他费用；
（五）泄露业主资料或者将业主资料用于与物业服务无关的活动；
（六）擅自以业主大会或者业主委员会的名义作出决议，侵害业主共同利益或者扰乱正常物业管理秩序；
（七）其他侵害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会成员有前款行为之一的，业主大会或者业主委员会根据业主大会的授权，终止其成员资格。
业主委员会成员资格终止的，应当自终止之日起三日内将其保管的档案资料、印章以及其他属于全体业主所有的财物移交业主委员会。
业主委员会任期内，成员出现空缺时，应当及时补足。业主委员会成员出现成员人数不足二分之一或者其他无法正常运作情形的，街道办事处或者乡镇人民政府应当组织召开临时业主大会，重新选举业主委员会。
业主大会、业主委员会应当依法履行职责，不得作出与物业管理无关的决定，不得从事与物业管理无关或者损害业主共同利益和合法权益的活动。业主大会、业主委员会作出的决定违反法律、法规的，物业所在地的县（区）人民政府物业主管部门或者街道办事处、乡镇人民政府应当责令限期改正或者撤销其决定，并通告全体业主。
日数余量 · 「自终止之日起三日内」
-/
def check_1eda1e2d04f7_13 := remaining .day 3
theorem rule_1eda1e2d04f7_13 (used : Nat) :
    (∃ r : Int, check_1eda1e2d04f7_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1eda1e2d04f7_13 .day 2, check_1eda1e2d04f7_13 .day 3, check_1eda1e2d04f7_13 .day 4, check_1eda1e2d04f7_13 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第十五条　前期物业服务人承接物业前，应当与建设单位按照国家有关规定和前期物业服务合同约定共同对物业服务区域内的物业共用部位、共用设施设备进行查验。对承接查验发现的相关工程质量问题和其他不利于物业使用和管理的问题，建设单位应当在三十日内予以整改。
建设单位与物业服务人恶意串通、弄虚作假，在承接查验过程中共同侵害业主利益的，应当共同承担赔偿责任。
物业服务人应当将承接查验情况在物业服务区域内显著位置公示，公示时间不得少于七日。
物业交接后，发现存在隐蔽工程质量问题，影响房屋结构安全和正常使用的，建设单位应当负责修复；给业主造成经济损失的，建设单位应当依法承担赔偿责任。
物业承接查验的费用由建设单位和物业服务人在前期物业服务合同中约定。
日数余量 · 「三十日内」
-/
def check_1eda1e2d04f7_15 := remaining .day 30
theorem rule_1eda1e2d04f7_15 (used : Nat) :
    (∃ r : Int, check_1eda1e2d04f7_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1eda1e2d04f7_15 .day 29, check_1eda1e2d04f7_15 .day 30, check_1eda1e2d04f7_15 .day 31, check_1eda1e2d04f7_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第二十条　物业服务人不得有下列行为：
（一）在物业服务招标投标中提供虚假信息，骗取中标；
（二）将一个物业服务区域内的全部物业服务业务一并委托给他人；
（三）物业服务合同依法解除或者终止后拒不撤出物业服务区域、撤出时不按照规定办理交接手续或者不按照规定移交财物、资料；
（四）挪用、骗取、套用住宅专项维修资金；
（五）擅自改变物业服务用房和共用部位、共用设施设备、公共场地以及公共建筑的用途；
（六）擅自占用、挖掘物业服务区域内道路、场地、损害业主共同利益；
（七）擅自改变原规划设计设置路障，妨碍消防、救助等特种车辆通行；
（八）对业主、业主委员会成员进行恶意骚扰，采取暴力行为或者打击报复；
（九）泄露业主或者物业使用人信息；
（十）损害业主权益的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_1eda1e2d04f7_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_1eda1e2d04f7_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_1eda1e2d04f7_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_1eda1e2d04f7_20, and_assoc]
example : (check_1eda1e2d04f7_20 false false false false false false false false false false, check_1eda1e2d04f7_20 false false false false false false false false false true, check_1eda1e2d04f7_20 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第二十八条　任何单位和个人可以通过市长热线或者各行政主管部门公布的投诉、举报受理方式，对物业服务的违法违规行为进行投诉、举报。
有关行政主管部门在接到投诉、举报后应当登记，属于本部门职权范围的事项，应当受理，并在五个工作日内予以回复；不属于本部门职权范围的事项，应当及时移交给负有监督管理职责的行政主管部门。接受移交的部门对管理职权有异议的，不得再次移交，由物业所在地县（区）人民政府指定管理。对于十名以上业主联名、业主委员会、社区居民委员会或者物业服务人投诉、举报的违法违规行为，有关行政主管部门应当在二个工作日内书面回复是否受理，受理的应当按时回复办理情况。
对涉及多个行政主管部门的问题，由物业所在地街道办事处或者乡镇人民政府协调相关行政主管部门联合执法。
行政主管部门需要进入物业服务区域开展执法工作的，业主、业主委员会、物业服务人应当提供便利。
工作日数余量 · 「五个工作日内」
-/
def check_1eda1e2d04f7_28 := remaining .workday 5
theorem rule_1eda1e2d04f7_28 (used : Nat) :
    (∃ r : Int, check_1eda1e2d04f7_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1eda1e2d04f7_28 .workday 4, check_1eda1e2d04f7_28 .workday 5, check_1eda1e2d04f7_28 .workday 6, check_1eda1e2d04f7_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第三十六条　物业服务区域内共用部位、共用设施设备存在安全隐患时，物业服务人应当设置相应的警示标志，采取具体防范措施，并及时向业主委员会和有关行政管理主管部门报告。
电梯等特种设备应当在投入使用前或者投入使用之日起三十日内，向负责特种设备安全监督的管理部门办理使用登记，取得使用登记证书和登记标志。登记标志应当置于该特种设备的显著位置。
电梯等特种设备应当在检验合格有效期届满前一个月申请定期检验，未经定期检验或者检验不合格的，不得继续使用。
日数余量 · 「三十日内」
-/
def check_1eda1e2d04f7_36 := remaining .day 30
theorem rule_1eda1e2d04f7_36 (used : Nat) :
    (∃ r : Int, check_1eda1e2d04f7_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1eda1e2d04f7_36 .day 29, check_1eda1e2d04f7_36 .day 30, check_1eda1e2d04f7_36 .day 31, check_1eda1e2d04f7_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第三十九条　建设单位违反本条例规定有下列行为之一的，由物业主管部门按照下列规定予以处罚：
（一）未按照规定向物业服务人移交物业服务用房或者有关资料的，责令限期改正；逾期未改正的，处一万元以上十万元以下的罚款。
（二）未对查验中发现的物业共用部位、共用设施设备存在的工程质量问题和其他不利于物业使用、管理的问题进行整改的，或者对物业交接后发现的隐蔽工程质量问题未进行修复的，责令限期整改；逾期未整改的，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1eda1e2d04f7_39 := inBand 1000000 10000000
theorem rule_1eda1e2d04f7_39 (fen : Nat) :
    check_1eda1e2d04f7_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1eda1e2d04f7_39 999999, check_1eda1e2d04f7_39 1000000, check_1eda1e2d04f7_39 10000000, check_1eda1e2d04f7_39 10000001) =
    (false, true, true, false) := by decide

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文
第八条　文化主管部门负责对本行政区域内的非物质文化遗产进行调查，全面掌握本行政区域内非物质文化遗产数量、现状、传承、传播、利用等情况；其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
文化主管部门和其他有关部门进行非物质文化遗产调查，应当妥善保存相关实物和资料，并予以记录、建档；其他有关部门应当在调查结束后六十日内，将实物图片、资料复制件汇交同级文化主管部门。
鼓励和支持公民、法人和其他组织向文化主管部门提供非物质文化遗产线索，或者依法进行非物质文化遗产调查，并在调查结束后将实物图片、资料复制件，提交非物质文化遗产所在地的文化主管部门。
境外组织或者个人在本市行政区域内进行非物质文化遗产调查，应当报经省人民政府文化主管部门批准后按照有关规定进行。
日数余量 · 「六十日内」
-/
def check_051a3892848a_8 := remaining .day 60
theorem rule_051a3892848a_8 (used : Nat) :
    (∃ r : Int, check_051a3892848a_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_051a3892848a_8 .day 59, check_051a3892848a_8 .day 60, check_051a3892848a_8 .day 61, check_051a3892848a_8 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文
第二十五条　本条例自2018年12月 1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_051a3892848a_25 := reached 20181201
theorem rule_051a3892848a_25 (d : Nat) (h : check_051a3892848a_25 d) (later : Nat) (le : d ≤ later) :
    check_051a3892848a_25 later := reached_later h le
example : ¬ check_051a3892848a_25 20181130 ∧ check_051a3892848a_25 20181201 := by
  unfold check_051a3892848a_25 reached
  decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第二十三条　违反本条例规定，擅自从事餐厨废弃物收集运输、处置活动的，由城市管理行政主管部门责令停止违法行为，没收违法所得，对单位处一万元以上三万元以下的罚款，对个人处一千元以上五千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_e7f621587c86_23 := inBand 1000000 3000000
theorem rule_e7f621587c86_23 (fen : Nat) :
    check_e7f621587c86_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e7f621587c86_23 999999, check_e7f621587c86_23 1000000, check_e7f621587c86_23 3000000, check_e7f621587c86_23 3000001) =
    (false, true, true, false) := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第二十四条　违反本条例规定，餐厨废弃物产生单位有下列行为之一的，由城市管理行政主管部门责令限期改正；逾期不改正的，对单位处三千元以上二万元以下的罚款，对个人处一千元以上五千元以下的罚款：
（一）未建立餐厨废弃物产生电子台账或者未执行联单制度；
（二）未按月向城市管理行政主管部门报告餐厨废弃物产生电子台账；
（三）未与餐厨废弃物收集运输单位签订收集运输协议；
（四）未将餐厨废弃物放入专用收集容器。
罚款区间 · 「三千元以上二万元以下的罚款」
-/
def check_e7f621587c86_24 := inBand 300000 2000000
theorem rule_e7f621587c86_24 (fen : Nat) :
    check_e7f621587c86_24 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_e7f621587c86_24 299999, check_e7f621587c86_24 300000, check_e7f621587c86_24 2000000, check_e7f621587c86_24 2000001) =
    (false, true, true, false) := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第二十五条　违反本条例规定，餐厨废弃物收集运输单位有下列行为之一的，由城市管理行政主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款：
（一）未建立餐厨废弃物收集运输电子台账或者未执行联单制度；
（二）未按照规定收购废弃食用油脂；
（三）未按照环境卫生作业标准和规范，使用喷涂企业名称和监督电话的密闭式专用车辆收集运输餐厨废弃物；
（四）未将餐厨废弃物运输到指定的处置场所。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_e7f621587c86_25 := inBand 500000 3000000
theorem rule_e7f621587c86_25 (fen : Nat) :
    check_e7f621587c86_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e7f621587c86_25 499999, check_e7f621587c86_25 500000, check_e7f621587c86_25 3000000, check_e7f621587c86_25 3000001) =
    (false, true, true, false) := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第二十八条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_e7f621587c86_28 := reached 20210101
theorem rule_e7f621587c86_28 (d : Nat) (h : check_e7f621587c86_28 d) (later : Nat) (le : d ≤ later) :
    check_e7f621587c86_28 later := reached_later h le
example : ¬ check_e7f621587c86_28 20201231 ∧ check_e7f621587c86_28 20210101 := by
  unfold check_e7f621587c86_28 reached
  decide

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文
第二十条　本条例自2023年4月1日起施行。
施行日 · 「本条例自2023年4月1日起施行。」
-/
def check_dcde4a77fc55_20 := reached 20230401
theorem rule_dcde4a77fc55_20 (d : Nat) (h : check_dcde4a77fc55_20 d) (later : Nat) (le : d ≤ later) :
    check_dcde4a77fc55_20 later := reached_later h le
example : ¬ check_dcde4a77fc55_20 20230331 ∧ check_dcde4a77fc55_20 20230401 := by
  unfold check_dcde4a77fc55_20 reached
  decide

end LocalLaw.Supplement
