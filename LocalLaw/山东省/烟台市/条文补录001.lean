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

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文
第二十三条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_8fb5e13079f6_23 := reached 20220101
theorem rule_8fb5e13079f6_23 (d : Nat) (h : check_8fb5e13079f6_23 d) (later : Nat) (le : d ≤ later) :
    check_8fb5e13079f6_23 later := reached_later h le
example : ¬ check_8fb5e13079f6_23 20211231 ∧ check_8fb5e13079f6_23 20220101 := by
  unfold check_8fb5e13079f6_23 reached
  decide

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文
第十三条　公安机关交通管理部门应当严格控制道路停车泊位的设置，保障道路交通有序、畅通，以及车辆和行人通行安全。
公安机关交通管理部门应当建立城市道路停车泊位动态调整机制，根据道路交通状况、周边车辆停放需求等情况，对设置的道路停车泊位进行评估，并按照评估结果对道路停车泊位进行调整。
有下列情形之一，公安机关交通管理部门应当依法撤除道路停车泊位：
（一）道路交通状况发生变化，已经影响车辆、行人正常通行的；
（二）道路周边停车场能够满足停车需求的；
（三）妨碍市政设施安全运行的；
（四）影响消防车通行、无障碍设施使用的；
（五）因城市基础设施建设或者其他公共项目建设需要的；
（六）其他依法需要撤除的情形。
任一情形 · 「有下列情形之一，公安机关交通管理部门应当依法撤除道路停车泊位：」
-/
def check_1bd7a1e7e2e0_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1bd7a1e7e2e0_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1bd7a1e7e2e0_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1bd7a1e7e2e0_13, and_assoc]
example : (check_1bd7a1e7e2e0_13 false false false false false false, check_1bd7a1e7e2e0_13 false false false false false true, check_1bd7a1e7e2e0_13 true false false false false false) =
    (false, true, true) := by decide

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文
第二十一条　经营性公共停车场应当满足下列条件：
（一）收费标志牌设在停车场入口正面醒目位置，标明停车场经营单位以及地址、电话、停车场编号、定价形式、收费标准、计费方法、收费依据、服务内容、免费停放时长、投诉举报电话等；
（二）地面进行硬底化处理，并保持坚实、平整；
（三）设置交通标志，划定交通标线和停车位标线，安装车轮定位装置；
（四）按照有关标准和规范设置出入口，并保障道路交通安全畅通；
（五）按照国家、省有关规定，设置并标明残疾人专用的无障碍停车位；
（六）符合建设工程消防技术标准要求，按照规定配置消防设施，并保持消防通道畅通，保障消防设施设备和消防车登高操作场地的正常使用；
（七）按照安全技术防范标准设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其安全运行；
（八）法律、法规和相关技术标准规定的其他条件。
全部条件 · 「经营性公共停车场应当满足下列条件：」
-/
def check_1bd7a1e7e2e0_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_1bd7a1e7e2e0_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1bd7a1e7e2e0_21 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_1bd7a1e7e2e0_21, and_assoc]
example : (check_1bd7a1e7e2e0_21 true true true true true true true true, check_1bd7a1e7e2e0_21 true true true true true true true false, check_1bd7a1e7e2e0_21 false true true true true true true true) =
    (true, false, false) := by decide

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文
第二十八条　经营性公共停车场的经营者或者管理者，应当在停车场投入使用后二十个工作日内，向属地住房城乡建设部门报送下列材料：
（一）经营者或者管理者信息、停车场权属证明、营业执照；
（二）停车场平面示意图，包括停车场位置、出入口、标志标线、设施设置、泊位类型、泊位数量、开放时间、收费方式和标准、服务和投诉电话等；
（三）经营、服务、安全管理制度和突发事件应急预案；
（四）停车场接入全市智慧停车管理平台的相关材料；
（五）法律、法规规定的其他材料。
本条例施行前未报送相关材料的，应当自本条例施行之日起九十个工作日内报送。
经营性公共停车场变更经营主体或者停业的，应当自变更、停业之日起十五个工作日内将有关信息报送属地住房城乡建设部门。
工作日数余量 · 「二十个工作日内」
-/
def check_1bd7a1e7e2e0_28 := remaining .workday 20
theorem rule_1bd7a1e7e2e0_28 (used : Nat) :
    (∃ r : Int, check_1bd7a1e7e2e0_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_1bd7a1e7e2e0_28 .workday 19, check_1bd7a1e7e2e0_28 .workday 20, check_1bd7a1e7e2e0_28 .workday 21, check_1bd7a1e7e2e0_28 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文
第四十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_1bd7a1e7e2e0_49 := reached 20260101
theorem rule_1bd7a1e7e2e0_49 (d : Nat) (h : check_1bd7a1e7e2e0_49 d) (later : Nat) (le : d ≤ later) :
    check_1bd7a1e7e2e0_49 later := reached_later h le
example : ¬ check_1bd7a1e7e2e0_49 20251231 ∧ check_1bd7a1e7e2e0_49 20260101 := by
  unfold check_1bd7a1e7e2e0_49 reached
  decide

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文
第五十条　本条例自2019年4月1日起施行。
施行日 · 「本条例自2019年4月1日起施行。」
-/
def check_0c6c2b6f14c4_50 := reached 20190401
theorem rule_0c6c2b6f14c4_50 (d : Nat) (h : check_0c6c2b6f14c4_50 d) (later : Nat) (le : d ≤ later) :
    check_0c6c2b6f14c4_50 later := reached_later h le
example : ¬ check_0c6c2b6f14c4_50 20190331 ∧ check_0c6c2b6f14c4_50 20190401 := by
  unfold check_0c6c2b6f14c4_50 reached
  decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第八条　犬只应当按照规定定期免疫接种狂犬病疫苗。养犬人应当在以下时限内将犬只送到农业农村部门公布的定点机构免疫接种狂犬病疫苗：
（一）幼犬自出生满三个月之日起十五日内；
（二）已经免疫的犬只在免疫间隔期满前；
（三）其他犬只，自养犬人取得犬只之日起十五日内。
狂犬病免疫定点机构应当为接受狂犬病免疫的犬只发放免疫证明，并建立犬只免疫档案，保存期限不得少于两年。
重点管理区内的犬只应当植入电子识别标识。
日数余量 · 「自出生满三个月之日起十五日内」
-/
def check_65ac9a69cffc_8 := remaining .day 15
theorem rule_65ac9a69cffc_8 (used : Nat) :
    (∃ r : Int, check_65ac9a69cffc_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_65ac9a69cffc_8 .day 14, check_65ac9a69cffc_8 .day 15, check_65ac9a69cffc_8 .day 16, check_65ac9a69cffc_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第九条　重点管理区的养犬人应当自取得犬只狂犬病免疫证明之日起十五日内，携犬只向公安机关申请办理养犬登记。
养犬人申请办理养犬登记，应当符合下列条件：
（一）本市户籍人口或者持有居住证的常住人口；
（二）具有完全民事行为能力；
（三）具有固定独户住所；
（四）无遗弃、虐待犬只被处罚的记录；
（五）五年内无养犬登记证被吊销的记录；
（六）法律、法规规定的其他条件。
公安机关收到养犬登记申请后，对符合养犬条件的，应当予以登记，核发养犬登记证；不符合养犬条件的，不予登记，并告知申请人于十五日内将犬只自行处置或者送到犬只收容救助场所。
公安机关和农业农村部门可以设立联合办公场所，实现犬只狂犬病免疫接种与养犬登记发证在同一场所办理。
日数余量 · 「自取得犬只狂犬病免疫证明之日起十五日内」
-/
def check_65ac9a69cffc_9 := remaining .day 15
theorem rule_65ac9a69cffc_9 (used : Nat) :
    (∃ r : Int, check_65ac9a69cffc_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_65ac9a69cffc_9 .day 14, check_65ac9a69cffc_9 .day 15, check_65ac9a69cffc_9 .day 16, check_65ac9a69cffc_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第十二条　禁止涂改、伪造、变造、买卖、出租、出借或者以其他形式转让养犬登记证、犬只狂犬病免疫证明。
损毁、遗失养犬登记证的，应当在十五日内补办。
日数余量 · 「十五日内」
-/
def check_65ac9a69cffc_12 := remaining .day 15
theorem rule_65ac9a69cffc_12 (used : Nat) :
    (∃ r : Int, check_65ac9a69cffc_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_65ac9a69cffc_12 .day 14, check_65ac9a69cffc_12 .day 15, check_65ac9a69cffc_12 .day 16, check_65ac9a69cffc_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第十三条　在重点管理区内，犬只死亡、转让他人或者养犬人变动住（居）所、放弃饲养并妥善处理犬只的，养犬人应当在相关事项发生之日起十五日内到原登记机关办理注销、变更手续。
日数余量 · 「十五日内」
-/
def check_65ac9a69cffc_13 := remaining .day 15
theorem rule_65ac9a69cffc_13 (used : Nat) :
    (∃ r : Int, check_65ac9a69cffc_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_65ac9a69cffc_13 .day 14, check_65ac9a69cffc_13 .day 15, check_65ac9a69cffc_13 .day 16, check_65ac9a69cffc_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第二十六条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
（一）违反本条例第九条第一款规定的，责令限期改正，处每只一千元罚款；逾期未改正的，没收犬只；
（二）违反本条例第十一条第一款规定的，责令限期自行处置，处每只一千元罚款；逾期仍未处置的，处每只五千元罚款，并没收犬只；
（三）违反本条例第十六条第二款第二项规定的，给予警告；警告后不改正的，处二百元以上五百元以下罚款；
（四）违反本条例第十六条第三款规定的，责令改正；拒不改正或者虐待犬只情节严重的，处五百元以上三千元以下罚款；
（五）违反本条例第十七条第一款第一项至第四项规定的，责令改正；拒不改正的，处每只二百元罚款；
（六）违反本条例第十八条第一项规定的，责令改正，处五十元以上二百元以下罚款；
（七）违反本条例第十九条第一款、第二款规定的，责令改正；拒不改正的，处二百元罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关予以处罚：」
-/
def check_65ac9a69cffc_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_65ac9a69cffc_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_65ac9a69cffc_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_65ac9a69cffc_26, and_assoc]
example : (check_65ac9a69cffc_26 false false false false false false false, check_65ac9a69cffc_26 false false false false false false true, check_65ac9a69cffc_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第二十七条　违反本条例第十六条第二款第四项、第十八条第四项规定的，由城市管理部门责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_65ac9a69cffc_27 := inBand 5000 20000
theorem rule_65ac9a69cffc_27 (fen : Nat) :
    check_65ac9a69cffc_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_65ac9a69cffc_27 4999, check_65ac9a69cffc_27 5000, check_65ac9a69cffc_27 20000, check_65ac9a69cffc_27 20001) =
    (false, true, true, false) := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第二十八条　违反本条例第八条第一款规定的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_65ac9a69cffc_28 := inBand 100000 500000
theorem rule_65ac9a69cffc_28 (fen : Nat) :
    check_65ac9a69cffc_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_65ac9a69cffc_28 99999, check_65ac9a69cffc_28 100000, check_65ac9a69cffc_28 500000, check_65ac9a69cffc_28 500001) =
    (false, true, true, false) := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第三十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_65ac9a69cffc_32 := reached 20220101
theorem rule_65ac9a69cffc_32 (d : Nat) (h : check_65ac9a69cffc_32 d) (later : Nat) (le : d ≤ later) :
    check_65ac9a69cffc_32 later := reached_later h le
example : ¬ check_65ac9a69cffc_32 20211231 ∧ check_65ac9a69cffc_32 20220101 := by
  unfold check_65ac9a69cffc_32 reached
  decide

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文
第六十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_bd1639866ec0_62 := reached 20240101
theorem rule_bd1639866ec0_62 (d : Nat) (h : check_bd1639866ec0_62 d) (later : Nat) (le : d ≤ later) :
    check_bd1639866ec0_62 later := reached_later h le
example : ¬ check_bd1639866ec0_62 20231231 ∧ check_bd1639866ec0_62 20240101 := by
  unfold check_bd1639866ec0_62 reached
  decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文
第三十九条　供水单位违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令停止违法行为或者限期改正，按照下列规定给予处罚：
（一）供水水压未达到国家标准的，处五万元以上十万元以下罚款；
（二）擅自停止供水或者未履行停水通知义务的，处一万元以上五万元以下罚款；
（三）供水设施发生故障后未及时抢修的，处一万元以上五万元以下罚款；
（四）未按照规定对供水设施清洗、消毒的，处一万元以上五万元以下罚款。
有前款第一项、第二项、第三项行为之一，情节严重的，报经有批准权的人民政府批准，可以责令停业整顿，对直接负责的主管人员和其他直接责任人员依法给予处分。二次供水设施管理单位违反本条例规定，有前款第一项、第二项、第三项行为之一或者未采取防污染措施的，由城市供水行政主管部门责令限期改正，给予警告，可以并处三万元以下罚款；有前款第四项行为的，由城市供水行政主管部门给予警告，并处以三万元的罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_331ac3496683_39 := inBand 5000000 10000000
theorem rule_331ac3496683_39 (fen : Nat) :
    check_331ac3496683_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_331ac3496683_39 4999999, check_331ac3496683_39 5000000, check_331ac3496683_39 10000000, check_331ac3496683_39 10000001) =
    (false, true, true, false) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文
第四十条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令停止违法行为或者限期改正，按照下列规定给予处罚：
（一）在城市公共供水设施安全保护范围内，进行危害供水设施安全行为的，处五千元以上二万元以下罚款；
（二）将化粪池、污水井（池）直接穿过、浸没公共供水管道的，处三千元以上三万元以下罚款；
（三）将再生水管道、直供海水管道或者擅自将自建设施供水管网系统与城市公共供水管网系统连接，处一万元以上五万元以下罚款；
（四）产生或者使用有毒有害物质的单位将其生产用水管网系统与公共供水管网系统直接连接的，处一万元以上十万元以下罚款；
（五）擅自迁移、改建城市公共供水设施的，处一万元以上五万元以下罚款；
（六）掩埋、圈占城市公共供水设施或者擅自启闭公共供水阀门，以及其他损害公共供水设施或者危害供水安全行为的，处一千元以上二万元以下罚款。
有前款第三项、第四项、第五项所列行为之一，情节严重的，经县级以上人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_331ac3496683_40 := inBand 500000 2000000
theorem rule_331ac3496683_40 (fen : Nat) :
    check_331ac3496683_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_331ac3496683_40 499999, check_331ac3496683_40 500000, check_331ac3496683_40 2000000, check_331ac3496683_40 2000001) =
    (false, true, true, false) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文
第四十一条　违反本条例规定，盗用、转供城市公共供水的，由城市供水行政主管部门责令停止违法行为，处二千元以上二万元以下罚款；情节严重的，经县级以上人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_331ac3496683_41 := inBand 200000 2000000
theorem rule_331ac3496683_41 (fen : Nat) :
    check_331ac3496683_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_331ac3496683_41 199999, check_331ac3496683_41 200000, check_331ac3496683_41 2000000, check_331ac3496683_41 2000001) =
    (false, true, true, false) := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文
