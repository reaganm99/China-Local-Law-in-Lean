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

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文
第三十八条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_2e9d104412a2_38 := reached 20210801
theorem rule_2e9d104412a2_38 (d : Nat) (h : check_2e9d104412a2_38 d) (later : Nat) (le : d ≤ later) :
    check_2e9d104412a2_38 later := reached_later h le
example : ¬ check_2e9d104412a2_38 20210731 ∧ check_2e9d104412a2_38 20210801 := by
  unfold check_2e9d104412a2_38 reached
  decide

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文
第三十二条　违反本条例第二十三条规定，未按照规定进行留样的，由市场监管部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款。
违反本条例第二十六条第二款规定，未保障视频监控设施有效运行的，由市场监管部门责令改正，给予警告；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_1074fba9df06_32 := inBand 500000 3000000
theorem rule_1074fba9df06_32 (fen : Nat) :
    check_1074fba9df06_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_1074fba9df06_32 499999, check_1074fba9df06_32 500000, check_1074fba9df06_32 3000000, check_1074fba9df06_32 3000001) =
    (false, true, true, false) := by decide

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文
第三十二条　各级人民政府及有关部门的工作人员在与市场主体交往中，禁止下列行为：
（一）收受市场主体赠送的礼品、礼金、消费卡和有价证券、股权、其他金融产品等财物；
（二）接受市场主体组织的旅游、健身、娱乐或者可能影响公正执行公务的宴请等活动安排；
（三）由市场主体支付应当由单位或者个人负担的费用；
（四）以本人、配偶、子女等亲属和其他特定关系人名义向市场主体借用钱款、住房、车辆等；
（五）违规从事营利活动，违规拥有非上市公司（企业）股份或者证券、买卖股票或者进行其他证券投资、从事有偿中介等，利用参与企业重组改制、定向增发、兼并投资、土地使用权出让等决策、审批过程中掌握的信息买卖企业股票或者进行其他证券投资；
（六）纵容、默许配偶、子女及其配偶等亲属、身边工作人员和其他特定关系人利用职权或者职务上的影响，在其管辖地区或者职务影响范围内的市场主体谋取私利，违反规定在企业兼任职务、领取报酬等；
（七）滥用职权干预和插手市场经济活动，侵害市场主体合法权益；
（八）违反规定向市场主体收取、摊派财物；
（九）在管理服务活动中态度恶劣粗暴、故意刁难、吃拿卡要；
（十）其他政商交往中违规违法的行为。
禁止行为 · 「各级人民政府及有关部门的工作人员在与市场主体交往中，禁止下列行为：」
-/
def check_d031c4f9c2b2_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_d031c4f9c2b2_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_d031c4f9c2b2_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_d031c4f9c2b2_32, and_assoc]
example : (check_d031c4f9c2b2_32 false false false false false false false false false false, check_d031c4f9c2b2_32 false false false false false false false false false true, check_d031c4f9c2b2_32 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文
第三十八条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_d031c4f9c2b2_38 := reached 20220301
theorem rule_d031c4f9c2b2_38 (d : Nat) (h : check_d031c4f9c2b2_38 d) (later : Nat) (le : d ≤ later) :
    check_d031c4f9c2b2_38 later := reached_later h le
example : ¬ check_d031c4f9c2b2_38 20220228 ∧ check_d031c4f9c2b2_38 20220301 := by
  unfold check_d031c4f9c2b2_38 reached
  decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文
第二十二条　禁止下列损害城市供水设施、危害城市供水安全的行为：
（一）在城市公共供水管道及其附属设施的安全保护范围内进行危害供水设施安全活动的；
（二）擅自将自建设施供水管网系统与城市公共供水管网系统连接的；
（三）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接的；
（四）在城市公共供水管道上直接装泵抽水的；
（五）其他损害城市供水设施、危害城市供水安全的行为。
禁止行为 · 「禁止下列损害城市供水设施、危害城市供水安全的行为：」
-/
def check_065526bfbc6a_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_065526bfbc6a_22 (x1 x2 x3 x4 x5 : Bool) :
    check_065526bfbc6a_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_065526bfbc6a_22, and_assoc]
example : (check_065526bfbc6a_22 false false false false false, check_065526bfbc6a_22 false false false false true, check_065526bfbc6a_22 true false false false false) =
    (false, true, true) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文
第四十七条　违反本条例第四十二条、第四十三条规定，二次供水设施管理单位有下列情形之一的，由城市综合执法部门给予警告，并处三万元罚款：
（一）二次供水水质不符合国家规定的饮用水标准的；
（二）未按规定进行二次供水水质检测或者委托检测的；
（三）未按规定定期对二次供水设施进行清洗、消毒的。
任一情形 · 「违反本条例第四十二条、第四十三条规定，二次供水设施管理单位有下列情形之一的，由城市综合执法部门给予警告，并处三万元罚款：」
-/
def check_065526bfbc6a_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_065526bfbc6a_47 (x1 x2 x3 : Bool) :
    check_065526bfbc6a_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_065526bfbc6a_47, and_assoc]
