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

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文
第十一条　在浏阳河河道、航道管理范围内，禁止下列行为：
（一）种植阻碍行洪林木、高杆作物、水生植物；
（二）围河造地；
（三）设置碍航渔具；
（四）其他妨碍通航、行洪和损毁、阻塞河道的行为。
禁止行为 · 「在浏阳河河道、航道管理范围内，禁止下列行为：」
-/
def check_9723e4b8a9b8_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9723e4b8a9b8_11 (x1 x2 x3 x4 : Bool) :
    check_9723e4b8a9b8_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9723e4b8a9b8_11, and_assoc]
example : (check_9723e4b8a9b8_11 false false false false, check_9723e4b8a9b8_11 false false false true, check_9723e4b8a9b8_11 true false false false) =
    (false, true, true) := by decide

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文
第二十六条　在会展活动中不得有下列行为：
（一）展示和展销假冒伪劣商品以及法律、法规禁止流通的物品；
（二）侵犯他人知识产权；
（三）进行虚假或者引人误解的宣传；
（四）进行低俗化、庸俗化演艺；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在会展活动中不得有下列行为：」
-/
def check_3f2aa6336533_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3f2aa6336533_26 (x1 x2 x3 x4 x5 : Bool) :
    check_3f2aa6336533_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3f2aa6336533_26, and_assoc]