第三十五条　生产经营单位分管安全生产工作的负责人或者安全总监、其他相关负责人未履行本条例规定的安全生产管理职责的，责令限期改正，处一万元以上三万元以下的罚款；导致发生生产安全事故的，暂停或者吊销其与安全生产有关的资格，并处上一年年收入百分之二十以上百分之五十以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_a3518b1c0700_35 := inBand 1000000 3000000
theorem rule_a3518b1c0700_35 (fen : Nat) :
    check_a3518b1c0700_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a3518b1c0700_35 999999, check_a3518b1c0700_35 1000000, check_a3518b1c0700_35 3000000, check_a3518b1c0700_35 3000001) =
    (false, true, true, false) := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文
第三十六条　违反本条例规定，生产经营单位未对从业人员、被派遣劳动者和实习学生进行安全生产教育和培训，未如实告知有关的安全生产事项，以及未如实记录安全生产教育和培训情况的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_a3518b1c0700_36 := inBand 10000000 20000000
theorem rule_a3518b1c0700_36 (fen : Nat) :
    check_a3518b1c0700_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a3518b1c0700_36 9999999, check_a3518b1c0700_36 10000000, check_a3518b1c0700_36 20000000, check_a3518b1c0700_36 20000001) =
    (false, true, true, false) := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文