example : (check_065526bfbc6a_47 false false false, check_065526bfbc6a_47 false false true, check_065526bfbc6a_47 true false false) =
    (false, true, true) := by decide

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文
第二十八条　交通运输主管部门和城市公共汽车客运经营者应当建立投诉举报制度，公布投诉举报方式。
交通运输主管部门或者城市公共汽车客运经营者接到投诉举报的，应当在十个工作日内核查处理并予以答复。
工作日数余量 · 「十个工作日内」
-/
def check_a33f5a33cc2b_28 := remaining .workday 10
theorem rule_a33f5a33cc2b_28 (used : Nat) :
    (∃ r : Int, check_a33f5a33cc2b_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a33f5a33cc2b_28 .workday 9, check_a33f5a33cc2b_28 .workday 10, check_a33f5a33cc2b_28 .workday 11, check_a33f5a33cc2b_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文
第三十一条　禁止下列危害城市公共汽车运营安全、扰乱乘车秩序的行为：
（一）携带易燃易爆、剧毒等危险物品乘车；
（二）辱骂、挑衅、殴打、拉拽驾驶员，或者抢夺方向盘、变速杆等操纵装置；
（三）非法拦截或者强行上下；
（四）擅自操作有警示标志的城市公共汽车按钮、开关等装置，非紧急状态下动用紧急或者安全装置；
（五）故意干扰城市公共汽车专用通讯频率；
（六）在城市公共汽车场站及其出入口通道擅自停放非城市公共汽车、堆放杂物或者摆摊设点等；
（七）违反规定占用城市公共汽车客运车辆专用道或者在公交站点前后三十米内停放其他社会车辆；
（八）乘车期间将身体伸出车外、跳车等影响人身安全；
（九）其他危害城市公共汽车运营安全、扰乱乘车秩序的行为。
禁止行为 · 「禁止下列危害城市公共汽车运营安全、扰乱乘车秩序的行为：」
-/
def check_a33f5a33cc2b_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a33f5a33cc2b_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a33f5a33cc2b_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a33f5a33cc2b_31, and_assoc]
example : (check_a33f5a33cc2b_31 false false false false false false false false false, check_a33f5a33cc2b_31 false false false false false false false false true, check_a33f5a33cc2b_31 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文
第三十六条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_a33f5a33cc2b_36 := reached 20221201
theorem rule_a33f5a33cc2b_36 (d : Nat) (h : check_a33f5a33cc2b_36 d) (later : Nat) (le : d ≤ later) :
    check_a33f5a33cc2b_36 later := reached_later h le
example : ¬ check_a33f5a33cc2b_36 20221130 ∧ check_a33f5a33cc2b_36 20221201 := by
  unfold check_a33f5a33cc2b_36 reached
  decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第三十八条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料瓶、口香糖、包装袋等废弃物；
（三）不即时清除饲养宠物排放的粪便；
（四）乱倒垃圾、粪便、污水；
（五）乱扔动物尸体；
（六）将责任区内的垃圾等废弃物清扫或者堆放至公共场所；
（七）焚烧树叶、垃圾等废弃物；
（八）乱丢电池、荧光管、显示屏等有毒有害物品；
（九）其他影响公共场所环境卫生的行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_6e0584873b33_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_6e0584873b33_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_6e0584873b33_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_6e0584873b33_38, and_assoc]
example : (check_6e0584873b33_38 false false false false false false false false false, check_6e0584873b33_38 false false false false false false false false true, check_6e0584873b33_38 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第四十五条　违反第十一条规定，市容环境卫生责任区的责任人不履行维护管理责任，责任区容貌秩序、环境卫生不符合有关标准的，责令限期改正；逾期不改正的，对单位处五百元以上二千元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_6e0584873b33_45 := inBand 50000 200000
theorem rule_6e0584873b33_45 (fen : Nat) :
    check_6e0584873b33_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6e0584873b33_45 49999, check_6e0584873b33_45 50000, check_6e0584873b33_45 200000, check_6e0584873b33_45 200001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第四十六条　违反第十四条第一项规定，建筑物、构筑物出现结构损坏、墙面剥离或者外立面污染，不及时修缮、维护和清洗的，责令限期改正；逾期不改正的，对单位处一千元以上五千元以下的罚款，对个人处二百元以上一千元以下的罚款。
违反第十四条第二项规定，堆放、吊挂或者晾晒有碍城市容貌或者影响他人安全物品的，责令改正；拒不改正的，处五十元以上二百元以下的罚款。
违反第十四条第三项规定，封闭阳（平）台、安装防盗窗超出建筑物设计外沿的，责令限期拆除；逾期不拆除的，处二百元以上一千元以下的罚款。
违反第十四条第五项规定，依附于建筑物、构筑物违法搭建附属设施的，责令停止违法行为，限期清理、拆除；逾期未清理、拆除的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_6e0584873b33_46 := inBand 100000 500000
theorem rule_6e0584873b33_46 (fen : Nat) :
    check_6e0584873b33_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6e0584873b33_46 99999, check_6e0584873b33_46 100000, check_6e0584873b33_46 500000, check_6e0584873b33_46 500001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第四十七条　违反第十七条第二款规定的，责令限期改正；逾期未改正的，按照下列规定予以处罚：
（一）在老城区主要街道和重点区域上空新建架空管线设施的，处二千元以上二万元以下的罚款；
（二）对暂不能入地的架空管线，未采取措施进行规范，凌乱悬挂的，处一千元以上五千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_6e0584873b33_47 := inBand 200000 2000000
theorem rule_6e0584873b33_47 (fen : Nat) :
    check_6e0584873b33_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6e0584873b33_47 199999, check_6e0584873b33_47 200000, check_6e0584873b33_47 2000000, check_6e0584873b33_47 2000001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第四十八条　违反第十八条第一款、第二款规定，擅自占用城市道路、人行过街天桥以及其他公共场所设摊经营、兜售物品、举办大型活动的，以及超出门窗、外墙进行店外经营、作业或者展示、堆放物品的，责令改正；拒不改正的，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_6e0584873b33_48 := inBand 50000 100000
theorem rule_6e0584873b33_48 (fen : Nat) :
    check_6e0584873b33_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6e0584873b33_48 49999, check_6e0584873b33_48 50000, check_6e0584873b33_48 100000, check_6e0584873b33_48 100001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十一条　违反第二十一条第一项规定，在城市道路上空、住宅楼之间、建筑物或者构筑物的外立面、广场以及其他公共场所擅自设置户外广告的，责令限期拆除，处五百元以上二千元以下的罚款；擅自设置大型户外广告的，责令限期拆除，处一万元以上十万元以下的罚款。
违反第二十一条第二项规定，在城市道路、广场、公园散发经营性广告以及宣传品的，责令改正；拒不改正的，对个人处五十元以上二百元以下的罚款，对组织者处一千元以上五千元以下的罚款。
违反第二十一条第三项规定，在城市建筑物或者构筑物的外立面、公共楼道、电梯轿厢、城市道路、护栏、路牌、电线杆、路灯杆、绿篱等设施以及树木上喷涂、刻画、粘贴小广告的，责令改正；拒不改正的，每处处五十元以上二百元以下的罚款，最高不得超过五千元。
违反第二十一条第四项规定，使用高音喇叭等高噪声的方式从事商业宣传活动的，责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_6e0584873b33_51 := inBand 50000 200000
theorem rule_6e0584873b33_51 (fen : Nat) :
    check_6e0584873b33_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6e0584873b33_51 49999, check_6e0584873b33_51 50000, check_6e0584873b33_51 200000, check_6e0584873b33_51 200001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十二条　违反第二十三条第二款规定，对污损或者图案、文字、灯光显示不全的设施未及时维修、更新、清洗的，或者对存在安全隐患的设施未立即修复、拆除的，责令限期改正；逾期未改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_6e0584873b33_52 := inBand 20000 100000
theorem rule_6e0584873b33_52 (fen : Nat) :
    check_6e0584873b33_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_6e0584873b33_52 19999, check_6e0584873b33_52 20000, check_6e0584873b33_52 100000, check_6e0584873b33_52 100001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十三条　违反第二十四条第一款规定，从事乞讨、卖艺、棋牌娱乐等影响市容活动的，责令改正；拒不改正的，予以警告。
违反第二十四条第二款规定，在城市水域游泳的，予以警告；不听劝阻的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_6e0584873b33_53 := inBand 5000 20000
theorem rule_6e0584873b33_53 (fen : Nat) :
    check_6e0584873b33_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6e0584873b33_53 4999, check_6e0584873b33_53 5000, check_6e0584873b33_53 20000, check_6e0584873b33_53 20001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十四条　违反第二十五条第二款规定，不按照规定开闭夜景照明和路灯照明设施的，或者夜景照明和路灯照明设施损坏、断亮不及时维修、更换的，责令限期改正；逾期不改正的，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_6e0584873b33_54 := inBand 50000 100000
theorem rule_6e0584873b33_54 (fen : Nat) :
    check_6e0584873b33_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6e0584873b33_54 49999, check_6e0584873b33_54 50000, check_6e0584873b33_54 100000, check_6e0584873b33_54 100001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十五条　违反第三十条规定，居民擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧装饰、装修产生的建筑垃圾和废旧家具、电器等大件垃圾的，责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_6e0584873b33_55 := inBand 10000 100000
theorem rule_6e0584873b33_55 (fen : Nat) :
    check_6e0584873b33_55 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_6e0584873b33_55 9999, check_6e0584873b33_55 10000, check_6e0584873b33_55 100000, check_6e0584873b33_55 100001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十六条　违反第三十二条第一款规定，未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，或者封堵、改变专用烟道直接向大气、城市地下管道排放油烟的，责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_6e0584873b33_56 := inBand 500000 5000000
theorem rule_6e0584873b33_56 (fen : Nat) :
    check_6e0584873b33_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6e0584873b33_56 499999, check_6e0584873b33_56 500000, check_6e0584873b33_56 5000000, check_6e0584873b33_56 5000001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十七条　违反第三十三条规定，未采取密封、覆盖等措施，或者未按规定路线行驶的，由市、县（区）人民政府确定的监督管理部门按照职责分工责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_6e0584873b33_57 := inBand 200000 2000000
theorem rule_6e0584873b33_57 (fen : Nat) :
    check_6e0584873b33_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6e0584873b33_57 199999, check_6e0584873b33_57 200000, check_6e0584873b33_57 2000000, check_6e0584873b33_57 2000001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十八条　违反第三十四条规定，对不及时清除垃圾等废弃物的，可以代为清除，所需费用由违法行为人承担，并可处五百元以上五千元以下罚款。不拆除设置的设施的，应当强制拆除。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_6e0584873b33_58 := inBand 50000 500000
theorem rule_6e0584873b33_58 (fen : Nat) :
    check_6e0584873b33_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6e0584873b33_58 49999, check_6e0584873b33_58 50000, check_6e0584873b33_58 500000, check_6e0584873b33_58 500001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十九条　违反第三十七条第三项、第四项、第五项规定，未配置车辆清洗专用水道、排水设施、污水沉淀设施和车辆高压冲洗设备，私自安装排放泥浆、污水管道等设施，未如实记录渣土运输情况、运营台账不齐全的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反第三十七条第一项、第二项、第六项规定，未设置硬质密闭围挡，建设施工现场道路未进行硬化处理、未实行湿法作业、物料堆放未全覆盖，未及时清理垃圾的，责令限期改正，处一万元以上十万元以下的罚款；逾期不改正的，责令停工整治。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6e0584873b33_59 := inBand 100000 500000
theorem rule_6e0584873b33_59 (fen : Nat) :
    check_6e0584873b33_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6e0584873b33_59 99999, check_6e0584873b33_59 100000, check_6e0584873b33_59 500000, check_6e0584873b33_59 500001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文
第二十六条　供电、供水、供热、燃气、通讯单位因抢险需要砍伐、移植树木或者挖掘、占用绿地的，抢险单位可以先行处理，但应当在险情发生后三日内向城市绿化主管部门补办有关手续。险情排除后，由抢险单位负责及时恢复绿地原状；抢险单位不恢复的，由城市绿化主管部门代为恢复，费用由抢险单位负担。
日数余量 · 「三日内」
-/
def check_7b62e7946981_26 := remaining .day 3
theorem rule_7b62e7946981_26 (used : Nat) :
    (∃ r : Int, check_7b62e7946981_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7b62e7946981_26 .day 2, check_7b62e7946981_26 .day 3, check_7b62e7946981_26 .day 4, check_7b62e7946981_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文
第二十七条　禁止下列损坏城市绿化及其设施的行为：
（一）穿行绿篱，擅自采摘花果枝叶；
（二）在草坪内停放车辆、露营、放牧等毁损草坪；
（三）损坏喷灌、护栏等绿化设施；
（四）依树搭建或者在树木及绿化设施上拴挂、钉钉、刻划；
（五）擅自折断花木、剥取树皮；
（六）向树穴、树池内倾倒热水、酸液、机油等妨害树木正常生长的物质或者硬化树穴、树池；
（七）在绿地内取土、焚烧物品；
（八）在绿地和道路两侧绿化带内种植蔬菜及其他农作物；
（九）在花坛、绿地内堆放物品、倾倒垃圾；
（十）在绿地内违法建设建筑物和构筑物；
（十一）违反规划在绿地内设置营业摊点；
（十二）其他损坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_7b62e7946981_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_7b62e7946981_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_7b62e7946981_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_7b62e7946981_27, and_assoc]
example : (check_7b62e7946981_27 false false false false false false false false false false false false, check_7b62e7946981_27 false false false false false false false false false false false true, check_7b62e7946981_27 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文
第三十七条　违反本条例第二十条规定，未进行绿化、铺装或者遮盖的，责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7b62e7946981_37 := inBand 1000000 10000000
theorem rule_7b62e7946981_37 (fen : Nat) :
    check_7b62e7946981_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7b62e7946981_37 999999, check_7b62e7946981_37 1000000, check_7b62e7946981_37 10000000, check_7b62e7946981_37 10000001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文
第四十一条　违反本条例第二十七条规定的，责令停止侵害、限期改正或者恢复原状，并按照下列规定予以处罚：
（一）违反第一、二、三、四项规定的，处五十元以上二百元以下罚款；
（二）违反第五、六项规定的，每株处五百元以上一千元以下罚款；
（三）违反第七项、第八项规定，在绿地内取土，在绿地和道路两侧绿化带内种植蔬菜及其他农作物的，处一百元以上五百元以下罚款；
（四）违反第九项规定的，处一百元以上一千元以下罚款；
（五）违反第十项规定的，处一千元以上五千元以下罚款；
（六）违反第十一项规定的，予以警告，并处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7b62e7946981_41 := inBand 5000 20000
theorem rule_7b62e7946981_41 (fen : Nat) :
    check_7b62e7946981_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7b62e7946981_41 4999, check_7b62e7946981_41 5000, check_7b62e7946981_41 20000, check_7b62e7946981_41 20001) =
    (false, true, true, false) := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文
第三十七条　违反本条例第十九条第一款规定的，由市、县（区）城市管理综合执法部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治；作出处罚决定的部门可以依法按日连续处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_814908832c88_37 := inBand 2000000 10000000
theorem rule_814908832c88_37 (fen : Nat) :
    check_814908832c88_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_814908832c88_37 1999999, check_814908832c88_37 2000000, check_814908832c88_37 10000000, check_814908832c88_37 10000001) =
    (false, true, true, false) := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文
