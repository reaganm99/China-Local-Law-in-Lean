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

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文
第三十条　热线事项办理单位有下列情形之一的，由热线工作机构进行督办：
（一）超出办理时限未办理的；
（二）服务对象多次或者集中反映且办理单位未作出合理处置的；
（三）属于职责范围但拒不接收转办事项的；
（四）热线知识库更新不及时或者更新内容不符合要求的；
（五）其他需要督办的事项。
任一情形 · 「热线事项办理单位有下列情形之一的，由热线工作机构进行督办：」
-/
def check_7cec47f9997d_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7cec47f9997d_30 (x1 x2 x3 x4 x5 : Bool) :
    check_7cec47f9997d_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7cec47f9997d_30, and_assoc]
example : (check_7cec47f9997d_30 false false false false false, check_7cec47f9997d_30 false false false false true, check_7cec47f9997d_30 true false false false false) =
    (false, true, true) := by decide

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文
第四十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_7cec47f9997d_44 := reached 20230101
theorem rule_7cec47f9997d_44 (d : Nat) (h : check_7cec47f9997d_44 d) (later : Nat) (le : d ≤ later) :
    check_7cec47f9997d_44 later := reached_later h le
example : ¬ check_7cec47f9997d_44 20221231 ∧ check_7cec47f9997d_44 20230101 := by
  unfold check_7cec47f9997d_44 reached
  decide

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文
第四十九条　旅游经营者及其从业人员应当保障旅游服务质量，维护旅游者的合法权益，不得有下列行为：
（一）以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获得回扣等不正当利益；
（二）以拦截车辆和纠缠、围堵、追逐等方式向旅游者推销商品和服务；
（三）未取得旅行社业务经营许可从事旅行社业务经营活动；
（四）法律、法规禁止的其他行为。
禁止行为 · 「旅游经营者及其从业人员应当保障旅游服务质量，维护旅游者的合法权益，不得有下列行为：」
-/
def check_6d8022041311_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6d8022041311_49 (x1 x2 x3 x4 : Bool) :
    check_6d8022041311_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6d8022041311_49, and_assoc]
example : (check_6d8022041311_49 false false false false, check_6d8022041311_49 false false false true, check_6d8022041311_49 true false false false) =
    (false, true, true) := by decide

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文
第五十五条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_6d8022041311_55 := reached 20240501
theorem rule_6d8022041311_55 (d : Nat) (h : check_6d8022041311_55 d) (later : Nat) (le : d ≤ later) :
    check_6d8022041311_55 later := reached_later h le
example : ¬ check_6d8022041311_55 20240430 ∧ check_6d8022041311_55 20240501 := by
  unfold check_6d8022041311_55 reached
  decide

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文
第三十八条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_786d8fad970a_38 := reached 20220501
theorem rule_786d8fad970a_38 (d : Nat) (h : check_786d8fad970a_38 d) (later : Nat) (le : d ≤ later) :
    check_786d8fad970a_38 later := reached_later h le
example : ¬ check_786d8fad970a_38 20220430 ∧ check_786d8fad970a_38 20220501 := by
  unfold check_786d8fad970a_38 reached
  decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文
第四十九条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_d3134a3c0314_49 := reached 20210501
theorem rule_d3134a3c0314_49 (d : Nat) (h : check_d3134a3c0314_49 d) (later : Nat) (le : d ≤ later) :
    check_d3134a3c0314_49 later := reached_later h le
example : ¬ check_d3134a3c0314_49 20210430 ∧ check_d3134a3c0314_49 20210501 := by
  unfold check_d3134a3c0314_49 reached
  decide

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文
第四十二条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_3d1a6aedcaf1_42 := reached 20220501
theorem rule_3d1a6aedcaf1_42 (d : Nat) (h : check_3d1a6aedcaf1_42 d) (later : Nat) (le : d ≤ later) :
    check_3d1a6aedcaf1_42 later := reached_later h le