example : (check_3f2aa6336533_26 false false false false false, check_3f2aa6336533_26 false false false false true, check_3f2aa6336533_26 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第十七条　单位录用职工的，应当自录用之日起30日内，持录用职工的证明文件、职工身份证和经办人身份证到管理中心和受委托银行申请办理住房公积金缴存登记、职工住房公积金账户设立或者转移手续。
职工与原单位终止或者解除劳动关系的，原单位应当自劳动关系终止或者解除之日起30日内到管理中心和受委托银行申请办理变更登记、职工住房公积金账户封存或者转移手续。
日数余量 · 「自录用之日起30日内」
-/
def check_1d3b17c1168b_17 := remaining .day 30
theorem rule_1d3b17c1168b_17 (used : Nat) :
    (∃ r : Int, check_1d3b17c1168b_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1d3b17c1168b_17 .day 29, check_1d3b17c1168b_17 .day 30, check_1d3b17c1168b_17 .day 31, check_1d3b17c1168b_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第十九条　职工个人缴存的住房公积金，由所在单位每月从其工资中代扣代缴。单位应于每月发放职工工资之日起5日内将单位缴存的和为职工代扣代缴的住房公积金缴存到住房公积金专户内，由受委托银行及时记入职工个人住房公积金账户。
日数余量 · 「5日内」
-/
def check_1d3b17c1168b_19 := remaining .day 5
theorem rule_1d3b17c1168b_19 (used : Nat) :
    (∃ r : Int, check_1d3b17c1168b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1d3b17c1168b_19 .day 4, check_1d3b17c1168b_19 .day 5, check_1d3b17c1168b_19 .day 6, check_1d3b17c1168b_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第二十条　单位确有困难需要降低缴存比例或者缓缴住房公积金的，应当经本单位职工代表大会或者工会讨论通过，并经管理中心审核，报管委会批准后，自接到批准文件之日起15日内到管理中心办理相关手续。单位确有困难，是指单位具有下列情形之一：
（一）发生严重亏损或者处于停产、半停产状态的；
（二）经依法批准缓缴社会保险费的；
（三）其他特殊困难的。
单位降低缴存比例或者缓缴住房公积金的期限不得超过1年，超过1年需要继续降低缴存比例或者缓缴的，应当在期满之日前30日内按前款规定重新办理相关手续。
经批准降低缴存比例或者缓缴住房公积金的单位经济效益好转后，应当恢复原缴存比例或者补缴缓缴的住房公积金，有条件的可以补缴降低缴存比例期间少缴的住房公积金。
日数余量 · 「自接到批准文件之日起15日内」
-/
def check_1d3b17c1168b_20 := remaining .day 15
theorem rule_1d3b17c1168b_20 (used : Nat) :
    (∃ r : Int, check_1d3b17c1168b_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1d3b17c1168b_20 .day 14, check_1d3b17c1168b_20 .day 15, check_1d3b17c1168b_20 .day 16, check_1d3b17c1168b_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第二十六条　有下列情形之一，职工可以申请提取或者转移本人住房公积金账户内的存储余额，该职工住房公积金账户应同时注销：
（一）退休或者享受社会养老保险的；
（二）出境定居的；
（三）完全丧失劳动能力，并与单位依法终止或者解除劳动关系的；
（四）与单位终止或者解除劳动关系，且户口迁出本市或者户口不在本市的。
任一情形 · 「有下列情形之一，职工可以申请提取或者转移本人住房公积金账户内的存储余额，该职工住房公积金账户应同时注销：」
-/
def check_1d3b17c1168b_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1d3b17c1168b_26 (x1 x2 x3 x4 : Bool) :
    check_1d3b17c1168b_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1d3b17c1168b_26, and_assoc]
example : (check_1d3b17c1168b_26 false false false false, check_1d3b17c1168b_26 false false false true, check_1d3b17c1168b_26 true false false false) =
    (false, true, true) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第二十八条　职工申请提取住房公积金账户内的存储余额，应当持相关证明材料向管理中心提出申请。
管理中心应当对申请人提交的材料进行审核，自受理申请之日起2个工作日内作出准予提取或者不准予提取的决定，并通知申请人。准予提取的，由受委托银行办理支付手续。不准予提取的，管理中心应当说明理由；申请人要求书面说明理由的，管理中心应当提供。
工作日数余量 · 「自受理申请之日起2个工作日内」
-/
def check_1d3b17c1168b_28 := remaining .workday 2
theorem rule_1d3b17c1168b_28 (used : Nat) :
    (∃ r : Int, check_1d3b17c1168b_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_1d3b17c1168b_28 .workday 1, check_1d3b17c1168b_28 .workday 2, check_1d3b17c1168b_28 .workday 3, check_1d3b17c1168b_28 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第三十三条　申请住房公积金贷款的职工，应当向管理中心提交贷款申请书和相关材料。
管理中心应当对申请人提交的材料进行审核，自受理贷款申请之日起5个工作日内作出准予贷款或者不准予贷款的决定，并通知申请人。不准予的，管理中心应当说明理由；申请人要求书面说明理由的，管理中心应当提供。
工作日数余量 · 「自受理贷款申请之日起5个工作日内」
-/
def check_1d3b17c1168b_33 := remaining .workday 5
theorem rule_1d3b17c1168b_33 (used : Nat) :
    (∃ r : Int, check_1d3b17c1168b_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1d3b17c1168b_33 .workday 4, check_1d3b17c1168b_33 .workday 5, check_1d3b17c1168b_33 .workday 6, check_1d3b17c1168b_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第四十七条　对违反住房公积金管理规定的行为，单位和个人可以向管理中心投诉、举报。管理中心应当自接到投诉、举报之日起7个工作日内进行调查、提出处理意见，并告知投诉、举报人。
管理中心违反住房公积金管理规定的，单位和个人可以向管委会、监委会或者财政、审计、监察部门投诉、举报，有关机构或部门应当依法处理。
工作日数余量 · 「自接到投诉、举报之日起7个工作日内」
-/
def check_1d3b17c1168b_47 := remaining .workday 7
theorem rule_1d3b17c1168b_47 (used : Nat) :
    (∃ r : Int, check_1d3b17c1168b_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1d3b17c1168b_47 .workday 6, check_1d3b17c1168b_47 .workday 7, check_1d3b17c1168b_47 .workday 8, check_1d3b17c1168b_47 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文
第五十一条　违反本条例规定，单位不办理住房公积金缴存登记或者不为单位职工办理住房公积金账户设立手续的，由管理中心责令限期办理；逾期不办理的，处1万元以上5万元以下罚款。
单位逾期不缴或者少缴住房公积金的，由管理中心责令限期缴存；逾期仍不缴存的，可以依法申请人民法院强制执行。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_1d3b17c1168b_51 := inBand 1000000 5000000
theorem rule_1d3b17c1168b_51 (fen : Nat) :
    check_1d3b17c1168b_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1d3b17c1168b_51 999999, check_1d3b17c1168b_51 1000000, check_1d3b17c1168b_51 5000000, check_1d3b17c1168b_51 5000001) =
    (false, true, true, false) := by decide

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文
第十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_7b42d3e9c05b_17 := reached 20250101
theorem rule_7b42d3e9c05b_17 (d : Nat) (h : check_7b42d3e9c05b_17 d) (later : Nat) (le : d ≤ later) :
    check_7b42d3e9c05b_17 later := reached_later h le
example : ¬ check_7b42d3e9c05b_17 20241231 ∧ check_7b42d3e9c05b_17 20250101 := by
  unfold check_7b42d3e9c05b_17 reached
  decide

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文
第九条　有下列情形之一的，主管机关在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：
（一）交通高峰期；
（二）在同一地点、路线的同一时间内已有他人申请并获得许可的；
（三）在同一地点、路线的同一时间内有重大外事活动或其他重大活动的；
（四）正在进行道路施工或其他市政建设不能通行的；
（五）传染病疫区；
（六）其他将对集会、游行、示威顺利进行或交通秩序、社会秩序造成严重影响的。
任一情形 · 「有下列情形之一的，主管机关在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：」
-/
def check_0871af04e981_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0871af04e981_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0871af04e981_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0871af04e981_9, and_assoc]
example : (check_0871af04e981_9 false false false false false false, check_0871af04e981_9 false false false false false true, check_0871af04e981_9 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文
第十条　申请举行集会、游行、示威要求解决具体问题的，主管机关接受申请后，可以通知有关机关或单位同申请集会、游行、示威的负责人协商解决，并可将申请举行的时间推迟五日。
有关机关或单位在接到通知后，应当进行协商，不得推诿，并应在三日内将协商结果书面通知主管机关。
申请举行集会、游行、示威的负责人拒绝协商的，视为撤回申请。
日数余量 · 「三日内」
-/
def check_0871af04e981_10 := remaining .day 3
theorem rule_0871af04e981_10 (used : Nat) :
    (∃ r : Int, check_0871af04e981_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0871af04e981_10 .day 2, check_0871af04e981_10 .day 3, check_0871af04e981_10 .day 4, check_0871af04e981_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第十六条　严格管理区内饲养犬只的，应当取得公安机关的养犬许可。未经许可的，不得养犬。
严格管理区内的养犬人应当自取得犬只狂犬病初次免疫证明之日起十五日内，或者自购买、受赠、领养犬只之日起三十日内，到住所地公安机关设置的养犬许可服务场所提出申请。
公安机关应当自收到申请材料之日起五个工作日内作出决定。符合本条例规定条件的，予以批准；不符合条件的，书面说明理由，并告知申请人十日内将犬只自行处理或者送交犬只留检场所。确有特殊情况的，公安机关可以延长五个工作日作出决定，并应当向申请人书面说明理由。
日数余量 · 「自取得犬只狂犬病初次免疫证明之日起十五日内」
-/
def check_ec363f4c69fb_16 := remaining .day 15
theorem rule_ec363f4c69fb_16 (used : Nat) :
    (∃ r : Int, check_ec363f4c69fb_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ec363f4c69fb_16 .day 14, check_ec363f4c69fb_16 .day 15, check_ec363f4c69fb_16 .day 16, check_ec363f4c69fb_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第十九条　具有下列情形之一的，养犬人应当办理变更、注销手续：
（一）养犬人住所、联系方式等信息变更的，应当自变更之日起三十日内办理变更手续；
（二）饲养的犬只出售或者赠与他人的，出售人或者赠与人应当自出售或者赠与之日起三十日内办理注销手续；
（三）放弃所饲养犬只的，应当将犬只送交犬只留检场所并办理注销手续；
（四）饲养的犬只死亡的，应当自犬只死亡之日起三十日内办理注销手续。
任一情形 · 「具有下列情形之一的，养犬人应当办理变更、注销手续：」
-/
def check_ec363f4c69fb_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ec363f4c69fb_19 (x1 x2 x3 x4 : Bool) :
    check_ec363f4c69fb_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ec363f4c69fb_19, and_assoc]
example : (check_ec363f4c69fb_19 false false false false, check_ec363f4c69fb_19 false false false true, check_ec363f4c69fb_19 true false false false) =
    (false, true, true) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第二十条　携带未在本市取得许可的普通犬只进入本市严格管理区的，应当持有效的犬只免疫证明；逗留时间拟超过三个月的，应当自进入本市严格管理区之日起十日内按照本条例第十七条、第十八条的规定办理养犬许可。
日数余量 · 「自进入本市严格管理区之日起十日内」
-/
def check_ec363f4c69fb_20 := remaining .day 10
theorem rule_ec363f4c69fb_20 (used : Nat) :
    (∃ r : Int, check_ec363f4c69fb_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ec363f4c69fb_20 .day 9, check_ec363f4c69fb_20 .day 10, check_ec363f4c69fb_20 .day 11, check_ec363f4c69fb_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第二十九条　严格管理区内经许可饲养的犬只生育幼犬的，养犬人应当自幼犬出生之日起六十日内将超过限养数量的犬只转让他人或者送交犬只留检场所。
日数余量 · 「自幼犬出生之日起六十日内」
-/
def check_ec363f4c69fb_29 := remaining .day 60
theorem rule_ec363f4c69fb_29 (used : Nat) :
    (∃ r : Int, check_ec363f4c69fb_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_ec363f4c69fb_29 .day 59, check_ec363f4c69fb_29 .day 60, check_ec363f4c69fb_29 .day 61, check_ec363f4c69fb_29 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第三十三条　对经许可饲养的走失犬只，犬只留检场所应当立即通知养犬人在十五日内领回。犬只被依法扣押的，养犬人应当自扣押之日起十五日内，携带有效证件到犬只留检场所领回。养犬人逾期不领回的，视为放弃，按照无主犬处理。
养犬人应当承担犬只在留检场所发生的饲养、医疗等费用。
日数余量 · 「自扣押之日起十五日内」
-/
def check_ec363f4c69fb_33 := remaining .day 15
theorem rule_ec363f4c69fb_33 (used : Nat) :
    (∃ r : Int, check_ec363f4c69fb_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ec363f4c69fb_33 .day 14, check_ec363f4c69fb_33 .day 15, check_ec363f4c69fb_33 .day 16, check_ec363f4c69fb_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第三十七条　公安机关或者其他有关部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）为不符合条件的养犬人办理养犬许可的；
（二）对符合条件的养犬人，不予办理或者拖延办理养犬许可的；
（三）对执行职务中发现的问题或者接到的举报、投诉，不依法处理的；
（四）具有玩忽职守、滥用职权、徇私舞弊等其他行为的。
任一情形 · 「公安机关或者其他有关部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_ec363f4c69fb_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ec363f4c69fb_37 (x1 x2 x3 x4 : Bool) :
    check_ec363f4c69fb_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ec363f4c69fb_37, and_assoc]
example : (check_ec363f4c69fb_37 false false false false, check_ec363f4c69fb_37 false false false true, check_ec363f4c69fb_37 true false false false) =
    (false, true, true) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第四十六条　具有下列情形之一的，由公安机关责令改正，给予警告；拒不改正的，处二百元以上五百元以下罚款，并可以扣押犬只：
（一）违反本条例第二十三条第二项规定，未用犬绳牵领犬只并采取有效防护措施防止犬只伤人、疫病传播，或者第三项规定，在楼道、电梯及其他拥挤场合，未为犬只佩戴嘴套、怀抱犬只或者收紧犬绳并贴身携带犬只；
（二）携带犬只进入本条例第二十四条第一款规定的单位和场所，或者第二款管理者自主决定的犬只禁止进入的单位和场所。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_ec363f4c69fb_46 := inBand 20000 50000
theorem rule_ec363f4c69fb_46 (fen : Nat) :
    check_ec363f4c69fb_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ec363f4c69fb_46 19999, check_ec363f4c69fb_46 20000, check_ec363f4c69fb_46 50000, check_ec363f4c69fb_46 50001) =
    (false, true, true, false) := by decide

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文
第四十七条　违反本条例第二十三条第六项规定未即时清理犬只排泄的粪便，或者第三十六条第二款规定占道进行犬只经营活动的，由城市管理部门责令改正；拒不改正的，处五百元以上一千元以下罚款。
违反本条例第三十六条第三款规定在住宅小区内从事犬只经营性养殖、销售活动的，由公安机关责令改正；拒不改正的，没收犬只，并处一千元以上二千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_ec363f4c69fb_47 := inBand 50000 100000
theorem rule_ec363f4c69fb_47 (fen : Nat) :
    check_ec363f4c69fb_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_ec363f4c69fb_47 49999, check_ec363f4c69fb_47 50000, check_ec363f4c69fb_47 100000, check_ec363f4c69fb_47 100001) =
    (false, true, true, false) := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文
第十七条　村民委员会收到申请后，应当在15日内安排人员到现场查看，召开村民小组会议讨论，并将申请理由、拟用地位置和面积、相邻权利人意见、村民小组会议决定等情况在村民所在小组公示7日。符合申请条件的，村民委员会应当在公示后5日内签署意见，报乡镇人民政府审批。
没有分设村民小组或者住宅建设申请事项已经统一由村民委员会组织办理的，由村民委员会在15日内安排人员到现场查看，召开村民代表会议讨论，并将申请理由、拟用地位置和面积、相邻权利人意见、村民代表会议决定等情况在村委会公示7日。符合申请条件的，村民委员会应当在公示后5日内签署意见，报乡镇人民政府审批。
村民委员会认为不符合申请条件的，应当在公示后5日内向申请人书面说明理由。申请人有异议的，可以在15日内向乡镇人民政府申请核查。乡镇人民政府应当在20日内予以答复。
日数余量 · 「20日内」
-/
def check_3b7e8ad42dc8_17 := remaining .day 20
theorem rule_3b7e8ad42dc8_17 (used : Nat) :
    (∃ r : Int, check_3b7e8ad42dc8_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_3b7e8ad42dc8_17 .day 19, check_3b7e8ad42dc8_17 .day 20, check_3b7e8ad42dc8_17 .day 21, check_3b7e8ad42dc8_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文
第二十条　乡镇人民政府应当自向申请人发放乡村建设规划许可证和农村宅基地批准书后5个工作日内，会同村民委员会到现场进行免费定位放线。
申请人应当在定位放线后6个月内组织施工。
工作日数余量 · 「5个工作日内」
-/
def check_3b7e8ad42dc8_20 := remaining .workday 5
theorem rule_3b7e8ad42dc8_20 (used : Nat) :
    (∃ r : Int, check_3b7e8ad42dc8_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3b7e8ad42dc8_20 .workday 4, check_3b7e8ad42dc8_20 .workday 5, check_3b7e8ad42dc8_20 .workday 6, check_3b7e8ad42dc8_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文
第二十五条　住宅建设完工后，村民应当申请乡镇人民政府对住宅用地和规划情况进行核实。乡镇人民政府应当在收到申请之日起5个工作日内，安排工作人员到现场核实。经核实合格的，出具农村宅基地和建房（规划许可）核实意见；经核实不合格的，依法予以处理。
工作日数余量 · 「5个工作日内」
-/
def check_3b7e8ad42dc8_25 := remaining .workday 5
theorem rule_3b7e8ad42dc8_25 (used : Nat) :
    (∃ r : Int, check_3b7e8ad42dc8_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3b7e8ad42dc8_25 .workday 4, check_3b7e8ad42dc8_25 .workday 5, check_3b7e8ad42dc8_25 .workday 6, check_3b7e8ad42dc8_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文
第三十九条　违反本条例规定，区县（市）人民政府及其有关主管部门和乡镇人民政府有下列行为之一的，对负有责任的领导人员和直接责任人员依法予以处理：
（一）未组织编制乡镇国土空间规划、村庄规划，统筹并合理安排村民住宅建设用地的；
（二）对村民住宅建设申请不予办理，或者未在法定期限内办理的；
（三）未免费提供住宅建设定位放线服务的；
（四）未进行用地、规划核实的；
（五）未建立村民住宅建设巡查制度的；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，区县（市）人民政府及其有关主管部门和乡镇人民政府有下列行为之一的，对负有责任的领导人员和直接责任人员依法予以处理：」
-/
def check_3b7e8ad42dc8_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3b7e8ad42dc8_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3b7e8ad42dc8_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3b7e8ad42dc8_39, and_assoc]
example : (check_3b7e8ad42dc8_39 false false false false false false, check_3b7e8ad42dc8_39 false false false false false true, check_3b7e8ad42dc8_39 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文
第四十一条　违反本条例第二十三条第一款规定，建筑工匠或者建筑施工企业未按照建设规划、设计图纸、施工技术标准和操作规程施工的，由区县（市）住房和城乡建设主管部门责令改正；情节严重的，处二千元以上一万元以下的罚款；造成损失的，依法赔偿损失。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_3b7e8ad42dc8_41 := inBand 200000 1000000
theorem rule_3b7e8ad42dc8_41 (fen : Nat) :
    check_3b7e8ad42dc8_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3b7e8ad42dc8_41 199999, check_3b7e8ad42dc8_41 200000, check_3b7e8ad42dc8_41 1000000, check_3b7e8ad42dc8_41 1000001) =
    (false, true, true, false) := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文
第四十四条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_3b7e8ad42dc8_44 := reached 20210301
theorem rule_3b7e8ad42dc8_44 (d : Nat) (h : check_3b7e8ad42dc8_44 d) (later : Nat) (le : d ≤ later) :
    check_3b7e8ad42dc8_44 later := reached_later h le
example : ¬ check_3b7e8ad42dc8_44 20210228 ∧ check_3b7e8ad42dc8_44 20210301 := by
  unfold check_3b7e8ad42dc8_44 reached
  decide

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文
第二十八条　历史建筑应当原址原貌保护，不得擅自拆除。确需迁移的，迁移方案由市规划行政管理部门会同市建设、文化行政管理部门论证并提出书面意见报市人民政府批准。上述工作应当在30日内完成。
日数余量 · 「30日内」
-/
def check_8cd18d6a2722_28 := remaining .day 30
theorem rule_8cd18d6a2722_28 (used : Nat) :
    (∃ r : Int, check_8cd18d6a2722_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8cd18d6a2722_28 .day 29, check_8cd18d6a2722_28 .day 30, check_8cd18d6a2722_28 .day 31, check_8cd18d6a2722_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文
第三十六条　国家工作人员在历史文化名城保护工作中，违反本条例规定，有下列行为之一的，由上级主管机关或者所在单位依法追究直接负责的主管人员和其他直接责任人员的行政责任：
（一）违法调整历史文化名城各类保护规划的；
（二）违法批准新建、改建建筑或者拆除历史建筑的；
（三）其他不按照本条例的要求违法审批的。
任一情形 · 「国家工作人员在历史文化名城保护工作中，违反本条例规定，有下列行为之一的，由上级主管机关或者所在单位依法追究直接负责的主管人员和其他直接责任人员的行政责任：」
-/
def check_8cd18d6a2722_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8cd18d6a2722_36 (x1 x2 x3 : Bool) :
    check_8cd18d6a2722_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8cd18d6a2722_36, and_assoc]
example : (check_8cd18d6a2722_36 false false false, check_8cd18d6a2722_36 false false true, check_8cd18d6a2722_36 true false false) =
    (false, true, true) := by decide

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文
第三十八条　违法拆除或者严重损坏历史建筑的，由建设行政管理部门责令停止违法行为，恢复原状，对个人处二千元以上二万元以下的罚款；对单位处五万元以上二十万元以下罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8cd18d6a2722_38 := inBand 200000 2000000
theorem rule_8cd18d6a2722_38 (fen : Nat) :
    check_8cd18d6a2722_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8cd18d6a2722_38 199999, check_8cd18d6a2722_38 200000, check_8cd18d6a2722_38 2000000, check_8cd18d6a2722_38 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文
第十六条　任何单位和个人不得有下列行为：
（一）在规定的供水设施的地面和地下安全保护范围内挖坑取土，修建建筑物、构筑物，堆放或者倾倒易燃、易爆、有毒有害物品或者腐蚀性、放射性、传染性物质；
（二）擅自将自建设施供水管网系统与城市公共供水管网系统连接；
（三）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接；
（四）未经城市供水企业同意，在城市公共供水管道或与其直接相连的管道上装泵抽水；
（五）利用供水管道代替避雷装置或者接地导线；
（六）擅自改装、迁移或者拆除城市公共供水设施；
（七）其他危害城市供水设施安全的。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_d905177eea96_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d905177eea96_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d905177eea96_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d905177eea96_16, and_assoc]
example : (check_d905177eea96_16 false false false false false false false, check_d905177eea96_16 false false false false false false true, check_d905177eea96_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文
第三十四条　城市供水企业应当接受用户监督。用户对供水服务有异议的，可向城市供水行政主管部门投诉。城市供水行政主管部门应当向社会公布投诉举报电话，对用户的投诉应当在七日内答复。
日数余量 · 「七日内」
-/
def check_d905177eea96_34 := remaining .day 7
theorem rule_d905177eea96_34 (used : Nat) :
    (∃ r : Int, check_d905177eea96_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d905177eea96_34 .day 6, check_d905177eea96_34 .day 7, check_d905177eea96_34 .day 8, check_d905177eea96_34 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文
第四十六条　建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由市、县（市）人民政府有关部门责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d905177eea96_46 := inBand 5000000 10000000
theorem rule_d905177eea96_46 (fen : Nat) :
    check_d905177eea96_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d905177eea96_46 4999999, check_d905177eea96_46 5000000, check_d905177eea96_46 10000000, check_d905177eea96_46 10000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文
第四十七条　生产、销售或者在生产经营中使用国家明令淘汰的落后的、耗水量高的工艺、设备和产品的，由市、县（市）经济综合主管部门责令停止生产、销售或者使用，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d905177eea96_47 := inBand 2000000 10000000
theorem rule_d905177eea96_47 (fen : Nat) :
    check_d905177eea96_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d905177eea96_47 1999999, check_d905177eea96_47 2000000, check_d905177eea96_47 10000000, check_d905177eea96_47 10000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文
第四十八条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正，并可处以二千元的罚款；拒不改正的，处一万元以上二万元以下的罚款：
（一）从事洗浴、游泳、水上娱乐等经营业务的用户未安装、使用节约用水设施的；
（二）月用水量超过五百立方米的车辆清洗站点未安装、使用循环用水设施的。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_d905177eea96_48 := inBand 1000000 2000000
theorem rule_d905177eea96_48 (fen : Nat) :
    check_d905177eea96_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_d905177eea96_48 999999, check_d905177eea96_48 1000000, check_d905177eea96_48 2000000, check_d905177eea96_48 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第二十四条　有下列情形之一的，公共客运主管部门应当通过招标投标方式确定公共汽车线路的经营者：
（一）新增公共汽车线路经营许可的；
（二）经营者自愿退回公共汽车线路经营许可的；
（三）公共汽车线路经营许可被依法收回的。
任一情形 · 「有下列情形之一的，公共客运主管部门应当通过招标投标方式确定公共汽车线路的经营者：」
-/
def check_186f49e2f736_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_186f49e2f736_24 (x1 x2 x3 : Bool) :
    check_186f49e2f736_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_186f49e2f736_24, and_assoc]
example : (check_186f49e2f736_24 false false false, check_186f49e2f736_24 false false true, check_186f49e2f736_24 true false false) =
    (false, true, true) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第二十七条　有下列情形之一的，公共客运主管部门应当通过招标投标方式确定出租汽车的经营者：
（一）新增出租汽车经营许可的；
（二）经营者自愿退回出租汽车经营许可的；
（三）出租汽车经营许可被依法收回的。
任一情形 · 「有下列情形之一的，公共客运主管部门应当通过招标投标方式确定出租汽车的经营者：」
-/
def check_186f49e2f736_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_186f49e2f736_27 (x1 x2 x3 : Bool) :
    check_186f49e2f736_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_186f49e2f736_27, and_assoc]
example : (check_186f49e2f736_27 false false false, check_186f49e2f736_27 false false true, check_186f49e2f736_27 true false false) =
    (false, true, true) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第五十一条　公共客运管理机构和经营者，应当建立举报、投诉处理制度，在公共客运设施和营运车辆的醒目位置公开投诉电话及其他联系方式，接受社会监督和乘车人投诉。
公共客运管理机构、经营者接到举报、投诉后，应当及时核实，并于20日内反馈处理结果。
日数余量 · 「20日内」
-/
def check_186f49e2f736_51 := remaining .day 20
theorem rule_186f49e2f736_51 (used : Nat) :
    (∃ r : Int, check_186f49e2f736_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_186f49e2f736_51 .day 19, check_186f49e2f736_51 .day 20, check_186f49e2f736_51 .day 21, check_186f49e2f736_51 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第五十四条　违反本条例的规定，行政机关及公共客运管理机构有下列行为之一的，由其上级行政机关或者监察机关责令纠正，对负有直接责任的主管人员依法给予行政处分：
（一）擅自增加出租汽车总量的；
（二）不按法定程序或者对不符合法定条件的申请人颁发线路经营许可证、出租汽车经营许可证和车辆运营证的；
（三）无期限或者重复授予线路经营许可证的；
（四）调整或变更线路、站点或者营业时间，未履行告知职责的；
（五）不履行法定监督管理职责的。
任一情形 · 「违反本条例的规定，行政机关及公共客运管理机构有下列行为之一的，由其上级行政机关或者监察机关责令纠正，对负有直接责任的主管人员依法给予行政处分：」
-/
def check_186f49e2f736_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_186f49e2f736_54 (x1 x2 x3 x4 x5 : Bool) :
    check_186f49e2f736_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_186f49e2f736_54, and_assoc]
example : (check_186f49e2f736_54 false false false false false, check_186f49e2f736_54 false false false false true, check_186f49e2f736_54 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第五十六条　未经批准，公共客运经营者停业、歇业或者终止运营的，由公共客运管理机构责令改正，处10000元以上20000元以下罚款；严重影响运营秩序的，由公共客运主管部门吊销线路经营许可证、出租汽车经营许可证、车辆运营证，并处20000元以上30000元以下罚款。
罚款区间 · 「10000元以上20000元以下罚款」
-/
def check_186f49e2f736_56 := inBand 1000000 2000000
theorem rule_186f49e2f736_56 (fen : Nat) :
    check_186f49e2f736_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_186f49e2f736_56 999999, check_186f49e2f736_56 1000000, check_186f49e2f736_56 2000000, check_186f49e2f736_56 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第五十七条　未取得线路经营许可证或者出租汽车经营许可证、车辆运营证从事非法运营的，由公共客运管理机构没收违法所得，并处5000元以上20000元以下罚款；情节严重的，处以20000元以上30000元以下罚款。
涂改、伪造、租借线路经营许可证或者出租汽车经营许可证、车辆运营证从事非法运营的，依照前款规定处罚并收缴其证件。
罚款区间 · 「5000元以上20000元以下罚款」
-/
def check_186f49e2f736_57 := inBand 500000 2000000
theorem rule_186f49e2f736_57 (fen : Nat) :
    check_186f49e2f736_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_186f49e2f736_57 499999, check_186f49e2f736_57 500000, check_186f49e2f736_57 2000000, check_186f49e2f736_57 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第五十八条　擅自转让、变相转让公共汽车线路经营许可或者出租汽车经营许可的，公共客运管理机构应当责令限期改正，没收违法所得，可处5000元以上10000元以下罚款；情节严重的，由公共客运主管部门吊销线路经营许可证、出租汽车经营许可证、车辆运营证，并处10000元以上20000元以下罚款。
罚款区间 · 「5000元以上10000元以下罚款」
-/
def check_186f49e2f736_58 := inBand 500000 1000000
theorem rule_186f49e2f736_58 (fen : Nat) :
    check_186f49e2f736_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_186f49e2f736_58 499999, check_186f49e2f736_58 500000, check_186f49e2f736_58 1000000, check_186f49e2f736_58 1000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第六十条　城市公共客运经营者有下列行为之一的，由公共客运管理机构或者相关行政主管部门责令改正，可并处1000元以上5000元以下罚款：
（一）未按照批准的线路、站点、班次、时间、票价、车型、车辆数组织运营的；
（二）变更线路、站点或者营业时间，未按规定告知乘车人的；
（三）不执行规定的收费标准，未使用统一车费凭证的；
（四）将运营的出租汽车交与无服务资格证的人员运营的；
（五）聘用不符合法律法规规定条件的人员从事客运业务的；
（六）要求从业人员违章作业的；
（七）城市公共客运设施不按规定设置统一标识标志的；
（八）未保持运营车辆服务设施、服务标识标志齐全完好的。
任一情形 · 「城市公共客运经营者有下列行为之一的，由公共客运管理机构或者相关行政主管部门责令改正，可并处1000元以上5000元以下罚款：」
-/
def check_186f49e2f736_60 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_186f49e2f736_60 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_186f49e2f736_60 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_186f49e2f736_60, and_assoc]
example : (check_186f49e2f736_60 false false false false false false false false, check_186f49e2f736_60 false false false false false false false true, check_186f49e2f736_60 true false false false false false false false) =
    (false, true, true) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文
第六十一条　城市公共客运经营者及其从业人员有下列行为之一的，由公共客运管理机构责令改正，可并处100元以上500元以下罚款：
（一）未正确、及时播报线路名称、走向和停靠站点的；
（二）公共汽车滞站揽客、到站不停或者在规定站点范围外停车上下客的；
（三）公共汽车因故障不能继续运行时，未安排乘车人免费换乘同线路其他车辆的；
（四）中途甩客的；
（五）未随车携带车辆运营证、服务资格证的；
（六）未按照规定使用计价器的；
（七）无正当理由拒载或者空车候客时未展示空车标志，交接班或者暂停载客时未在规定位置展示暂停载客标志的；
（八）未经乘车人允许故意绕道行驶或者另载他人的；
（九）拒绝向乘车人提供当次有效车费凭证的。
任一情形 · 「城市公共客运经营者及其从业人员有下列行为之一的，由公共客运管理机构责令改正，可并处100元以上500元以下罚款：」
-/
def check_186f49e2f736_61 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_186f49e2f736_61 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_186f49e2f736_61 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_186f49e2f736_61, and_assoc]
example : (check_186f49e2f736_61 false false false false false false false false false, check_186f49e2f736_61 false false false false false false false false true, check_186f49e2f736_61 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文
第十二条　地下管线建设单位应当按照地下管线工程建设年度计划安排项目建设，未列入地下管线工程建设年度计划的，有关单位不得组织实施。
因地下管线应急抢修等原因实施的地下管线工程，不能纳入地下管线工程建设年度计划管理的，建设单位应当在工程完工后五个工作日内书面报告市城乡建设主管部门。
工作日数余量 · 「五个工作日内」
-/
def check_526bc4b7236d_12 := remaining .workday 5
theorem rule_526bc4b7236d_12 (used : Nat) :
    (∃ r : Int, check_526bc4b7236d_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_526bc4b7236d_12 .workday 4, check_526bc4b7236d_12 .workday 5, check_526bc4b7236d_12 .workday 6, check_526bc4b7236d_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文
第四十二条　有关行政主管部门、管理机构及其工作人员，应当依法履行职责，不得玩忽职守、滥用职权、徇私舞弊。
违反本条例规定，有下列行为之一的，由所在单位或者上级机关视情节轻重追究相关责任：
（一）违反本条例第十一条、第十二条，未制定地下管线工程建设年度计划的或者未按照年度计划执行的；
（二）违反本条例第二十条、第二十一条，未按规定督促地下管线建设单位进行覆土前测量或者进行规划核实的；
（三）违反本条例第二十九条，未履行地下管线综合信息管理平台建设、维护、管理职责的；
（四）违反本条例第三十三条，未按照规划建设综合管廊的；
（五）违反本条例相关规定，其他应当给予行政处分的行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由所在单位或者上级机关视情节轻重追究相关责任：」
-/
def check_526bc4b7236d_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_526bc4b7236d_42 (x1 x2 x3 x4 x5 : Bool) :
    check_526bc4b7236d_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_526bc4b7236d_42, and_assoc]
example : (check_526bc4b7236d_42 false false false false false, check_526bc4b7236d_42 false false false false true, check_526bc4b7236d_42 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文
第四十五条　违反本条例第二十四条、第三十六条、第三十七条规定，地下管线权属单位、综合管廊运营单位未履行安全管理职责的，由市城乡建设主管部门责令限期改正，逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_526bc4b7236d_45 := inBand 5000000 10000000
theorem rule_526bc4b7236d_45 (fen : Nat) :
    check_526bc4b7236d_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_526bc4b7236d_45 4999999, check_526bc4b7236d_45 5000000, check_526bc4b7236d_45 10000000, check_526bc4b7236d_45 10000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第二十二条　临街门店经营者不得有下列行为：
（一）店外经营、作业；
（二）在店外堆放、吊挂、晾晒有碍市容观瞻的物品；
（三）在道路路缘石设置踏步；
（四）损毁门前花草树木、公用设施。
禁止行为 · 「临街门店经营者不得有下列行为：」
-/
def check_010ccf4d1ae8_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_010ccf4d1ae8_22 (x1 x2 x3 x4 : Bool) :
    check_010ccf4d1ae8_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_010ccf4d1ae8_22, and_assoc]
example : (check_010ccf4d1ae8_22 false false false false, check_010ccf4d1ae8_22 false false false true, check_010ccf4d1ae8_22 true false false false) =
    (false, true, true) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第三十条　任何单位和个人处置建筑垃圾时不得有下列行为：
（一）将建筑垃圾混入生活垃圾或者将危险废物混入建筑垃圾；
（二）擅自设立弃置场受纳建筑垃圾；
（三）建筑垃圾消纳场受纳工业垃圾、生活垃圾和有毒有害垃圾；
（四）涂改、倒卖、出租、出借或者以其他方式非法转让城市建筑垃圾处置核准文件；
（五）施工单位未及时清运工程施工过程中产生的建筑垃圾，造成环境污染；
（六）在运输建筑垃圾过程中沿途丢弃、撒漏建筑垃圾；
（七）随意倾倒、抛撒或者堆放建筑垃圾；
（八）将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位处置；
（九）未经核准或者超出核准范围处置建筑垃圾。
禁止行为 · 「任何单位和个人处置建筑垃圾时不得有下列行为：」
-/
def check_010ccf4d1ae8_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_010ccf4d1ae8_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_010ccf4d1ae8_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_010ccf4d1ae8_30, and_assoc]
example : (check_010ccf4d1ae8_30 false false false false false false false false false, check_010ccf4d1ae8_30 false false false false false false false false true, check_010ccf4d1ae8_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第三十二条　公民应当爱护公共卫生环境，不得有下列行为：
（一）随地吐痰、便溺；
（二）随地吐口香糖和槟榔渣等食物残渣；
（三）乱扔果皮、烟头、纸屑、食品饮料包装等废弃物；
（四）乱倒垃圾、粪便、废油和污水；
（五）乱扔动物尸体；
（六）送殡时沿途鸣放鞭炮或者丢撒冥纸。
禁止行为 · 「公民应当爱护公共卫生环境，不得有下列行为：」
-/
def check_010ccf4d1ae8_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_010ccf4d1ae8_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_010ccf4d1ae8_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_010ccf4d1ae8_32, and_assoc]
example : (check_010ccf4d1ae8_32 false false false false false false, check_010ccf4d1ae8_32 false false false false false true, check_010ccf4d1ae8_32 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第四十一条　违反本办法第九条规定，未履行清扫、保洁责任的，由市、县（市）市容环境卫生行政管理部门责令改正，可以并处警告或者一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_010ccf4d1ae8_41 := inBand 10000 100000
theorem rule_010ccf4d1ae8_41 (fen : Nat) :
    check_010ccf4d1ae8_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_010ccf4d1ae8_41 9999, check_010ccf4d1ae8_41 10000, check_010ccf4d1ae8_41 100000, check_010ccf4d1ae8_41 100001) =
    (false, true, true, false) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第四十二条　违反本办法第十五条第一款、第十七条、第三十四条第一款规定的，由市、县（市）市容环境卫生行政管理部门责令其纠正违法行为，采取清除干净等补救措施，可以并处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_010ccf4d1ae8_42 := inBand 5000 20000
theorem rule_010ccf4d1ae8_42 (fen : Nat) :
    check_010ccf4d1ae8_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_010ccf4d1ae8_42 4999, check_010ccf4d1ae8_42 5000, check_010ccf4d1ae8_42 20000, check_010ccf4d1ae8_42 20001) =
    (false, true, true, false) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第四十三条　违反本办法第十五条第二款，第十六条，第二十条第一款，第二十二条第一、二、三项，第二十三条第二款，第二十八条，第三十九条第二款规定，影响市容的，由市、县（市）市容环境卫生行政管理部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_010ccf4d1ae8_43 := inBand 20000 200000
theorem rule_010ccf4d1ae8_43 (fen : Nat) :
    check_010ccf4d1ae8_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_010ccf4d1ae8_43 19999, check_010ccf4d1ae8_43 20000, check_010ccf4d1ae8_43 200000, check_010ccf4d1ae8_43 200001) =
    (false, true, true, false) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第四十五条　违反本办法第三十二条规定随地吐痰、便溺的，由市、县（市）市容环境卫生行政管理部门责令其纠正违法行为，采取清除干净等补救措施；可以并处警告或者二十元以上五十元以下罚款，对拒不清除、态度恶劣等情节严重的，处五十元以上二百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_010ccf4d1ae8_45 := inBand 2000 5000
theorem rule_010ccf4d1ae8_45 (fen : Nat) :
    check_010ccf4d1ae8_45 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_010ccf4d1ae8_45 1999, check_010ccf4d1ae8_45 2000, check_010ccf4d1ae8_45 5000, check_010ccf4d1ae8_45 5001) =
    (false, true, true, false) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第四十七条　违反本办法第三十三条规定的，由市、县（市）市容环境卫生行政管理部门会同有关行政管理部门，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，可由市、县（市）市容环境卫生行政管理部门处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_010ccf4d1ae8_47 := inBand 20000 200000
theorem rule_010ccf4d1ae8_47 (fen : Nat) :
    check_010ccf4d1ae8_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_010ccf4d1ae8_47 19999, check_010ccf4d1ae8_47 20000, check_010ccf4d1ae8_47 200000, check_010ccf4d1ae8_47 200001) =
    (false, true, true, false) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第四十九条　违反本市城市容貌规定且本办法第三、四、五、六章未作具体规定的，由市容环境卫生行政管理部门责令有关单位和个人限期改正或者拆除，逾期未改正或者拆除的，可由市容环境卫生行政管理部门处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_010ccf4d1ae8_49 := inBand 10000 50000
theorem rule_010ccf4d1ae8_49 (fen : Nat) :
    check_010ccf4d1ae8_49 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_010ccf4d1ae8_49 9999, check_010ccf4d1ae8_49 10000, check_010ccf4d1ae8_49 50000, check_010ccf4d1ae8_49 50001) =
    (false, true, true, false) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文
第五十条　损坏各类环境卫生设施及其附属设施的，由市、县（市）市容环境卫生行政管理部门责令其恢复原状，可以并处一百元以上一千元以下罚款；盗窃、损坏各类环境卫生设施及其附属设施，应当给予治安管理处罚的，依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_010ccf4d1ae8_50 := inBand 10000 100000
theorem rule_010ccf4d1ae8_50 (fen : Nat) :
    check_010ccf4d1ae8_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_010ccf4d1ae8_50 9999, check_010ccf4d1ae8_50 10000, check_010ccf4d1ae8_50 100000, check_010ccf4d1ae8_50 100001) =
    (false, true, true, false) := by decide

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文
第二十四条　违反本条例第十一条第三项规定，在城市桥梁上垂钓的，由城市桥梁隧道管理机构责令改正。违反本条例第十一条第四项规定，利用城市桥梁及其附属设施进行围栏、吊装、牵拉等施工作业的，由城市桥梁隧道管理机构责令停止违法行为，并处10000元以上30000元以下罚款。
罚款区间 · 「10000元以上30000元以下罚款」
-/
def check_96d06283357f_24 := inBand 1000000 3000000
theorem rule_96d06283357f_24 (fen : Nat) :
    check_96d06283357f_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_96d06283357f_24 999999, check_96d06283357f_24 1000000, check_96d06283357f_24 3000000, check_96d06283357f_24 3000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文