第四十一条　生态环境主管部门和其他承担大气环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管部门或者监察机关责令改正，依法给予处分：
（一）不履行或者不正确履行网格化监管职责的；
（二）承担大气环境监督管理职责的部门没有将大气污染防治相关信息录入公共信息共享平台的；
（三）在职责范围内对大气污染事件处置不力导致严重后果的；
（四）篡改、伪造或者指使篡改、伪造监测数据的；
（五）对环境违法行为进行包庇的；
（六）截留、挪用大气污染防治专项资金的；
（七）对举报不及时查处或者泄露举报人相关信息的；
（八）应当移送公安机关立案侦查的大气污染案件不移送的；
（九）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「生态环境主管部门和其他承担大气环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管部门或者监察机关责令改正，依法给予处分：」
-/
def check_814908832c88_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_814908832c88_41 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_814908832c88_41 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_814908832c88_41, and_assoc]
example : (check_814908832c88_41 false false false false false false false false false, check_814908832c88_41 false false false false false false false false true, check_814908832c88_41 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文
第十一条　禁止在居民住宅区内实施下列行为：
（一）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓或者占用防火间距；
（二）占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（三）损坏建筑内楼梯间电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物等影响消防安全；
（四）在公共走道、楼梯间、门厅内存放电动车，或者为电动车充电；
（五）携带电动车或者电动车电池进入电梯轿厢；
（六）私拉乱接电线为电动车充电；
（七）生产、储存、经营易燃易爆危险物品；
（八）擅自改变楼梯间、楼梯（电梯）前室等共用区域使用性质；
（九）擅自改变住宅用途，用于餐饮、歌舞娱乐、校外培训或者生产、加工、储存等经营活动；
（十）其他影响居民住宅区消防安全的行为。
禁止行为 · 「禁止在居民住宅区内实施下列行为：」
-/
def check_3a3abd587f2f_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_3a3abd587f2f_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_3a3abd587f2f_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_3a3abd587f2f_11, and_assoc]
example : (check_3a3abd587f2f_11 false false false false false false false false false false, check_3a3abd587f2f_11 false false false false false false false false false true, check_3a3abd587f2f_11 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文
第十八条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_3a3abd587f2f_18 := reached 20240101
theorem rule_3a3abd587f2f_18 (d : Nat) (h : check_3a3abd587f2f_18 d) (later : Nat) (le : d ≤ later) :
    check_3a3abd587f2f_18 later := reached_later h le
example : ¬ check_3a3abd587f2f_18 20231231 ∧ check_3a3abd587f2f_18 20240101 := by
  unfold check_3a3abd587f2f_18 reached
  decide

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文
第十七条　在重点保护名录山体范围内，禁止从事下列行为：
（一）采石、采矿、挖砂、取土；
（二）新建、扩建公墓；
（三）新建风力发电项目；
（四）新建、改建或者扩建宾馆、招待所、培训中心、疗养院、商品住宅以及与山体保护无关的其他建筑；
（五）建设工业固体废物和危险废物集中贮存、处置的设施、场所和生活垃圾填埋场；
（六）倾倒、堆放生活垃圾或者建筑垃圾；
（七）倾倒、堆放、填埋废石、矿渣等固体废物和危险废物；
（八）毁林开垦、滥伐林木；
（九）其他破坏山体的行为。
禁止行为 · 「在重点保护名录山体范围内，禁止从事下列行为：」
-/
def check_5feb71f4ca71_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5feb71f4ca71_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5feb71f4ca71_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5feb71f4ca71_17, and_assoc]
example : (check_5feb71f4ca71_17 false false false false false false false false false, check_5feb71f4ca71_17 false false false false false false false false true, check_5feb71f4ca71_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文
第四十八条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_6bfc63f50cca_48 := reached 20210301
theorem rule_6bfc63f50cca_48 (d : Nat) (h : check_6bfc63f50cca_48 d) (later : Nat) (le : d ≤ later) :
    check_6bfc63f50cca_48 later := reached_later h le
example : ¬ check_6bfc63f50cca_48 20210228 ∧ check_6bfc63f50cca_48 20210301 := by
  unfold check_6bfc63f50cca_48 reached
  decide

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文
第二十四条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_106b3a7d4343_24 := reached 20220801
theorem rule_106b3a7d4343_24 (d : Nat) (h : check_106b3a7d4343_24 d) (later : Nat) (le : d ≤ later) :
    check_106b3a7d4343_24 later := reached_later h le
example : ¬ check_106b3a7d4343_24 20220731 ∧ check_106b3a7d4343_24 20220801 := by
  unfold check_106b3a7d4343_24 reached
  decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第二十四条　燃气用户及相关单位和个人不得有下列行为：
（一）初装、改装管道燃气自行开通点火的；
（二）违反安全用气规定将安装有燃气设施的场所改为卧室、浴室的；
（三）在使用燃气具的场所使用煤炉、炭炉、沼气炉等产生明火的燃烧设备或者存放易燃易爆物品的；
（四）在同一房间同时使用两种以上气源的；
（五）将管道燃气设施砌入墙体或者采取可能影响管道燃气设施安全的其他方式遮盖、隐蔽管道燃气设施的；
（六）加热、摔砸、倒卧、曝晒气瓶或者改换气瓶检验标志、权属标志、钢印、漆色的；
（七）使用明火检查泄漏的；
（八）软管有接口、穿墙过屋或者长度超过二米使用燃气的；
（九）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_7a125f218c58_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7a125f218c58_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7a125f218c58_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7a125f218c58_24, and_assoc]
example : (check_7a125f218c58_24 false false false false false false false false false, check_7a125f218c58_24 false false false false false false false false true, check_7a125f218c58_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第三十六条　燃气经营者组织抢险、抢修时，可以先行采取必要的应急处置措施，有关单位和个人应当予以配合。需要履行审批手续的，应当在险情发生后三日内向有关主管部门补办手续。
日数余量 · 「三日内」
-/
def check_7a125f218c58_36 := remaining .day 3
theorem rule_7a125f218c58_36 (used : Nat) :
    (∃ r : Int, check_7a125f218c58_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7a125f218c58_36 .day 2, check_7a125f218c58_36 .day 3, check_7a125f218c58_36 .day 4, check_7a125f218c58_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第四十一条　违反本条例第三十二条第二款规定的，由燃气主管部门或者其他负有监督管理职责的部门责令限期改正，恢复原状或者采取其他补救措施，对单位处五千元以上五万元以下罚款，对个人处二百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7a125f218c58_41 := inBand 500000 5000000
theorem rule_7a125f218c58_41 (fen : Nat) :
    check_7a125f218c58_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7a125f218c58_41 499999, check_7a125f218c58_41 500000, check_7a125f218c58_41 5000000, check_7a125f218c58_41 5000001) =
    (false, true, true, false) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第十九条　电梯维护保养单位发现使用单位有下列情形之一的，应当书面告知电梯使用单位，配合电梯使用单位采取有效措施，并及时向当地市场监督管理部门报告：
（一）使用未依法办理使用登记的电梯；
（二）使用未经检验、检测或者检验、检测不合格的电梯；
（三）使用存在严重事故隐患或者报停的电梯；
（四）违法进行电梯改造、修理、维护保养；
（五）其他危及电梯使用安全的情形。
任一情形 · 「电梯维护保养单位发现使用单位有下列情形之一的，应当书面告知电梯使用单位，配合电梯使用单位采取有效措施，并及时向当地市场监督管理部门报告：」
-/
def check_a070b3695fb3_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a070b3695fb3_19 (x1 x2 x3 x4 x5 : Bool) :
    check_a070b3695fb3_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a070b3695fb3_19, and_assoc]