第三十八条　违反本条例规定，生产经营单位将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人的，责令限期改正，没收违法所得；违法所得十万元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得不足十万元的，单处或者并处十万元以上二十万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；导致发生生产安全事故给他人造成损害的，与承包方、承租方承担连带赔偿责任。
生产经营单位发包或者出租生产经营项目、场所、设备，未履行本条例规定的安全生产管理职责的，责令限期改正，处五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以下的罚款；逾期未改正的，责令停产停业整顿。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_a3518b1c0700_38 := inBand 10000000 20000000
theorem rule_a3518b1c0700_38 (fen : Nat) :
    check_a3518b1c0700_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a3518b1c0700_38 9999999, check_a3518b1c0700_38 10000000, check_a3518b1c0700_38 20000000, check_a3518b1c0700_38 20000001) =
    (false, true, true, false) := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文
第四十二条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_a3518b1c0700_42 := reached 20221201
theorem rule_a3518b1c0700_42 (d : Nat) (h : check_a3518b1c0700_42 d) (later : Nat) (le : d ≤ later) :
    check_a3518b1c0700_42 later := reached_later h le
example : ¬ check_a3518b1c0700_42 20221130 ∧ check_a3518b1c0700_42 20221201 := by
  unfold check_a3518b1c0700_42 reached
  decide