第二十五条　违反本条例第十二条第一款规定，在城市桥梁下的陆域空间从事妨碍桥梁检测与维护活动的，由城市桥梁隧道管理机构责令改正；逾期未改正的，对个人处1000元以上5000元以下罚款，对单位处10000元以上30000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_96d06283357f_25 := inBand 100000 500000
theorem rule_96d06283357f_25 (fen : Nat) :
    check_96d06283357f_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_96d06283357f_25 99999, check_96d06283357f_25 100000, check_96d06283357f_25 500000, check_96d06283357f_25 500001) =
    (false, true, true, false) := by decide

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文
第二十八条　违反本条例第十九条、第二十二条规定，城市桥梁、隧道养护人未及时采取相应措施的，由城市桥梁隧道管理机构责令改正，并处10000元以上20000元以下罚款；造成损失的，城市桥梁、隧道养护人依法承担赔偿责任。
罚款区间 · 「10000元以上20000元以下罚款」
-/
def check_96d06283357f_28 := inBand 1000000 2000000
theorem rule_96d06283357f_28 (fen : Nat) :
    check_96d06283357f_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_96d06283357f_28 999999, check_96d06283357f_28 1000000, check_96d06283357f_28 2000000, check_96d06283357f_28 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文
第三十九条　城市管理部门及其他具有城市管理职责的相关行政管理部门有下列情形之一的，由市、区人民政府责令限期纠正，并视情节轻重，追究直接负责的主管人员和其他直接责任人员的责任：
（一）应当移送有权处理部门或者执法机关处理的案件而不及时移送的；
（二）继续行使已经交由城市管理部门集中行使的行政处罚权的；
（三）拒绝提供或者不按规定提供解释或者专业意见的；
（四）不履行或者不正确履行本条例规定的其他职责的。
任一情形 · 「城市管理部门及其他具有城市管理职责的相关行政管理部门有下列情形之一的，由市、区人民政府责令限期纠正，并视情节轻重，追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_936d43f730bf_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_936d43f730bf_39 (x1 x2 x3 x4 : Bool) :
    check_936d43f730bf_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_936d43f730bf_39, and_assoc]