example : (check_a070b3695fb3_19 false false false false false, check_a070b3695fb3_19 false false false false true, check_a070b3695fb3_19 true false false false false) =
    (false, true, true) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第二十四条　市场监督管理部门应当依托电梯信息监管平台，实现电梯信息查询、故障报警、维护保养信息查询、应急救援、投诉举报等智慧监管。
电梯生产、使用、维护保养单位以及检验、检测机构应当及时向信息监管平台上传相关信息，并保证数据真实、完整。
电梯维护保养单位信息发生变更的，新维护保养单位应当当日在电梯信息监管平台更新相关信息，并在三个工作日内书面告知县、区市场监督管理部门。
工作日数余量 · 「三个工作日内」
-/
def check_a070b3695fb3_24 := remaining .workday 3
theorem rule_a070b3695fb3_24 (used : Nat) :
    (∃ r : Int, check_a070b3695fb3_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a070b3695fb3_24 .workday 2, check_a070b3695fb3_24 .workday 3, check_a070b3695fb3_24 .workday 4, check_a070b3695fb3_24 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第二十六条　违反本条例第十四条第二款规定，非电梯故障等安全原因，住宅电梯使用单位擅自停用电梯或者限制业主乘用电梯的，由市场监督管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a070b3695fb3_26 := inBand 100000 500000
theorem rule_a070b3695fb3_26 (fen : Nat) :
    check_a070b3695fb3_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a070b3695fb3_26 99999, check_a070b3695fb3_26 100000, check_a070b3695fb3_26 500000, check_a070b3695fb3_26 500001) =
    (false, true, true, false) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第二十七条　违反本条例第十六条第一款规定，电梯维护保养单位未向市场监督管理部门书面告知的，由市场监督管理部门责令限期改正，处五千元以上二万元以下罚款。