example : ¬ check_3d1a6aedcaf1_42 20220430 ∧ check_3d1a6aedcaf1_42 20220501 := by
  unfold check_3d1a6aedcaf1_42 reached
  decide

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文
第五十五条　公布地方性法规的常务委员会公告应当载明地方性法规的制定机关、通过日期、批准机关、批准日期、施行日期。
地方性法规应当自批准之日起十日内，与常务委员会公告一并在全市范围内发行的报纸、人大信息网站上全文刊登，并及时在《日照市人民代表大会常务委员会公报》上全文刊登。
在《日照市人民代表大会常务委员会公报》上刊登的地方性法规文本为标准文本。
日数余量 · 「自批准之日起十日内」
-/
def check_7c2358d84109_55 := remaining .day 10
theorem rule_7c2358d84109_55 (used : Nat) :
    (∃ r : Int, check_7c2358d84109_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7c2358d84109_55 .day 9, check_7c2358d84109_55 .day 10, check_7c2358d84109_55 .day 11, check_7c2358d84109_55 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文
第四十五条　违反本条例规定，石油炼化、有机化工、油脂以及生产、使用和储存挥发性有机溶剂的企业在计划开工、维修、检修、停工过程中，未对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制的，由生态环境部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0246cfbb068a_45 := inBand 2000000 20000000
theorem rule_0246cfbb068a_45 (fen : Nat) :
    check_0246cfbb068a_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0246cfbb068a_45 1999999, check_0246cfbb068a_45 2000000, check_0246cfbb068a_45 20000000, check_0246cfbb068a_45 20000001) =
    (false, true, true, false) := by decide

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文
第四十六条　违反本条例规定，有下列行为之一，造成扬尘污染的，由住房城乡建设、城市管理等部门按照职责分工责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）施工工地未对土方进行集中堆放并采取覆盖或者固化措施的；
（二）易产生扬尘的物料未进行覆盖的；
（三）拆迁工地未设立围挡，施工中未采取湿法作业等降尘措施的；
（四）爆破工程、基坑开挖、石方钻孔、路面切割、破碎、风钻挖掘地面、道路刨掘等土石方工程作业时，未采取相应的防尘、抑尘措施，带尘作业的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0246cfbb068a_46 := inBand 1000000 10000000
theorem rule_0246cfbb068a_46 (fen : Nat) :
    check_0246cfbb068a_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0246cfbb068a_46 999999, check_0246cfbb068a_46 1000000, check_0246cfbb068a_46 10000000, check_0246cfbb068a_46 10000001) =
    (false, true, true, false) := by decide

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文
第二十九条　有下列行为之一的，由公安机关交通管理部门处五十元罚款：
（一）驾驶机动车不按照规定礼让行人的；
（二）驾驶机动车拨打接听手持电话、浏览信息、观看视频的；
（三）机动车驾驶人、乘车人向车窗外抛洒物品的。
任一情形 · 「有下列行为之一的，由公安机关交通管理部门处五十元罚款：」
-/
def check_bae0ef3174bd_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bae0ef3174bd_29 (x1 x2 x3 : Bool) :
    check_bae0ef3174bd_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bae0ef3174bd_29, and_assoc]
example : (check_bae0ef3174bd_29 false false false, check_bae0ef3174bd_29 false false true, check_bae0ef3174bd_29 true false false) =
    (false, true, true) := by decide

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文
第三十四条　在室内公共场所、公共交通工具和其他有禁烟标识的场所吸烟的，由卫生健康主管部门责令改正；拒不改正的，处二十元罚款。
前款规定的公共场所的经营管理单位对违反规定的吸烟行为不予劝阻、制止的，由卫生健康主管部门予以警告，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_bae0ef3174bd_34 := inBand 50000 300000
theorem rule_bae0ef3174bd_34 (fen : Nat) :
    check_bae0ef3174bd_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_bae0ef3174bd_34 49999, check_bae0ef3174bd_34 50000, check_bae0ef3174bd_34 300000, check_bae0ef3174bd_34 300001) =
    (false, true, true, false) := by decide

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文
第三十六条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_bae0ef3174bd_36 := reached 20190101
theorem rule_bae0ef3174bd_36 (d : Nat) (h : check_bae0ef3174bd_36 d) (later : Nat) (le : d ≤ later) :
    check_bae0ef3174bd_36 later := reached_later h le