/- 《烟台市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e
原文
第九条　客运出租汽车驾驶员不得有下列行为：
（一）拒载、议价、途中甩客或者故意绕道行驶；
（二）未经乘客同意招揽他人同乘；
（三）巡游出租汽车不按照规定使用计程计价设备、违规收费；
（四）网络预约出租汽车诱导乘客取消线上订单、进行线下交易；
（五）不按照规定出具相应车费票据；
（六）法律、法规和规章规定的其他要求。
禁止行为 · 「客运出租汽车驾驶员不得有下列行为：」
-/
def check_d84e3e4c5e29_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d84e3e4c5e29_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d84e3e4c5e29_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d84e3e4c5e29_9, and_assoc]
example : (check_d84e3e4c5e29_9 false false false false false false, check_d84e3e4c5e29_9 false false false false false true, check_d84e3e4c5e29_9 true false false false false false) =
    (false, true, true) := by decide

/- 《烟台市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e
原文
第十二条　客运出租汽车经营者或者驾驶员在经营过程中有下列情形之一的，由交通运输主管部门吊销相应车辆的道路运输证：
（一）出现服务质量问题，并造成严重后果的；
（二）发生重大生产安全责任事故的；
（三）违法经营情节严重的。
任一情形 · 「客运出租汽车经营者或者驾驶员在经营过程中有下列情形之一的，由交通运输主管部门吊销相应车辆的道路运输证：」
-/
def check_d84e3e4c5e29_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d84e3e4c5e29_12 (x1 x2 x3 : Bool) :
    check_d84e3e4c5e29_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d84e3e4c5e29_12, and_assoc]