违反本条例第十六条第三款规定，电梯维护保养单位变更时未及时将维护保养档案移交使用单位的，由市场监督管理部门责令限期改正，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a070b3695fb3_27 := inBand 500000 2000000
theorem rule_a070b3695fb3_27 (fen : Nat) :
    check_a070b3695fb3_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a070b3695fb3_27 499999, check_a070b3695fb3_27 500000, check_a070b3695fb3_27 2000000, check_a070b3695fb3_27 2000001) =
    (false, true, true, false) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第二十八条　违反本条例第十七条第二款规定，电梯维护保养单位设置或者变相设置技术障碍，影响电梯的正常运行和维护保养的，由市场监督管理部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a070b3695fb3_28 := inBand 1000000 10000000
theorem rule_a070b3695fb3_28 (fen : Nat) :
    check_a070b3695fb3_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a070b3695fb3_28 999999, check_a070b3695fb3_28 1000000, check_a070b3695fb3_28 10000000, check_a070b3695fb3_28 10000001) =
    (false, true, true, false) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第二十九条　违反本条例第十九条规定，电梯维护保养单位未履行向市场监督管理部门报告义务的，由市场监督管理部门责令限期改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_a070b3695fb3_29 := inBand 200000 2000000
theorem rule_a070b3695fb3_29 (fen : Nat) :
    check_a070b3695fb3_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a070b3695fb3_29 199999, check_a070b3695fb3_29 200000, check_a070b3695fb3_29 2000000, check_a070b3695fb3_29 2000001) =
    (false, true, true, false) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第三十条　违反本条例第二十条规定，将国家明令淘汰、不合格或者报废的零部件用于电梯安装、改造、修理、维护保养的，由市场监督管理部门责令停止违法行为，没收违法使用的零部件，处三万元以上三十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_a070b3695fb3_30 := inBand 3000000 30000000