example : ¬ check_bae0ef3174bd_36 20181231 ∧ check_bae0ef3174bd_36 20190101 := by
  unfold check_bae0ef3174bd_36 reached
  decide

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文
第二十五条　在本市行政区域内进行考古调查、勘探、发掘前，考古发掘单位应当向县（区）人民政府文物行政部门交验国务院和省人民政府文物行政部门的批准文件，文物行政部门应当依法对考古发掘单位进行监督。
考古发掘工作结束后，考古发掘单位应当在省人民政府文物行政部门验收后十五个工作日内向县（区）人民政府文物行政部门提交考古发掘工作总结、出土文物清单，并提出保护工作建议。
考古发掘单位开展工作中发现的文物、标本等，应当依法存放、移交。
工作日数余量 · 「十五个工作日内」
-/
def check_02008b6a3c1d_25 := remaining .workday 15
theorem rule_02008b6a3c1d_25 (used : Nat) :
    (∃ r : Int, check_02008b6a3c1d_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_02008b6a3c1d_25 .workday 14, check_02008b6a3c1d_25 .workday 15, check_02008b6a3c1d_25 .workday 16, check_02008b6a3c1d_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文
第二十六条　在工程建设和生产活动中，发现文物或者疑似文物的，应当按照下列程序处置：
（一）施工单位或者生产经营者应当立即停止工程施工或者生产活动，保护好现场，及时向县（区）人民政府文物行政部门报告，并向文物行政部门上交出土文物。有哄抢文物行为或者风险的，应当同时报告公安机关；
（二）县（区）人民政府文物行政部门、公安机关接到报告后，应当立即赶赴现场，依法采取保护措施；
（三）县（区）人民政府文物行政部门应当在七日内提出处理意见，需要进行考古勘探、发掘的，依法组织实施；
（四）发现重要文物需要实施原址保护的，市、县（区）人民政府与建设单位协商后，可以另行安排用地或者收回土地使用权、退还已交纳的土地出让金；造成建设单位或者生产经营者经济损失的，依法给予补偿。
依照前款规定发现的文物属于国家所有，任何单位或者个人不得哄抢、私分、藏匿。
日数余量 · 「七日内」
-/
def check_02008b6a3c1d_26 := remaining .day 7
theorem rule_02008b6a3c1d_26 (used : Nat) :
    (∃ r : Int, check_02008b6a3c1d_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_02008b6a3c1d_26 .day 6, check_02008b6a3c1d_26 .day 7, check_02008b6a3c1d_26 .day 8, check_02008b6a3c1d_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文
第四十二条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_02008b6a3c1d_42 := reached 20210101
theorem rule_02008b6a3c1d_42 (d : Nat) (h : check_02008b6a3c1d_42 d) (later : Nat) (le : d ≤ later) :
    check_02008b6a3c1d_42 later := reached_later h le
example : ¬ check_02008b6a3c1d_42 20201231 ∧ check_02008b6a3c1d_42 20210101 := by
  unfold check_02008b6a3c1d_42 reached
  decide

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文
第十六条　在茶树种植管理过程中禁止实施下列行为：
（一）使用剧毒、高毒、高残留等禁用的农药；
（二）使用化学除草剂、植物生长调节剂等未登记在茶树上使用的农药；
（三）未按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期使用农药；
（四）使用催芽素等未登记在茶树上使用的肥料；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在茶树种植管理过程中禁止实施下列行为：」
-/
def check_c8919a5c769c_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c8919a5c769c_16 (x1 x2 x3 x4 x5 : Bool) :
    check_c8919a5c769c_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c8919a5c769c_16, and_assoc]
example : (check_c8919a5c769c_16 false false false false false, check_c8919a5c769c_16 false false false false true, check_c8919a5c769c_16 true false false false false) =
    (false, true, true) := by decide

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文
第四十一条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_c8919a5c769c_41 := reached 20250401
theorem rule_c8919a5c769c_41 (d : Nat) (h : check_c8919a5c769c_41 d) (later : Nat) (le : d ≤ later) :
    check_c8919a5c769c_41 later := reached_later h le
example : ¬ check_c8919a5c769c_41 20250331 ∧ check_c8919a5c769c_41 20250401 := by
  unfold check_c8919a5c769c_41 reached
  decide

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文
第四十五条　违反本条例第二十七条第一款第一、二、三项规定，停车场的经营者或者管理者未履行职责的，由综合行政执法部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_59751a7ced43_45 := inBand 50000 500000
theorem rule_59751a7ced43_45 (fen : Nat) :
    check_59751a7ced43_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_59751a7ced43_45 49999, check_59751a7ced43_45 50000, check_59751a7ced43_45 500000, check_59751a7ced43_45 500001) =
    (false, true, true, false) := by decide

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文
第四十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_59751a7ced43_49 := reached 20230101
theorem rule_59751a7ced43_49 (d : Nat) (h : check_59751a7ced43_49 d) (later : Nat) (le : d ≤ later) :
    check_59751a7ced43_49 later := reached_later h le
example : ¬ check_59751a7ced43_49 20221231 ∧ check_59751a7ced43_49 20230101 := by
  unfold check_59751a7ced43_49 reached
  decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文
第二十二条　船舶试航应当遵守船舶试航安全管理规定，参加船舶试航的总人数不得超过试航证书核准人数。船舶试航应当同时满足下列条件：
（一）船舶取得相应船舶检验机构核发的试航证书；
（二）已划设试航水域，试航水域满足通航安全条件；
（三）已发布船舶试航的航行警告；
（四）配备足够数量的适任船员；
（五）船员熟悉试航船舶结构，掌握船上各种操纵、通讯、救生、消防等设备设施操作；
（六）参与试航的人员通过试航作业安全培训和消防、救生、弃船演练。
全部条件 · 「船舶试航应当同时满足下列条件：」
-/
def check_7d936bc43c44_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_7d936bc43c44_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7d936bc43c44_22 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_7d936bc43c44_22, and_assoc]
example : (check_7d936bc43c44_22 true true true true true true, check_7d936bc43c44_22 true true true true true false, check_7d936bc43c44_22 false true true true true true) =
    (true, false, false) := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文