example : (check_d84e3e4c5e29_12 false false false, check_d84e3e4c5e29_12 false false true, check_d84e3e4c5e29_12 true false false) =
    (false, true, true) := by decide

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文
第三十四条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_7fc810291c8b_34 := reached 20200301
theorem rule_7fc810291c8b_34 (d : Nat) (h : check_7fc810291c8b_34 d) (later : Nat) (le : d ≤ later) :
    check_7fc810291c8b_34 later := reached_later h le
example : ¬ check_7fc810291c8b_34 20200229 ∧ check_7fc810291c8b_34 20200301 := by
  unfold check_7fc810291c8b_34 reached
  decide

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文
第四十四条　违反本条例第十二条第二款规定，房屋装饰装修擅自变动房屋建筑主体和承重结构的，由住房城乡建设部门责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_07aa9b60418a_44 := inBand 5000000 10000000
theorem rule_07aa9b60418a_44 (fen : Nat) :
    check_07aa9b60418a_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_07aa9b60418a_44 4999999, check_07aa9b60418a_44 5000000, check_07aa9b60418a_44 10000000, check_07aa9b60418a_44 10000001) =
    (false, true, true, false) := by decide

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文
第四十五条　违反本条例第二十二条第二款规定，房屋安全鉴定机构出具虚假鉴定报告的，由住房城乡建设部门没收违法所得，并处十万元以上三十万元以下罚款，情节严重的，处三十万元以上五十万元以下罚款，对负有直接责任的鉴定人员处五千元以上一万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_07aa9b60418a_45 := inBand 10000000 30000000
theorem rule_07aa9b60418a_45 (fen : Nat) :
    check_07aa9b60418a_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_07aa9b60418a_45 9999999, check_07aa9b60418a_45 10000000, check_07aa9b60418a_45 30000000, check_07aa9b60418a_45 30000001) =
    (false, true, true, false) := by decide

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文
第五十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_07aa9b60418a_50 := reached 20230101
theorem rule_07aa9b60418a_50 (d : Nat) (h : check_07aa9b60418a_50 d) (later : Nat) (le : d ≤ later) :
    check_07aa9b60418a_50 later := reached_later h le