theorem rule_a070b3695fb3_30 (fen : Nat) :
    check_a070b3695fb3_30 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_a070b3695fb3_30 2999999, check_a070b3695fb3_30 3000000, check_a070b3695fb3_30 30000000, check_a070b3695fb3_30 30000001) =
    (false, true, true, false) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第三十四条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_a070b3695fb3_34 := reached 20241001
theorem rule_a070b3695fb3_34 (d : Nat) (h : check_a070b3695fb3_34 d) (later : Nat) (le : d ≤ later) :
    check_a070b3695fb3_34 later := reached_later h le
example : ¬ check_a070b3695fb3_34 20240930 ∧ check_a070b3695fb3_34 20241001 := by
  unfold check_a070b3695fb3_34 reached
  decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第十四条　在饮用水水源准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重的石材加工等建设项目，改建建设项目增加排污量；
（二）采砂、非疏浚性河道内取土；
（三）向水体排放、倾倒工业废渣、城镇垃圾、粪便和其他废弃物；
（四）在河流、排水沟渠、滩地、岸坡堆放化工原料、医疗废弃物、粉煤灰、石末、秸秆和其他农业废弃物；
（五）向水体排放油类、酸碱类污水或者未经消毒处理的医疗废水等有毒有害物质；
（六）在水体中清洗装贮过油类、有毒有害污染物的车辆或者容器；
（七）毁林开垦、破坏植被；
（八）对饮用水水源造成严重污染的其他行为。
禁止行为 · 「在饮用水水源准保护区内禁止下列行为：」
-/
def check_21aab0de83b8_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_21aab0de83b8_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_21aab0de83b8_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_21aab0de83b8_14, and_assoc]
example : (check_21aab0de83b8_14 false false false false false false false false, check_21aab0de83b8_14 false false false false false false false true, check_21aab0de83b8_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第十六条　在饮用水水源一级保护区内，除二级保护区和准保护区规定的禁止行为以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护饮用水水源无关的建设项目；
（二）网箱养殖、旅游、游泳、垂钓、洗涤；
（三）与水库管理和保护饮用水水源无关的船舶通行；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源一级保护区内，除二级保护区和准保护区规定的禁止行为以外，还禁止下列行为：」
-/
def check_21aab0de83b8_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_21aab0de83b8_16 (x1 x2 x3 x4 : Bool) :
    check_21aab0de83b8_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_21aab0de83b8_16, and_assoc]