第三十五条　休闲船舶、船员、船舶操作人员不得有下列行为：
（一）无故在航道、锚地、港池、通航船舶密集区域长时间停留；
（二）追逐竞驶，扰乱水上交通秩序；
（三）装载易燃、易爆、剧毒等危险物品；
（四）变造、污损、遮盖船名、船艇识别牌号；
（五）恶劣天气、海况离港或者拒绝回港；
（六）技术性能不具备的情况下夜航；
（七）酒后或者服用国家管制的精神药品、麻醉药品后驾驶；
（八）法律、法规禁止的其他行为。
禁止行为 · 「休闲船舶、船员、船舶操作人员不得有下列行为：」
-/
def check_7d936bc43c44_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7d936bc43c44_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7d936bc43c44_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7d936bc43c44_35, and_assoc]
example : (check_7d936bc43c44_35 false false false false false false false false, check_7d936bc43c44_35 false false false false false false false true, check_7d936bc43c44_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文
第二十四条　市、区人民政府应当建立沙滩管护制度，明确沙滩管护责任主体，保护沙滩资源。
禁止在沙滩从事下列行为：
（一）擅自打井、立桩、布网、敷设管线；
（二）倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾、建筑垃圾等固体废物；
（三）擅自设置经营摊点；
（四）从事露天烧烤等污染沙滩环境的行为；
（五）其他破坏沙滩资源的行为。
禁止行为 · 「禁止在沙滩从事下列行为：」
-/
def check_12cac828da32_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_12cac828da32_24 (x1 x2 x3 x4 x5 : Bool) :
    check_12cac828da32_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_12cac828da32_24, and_assoc]
example : (check_12cac828da32_24 false false false false false, check_12cac828da32_24 false false false false true, check_12cac828da32_24 true false false false false) =
    (false, true, true) := by decide

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文
第五十二条　违反本条例第二十三条规定，在严格保护区域开采海砂的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处货值金额二倍以上二十倍以下的罚款，货值金额不足十万元的，处二十万元以上二百万元以下的罚款。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_12cac828da32_52 := inBand 20000000 200000000
theorem rule_12cac828da32_52 (fen : Nat) :
    check_12cac828da32_52 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_12cac828da32_52 19999999, check_12cac828da32_52 20000000, check_12cac828da32_52 200000000, check_12cac828da32_52 200000001) =
    (false, true, true, false) := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文
第三十四条　违反本条例第二十二条第二项、第三项规定，未保持人员值守瞭望，或者未建立临时登乘人员登离台账的，由渔业行政主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
违反本条例第二十二条第四项规定，实际承载人数超过船舶检验机构核定人数的，由渔业行政主管部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8be92b1744b7_34 := inBand 500000 1000000
theorem rule_8be92b1744b7_34 (fen : Nat) :
    check_8be92b1744b7_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8be92b1744b7_34 499999, check_8be92b1744b7_34 500000, check_8be92b1744b7_34 1000000, check_8be92b1744b7_34 1000001) =
    (false, true, true, false) := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文
第三十九条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_8be92b1744b7_39 := reached 20220501
theorem rule_8be92b1744b7_39 (d : Nat) (h : check_8be92b1744b7_39 d) (later : Nat) (le : d ≤ later) :
    check_8be92b1744b7_39 later := reached_later h le
example : ¬ check_8be92b1744b7_39 20220430 ∧ check_8be92b1744b7_39 20220501 := by
  unfold check_8be92b1744b7_39 reached
  decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第十条　建设单位在申请办理商品房预售许可证或者商品房现售备案前，应当持建设用地规划许可证确定的红线图、建设用地使用权证书、项目规划设计方案等资料，向物业所在地县（区）人民政府物业主管部门申请划分物业服务区域。物业主管部门应当自收到申请之日起二十日内会同乡镇人民政府、街道办事处进行物业服务区域划分。