example : ¬ check_07aa9b60418a_50 20221231 ∧ check_07aa9b60418a_50 20230101 := by
  unfold check_07aa9b60418a_50 reached
  decide

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文
第六十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_2e22afbcfe0a_62 := reached 20250101
theorem rule_2e22afbcfe0a_62 (d : Nat) (h : check_2e22afbcfe0a_62 d) (later : Nat) (le : d ≤ later) :
    check_2e22afbcfe0a_62 later := reached_later h le
example : ¬ check_2e22afbcfe0a_62 20241231 ∧ check_2e22afbcfe0a_62 20250101 := by
  unfold check_2e22afbcfe0a_62 reached
  decide

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文
第三十条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_e5b0635233d0_30 := reached 20200301
theorem rule_e5b0635233d0_30 (d : Nat) (h : check_e5b0635233d0_30 d) (later : Nat) (le : d ≤ later) :
    check_e5b0635233d0_30 later := reached_later h le
example : ¬ check_e5b0635233d0_30 20200229 ∧ check_e5b0635233d0_30 20200301 := by
  unfold check_e5b0635233d0_30 reached
  decide

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文
第十七条　禁止下列干扰海上无线电秩序的行为：
（一）擅自使用海上专用无线电频率，擅自扩大使用范围或者改变用途；
（二）非法占用无线电频率，擅自转让、出租、出借专用频率；
（三）对依法开展的无线电业务、无线电导航设施实施有害干扰；
（四）法律、法规规定的其他干扰海上无线电秩序的行为。
禁止行为 · 「禁止下列干扰海上无线电秩序的行为：」
-/
def check_f8f28f0c95a6_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f8f28f0c95a6_17 (x1 x2 x3 x4 : Bool) :
    check_f8f28f0c95a6_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f8f28f0c95a6_17, and_assoc]
example : (check_f8f28f0c95a6_17 false false false false, check_f8f28f0c95a6_17 false false false true, check_f8f28f0c95a6_17 true false false false) =
    (false, true, true) := by decide

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文
第四十五条　有下列情形之一的，海上搜救中心可以决定终止海上搜寻救助行动：
（一）海上搜寻救助行动已获得成功；
（二）海上突发事件的危害彻底消除或者被控制，不再有复发或者扩展的可能；
（三）可能存在遇险人员的区域已经搜寻且没有生命迹象；
（四）经评估确认遇险人员在当时的气温、水温、风浪等自然条件下已无生还可能；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，海上搜救中心可以决定终止海上搜寻救助行动：」
-/
def check_f8f28f0c95a6_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f8f28f0c95a6_45 (x1 x2 x3 x4 x5 : Bool) :
    check_f8f28f0c95a6_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f8f28f0c95a6_45, and_assoc]