example : (check_21aab0de83b8_16 false false false false, check_21aab0de83b8_16 false false false true, check_21aab0de83b8_16 true false false false) =
    (false, true, true) := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第十七条　在供水工程设施保护管理范围内禁止下列行为：
（一）爆破、打井、钻探、采砂、取土、打桩等；
（二）擅自布设机泵、虹吸管等设备；
（三）侵占或者损毁供水工程及其附属设施；
（四）擅自开启供水工程的闸门、机泵、取水口以及损毁引水渠覆盖面自行引水、堵水；
（五）其他损毁供水工程设施的行为。
禁止行为 · 「在供水工程设施保护管理范围内禁止下列行为：」
-/
def check_21aab0de83b8_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_21aab0de83b8_17 (x1 x2 x3 x4 x5 : Bool) :
    check_21aab0de83b8_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_21aab0de83b8_17, and_assoc]
example : (check_21aab0de83b8_17 false false false false false, check_21aab0de83b8_17 false false false false true, check_21aab0de83b8_17 true false false false false) =
    (false, true, true) := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第三十一条　违反本条例第十四条第一项规定的，由生态环境主管部门责令停止违法行为，处二十万元以上五十万元以下罚款，并报有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_21aab0de83b8_31 := inBand 20000000 50000000