物业服务区域划定后，建设单位在销售商品房时，应当以图文形式将下列内容向物业买受人明示，并作为商品房买卖合同的附件：
（一）物业服务区域的范围；
（二）物业共用部位、共用设施设备名称；
（三）规划用于停放机动车、非机动车的车位、车库数量和位置；
（四）物业服务用房的面积和位置；
（五）生活垃圾收集站点、变电室、换热站、燃气调压站、充电桩、化粪池、公厕等其他需要明示的场所和设施设备；
（六）物业服务人和物业服务标准、服务内容、收费标准等物业服务合同内容；
（七）应当向物业买受人明示的其他内容。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_72c390d7a7aa_10 := remaining .day 20
theorem rule_72c390d7a7aa_10 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_72c390d7a7aa_10 .day 19, check_72c390d7a7aa_10 .day 20, check_72c390d7a7aa_10 .day 21, check_72c390d7a7aa_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第十九条　前期物业服务期间，有下列情形之一的，建设单位应当依法重新选聘物业服务人：
（一）物业服务人提前解除合同的；
（二）物业服务人擅自撤离的；
（三）物业服务人被吊销营业执照的；
（四）法律、法规规定的其他情形。
建设单位应当自新的物业服务人确定后十日内，将更换物业服务人的情况告知物业买受人。
日数余量 · 「十日内」
-/
def check_72c390d7a7aa_19 := remaining .day 10
theorem rule_72c390d7a7aa_19 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_72c390d7a7aa_19 .day 9, check_72c390d7a7aa_19 .day 10, check_72c390d7a7aa_19 .day 11, check_72c390d7a7aa_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第二十四条　乡镇人民政府、街道办事处应当自收到建设单位（前期物业服务人）的报告或者业主的申请之日起六十日内组建业主大会筹备组，也可以根据物业服务区域实际情况主动组织成立筹备组。
筹备组可以由业主代表和街道办事处、乡镇人民政府、社区党组织、村民委员会、居民委员会、建设单位、前期物业服务人等委派的代表组成。筹备组人数应当为七人以上的单数，其中业主代表所占比例不得低于筹备组总人数的二分之一。筹备组组长由乡镇人民政府、街道办事处代表担任。建设单位未派员参加筹备组的，不影响筹备组的成立。筹备组中的业主代表可以由业主自荐或者居民委员会推荐产生，由街道办事处、乡镇人民政府确定。
筹备组应当自成立之日起十日内，将成员名单和工作职责在物业服务区域内显著位置公告，公告时间不少于七日。业主对筹备组成员有异议的，由乡镇人民政府、街道办事处协调解决。
前期物业服务人应当配合筹备组开展工作。
筹备组正式开展筹备工作前，县（区）人民政府物业主管部门或者乡镇人民政府、街道办事处应当对筹备组成员进行指导。
日数余量 · 「自收到建设单位（前期物业服务人）的报告或者业主的申请之日起六十日内」
-/
def check_72c390d7a7aa_24 := remaining .day 60
theorem rule_72c390d7a7aa_24 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_72c390d7a7aa_24 .day 59, check_72c390d7a7aa_24 .day 60, check_72c390d7a7aa_24 .day 61, check_72c390d7a7aa_24 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第二十八条　业主大会会议分为定期会议和临时会议。业主大会定期会议的召开时间和临时会议的召开事由，由业主大会议事规则约定。
召开业主大会定期会议，应当于会议召开十五日前将会议内容书面告知乡镇人民政府或者街道办事处、村民委员会或者居民委员会。乡镇人民政府或者街道办事处、村民委员会或者居民委员会应当对业主大会会议的召开进行指导，并对业主大会会议表决情况予以监督。
业主委员会未按照业主大会议事规则要求召开业主大会临时会议的，乡镇人民政府、街道办事处应当责令其限期召开；逾期仍未召开的，乡镇人民政府、街道办事处应当在十日内组织召开。
日数余量 · 「十日内」
-/
def check_72c390d7a7aa_28 := remaining .day 10
theorem rule_72c390d7a7aa_28 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_72c390d7a7aa_28 .day 9, check_72c390d7a7aa_28 .day 10, check_72c390d7a7aa_28 .day 11, check_72c390d7a7aa_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第三十四条　业主委员会办公用房从物业服务用房中安排。前期物业服务人应当自首届业主委员会依法备案之日起五日内，向业主委员会移交办公用房。
业主委员会应当持物业主管部门或者乡镇人民政府、街道办事处出具的备案证明，依法刻制、使用、管理印章和开设账户。业主委员会应当建立工作档案和印章管理等制度，业主委员会印章应当指定专人保管。
日数余量 · 「自首届业主委员会依法备案之日起五日内」
-/
def check_72c390d7a7aa_34 := remaining .day 5
theorem rule_72c390d7a7aa_34 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_72c390d7a7aa_34 .day 4, check_72c390d7a7aa_34 .day 5, check_72c390d7a7aa_34 .day 6, check_72c390d7a7aa_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第三十六条　业主委员会成员有下列行为之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格：
（一）阻挠、妨碍业主大会行使职权或者拒不执行业主大会决定；
（二）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料，或者擅自使用业主大会、业主委员会印章；
（三）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（四）侵占、挪用业主共有资金，将业主共有资金借贷给他人或者以业主共有资金为他人提供担保；
（五）违规泄露业主信息；
（六）侵害业主合法权益的其他行为。
任一情形 · 「业主委员会成员有下列行为之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格：」
-/
def check_72c390d7a7aa_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_72c390d7a7aa_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_72c390d7a7aa_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_72c390d7a7aa_36, and_assoc]
example : (check_72c390d7a7aa_36 false false false false false false, check_72c390d7a7aa_36 false false false false false true, check_72c390d7a7aa_36 true false false false false false) =
    (false, true, true) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第三十八条　业主委员会成员职务在任期内终止的，应当自终止之日起三日内将其保管的财物等移交业主委员会。