example : (check_936d43f730bf_39 false false false false, check_936d43f730bf_39 false false false true, check_936d43f730bf_39 true false false false) =
    (false, true, true) := by decide

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文
第四十二条　违反本条例第十五条第一款规定，不按规定使用专用运输车辆运输的，由城市管理部门责令停止违法运输行为，并处五百元以上五千元以下罚款。
违反本条例第十五条第二款第一项规定，未安装车载定位装置或者未正常使用的，由城市管理部门责令限期改正，并处一千元罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_936d43f730bf_42 := inBand 50000 500000
theorem rule_936d43f730bf_42 (fen : Nat) :
    check_936d43f730bf_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_936d43f730bf_42 49999, check_936d43f730bf_42 50000, check_936d43f730bf_42 500000, check_936d43f730bf_42 500001) =
    (false, true, true, false) := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文
第四十一条　禁止下列损害城市绿化及其设施的行为：
（一）偷盗树木花草；
（二）擅自采摘花果枝叶、采收种条、采挖种苗等；
（三）对树木折枝剥皮、在树干上刻划、钉钉子、缠铁丝、拴系拉线等损伤树木的行为；
（四）擅自在绿地内采石取土、种菜，搭建建筑物、构筑物，围圈树木，就树搭棚或以树木作支撑物，设置广告牌；
（五）设置损害树木的强光灯，在绿地内焚烧物品、堆放杂物、丢弃废弃物或者倾倒有毒有害物质；
（六）破坏树木支架、绿化带栏杆、绿篱、花基、座椅、园灯、园林小品、景石、公益指示标志、水景设施和绿化给排水等设施；
（七）其他损害城市绿化或者绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_d1bb891ad64f_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d1bb891ad64f_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d1bb891ad64f_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d1bb891ad64f_41, and_assoc]
example : (check_d1bb891ad64f_41 false false false false false false false, check_d1bb891ad64f_41 false false false false false false true, check_d1bb891ad64f_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文
第二十条　 
货运机动车驾驶人违反禁止通行规定或者安装、使用妨碍交通安全的光电设备、高音喇叭及其他装置的，由公安机关交通管理部门对驾驶人处以一百元罚款；安装、使用可变式号牌的，由公安机关交通管理部门对驾驶人处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_35bf5e19674b_20 := inBand 50000 200000
theorem rule_35bf5e19674b_20 (fen : Nat) :
    check_35bf5e19674b_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_35bf5e19674b_20 49999, check_35bf5e19674b_20 50000, check_35bf5e19674b_20 200000, check_35bf5e19674b_20 200001) =
    (false, true, true, false) := by decide

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文
第二十二条　  交通警察有下列行为之一的，依法给予行政处分：
（一）对不符合条件的电动车备案、编号、发放编号牌的；
（二）违法扣留摩托车、电动车、电动自行车的；
（三）使用被依法扣留的摩托车、电动车、电动自行车的；
（四）当场收取罚款不开具合法收据或者不如实填写罚款数额的；
（五）对陈述和申辩的当事人加重处罚的；
（六）不履行法定职责的。
任一情形 · 「交通警察有下列行为之一的，依法给予行政处分：」
-/
def check_35bf5e19674b_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_35bf5e19674b_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_35bf5e19674b_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_35bf5e19674b_22, and_assoc]
example : (check_35bf5e19674b_22 false false false false false false, check_35bf5e19674b_22 false false false false false true, check_35bf5e19674b_22 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文
第四十四条　大围山区域范围内禁止下列行为：
（一）毁损或者擅自改变列入资源保护名录的自然景观、人文景观；
（二）非法开山、采石、采砂、开矿、垦荒、采种、采脂；
（三）在水体炸鱼、毒鱼、电鱼；
（四）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾；
（五）违反规定向水体排放污水，倾倒垃圾、土石以及抛弃其他废弃物；
（六）非法猎捕野生保护动物，非法采集野生植物及标本；
（七）非法采伐林木，非法收购、销售、加工、运输木材；
（八）烧田埂、露天焚烧秸秆；
（九）在浏阳市人民政府规定的森林防火期、防火区内吸烟、野炊、烧香点烛、燃放烟花爆竹和带有明火的空中飘移物；
（十）违规土葬；
（十一）在列入资源保护名录的建筑物、岩石、竹木上刻划题字或者擅自张贴广告；
（十二）破坏大围山区域生态和人文资源的其他行为。
禁止行为 · 「大围山区域范围内禁止下列行为：」
-/
def check_23dc8af0ed94_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_23dc8af0ed94_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_23dc8af0ed94_44 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_23dc8af0ed94_44, and_assoc]
example : (check_23dc8af0ed94_44 false false false false false false false false false false false false, check_23dc8af0ed94_44 false false false false false false false false false false false true, check_23dc8af0ed94_44 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文
第四十六条　对居家养老服务组织负有管理和监督职责的部门、街道办事处、乡镇人民政府及其工作人员在居家养老服务工作中有下列行为之一的，由上级人民政府或者本级人民政府责令限期改正，对直接负责的主管人员和其他直接责任人员依法予以处理：
（一）擅自改变配套的居家养老服务设施用途的；
（二）未依法履行监督管理职责并造成不良后果的；
（三）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「对居家养老服务组织负有管理和监督职责的部门、街道办事处、乡镇人民政府及其工作人员在居家养老服务工作中有下列行为之一的，由上级人民政府或者本级人民政府责令限期改正，对直接负责的主管人员和其他直接责任人员依法予以处理：」
-/
def check_74641ee329ee_46 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_74641ee329ee_46 (x1 x2 x3 : Bool) :
    check_74641ee329ee_46 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_74641ee329ee_46, and_assoc]