theorem rule_21aab0de83b8_31 (fen : Nat) :
    check_21aab0de83b8_31 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_21aab0de83b8_31 19999999, check_21aab0de83b8_31 20000000, check_21aab0de83b8_31 50000000, check_21aab0de83b8_31 50000001) =
    (false, true, true, false) := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第三十二条　违反本条例第十五条第一款规定的，由生态环境主管部门责令停止违法行为，并按照下列规定予以处罚：
（一）违反第一项规定，修建墓地的，责令恢复原状；逾期不改正的，处以每个墓穴三千元罚款；
（二）违反第三项规定，露营、野炊的，处一百元以上五百元以下罚款；
（三）违反第四项规定，从事水上餐饮以及其他水上娱乐活动的，处二万元以上十万元以下罚款；
（四）违反第四项、第五项、第六项规定，进行房地产开发、建设畜禽养殖场、矿山开采的，处二十万元以上五十万元以下罚款，并报有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十五条第二款规定，风景区（点）及其游船未按照规定设置生活污水和垃圾收集处理设施的，由生态环境主管部门、海事管理机构依照职责分工责令设置；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_21aab0de83b8_32 := inBand 10000 50000
theorem rule_21aab0de83b8_32 (fen : Nat) :
    check_21aab0de83b8_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_21aab0de83b8_32 9999, check_21aab0de83b8_32 10000, check_21aab0de83b8_32 50000, check_21aab0de83b8_32 50001) =
    (false, true, true, false) := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第三十三条　违反本条例第十六条第二项规定洗涤不听劝阻的，由生态环境主管部门责令停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_21aab0de83b8_33 := inBand 10000 50000
theorem rule_21aab0de83b8_33 (fen : Nat) :
    check_21aab0de83b8_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_21aab0de83b8_33 9999, check_21aab0de83b8_33 10000, check_21aab0de83b8_33 50000, check_21aab0de83b8_33 50001) =
    (false, true, true, false) := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第三十四条　违反本条例第十七条规定的，由城市供水主管部门责令停止违法行为、恢复原状，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_21aab0de83b8_34 := inBand 1000000 5000000
theorem rule_21aab0de83b8_34 (fen : Nat) :
    check_21aab0de83b8_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_21aab0de83b8_34 999999, check_21aab0de83b8_34 1000000, check_21aab0de83b8_34 5000000, check_21aab0de83b8_34 5000001) =
    (false, true, true, false) := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第三十五条　市人民政府和饮用水水源所在地县级人民政府及其有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，由任免机关或者监察机关按照管理权限依法给予行政处分：
（一）未按照规定审批、核准建设项目的；
（二）未按照规定开展饮用水水质监测、水源巡查和综合评估的；
（三）因监督管理失职，导致本辖区饮用水水源水质不达标的；
（四）对饮用水水源保护区内不能确定责任人的污染源，不及时处理的；
（五）对饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即启动应急预案并及时报告的；
（六）不正确履行属地监管职责，对饮用水水源保护区内的违法行为不制止、不报告、不查处，造成严重后果的；
（七）未按照规定实施行政处罚或者违法采取行政强制措施的；
（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市人民政府和饮用水水源所在地县级人民政府及其有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，由任免机关或者监察机关按照管理权限依法给予行政处分：」
-/
def check_21aab0de83b8_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_21aab0de83b8_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_21aab0de83b8_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_21aab0de83b8_35, and_assoc]
example : (check_21aab0de83b8_35 false false false false false false false false, check_21aab0de83b8_35 false false false false false false false true, check_21aab0de83b8_35 true false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