业主委员会应当自任期届满之日起十日内，将其保管的档案资料、印章以及其他属于全体业主的财物等移交给新一届业主委员会；逾期未选举产生新一届业主委员会的，移交给乡镇人民政府、街道办事处。
未在规定期限内移交的，乡镇人民政府、街道办事处应当督促其移交。
日数余量 · 「自终止之日起三日内」
-/
def check_72c390d7a7aa_38 := remaining .day 3
theorem rule_72c390d7a7aa_38 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_72c390d7a7aa_38 .day 2, check_72c390d7a7aa_38 .day 3, check_72c390d7a7aa_38 .day 4, check_72c390d7a7aa_38 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第三十九条　住宅小区有下列情形之一的，应当成立物业管理委员会，作为临时机构履行物业管理职能：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经物业所在地乡镇人民政府、街道办事处两次组织后仍不能成立的；
（三）未选举产生业主委员会或者业主委员会未完成换届选举，经乡镇人民政府、街道办事处两次指导后仍不能选举产生业主委员会或者新一届业主委员会的；
（四）业主委员会不履行职责一年以上，无法正常开展工作，需要调整或者重新选举业主委员会的，经乡镇人民政府、街道办事处两次指导后调整未成或者未能选举产生新一届业主委员会的。
任一情形 · 「住宅小区有下列情形之一的，应当成立物业管理委员会，作为临时机构履行物业管理职能：」
-/
def check_72c390d7a7aa_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_72c390d7a7aa_39 (x1 x2 x3 x4 : Bool) :
    check_72c390d7a7aa_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_72c390d7a7aa_39, and_assoc]
example : (check_72c390d7a7aa_39 false false false false, check_72c390d7a7aa_39 false false false true, check_72c390d7a7aa_39 true false false false) =
    (false, true, true) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第四十一条　物业管理委员会成立之日起十日内，乡镇人民政府、街道办事处应当将成立情况书面告知物业所在地县（区）人民政府物业主管部门。