example : (check_74641ee329ee_46 false false false, check_74641ee329ee_46 false false true, check_74641ee329ee_46 true false false) =
    (false, true, true) := by decide

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文
第四十八条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_74641ee329ee_48 := reached 20220101
theorem rule_74641ee329ee_48 (d : Nat) (h : check_74641ee329ee_48 d) (later : Nat) (le : d ≤ later) :
    check_74641ee329ee_48 later := reached_later h le
example : ¬ check_74641ee329ee_48 20211231 ∧ check_74641ee329ee_48 20220101 := by
  unfold check_74641ee329ee_48 reached
  decide

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文
第四十九条　市、区县（市）平安建设组织协调机构在监督检查中发现有下列情形之一的，应当根据情节轻重，采取通报、约谈、挂牌督办等形式进行督导，督促限期整改：
（一）不重视平安建设，相关工作措施落实不力，本地区本系统本单位基层基础工作薄弱，治安秩序严重混乱的；
（二）本地区本系统本单位在较短时间内连续发生重大刑事案件、群体性事件、公共安全事件的；
（三）本地区本系统本单位发生特别重大刑事案件、群体性事件、公共安全事件的；
（四）平安建设工作考核评价不合格、不达标的；
（五）对反映强烈的社会治安重点地区和突出公共安全、治安问题等，没有采取有效措施或者出现反弹的；
（六）其他需要督促整改的情形。
任一情形 · 「市、区县（市）平安建设组织协调机构在监督检查中发现有下列情形之一的，应当根据情节轻重，采取通报、约谈、挂牌督办等形式进行督导，督促限期整改：」
-/
def check_0031ec4127a1_49 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0031ec4127a1_49 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0031ec4127a1_49 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0031ec4127a1_49, and_assoc]
example : (check_0031ec4127a1_49 false false false false false false, check_0031ec4127a1_49 false false false false false true, check_0031ec4127a1_49 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文
第五十二条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_0031ec4127a1_52 := reached 20221001
theorem rule_0031ec4127a1_52 (d : Nat) (h : check_0031ec4127a1_52 d) (later : Nat) (le : d ≤ later) :
    check_0031ec4127a1_52 later := reached_later h le
example : ¬ check_0031ec4127a1_52 20220930 ∧ check_0031ec4127a1_52 20221001 := by
  unfold check_0031ec4127a1_52 reached
  decide

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文
第六条　有下列情形之一的，不予补偿：
（一）自征收土地预公告发布之日起，在拟征收土地范围内抢栽的青苗、花卉、林木等和抢建的建（构）筑物、设施（含装饰装修）；
（二）经依法认定为应当拆除的违法建（构）筑物；
（三）超过批准使用期限的临时建（构）筑物，以及有关合法证件中注明因国家建设需要应当无条件拆除的临时建（构）筑物；
（四）农村村民异地新建住宅，在批准建设时明确要求应当拆除的旧住宅；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，不予补偿：」
-/
def check_c5d8a3f74220_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c5d8a3f74220_6 (x1 x2 x3 x4 x5 : Bool) :
    check_c5d8a3f74220_6 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c5d8a3f74220_6, and_assoc]
example : (check_c5d8a3f74220_6 false false false false false, check_c5d8a3f74220_6 false false false false true, check_c5d8a3f74220_6 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文
第十五条　禁止下列损害市容和环境卫生的不文明行为：
（一）随地吐痰，吐口香糖和槟榔渣等食物残渣；
（二）随地便溺，乱倒垃圾，乱扔果皮、烟头、纸屑、包装盒（袋）等废弃物；
（三）在在居民楼栋等公共建筑物、构筑物、设施和树干、电杆上随意刻画、涂写、张贴；
（四）在禁止区域摆摊设点；
（五）在城市市区内饲养家畜家禽。
禁止行为 · 「禁止下列损害市容和环境卫生的不文明行为：」
-/
def check_e183ce488332_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e183ce488332_15 (x1 x2 x3 x4 x5 : Bool) :
    check_e183ce488332_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e183ce488332_15, and_assoc]
example : (check_e183ce488332_15 false false false false false, check_e183ce488332_15 false false false false true, check_e183ce488332_15 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文
第十六条　禁止下列妨碍交通的不文明行为：
（一）驾驶车辆不按交通信号行驶，随意变道，超速行驶，行经斑马线不礼让行人，违规停车；
（二）车辆驾驶人或者乘车人向车外抛洒物品，电动车、电动自行车驾乘人员不按照规定佩戴安全头盔；
（三）行人不按照交通信号行走，横过城市道路不走人行横道或者过街设施，翻越、倚坐道路隔离设施；
（四）在机动车道内实施乞讨、兜售物品、散发宣传品等影响交通安全的行为；
（五）在划定了非机动车停放区域的路段不按规定停放相应车辆，影响道路畅通或者行人通行；
（六）互联网车辆租赁运营企业向社会投放共享交通工具未有效履行管理职责，影响道路交通秩序。
禁止行为 · 「禁止下列妨碍交通的不文明行为：」
-/
def check_e183ce488332_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e183ce488332_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e183ce488332_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e183ce488332_16, and_assoc]
example : (check_e183ce488332_16 false false false false false false, check_e183ce488332_16 false false false false false true, check_e183ce488332_16 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文
第十七条　禁止下列破坏生态环境的不文明行为：
（一）破坏野生植物生长环境，未经批准采集受保护的野生植物；
（二）破坏野生动物栖息地，未经批准猎捕受保护的野生动物；食用陆生野生动物或者以食用为目的猎捕、交易、运输在野外环境自然生长繁殖的陆生野生动物；
（三）践踏、攀摘、毁损公共绿地的树木、花草；
（四）在娱乐、体育锻炼、生产经营等活动中产生的噪声超过国家标准或者违反市人民政府相关规定，干扰他人正常生活；
（五）在禁止区域、禁止时间燃放烟花爆竹；
（六）在禁止区域内露天焚烧秸秆、垃圾、露天烧烤食品或者为露天烧烤食品提供场地。
禁止行为 · 「禁止下列破坏生态环境的不文明行为：」
-/
def check_e183ce488332_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e183ce488332_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e183ce488332_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e183ce488332_17, and_assoc]
example : (check_e183ce488332_17 false false false false false false, check_e183ce488332_17 false false false false false true, check_e183ce488332_17 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文
第十六条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_d59dc1d78fec_16 := reached 20250101
theorem rule_d59dc1d78fec_16 (d : Nat) (h : check_d59dc1d78fec_16 d) (later : Nat) (le : d ≤ later) :
    check_d59dc1d78fec_16 later := reached_later h le
example : ¬ check_d59dc1d78fec_16 20241231 ∧ check_d59dc1d78fec_16 20250101 := by
  unfold check_d59dc1d78fec_16 reached
  decide

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文
第四十二条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_7017398b2769_42 := reached 20220901
theorem rule_7017398b2769_42 (d : Nat) (h : check_7017398b2769_42 d) (later : Nat) (le : d ≤ later) :
    check_7017398b2769_42 later := reached_later h le
example : ¬ check_7017398b2769_42 20220831 ∧ check_7017398b2769_42 20220901 := by
  unfold check_7017398b2769_42 reached
  decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文
第十九条　对取水总量已达到或者超过控制指标的地区，水行政主管部门应当暂停审批建设项目的新增取水；对取水总量接近控制指标的地区，水行政主管部门应当限制审批建设项目的新增取水。
有下列情形之一的，水行政主管部门可以对取水单位或者个人的年度取水量予以限制：
（一）因水资源情况发生重大变化不能满足本地区正常供水的；
（二）取水、退水对水功能区水域使用功能、生态与环境造成严重影响的；
（三）地下水严重超采或者因地下水开采引起地面沉降等地质灾害的；
（四）取水量较大且不按有关规定实行节水改造的；
（五）出现其他特殊情况需要限制取水量的。
任一情形 · 「有下列情形之一的，水行政主管部门可以对取水单位或者个人的年度取水量予以限制：」
-/
def check_93c037c72ffe_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_93c037c72ffe_19 (x1 x2 x3 x4 x5 : Bool) :
    check_93c037c72ffe_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_93c037c72ffe_19, and_assoc]
example : (check_93c037c72ffe_19 false false false false false, check_93c037c72ffe_19 false false false false true, check_93c037c72ffe_19 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文
第二十条　有下列情形之一的，水行政主管部门可以禁止单位或者个人取用地下水：
（一）地下水已受到严重污染的；
（二）地质水文状况不适宜取用地下水的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，水行政主管部门可以禁止单位或者个人取用地下水：」
-/
def check_93c037c72ffe_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_93c037c72ffe_20 (x1 x2 x3 : Bool) :
    check_93c037c72ffe_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_93c037c72ffe_20, and_assoc]