example : (check_f8f28f0c95a6_45 false false false false false, check_f8f28f0c95a6_45 false false false false true, check_f8f28f0c95a6_45 true false false false false) =
    (false, true, true) := by decide

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文
第四十九条　违反本条例第九条第二款规定，未取得驾驶证驾驶机动船舶的，由海警机构、公安机关处一千元以上二千元以下罚款；情节严重的，处十日以上十五日以下拘留，可以并处二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_f8f28f0c95a6_49 := inBand 100000 200000
theorem rule_f8f28f0c95a6_49 (fen : Nat) :
    check_f8f28f0c95a6_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_f8f28f0c95a6_49 99999, check_f8f28f0c95a6_49 100000, check_f8f28f0c95a6_49 200000, check_f8f28f0c95a6_49 200001) =
    (false, true, true, false) := by decide

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文
第二十八条　除必需的公共服务设施外，禁止改变沙滩自然属性建设建筑物、构筑物；禁止擅自圈占沙滩和礁石。
违反规定，改变沙滩自然属性建设建筑物、构筑物的，由自然资源和规划部门责令限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
违反规定，擅自圈占沙滩和礁石的，由海洋发展和渔业部门责令改正；拒不改正的，处每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_3b89890049c7_28 := inBand 50000 100000
theorem rule_3b89890049c7_28 (fen : Nat) :
    check_3b89890049c7_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3b89890049c7_28 49999, check_3b89890049c7_28 50000, check_3b89890049c7_28 100000, check_3b89890049c7_28 100001) =
    (false, true, true, false) := by decide

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文
第三十四条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_3b89890049c7_34 := reached 20200301
theorem rule_3b89890049c7_34 (d : Nat) (h : check_3b89890049c7_34 d) (later : Nat) (le : d ≤ later) :
    check_3b89890049c7_34 later := reached_later h le
example : ¬ check_3b89890049c7_34 20200229 ∧ check_3b89890049c7_34 20200301 := by
  unfold check_3b89890049c7_34 reached
  decide

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文
第二十三条　违反本条例第十四条第二项、第三项规定的，由渔业行政主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
违反本条例第十四条第四项规定的，由渔业行政主管部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2775d25e9fc9_23 := inBand 500000 1000000
theorem rule_2775d25e9fc9_23 (fen : Nat) :
    check_2775d25e9fc9_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2775d25e9fc9_23 499999, check_2775d25e9fc9_23 500000, check_2775d25e9fc9_23 1000000, check_2775d25e9fc9_23 1000001) =
    (false, true, true, false) := by decide

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文
第二十五条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_2775d25e9fc9_25 := reached 20220501
theorem rule_2775d25e9fc9_25 (d : Nat) (h : check_2775d25e9fc9_25 d) (later : Nat) (le : d ≤ later) :
    check_2775d25e9fc9_25 later := reached_later h le
example : ¬ check_2775d25e9fc9_25 20220430 ∧ check_2775d25e9fc9_25 20220501 := by
  unfold check_2775d25e9fc9_25 reached
  decide

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文
第二十七条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_dc5d019adc77_27 := reached 20231201
theorem rule_dc5d019adc77_27 (d : Nat) (h : check_dc5d019adc77_27 d) (later : Nat) (le : d ≤ later) :
    check_dc5d019adc77_27 later := reached_later h le
example : ¬ check_dc5d019adc77_27 20231130 ∧ check_dc5d019adc77_27 20231201 := by
  unfold check_dc5d019adc77_27 reached
  decide

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文
第七十条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_fe5095ff7cc8_70 := reached 20250901
theorem rule_fe5095ff7cc8_70 (d : Nat) (h : check_fe5095ff7cc8_70 d) (later : Nat) (le : d ≤ later) :
    check_fe5095ff7cc8_70 later := reached_later h le
example : ¬ check_fe5095ff7cc8_70 20250831 ∧ check_fe5095ff7cc8_70 20250901 := by
  unfold check_fe5095ff7cc8_70 reached
  decide

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文
第三十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_6401d47f0ce9_38 := reached 20250101
theorem rule_6401d47f0ce9_38 (d : Nat) (h : check_6401d47f0ce9_38 d) (later : Nat) (le : d ≤ later) :
    check_6401d47f0ce9_38 later := reached_later h le