物业主管部门应当加强对物业管理委员会的指导和监督。
日数余量 · 「十日内」
-/
def check_72c390d7a7aa_41 := remaining .day 10
theorem rule_72c390d7a7aa_41 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_72c390d7a7aa_41 .day 9, check_72c390d7a7aa_41 .day 10, check_72c390d7a7aa_41 .day 11, check_72c390d7a7aa_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第四十二条　物业管理委员会应当依法履行职责，就物业共同管理事项征求全体业主意见，形成业主共同决定。
符合业主大会成立条件的，乡镇人民政府、街道办事处应当及时组织召开首次业主大会会议，选举产生业主委员会。物业管理委员会自业主委员会选举产生之日起停止履行职责，并应当在七日内向业主委员会移交相关资料和财物，移交后自动解散。
日数余量 · 「七日内」
-/
def check_72c390d7a7aa_42 := remaining .day 7
theorem rule_72c390d7a7aa_42 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_72c390d7a7aa_42 .day 6, check_72c390d7a7aa_42 .day 7, check_72c390d7a7aa_42 .day 8, check_72c390d7a7aa_42 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第四十四条　鼓励业主大会采用招标投标方式选聘物业服务人。业主委员会应当依据法律、法规的规定与业主大会选聘的物业服务人订立物业服务合同。
物业服务合同应当载明下列内容：
（一）物业服务内容、服务标准、收费标准和委托代收费事项；
（二）分项服务标准（含人员配置）和费用分项测算；
（三）分项费用和主要成本变动联动调整的约定；
（四）物业服务标准的评估标准与方法；
（五）物业服务用房、专项维修资金的管理与使用；
（六）利用业主共用部位、共用设施设备开展经营活动所得收益的核算和分配办法；
（七）双方的权利义务；
（八）违约责任、履约保证措施、合同期限、合同解除的条件；
（九）与物业服务有关的其他事项。
物业服务人在物业服务合同签订之日起十日内，应当将合同副本报物业所在地县（区）人民政府物业主管部门备案。
日数余量 · 「十日内」
-/
def check_72c390d7a7aa_44 := remaining .day 10
theorem rule_72c390d7a7aa_44 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_72c390d7a7aa_44 .day 9, check_72c390d7a7aa_44 .day 10, check_72c390d7a7aa_44 .day 11, check_72c390d7a7aa_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第四十六条　终止或者解除物业服务合同（含前期物业服务合同），应当依据合同履行告知义务；合同未约定告知期限的，应当提前六十日书面告知。
自物业服务合同解除之日起十日内，原物业服务人应当与业主委员会、新物业服务人办理下列交接事宜：
（一）业主和物业的基础档案；
（二）物业服务中形成的物业服务档案；
（三）物业服务用房和业主共有的其他房屋、场地和财物；
（四）物业共用设施设备及其改造、维修、运行、保养的有关资料；
（五）电梯等特种设备的安全与节能技术档案；
（六）消防等专项设施设备技术手册、维护保养记录等资料；
（七）利用共用部位、共用设施设备经营的有关资料，预收、代收和清算欠收的有关费用；
（八）物业服务期间配置的固定设施设备资料；
（九）应当移交的其他资料。
日数余量 · 「自物业服务合同解除之日起十日内」
-/
def check_72c390d7a7aa_46 := remaining .day 10
theorem rule_72c390d7a7aa_46 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_72c390d7a7aa_46 .day 9, check_72c390d7a7aa_46 .day 10, check_72c390d7a7aa_46 .day 11, check_72c390d7a7aa_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第五十二条　物业费可以采取酬金制或者包干制等方式，具体收费方式由物业服务合同约定。
物业费实行酬金制的，预收的物业服务支出费用属于代管性质，为所交纳的业主所有。除合同约定的物业服务人收取的酬金外，物业服务人不得将其用于物业服务合同约定以外的支出。
物业费实行酬金制的，物业服务人应当每年向业主大会或者全体业主公布物业服务资金年度预算、决算，每季度公布物业服务资金的收支情况。业主、业主大会或者业主委员会对公布的物业服务资金年度预算、决算和物业服务资金的收支情况提出异议的，物业服务人应当在七日内书面答复。
日数余量 · 「七日内」
-/
def check_72c390d7a7aa_52 := remaining .day 7
theorem rule_72c390d7a7aa_52 (used : Nat) :
    (∃ r : Int, check_72c390d7a7aa_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_72c390d7a7aa_52 .day 6, check_72c390d7a7aa_52 .day 7, check_72c390d7a7aa_52 .day 8, check_72c390d7a7aa_52 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第七十七条　建设单位违反本条例规定，拒不移交物业服务用房的，由物业主管部门责令限期改正；逾期未改正的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_72c390d7a7aa_77 := inBand 5000000 20000000
theorem rule_72c390d7a7aa_77 (fen : Nat) :
    check_72c390d7a7aa_77 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_72c390d7a7aa_77 4999999, check_72c390d7a7aa_77 5000000, check_72c390d7a7aa_77 20000000, check_72c390d7a7aa_77 20000001) =
    (false, true, true, false) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第七十八条　物业服务人违反本条例规定，有下列行为之一的，依照下列规定处罚：
（一）物业费实行酬金制，未按照规定公布物业服务资金年度预算、决算或者季度收支情况的，由县（区）人民政府物业主管部门责令限期改正，处五千元以上一万元以下的罚款；
（二）中断或者以限时限量等方式限制或者变相限制供水、供电、供气、供热的，由县（区）人民政府物业主管部门责令限期改正，可以处一万元以下的罚款；逾期未改正的，处一万元以上三万元以下的罚款。
任一情形 · 「物业服务人违反本条例规定，有下列行为之一的，依照下列规定处罚：」
-/
def check_72c390d7a7aa_78 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_72c390d7a7aa_78 (x1 x2 : Bool) :
    check_72c390d7a7aa_78 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_72c390d7a7aa_78]
example : (check_72c390d7a7aa_78 false false, check_72c390d7a7aa_78 false true, check_72c390d7a7aa_78 true false) =
    (false, true, true) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第七十九条　违反本条例规定，在禁止区域内停放电动自行车或者为电动自行车充电的，责令改正，拒不改正的，由消防救援机构对直接责任人员处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_72c390d7a7aa_79 := inBand 10000 50000