example : (check_93c037c72ffe_20 false false false, check_93c037c72ffe_20 false false true, check_93c037c72ffe_20 true false false) =
    (false, true, true) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文
第三十条　江河、湖泊、水库、塘坝、沟渠管理范围内禁止下列损坏水质的行为：
（一）畜禽养殖场、养殖小区直接排放未经处理的禽畜粪便；
（二）在滩地和岸坡堆放、存储、填埋各类废弃物；
（三）向水体倾倒废渣、动物尸体、各类垃圾等污染物或其他有毒有害物；
（四）使用炸药、毒药等破坏水生态环境的方式捕杀水生动物；
（五）法律、法规禁止的其他行为。
禁止行为 · 「江河、湖泊、水库、塘坝、沟渠管理范围内禁止下列损坏水质的行为：」
-/
def check_93c037c72ffe_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_93c037c72ffe_30 (x1 x2 x3 x4 x5 : Bool) :
    check_93c037c72ffe_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_93c037c72ffe_30, and_assoc]
example : (check_93c037c72ffe_30 false false false false false, check_93c037c72ffe_30 false false false false true, check_93c037c72ffe_30 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文
第三十一条　河道采砂应当与疏浚河道、保护水源相结合，同时禁止下列行为：
（一）未经许可擅自采砂或者超出许可限制采砂的；
（二）破坏河床、严重影响河势稳定的；
（三）损害堤防等水工程的；
（四）在河道管理范围内设置砂石场，损害堤防或者河流水质的。
禁止行为 · 「河道采砂应当与疏浚河道、保护水源相结合，同时禁止下列行为：」
-/
def check_93c037c72ffe_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_93c037c72ffe_31 (x1 x2 x3 x4 : Bool) :
    check_93c037c72ffe_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_93c037c72ffe_31, and_assoc]
example : (check_93c037c72ffe_31 false false false false, check_93c037c72ffe_31 false false false true, check_93c037c72ffe_31 true false false false) =
    (false, true, true) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文
第三十二条　本市严格执行国家饮用水水源保护区制度。市、县（市）人民政府应当依法提出饮用水水源保护区和饮用水水源准保护区的划定方案，按照规定程序报批后组织实施。
除遵守第三十条、第三十一条的相关规定外，在饮用水水源保护区内禁止下列行为：
（一）投放粪便、饲料、化学肥料养殖水产品；
（二）设置禽畜养殖场；
（三）从事采矿以及可能对水源水质产生影响的取土、爆破等活动；
（四）违反法律、法规规定的其他行为。
禁止行为 · 「除遵守第三十条、第三十一条的相关规定外，在饮用水水源保护区内禁止下列行为：」
-/
def check_93c037c72ffe_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_93c037c72ffe_32 (x1 x2 x3 x4 : Bool) :
    check_93c037c72ffe_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_93c037c72ffe_32, and_assoc]
example : (check_93c037c72ffe_32 false false false false, check_93c037c72ffe_32 false false false true, check_93c037c72ffe_32 true false false false) =
    (false, true, true) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文
第四十二条　水利、生态环境、自然资源和规划、住房和城乡建设等有关行政主管部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予行政处分：
（一）应当限制取水量而不予限制的；
（二）应当禁止或者限制取用地下水而不采取禁止、限制措施的；
（三）不按规定核定水域纳污能力、提出限制排污总量意见、编制水污染排放总量控制实施方案的；
（四）违规发放排污许可证或者审批新建、改建、扩大河道和湖泊排污口的；
（五）违反本条例的有关规定，不配合相关行政主管部门履行职责的；
（六）不履行监督职责或者发现违法行为不予查处的。
任一情形 · 「水利、生态环境、自然资源和规划、住房和城乡建设等有关行政主管部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予行政处分：」
-/
def check_93c037c72ffe_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_93c037c72ffe_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_93c037c72ffe_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_93c037c72ffe_42, and_assoc]
example : (check_93c037c72ffe_42 false false false false false false, check_93c037c72ffe_42 false false false false false true, check_93c037c72ffe_42 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文
第三十六条　违反本条例第二十三条的规定，有下列行为之一的，由沩山风景名胜区管理机构责令停止违法行为、恢复原状或者采取其他补救措施，并处罚款：
（一）开山、采石、开矿、掘坑、填塘、开窑等破坏景观、植被和地形地貌的活动；
（二）向水体倾倒土石；
（三）在水体炸鱼、毒鱼、电鱼；
（四）燃放孔明灯等带有明火的空中飘移物，在禁火区户外吸烟、生火、烧炭、烧香点烛等其他野外用火行为破坏景观、植被；
（五）毁损风景名胜区界碑、界桩、路标、导览图、安全警示牌等标志；
（六）开荒、修坟立碑等破坏景观、植被和地形地貌的活动。
有前款第一项行为的，依法没收违法所得，并处五十万元以上一百万元以下的罚款；有前款第二项行为的，并处二万元以上二十万元以下的罚款；有前款第三项至五项行为之一的，并处一千元以上一万元以下的罚款；有前款第六项行为的，按照国务院《风景名胜区条例》相关规定处理。
违反本条例第二十三条的规定，焚烧垃圾、秸秆，向水体倾倒垃圾及抛弃其他废弃物的，依照《中华人民共和国生态环境法典》等相关法律、法规的规定予以处罚。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_169b04385274_36 := inBand 50000000 100000000
theorem rule_169b04385274_36 (fen : Nat) :
    check_169b04385274_36 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_169b04385274_36 49999999, check_169b04385274_36 50000000, check_169b04385274_36 100000000, check_169b04385274_36 100000001) =
    (false, true, true, false) := by decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文
第三十七条　违反本条例第二十五条的规定，在沩山风景名胜区内从事本条例禁止范围以外的建设活动，未经沩山风景名胜区管理机构审核的，或者虽经审核但未按照审核意见进行建设的，由沩山风景名胜区管理机构责令停止建设、限期拆除，对个人处二万元以上五万元以下的罚款，对单位处二十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_169b04385274_37 := inBand 2000000 5000000
theorem rule_169b04385274_37 (fen : Nat) :
    check_169b04385274_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_169b04385274_37 1999999, check_169b04385274_37 2000000, check_169b04385274_37 5000000, check_169b04385274_37 5000001) =
    (false, true, true, false) := by decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文
第三十八条　违反本条例第二十七条的规定，未经沩山风景名胜区管理机构审核进行下列相关活动的，由沩山风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处罚款：
（一）设置、张贴商业广告；
（二）举办大型游乐、演艺、拍摄电影电视等活动；
（三）改变水资源、水环境自然状态的活动；
（四）设立露天雕塑；
（五）拓碑、石刻；
（六）采砂、取土；
（七）商业性采集物种标本和野生药材；
（八）其他影响生态和景观的活动。
有前款第一项至四项行为之一的，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款。有前款第五项至七项行为之一的，并处一千元以上一万元以下的罚款；情节严重的，并处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_169b04385274_38 := inBand 5000000 10000000
theorem rule_169b04385274_38 (fen : Nat) :
    check_169b04385274_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_169b04385274_38 4999999, check_169b04385274_38 5000000, check_169b04385274_38 10000000, check_169b04385274_38 10000001) =
    (false, true, true, false) := by decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文
第四十一条　沩山风景名胜区管理机构、其他有关部门以及乡（镇）人民政府有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例规定，批准禁止建设项目或者活动的；
（二）批准应经但未经沩山风景名胜区管理机构审核的行政许可的；
（三）未依照法律、法规和本条例规定履行监督检查职责或者发现违法行为未依法处置，造成严重后果的；
（四）对沩山风景名胜区管理机构告知的违法案件不按规定处理的；
（五）其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「沩山风景名胜区管理机构、其他有关部门以及乡（镇）人民政府有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_169b04385274_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_169b04385274_41 (x1 x2 x3 x4 x5 : Bool) :
    check_169b04385274_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_169b04385274_41, and_assoc]
example : (check_169b04385274_41 false false false false false, check_169b04385274_41 false false false false true, check_169b04385274_41 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文
第二十五条　排入污水集中处理设施进行处理的污水，应当符合污水集中处理设施的进水水质标准要求；有下列情形之一的废水，应当在排入城镇污水处理设施前进行预处理，达到规定的标准：
（一）含有重金属的污水；
（二）含有毒污染物名录内污染物的污水；
（三）医疗卫生机构产生的含病原体的污水；
（四）含难以生物降解的有机污染物的废水；
（五）餐饮、车辆维修清洗等服务业产生的污水；
（六）建设项目施工产生的含泥污水。
任一情形 · 「有下列情形之一的废水，应当在排入城镇污水处理设施前进行预处理，达到规定的标准：」
-/
def check_4f541893adba_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4f541893adba_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4f541893adba_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4f541893adba_25, and_assoc]
example : (check_4f541893adba_25 false false false false false false, check_4f541893adba_25 false false false false false true, check_4f541893adba_25 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文
第四十条　市、区县（市）、乡镇人民政府、园区管理委员会及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第十一条第一款规定，未在饮用水水源保护区的边界设立饮用水水源保护区地理界标、警示标志、宣传标志和责任公示牌的；
（二）违反本条例第二十一条第二款规定，工业集聚区未建工业污水集中处理设施或者污水集中处理设施废水排放不达标，引进新项目的；
（三）违反本条例第二十四条第四款规定，未在具有饮用水水源功能的水体所在地的城镇建设生活污水集中处理设施的；
（四）违反本条例第三十七条规定，未组织实施河流分段环境卫生管理责任制的；
（五）法律、法规规定的其他违法行为。
任一情形 · 「市、区县（市）、乡镇人民政府、园区管理委员会及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4f541893adba_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4f541893adba_40 (x1 x2 x3 x4 x5 : Bool) :
    check_4f541893adba_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4f541893adba_40, and_assoc]
example : (check_4f541893adba_40 false false false false false, check_4f541893adba_40 false false false false true, check_4f541893adba_40 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文
第四十一条　生态环境主管部门或者其他负有环境监督管理职责的部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第十三条第三款规定，超出重点水污染物排放总量控制指标审批环境影响评价文件的；
（二）违反本条例第二十三条第三款规定，未在长沙市湘江库区沿岸的排污口设立规范化的标示牌，标明排污口的名称、设置单位、监管部门、排放污染物的种类和数量、举报电话等内容的；
（三）违反本条例第二十八条规定，未将雨水、污水合流地区改造的内容纳入城镇排水与污水处理规划或者未按规划要求组织实施雨污分流改造的；
（四）违反本条例第三十八条规定，未组织实施漂浮物和污染水环境的水葫芦等水生植物打捞的；
（五）法律、法规规定的其他违法行为。
任一情形 · 「生态环境主管部门或者其他负有环境监督管理职责的部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4f541893adba_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4f541893adba_41 (x1 x2 x3 x4 x5 : Bool) :
    check_4f541893adba_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4f541893adba_41, and_assoc]
example : (check_4f541893adba_41 false false false false false, check_4f541893adba_41 false false false false true, check_4f541893adba_41 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文
第四十三条　违反本条例第二十四条第二款规定，未依法将污水排入城镇排水设施的，由市、区县（市）城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_4f541893adba_43 := inBand 10000000 20000000
theorem rule_4f541893adba_43 (fen : Nat) :
    check_4f541893adba_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4f541893adba_43 9999999, check_4f541893adba_43 10000000, check_4f541893adba_43 20000000, check_4f541893adba_43 20000001) =
    (false, true, true, false) := by decide

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文
第二十一条　公民、法人和其他组织有权对侵占湿地、破坏湿地生态环境的行为进行劝阻，并可以向林业等相关管理部门进行举报和投诉。
接到举报、投诉的部门应当按照各自职责及时处理，对不属于本部门职责的，应当于三个工作日内移送至有管辖权的部门，受理部门在处理完毕后应当及时将处理结果告知举报人、投诉人。
工作日数余量 · 「三个工作日内」
-/
def check_b8f0e46ee953_21 := remaining .workday 3
theorem rule_b8f0e46ee953_21 (used : Nat) :
    (∃ r : Int, check_b8f0e46ee953_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b8f0e46ee953_21 .workday 2, check_b8f0e46ee953_21 .workday 3, check_b8f0e46ee953_21 .workday 4, check_b8f0e46ee953_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文
第二十二条　违反本条例规定，各级人民政府、负有湿地保护职责的管理部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未制定和实施湿地保护规划、湿地保护目录的；
（二）对目录范围内的湿地违法审批建设项目的；
（三）发现违反湿地保护规定的行为不依法查处的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，各级人民政府、负有湿地保护职责的管理部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_b8f0e46ee953_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b8f0e46ee953_22 (x1 x2 x3 x4 : Bool) :
    check_b8f0e46ee953_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b8f0e46ee953_22, and_assoc]