example : ¬ check_6401d47f0ce9_38 20241231 ∧ check_6401d47f0ce9_38 20250101 := by
  unfold check_6401d47f0ce9_38 reached
  decide

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文
第十九条　违反本条例规定，有下列行为之一的，由生态环境部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物建设项目的。
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_d9ce413369ea_19 := inBand 10000000 50000000
theorem rule_d9ce413369ea_19 (fen : Nat) :
    check_d9ce413369ea_19 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d9ce413369ea_19 9999999, check_d9ce413369ea_19 10000000, check_d9ce413369ea_19 50000000, check_d9ce413369ea_19 50000001) =
    (false, true, true, false) := by decide

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文
第二十条　违反本条例规定，在饮用水水源保护区范围内设置排污口的，由市、区（市）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_d9ce413369ea_20 := inBand 10000000 50000000
theorem rule_d9ce413369ea_20 (fen : Nat) :
    check_d9ce413369ea_20 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d9ce413369ea_20 9999999, check_d9ce413369ea_20 10000000, check_d9ce413369ea_20 50000000, check_d9ce413369ea_20 50000001) =
    (false, true, true, false) := by decide

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文
第二十二条　违反本条例规定，在饮用水水源一级保护区内从事水产养殖或者在饮用水水源二级保护区内未采取污染防治措施从事水产养殖的，由生态环境部门责令停止违法行为，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d9ce413369ea_22 := inBand 2000000 10000000
theorem rule_d9ce413369ea_22 (fen : Nat) :
    check_d9ce413369ea_22 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d9ce413369ea_22 1999999, check_d9ce413369ea_22 2000000, check_d9ce413369ea_22 10000000, check_d9ce413369ea_22 10000001) =
    (false, true, true, false) := by decide

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文
第二十三条　违反本条例规定，在饮用水水源一级保护区内组织进行旅游、游泳、垂钓、水上训练或者其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d9ce413369ea_23 := inBand 2000000 10000000
theorem rule_d9ce413369ea_23 (fen : Nat) :
    check_d9ce413369ea_23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d9ce413369ea_23 1999999, check_d9ce413369ea_23 2000000, check_d9ce413369ea_23 10000000, check_d9ce413369ea_23 10000001) =
    (false, true, true, false) := by decide

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文
第九条　酿酒葡萄种植区范围内，禁止下列行为：
（一）排放或者倾倒废水、废气、固体废物或者其他有毒有害物质；
（二）使用不符合法律、法规规定和国家强制性标准的农药、肥料等农业投入品；
（三）使用不符合水质标准的灌溉用水；
（四）其他危害酿酒葡萄种植区的行为。
禁止行为 · 「酿酒葡萄种植区范围内，禁止下列行为：」
-/
def check_20a4169b798d_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_20a4169b798d_9 (x1 x2 x3 x4 : Bool) :
    check_20a4169b798d_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_20a4169b798d_9, and_assoc]
example : (check_20a4169b798d_9 false false false false, check_20a4169b798d_9 false false false true, check_20a4169b798d_9 true false false false) =
    (false, true, true) := by decide

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文
第十二条　产区内生产烟台葡萄酒，禁止下列行为：
（一）使用不符合地理标志产品国家标准的葡萄做原料；
（二）违规使用添加剂；
（三）掺杂、掺假、以假充真、以次充好，以不合格产品冒充合格产品；
（四）法律、法规规定的其他禁止行为。
禁止行为 · 「产区内生产烟台葡萄酒，禁止下列行为：」
-/
def check_20a4169b798d_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_20a4169b798d_12 (x1 x2 x3 x4 : Bool) :
    check_20a4169b798d_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_20a4169b798d_12, and_assoc]
example : (check_20a4169b798d_12 false false false false, check_20a4169b798d_12 false false false true, check_20a4169b798d_12 true false false false) =
    (false, true, true) := by decide

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文
第二十八条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_20a4169b798d_28 := reached 20210101
theorem rule_20a4169b798d_28 (d : Nat) (h : check_20a4169b798d_28 d) (later : Nat) (le : d ≤ later) :
    check_20a4169b798d_28 later := reached_later h le
example : ¬ check_20a4169b798d_28 20201231 ∧ check_20a4169b798d_28 20210101 := by
  unfold check_20a4169b798d_28 reached
  decide

end LocalLaw.Supplement