theorem rule_72c390d7a7aa_79 (fen : Nat) :
    check_72c390d7a7aa_79 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_72c390d7a7aa_79 9999, check_72c390d7a7aa_79 10000, check_72c390d7a7aa_79 50000, check_72c390d7a7aa_79 50001) =
    (false, true, true, false) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第八十一条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_72c390d7a7aa_81 := reached 20250401
theorem rule_72c390d7a7aa_81 (d : Nat) (h : check_72c390d7a7aa_81 d) (later : Nat) (le : d ≤ later) :
    check_72c390d7a7aa_81 later := reached_later h le
example : ¬ check_72c390d7a7aa_81 20250331 ∧ check_72c390d7a7aa_81 20250401 := by
  unfold check_72c390d7a7aa_81 reached
  decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文
第四十一条　违反本条例第十条规定，未在指定的地点分类投放生活垃圾的，由综合行政执法部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_39147acbc030_41 := inBand 5000000 50000000
theorem rule_39147acbc030_41 (fen : Nat) :
    check_39147acbc030_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_39147acbc030_41 4999999, check_39147acbc030_41 5000000, check_39147acbc030_41 50000000, check_39147acbc030_41 50000001) =
    (false, true, true, false) := by decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文
第四十二条　生活垃圾分类投放管理责任人违反本条例第十三条规定，由综合行政执法部门按照下列规定予以处罚：
（一）未建立生活垃圾分类投放日常管理制度的，责令改正；拒不改正的，通报批评；
（二）未按照相关规定设置生活垃圾分类收集容器，未保持投放点或者收集容器完好、整洁的，责令改正；拒不改正的，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_39147acbc030_42 := inBand 100000 300000
theorem rule_39147acbc030_42 (fen : Nat) :
    check_39147acbc030_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_39147acbc030_42 99999, check_39147acbc030_42 100000, check_39147acbc030_42 300000, check_39147acbc030_42 300001) =
    (false, true, true, false) := by decide

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文
第三十六条　违反本条例第十九条规定，在地下水限制开采区范围内擅自取用地下水的，由水利部门或者综合行政执法部门依据职权责令停止违法行为，限期采取补救措施，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_1fb9812f3fb9_36 := inBand 5000000 50000000
theorem rule_1fb9812f3fb9_36 (fen : Nat) :
    check_1fb9812f3fb9_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1fb9812f3fb9_36 4999999, check_1fb9812f3fb9_36 5000000, check_1fb9812f3fb9_36 50000000, check_1fb9812f3fb9_36 50000001) =
    (false, true, true, false) := by decide

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文
第三十八条　违反本条例第二十五条第三款规定，在阳光海岸范围内禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理部门或者综合行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_1fb9812f3fb9_38 := inBand 50000 500000
theorem rule_1fb9812f3fb9_38 (fen : Nat) :
    check_1fb9812f3fb9_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1fb9812f3fb9_38 49999, check_1fb9812f3fb9_38 50000, check_1fb9812f3fb9_38 500000, check_1fb9812f3fb9_38 500001) =
    (false, true, true, false) := by decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文
第三十四条　违反本条例规定，在饮用水水源保护区内从事围网、网箱养殖，或者在饮用水水源一级保护区内组织进行旅游、游泳、垂钓、水上训练或者其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，处二万元以上十万元以下罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_bf14dc861168_34 := inBand 2000000 10000000
theorem rule_bf14dc861168_34 (fen : Nat) :
    check_bf14dc861168_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_bf14dc861168_34 1999999, check_bf14dc861168_34 2000000, check_bf14dc861168_34 10000000, check_bf14dc861168_34 10000001) =
    (false, true, true, false) := by decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文
第三十五条　违反本条例规定，在饮用水水源保护区内设置排污口的，由市、县（区）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下罚款，责令限制生产、停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_bf14dc861168_35 := inBand 10000000 50000000
theorem rule_bf14dc861168_35 (fen : Nat) :
    check_bf14dc861168_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_bf14dc861168_35 9999999, check_bf14dc861168_35 10000000, check_bf14dc861168_35 50000000, check_bf14dc861168_35 50000001) =
    (false, true, true, false) := by decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文
第三十六条　违反本条例规定，农药使用者有下列行为之一的，由农业农村部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款：
（一）在饮用水水源准保护区内使用剧毒、高毒、高残留农药的；
（二）在饮用水水源保护区内使用农药的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_bf14dc861168_36 := inBand 5000000 10000000
theorem rule_bf14dc861168_36 (fen : Nat) :
    check_bf14dc861168_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bf14dc861168_36 4999999, check_bf14dc861168_36 5000000, check_bf14dc861168_36 10000000, check_bf14dc861168_36 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