example : (check_b8f0e46ee953_22 false false false false, check_b8f0e46ee953_22 false false false true, check_b8f0e46ee953_22 true false false false) =
    (false, true, true) := by decide

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文
第二十三条　违反本条例第十一条第二款规定，在目录范围内的湿地取水或者拦截湿地水源，影响湿地最低用水需求或者截断湿地水系与外围水系联系的，由水行政管理部门责令恢复原状，处三千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_b8f0e46ee953_23 := inBand 300000 500000
theorem rule_b8f0e46ee953_23 (fen : Nat) :
    check_b8f0e46ee953_23 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_b8f0e46ee953_23 299999, check_b8f0e46ee953_23 300000, check_b8f0e46ee953_23 500000, check_b8f0e46ee953_23 500001) =
    (false, true, true, false) := by decide

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文
第二十七条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_b8f0e46ee953_27 := reached 20200501
theorem rule_b8f0e46ee953_27 (d : Nat) (h : check_b8f0e46ee953_27 d) (later : Nat) (le : d ≤ later) :
    check_b8f0e46ee953_27 later := reached_later h le
example : ¬ check_b8f0e46ee953_27 20200430 ∧ check_b8f0e46ee953_27 20200501 := by
  unfold check_b8f0e46ee953_27 reached
  decide

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文
第三十二条　违反本条例规定，不提交地热资源勘查成果资料和矿产资源开发情况统计报告、拒绝接受监督检查或者弄虚作假的，由地质矿产主管部门责令停止违法行为，予以警告，可以并处一万元以上五万元以下的罚款；情节严重的，可依法由原发证机关吊销勘查许可证、采矿许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6e79316bbad8_32 := inBand 1000000 5000000
theorem rule_6e79316bbad8_32 (fen : Nat) :
    check_6e79316bbad8_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6e79316bbad8_32 999999, check_6e79316bbad8_32 1000000, check_6e79316bbad8_32 5000000, check_6e79316bbad8_32 5000001) =
    (false, true, true, false) := by decide

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文
第十八条　在炭河里遗址保护范围内禁止下列行为：
（一）非法采集文物；
（二）在文物或者保护设施上涂污、刻划、张贴、攀登；
（三）存放易燃、易爆、放射性、腐蚀性等危害遗址安全的物品；
（四）擅自移动、拆除、损坏保护标志、界桩和其他文物保护设施；
（五）违规倾倒、堆放垃圾或者排放污水；
（六）采沙、采石、打井，违规取土、挖建沟渠池塘、深翻土地等改变地貌环境的行为；
（七）破坏植被或者违规砍伐林木；
（八）其他有损于遗址保护的行为。
禁止行为 · 「在炭河里遗址保护范围内禁止下列行为：」
-/
def check_fe561022b93d_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fe561022b93d_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fe561022b93d_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fe561022b93d_18, and_assoc]
example : (check_fe561022b93d_18 false false false false false false false false, check_fe561022b93d_18 false false false false false false false true, check_fe561022b93d_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文
第三十三条　相关行政机关、炭河里遗址保护管理机构及其工作人员在炭河里遗址保护管理工作中，违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分：
（一）不依照遗址保护总体规划和专项保护方案实施遗址保护的；
（二）在遗址保护范围及建设控制地带内违规批准宅基地的；
（三）违规批准改变遗址保护范围及建设控制地带内水系、植被、山体等地貌环境的；
（四）违规批准从事旅游或者其他经营活动的；
（五）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「相关行政机关、炭河里遗址保护管理机构及其工作人员在炭河里遗址保护管理工作中，违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_fe561022b93d_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fe561022b93d_33 (x1 x2 x3 x4 x5 : Bool) :
    check_fe561022b93d_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fe561022b93d_33, and_assoc]
example : (check_fe561022b93d_33 false false false false false, check_fe561022b93d_33 false false false false true, check_fe561022b93d_33 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文
第十三条　禁止生产企业实施下列行为：
（一）具有多个生产场所的企业未实行安全、生产和资产统一管理的，或者多股东各自独立进行生产活动的；
（二）出租、出借、转让安全生产许可证进行生产的；
（三）违规出租生产场所、生产线、设施设备和工（库）房的；
（四）超定员、超药量、超许可范围、超设计生产能力、改变工房设计用途、擅自改变生产工艺流程的；
（五）使用国家标准规定禁止使用或者禁忌配伍的物质生产的；
（六）其他违反法律法规规章的生产行为。
禁止行为 · 「禁止生产企业实施下列行为：」
-/
def check_414fb8b19e32_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_414fb8b19e32_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_414fb8b19e32_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_414fb8b19e32_13, and_assoc]
example : (check_414fb8b19e32_13 false false false false false false, check_414fb8b19e32_13 false false false false false true, check_414fb8b19e32_13 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文
第四十七条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_414fb8b19e32_47 := reached 20211101
theorem rule_414fb8b19e32_47 (d : Nat) (h : check_414fb8b19e32_47 d) (later : Nat) (le : d ≤ later) :
    check_414fb8b19e32_47 later := reached_later h le
example : ¬ check_414fb8b19e32_47 20211031 ∧ check_414fb8b19e32_47 20211101 := by
  unfold check_414fb8b19e32_47 reached
  decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文
第十一条　燃气工程竣工后，建设单位应当依法组织竣工验收。未经竣工验收或者竣工验收不合格的，不得交付使用。建设单位应当自竣工验收合格之日起十五日内，将竣工验收报告和有关部门出具的验收合格文件报住房和城乡建设部门备案，将竣工验收情况报燃气主管部门备案。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_a17f0c8551a5_11 := remaining .day 15
theorem rule_a17f0c8551a5_11 (used : Nat) :
    (∃ r : Int, check_a17f0c8551a5_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a17f0c8551a5_11 .day 14, check_a17f0c8551a5_11 .day 15, check_a17f0c8551a5_11 .day 16, check_a17f0c8551a5_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文
第四十五条　燃气主管部门或者其他有关主管部门依法进行燃气安全监督检查时，对于不符合保障安全生产的国家标准或者行业标准的设施、设备、器材应当予以查封或者扣押，并在十五日内依法作出处理决定。
对燃气主管部门或者其他有关主管部门依法扣押的燃气气瓶以及瓶内燃气，应当采取相应的安全保管措施。气瓶集中存放时，可以采取抽取瓶内燃气等安全保管措施。
燃气主管部门或者其他有关主管部门发现使用不符合安全技术规范要求或者存在严重安全事故隐患气瓶的行为的，应当移送市场监督管理部门处理。
日数余量 · 「十五日内」
-/
def check_a17f0c8551a5_45 := remaining .day 15
theorem rule_a17f0c8551a5_45 (used : Nat) :
    (∃ r : Int, check_a17f0c8551a5_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a17f0c8551a5_45 .day 14, check_a17f0c8551a5_45 .day 15, check_a17f0c8551a5_45 .day 16, check_a17f0c8551a5_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文
第四十八条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_a17f0c8551a5_48 := reached 20240301
theorem rule_a17f0c8551a5_48 (d : Nat) (h : check_a17f0c8551a5_48 d) (later : Nat) (le : d ≤ later) :
    check_a17f0c8551a5_48 later := reached_later h le
example : ¬ check_a17f0c8551a5_48 20240229 ∧ check_a17f0c8551a5_48 20240301 := by
  unfold check_a17f0c8551a5_48 reached
  decide

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文
第十四条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_372cb2d91895_14 := reached 20240101
theorem rule_372cb2d91895_14 (d : Nat) (h : check_372cb2d91895_14 d) (later : Nat) (le : d ≤ later) :
    check_372cb2d91895_14 later := reached_later h le
example : ¬ check_372cb2d91895_14 20231231 ∧ check_372cb2d91895_14 20240101 := by
  unfold check_372cb2d91895_14 reached
  decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文
第二十五条　管理责任人（包括受管理责任人委托的服务单位）应当对管理区域内单位、个人分类投放生活垃圾的行为进行指导、监督。发现投放人未按照规定分类投放生活垃圾的，应当要求其改正；拒不改正的，管理责任人应当向所在地街道办事处、乡（镇）人民政府或者环境卫生等有关部门报告。接到报告的单位应当及时依法处理；不作处理的，应当在15日内向管理责任人说明情况。
管理责任人按照规定履行职责时，有关单位、个人应当予以配合，不得阻挠。
日数余量 · 「15日内」
-/
def check_9a13eacbc090_25 := remaining .day 15
theorem rule_9a13eacbc090_25 (used : Nat) :
    (∃ r : Int, check_9a13eacbc090_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9a13eacbc090_25 .day 14, check_9a13eacbc090_25 .day 15, check_9a13eacbc090_25 .day 16, check_9a13eacbc090_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文
第五十五条　违反本条例第二十二条规定，管理责任人未按照要求设置生活垃圾分类投放容器的，由环境卫生行政主管部门责令限期改正；拒不改正的，处四千元以上二万元以下罚款。
罚款区间 · 「四千元以上二万元以下罚款」
-/
def check_9a13eacbc090_55 := inBand 400000 2000000
theorem rule_9a13eacbc090_55 (fen : Nat) :
    check_9a13eacbc090_55 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_9a13eacbc090_55 399999, check_9a13eacbc090_55 400000, check_9a13eacbc090_55 2000000, check_9a13eacbc090_55 2000001) =
    (false, true, true, false) := by decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文
第五十六条　单位和个人违反本条例第二十三条第一款规定，不按照规定分类投放生活垃圾的，由环境卫生行政主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_9a13eacbc090_56 := inBand 5000000 50000000
theorem rule_9a13eacbc090_56 (fen : Nat) :
    check_9a13eacbc090_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_9a13eacbc090_56 4999999, check_9a13eacbc090_56 5000000, check_9a13eacbc090_56 50000000, check_9a13eacbc090_56 50000001) =
    (false, true, true, false) := by decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文
第五十七条　违反本条例第二十七条第一项规定，管理责任人未按规定分类清运或者转运生活垃圾的，由环境卫生行政主管部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9a13eacbc090_57 := inBand 100000 500000
theorem rule_9a13eacbc090_57 (fen : Nat) :
    check_9a13eacbc090_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9a13eacbc090_57 99999, check_9a13eacbc090_57 100000, check_9a13eacbc090_57 500000, check_9a13eacbc090_57 500001) =
    (false, true, true, false) := by decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文
第五十八条　生活垃圾收集、运输单位有下列行为之一的，由环境卫生行政主管部门责令改正，并处五千元以上二万元以下罚款：
（一）违反本条例第二十八条规定，将已经分类的生活垃圾混合收集、运输的；
（二）违反本条例第二十九条规定，未按照规定时间收集、运输生活垃圾的；
（三）违反本条例第三十一条第一款规定，未使用生活垃圾分类运输专用车辆，或者未实行密闭运输、未实施在线监管的。
任一情形 · 「生活垃圾收集、运输单位有下列行为之一的，由环境卫生行政主管部门责令改正，并处五千元以上二万元以下罚款：」
-/
def check_9a13eacbc090_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9a13eacbc090_58 (x1 x2 x3 : Bool) :
    check_9a13eacbc090_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9a13eacbc090_58, and_assoc]
example : (check_9a13eacbc090_58 false false false, check_9a13eacbc090_58 false false true, check_9a13eacbc090_58 true false false) =
    (false, true, true) := by decide

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文
第十五条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_ca2a12bef409_15 := reached 20240101
theorem rule_ca2a12bef409_15 (d : Nat) (h : check_ca2a12bef409_15 d) (later : Nat) (le : d ≤ later) :
    check_ca2a12bef409_15 later := reached_later h le
example : ¬ check_ca2a12bef409_15 20231231 ∧ check_ca2a12bef409_15 20240101 := by
  unfold check_ca2a12bef409_15 reached
  decide

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文
第三十六条　本条例自2026年4月1日起施行。
施行日 · 「本条例自2026年4月1日起施行。」
-/
def check_4f34282a3343_36 := reached 20260401
theorem rule_4f34282a3343_36 (d : Nat) (h : check_4f34282a3343_36 d) (later : Nat) (le : d ≤ later) :
    check_4f34282a3343_36 later := reached_later h le
example : ¬ check_4f34282a3343_36 20260331 ∧ check_4f34282a3343_36 20260401 := by
  unfold check_4f34282a3343_36 reached
  decide

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文
第九条　蔬菜基地应当常年种植蔬菜。不得有下列行为：
（一）弃种抛荒；
（二）未经市人民政府批准擅自改变蔬菜基地的性质和用途；
（三）在蔬菜基地上取土、挖砂影响蔬菜种植；
（四）向蔬菜基地倾倒、排放有毒有害的污水和气体以及其他有毒有害物质；
（五）在蔬菜基地周围建设污染环境、影响蔬菜生产的项目；
（六）其他损害蔬菜基地的行为。
禁止行为 · 「不得有下列行为：」
-/
def check_3da03c6a3dc5_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3da03c6a3dc5_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3da03c6a3dc5_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3da03c6a3dc5_9, and_assoc]
example : (check_3da03c6a3dc5_9 false false false false false false, check_3da03c6a3dc5_9 false false false false false true, check_3da03c6a3dc5_9 true false false false false false) =
    (false, true, true) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文
第四十八条　禁止下列影响轨道交通日常运营和环境卫生的行为：
（一）在车站或者列车内吸烟、点燃明火，随地吐痰、便溺；
（二）在车站或者列车内乞讨、踩踏座椅、卖艺、派发传单（广告）、擅自从事销售活动或者招揽搬运物品；
（三）在车站、列车或者其他轨道交通设施设备上涂写、刻画，擅自张贴、悬挂物品；
（四）在车站或者列车内使用滑板、滑轮、折叠自行车；
（五）其他影响轨道交通日常运营和环境卫生的行为。
禁止行为 · 「禁止下列影响轨道交通日常运营和环境卫生的行为：」
-/
def check_22e2bec29548_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_22e2bec29548_48 (x1 x2 x3 x4 x5 : Bool) :
    check_22e2bec29548_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_22e2bec29548_48, and_assoc]
example : (check_22e2bec29548_48 false false false false false, check_22e2bec29548_48 false false false false true, check_22e2bec29548_48 true false false false false) =
    (false, true, true) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文
第七十条　自然资源和规划行政主管部门及其工作人员，有下列行为之一的，依法追究直接负责的主管人员和其他直接责任人员的责任：
（一）违反本条例第八条第二款规定，编制轨道交通线网专项规划，未按照规定征求社会公众意见或者未组织专家论证的；
（二）违反本条例第八条第三款规定，未按照原审批程序报批，擅自变更轨道交通线网专项规划的；
（三）违反本条例第十一条第二款规定，未经法定程序，擅自改变轨道交通设施用地用途的；
（四）违反本条例第六十一条规定，未履行安全保护区管理相关职责的。
任一情形 · 「自然资源和规划行政主管部门及其工作人员，有下列行为之一的，依法追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_22e2bec29548_70 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22e2bec29548_70 (x1 x2 x3 x4 : Bool) :
    check_22e2bec29548_70 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22e2bec29548_70, and_assoc]
example : (check_22e2bec29548_70 false false false false, check_22e2bec29548_70 false false false true, check_22e2bec29548_70 true false false false) =
    (false, true, true) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文
第七十一条　轨道交通建设单位、运营单位，有下列行为之一的，由市住房和城乡建设、交通运输行政主管部门，市国有资产监督管理机构依照职权予以警告，责令限期改正，依法追究直接负责的主管人员和其他直接责任人员的责任：
（一）违反本条例第十九条第一款规定，未经市人民政府批准，擅自在轨道交通设施用地范围内进行综合开发活动的；
（二）违反本条例第十九条第二款规定，未经市人民政府批准，擅自对与轨道交通设施结构上不可分割、工程上应当统一实施的开发项目进行综合开发的；
（三）违反本条例第十九条第三款规定，综合开发未优先建设轨道交通运营配套设施，统筹安排公共配套设施的；
（四）违反本条例第二十一条规定，未经市人民政府批准，擅自将与轨道交通运营服务直接相关的权益或者资产进行抵押、质押、置换的。
任一情形 · 「轨道交通建设单位、运营单位，有下列行为之一的，由市住房和城乡建设、交通运输行政主管部门，市国有资产监督管理机构依照职权予以警告，责令限期改正，依法追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_22e2bec29548_71 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22e2bec29548_71 (x1 x2 x3 x4 : Bool) :
    check_22e2bec29548_71 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22e2bec29548_71, and_assoc]
example : (check_22e2bec29548_71 false false false false, check_22e2bec29548_71 false false false true, check_22e2bec29548_71 true false false false) =
    (false, true, true) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文
第七十二条　轨道交通建设单位违反本条例第二十五条第一款规定，未建设轨道交通安全监测和施救保障系统的，由市住房和城乡建设行政主管部门责令限期改正，处二万元以上十万元以下罚款，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_22e2bec29548_72 := inBand 2000000 10000000
theorem rule_22e2bec29548_72 (fen : Nat) :
    check_22e2bec29548_72 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_22e2bec29548_72 1999999, check_22e2bec29548_72 2000000, check_22e2bec29548_72 10000000, check_22e2bec29548_72 10000001) =
    (false, true, true, false) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文
第七十三条　违反本条例第四十七条规定，轨道交通运营单位有权予以制止，并由市交通运输行政主管部门责令改正，可以对个人处一千元以下罚款，对单位处一万元以下罚款；情节严重的，对个人处一千元以上五千元以下罚款，对单位处一万元以上三万元以下罚款；违反治安管理规定的，由公安机关依法处理。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_22e2bec29548_73 := inBand 100000 500000
theorem rule_22e2bec29548_73 (fen : Nat) :
    check_22e2bec29548_73 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_22e2bec29548_73 99999, check_22e2bec29548_73 100000, check_22e2bec29548_73 500000, check_22e2bec29548_73 500001) =
    (false, true, true, false) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文
第七十四条　违反本条例第四十八条规定，影响轨道交通日常运营和环境卫生的，由轨道交通运营单位责令改正，拒不改正的，处二十元以上五十元以下罚款；情节严重的，处五十元以上二百元以下罚款；违反治安管理规定的，由公安机关依法处理。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_22e2bec29548_74 := inBand 2000 5000
theorem rule_22e2bec29548_74 (fen : Nat) :
    check_22e2bec29548_74 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_22e2bec29548_74 1999, check_22e2bec29548_74 2000, check_22e2bec29548_74 5000, check_22e2bec29548_74 5001) =
    (false, true, true, false) := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文
第二十条　120急救（指挥）中心和急救网络医院应当尊重伤病员及其亲属或者监护人的意愿，并按照就近、就急、满足专业需要的原则，将伤病员送至医院救治。
有下列情形之一的，由急救人员按照有关规定确定救治医院，伤病员及其亲属或者监护人应当予以配合：
（一）法律、行政法规规定需要对伤病员进行隔离治疗的；
（二）发生突发事件需对伤病员进行分流救治的。
任一情形 · 「有下列情形之一的，由急救人员按照有关规定确定救治医院，伤病员及其亲属或者监护人应当予以配合：」
-/
def check_83b81b3316f7_20 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_83b81b3316f7_20 (x1 x2 : Bool) :
    check_83b81b3316f7_20 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_83b81b3316f7_20]
example : (check_83b81b3316f7_20 false false, check_83b81b3316f7_20 false true, check_83b81b3316f7_20 true false) =
    (false, true, true) := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文
第二十四条　禁止下列扰乱院前医疗急救秩序的行为：
（一）冒用120急救（指挥）中心和急救网络医院名称；
（二）将救护车转让、承包、挂靠用于院前医疗急救；
（三）恶意拨打"120"呼叫号码；
（四）阻碍执行院前医疗急救任务的120救护车通行；
（五）损毁120救护车及急救设施设备；
（六）侮辱、殴打急救人员；
（七）其他扰乱院前医疗急救秩序的行为。
禁止行为 · 「禁止下列扰乱院前医疗急救秩序的行为：」
-/
def check_83b81b3316f7_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_83b81b3316f7_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_83b81b3316f7_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_83b81b3316f7_24, and_assoc]
example : (check_83b81b3316f7_24 false false false false false false false, check_83b81b3316f7_24 false false false false false false true, check_83b81b3316f7_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文
第三十三条　违反本条例第二十三条第二款规定，拒绝、推诿或者延误接收120救护车送至的伤病员的，由卫生行政主管部门责令改正，并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_83b81b3316f7_33 := inBand 2000000 5000000
theorem rule_83b81b3316f7_33 (fen : Nat) :
    check_83b81b3316f7_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_83b81b3316f7_33 1999999, check_83b81b3316f7_33 2000000, check_83b81b3316f7_33 5000000, check_83b81b3316f7_33 5000001) =
    (false, true, true, false) := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文
第三十四条　违反本条例第二十四条第一项规定，冒用120急救（指挥）中心、急救网络医院名称开展院前医疗急救的，由卫生行政主管部门责令改正，并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_83b81b3316f7_34 := inBand 2000000 5000000
theorem rule_83b81b3316f7_34 (fen : Nat) :
    check_83b81b3316f7_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_83b81b3316f7_34 1999999, check_83b81b3316f7_34 2000000, check_83b81b3316f7_34 5000000, check_83b81b3316f7_34 5000001) =
    (false, true, true, false) := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文
第三十五条　有下列行为之一的，由公安机关依照《中华人民共和国道路交通安全法》、《中华人民共和国治安管理处罚法》等法律、法规规定予以处罚：
（一）擅自安装救护车专用的或者与其相类似的警报器、标志灯具的；
（二）120救护车非执行院前医疗急救任务开启警报器、标志灯具的；
（三）不按规定为执行院前医疗急救任务的120救护车让行的；
（四）恶意拨打"120"呼叫电话的；
（五）阻碍执行院前医疗急救任务的120救护车通行的；
（六）损毁120救护车及医疗急救设施设备的；
（七）侮辱、殴打急救人员的；
（八）其他扰乱院前医疗急救秩序的情形。
任一情形 · 「有下列行为之一的，由公安机关依照《中华人民共和国道路交通安全法》、《中华人民共和国治安管理处罚法》等法律、法规规定予以处罚：」
-/
def check_83b81b3316f7_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_83b81b3316f7_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_83b81b3316f7_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_83b81b3316f7_35, and_assoc]
example : (check_83b81b3316f7_35 false false false false false false false false, check_83b81b3316f7_35 false false false false false false false true, check_83b81b3316f7_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文
第十六条　在长沙铜官窑遗址保护范围内禁止下列行为：
（一）非法采集文物；
（二）在文物或者保护设施上涂污、刻画、张贴、攀登；
（三）存放易燃、易爆、放射性、腐蚀性等危害遗址安全的物品；
（四）擅自移动、拆除、损坏保护标志、界桩和其他文物保护设施；
（五）违规倾倒、堆放垃圾或者排放污水；
（六）违规采沙、采石、取土、打井、挖建沟渠池塘、深翻土地等改变地形地貌的行为；
（七）狩猎、破坏植被或者违规砍伐林木；
（八）在未开放的区域内参观；
（九）在禁止拍摄的区域或者对禁止拍照的文物进行拍照、拍摄；
（十）其他有损于遗址保护的行为。
禁止行为 · 「在长沙铜官窑遗址保护范围内禁止下列行为：」
-/
def check_ccf8c61819f7_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_ccf8c61819f7_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_ccf8c61819f7_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_ccf8c61819f7_16, and_assoc]
example : (check_ccf8c61819f7_16 false false false false false false false false false false, check_ccf8c61819f7_16 false false false false false false false false false true, check_ccf8c61819f7_16 true false false false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
