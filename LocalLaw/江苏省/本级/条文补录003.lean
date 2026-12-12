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

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文
第三十八条　新闻媒体和信息服务单位违反法律和本条例规定，不使用气象主管机构所属的气象台站提供的适时气象信息的，由气象主管机构按照权限责令改正，给予警告，可以并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_4eaed6f18972_38 := inBand 500000 3000000
theorem rule_4eaed6f18972_38 (fen : Nat) :
    check_4eaed6f18972_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_4eaed6f18972_38 499999, check_4eaed6f18972_38 500000, check_4eaed6f18972_38 3000000, check_4eaed6f18972_38 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文
第三十九条　单位或者个人违反本条例第十五条第二款规定，擅自确定并公布灾害性天气气候性质、等级的，由气象主管机构按照权限责令停止违法行为，给予警告；造成不良后果的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_4eaed6f18972_39 := inBand 500000 3000000
theorem rule_4eaed6f18972_39 (fen : Nat) :
    check_4eaed6f18972_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_4eaed6f18972_39 499999, check_4eaed6f18972_39 500000, check_4eaed6f18972_39 3000000, check_4eaed6f18972_39 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文
第四十一条　有下列情形之一的，由气象、住房城乡建设、生态环境、交通运输、水利、民航、通信管理等部门或者单位按照权限责令改正，没收违法所得，并按照下列规定处以罚款：
（一）违反本条例第二十九条规定，应当安装防雷装置而拒不安装的，处以一万元以上三万元以下罚款；
（二）违反本条例第三十一条第二款规定，防雷装置施工图设计文件未经审核或者审核不合格，擅自交付施工；防雷装置未经竣工验收或者竣工验收不合格，经气象主管机构责令限期整改，逾期不整改投入使用的，处以五万元以上十万元以下罚款；
（三）违反本条例第三十二条第一款规定，拒绝进行防雷装置检测，或者检测不合格又拒不整改的，处以一万元以上三万元以下罚款。
任一情形 · 「有下列情形之一的，由气象、住房城乡建设、生态环境、交通运输、水利、民航、通信管理等部门或者单位按照权限责令改正，没收违法所得，并按照下列规定处以罚款：」
-/
def check_4eaed6f18972_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4eaed6f18972_41 (x1 x2 x3 : Bool) :
    check_4eaed6f18972_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4eaed6f18972_41, and_assoc]
example : (check_4eaed6f18972_41 false false false, check_4eaed6f18972_41 false false true, check_4eaed6f18972_41 true false false) =
    (false, true, true) := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文
第三十八条　从事专业搜寻救助和被确定为搜寻救助力量的单位违反本条例规定，有下列情形之一的，由有关部门或者单位对相关责任人依法给予行政处分：
（一）违反第十二条第二款规定，未建立健全应急值班及通信联络制度的；
（二）违反第十三条第二款规定，使用专业搜寻救助的船舶和航空器从事与水上搜寻救助和抢险救灾无关的活动的；
（三）违反第二十七条规定，接到水上搜寻救助指令后，无特殊情况未立即执行指令的；
（四）违反第二十八条第二款规定，不服从水上搜救中心或者现场指挥人员协调和指挥的；
（五）违反第三十二条规定，擅自退出水上搜寻救助行动的；
（六）违反第三十六条规定，未按照规定做好水上搜寻救助相关善后工作的。
任一情形 · 「从事专业搜寻救助和被确定为搜寻救助力量的单位违反本条例规定，有下列情形之一的，由有关部门或者单位对相关责任人依法给予行政处分：」
-/
def check_87c1b1e47fd8_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_87c1b1e47fd8_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_87c1b1e47fd8_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_87c1b1e47fd8_38, and_assoc]
example : (check_87c1b1e47fd8_38 false false false false false false, check_87c1b1e47fd8_38 false false false false false true, check_87c1b1e47fd8_38 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文
第四十五条　本条例自2010年1月1日起施行。
施行日 · 「本条例自2010年1月1日起施行。」
-/
def check_87c1b1e47fd8_45 := reached 20100101
theorem rule_87c1b1e47fd8_45 (d : Nat) (h : check_87c1b1e47fd8_45 d) (later : Nat) (le : d ≤ later) :
    check_87c1b1e47fd8_45 later := reached_later h le
example : ¬ check_87c1b1e47fd8_45 20091231 ∧ check_87c1b1e47fd8_45 20100101 := by
  unfold check_87c1b1e47fd8_45 reached
  decide

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文
第三十五条　违反本条例第二十九条第二款规定，水土保持工程设施的所有权人或者使用权人未保证水土保持设施功能正常发挥的，由水行政主管部门责令限期改正；逾期不改正的，对个人处以一千元以上五千元以下罚款，对单位处以二万元以上十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b711265250c9_35 := inBand 100000 500000
theorem rule_b711265250c9_35 (fen : Nat) :
    check_b711265250c9_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b711265250c9_35 99999, check_b711265250c9_35 100000, check_b711265250c9_35 500000, check_b711265250c9_35 500001) =
    (false, true, true, false) := by decide

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文
第三十六条　县级以上地方人民政府以及有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定发布水土流失调查结果、水土保持监测公告的；
（二）未按照规定划定、公告水土流失重点预防区和重点治理区的；
（三）不依法审批水土保持方案或者办理批准文件的；
（四）违反法定程序审批生产建设项目以及有关建设、开发规划的；
（五）发现违法行为或者对违法行为的举报不予查处或者查处不力的；
（六）拒报、瞒报或者伪造水土保持监测数据的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「县级以上地方人民政府以及有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b711265250c9_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b711265250c9_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b711265250c9_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b711265250c9_36, and_assoc]
example : (check_b711265250c9_36 false false false false false false false, check_b711265250c9_36 false false false false false false true, check_b711265250c9_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第三十三条　禁止下列危害水域治安管理的行为：
（一）采取强行侵占、阻挠等方式，扰乱渔业水域和码头、锚地等水域公共秩序，致使他人生产经营不能正常进行；
（二）阻挠或者拒绝港口管理人员对出入港口的人员、车辆和物品进行查验，扰乱生产经营秩序；
（三）在水域以抛锚停船、设置障碍物或者碰撞他人船舶等方式非法堵塞航道制造事端，影响船舶正常行驶，扰乱水域公共秩序；
（四）采砂作业中实施结伙斗殴等寻衅滋事行为，或者阻碍国家机关工作人员依法查处非法采砂行为；
（五）盗窃、损毁水利防汛工程设施或者水文监测、测量、环境监测等公共设施；
（六）驾驶机动船舶追逐竞驶、醉酒驾驶机动船舶以及实施危害水域公共安全的其他危险驾驶船舶行为；
（七）在游船、客船、渡船上强行拉客，或者以过驳、救助、收取垃圾等为借口强迫他人接受服务；
（八）在船舶上擅自喷涂、安装、使用执法船舶专用的标志图案、警报器或者警灯；
（九）利用船舶和水域相关场所吸毒、赌博、卖淫、嫖娼；
（十）违反水域治安管理的其他行为。
禁止行为 · 「禁止下列危害水域治安管理的行为：」
-/
def check_0ff3dfd51d73_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0ff3dfd51d73_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0ff3dfd51d73_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0ff3dfd51d73_33, and_assoc]
example : (check_0ff3dfd51d73_33 false false false false false false false false false false, check_0ff3dfd51d73_33 false false false false false false false false false true, check_0ff3dfd51d73_33 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第三十六条　违反本条例第十条第一项规定，船舶和渡船未配备应急照明装置、设置紧急疏散指示标志，或者未在醒目位置张贴安全须知的，由公安机关责令限期改正；逾期不改正的，给予警告，可以并处二百元以上二千元以下罚款。
违反本条例第十条第二项、第三项规定，船舶和渡船未配备必要的水上救生人员、设施、器材和医疗救护人员，或者未配备必要的治安保卫人员的，由公安机关责令限期改正，给予警告；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_0ff3dfd51d73_36 := inBand 20000 200000
theorem rule_0ff3dfd51d73_36 (fen : Nat) :
    check_0ff3dfd51d73_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_0ff3dfd51d73_36 19999, check_0ff3dfd51d73_36 20000, check_0ff3dfd51d73_36 200000, check_0ff3dfd51d73_36 200001) =
    (false, true, true, false) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第三十七条　违反本条例第十一条第一项、第二项、第三项规定，水域游览、游乐场所出入口通道未分开设置，未在出入口通道配备应急照明装置，未在醒目位置张贴安全须知，未在危险水域、部位设置安全警示标志和防护设施，未设置广播设施，或者未配备必要的水上救生人员和设施的，由公安机关责令限期改正；逾期不改正的，给予警告，可以并处二百元以上二千元以下罚款。
违反本条例第十一条第四项规定，水域游览、游乐场所未配备必要的治安保卫人员的，由公安机关责令限期改正，给予警告；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_0ff3dfd51d73_37 := inBand 20000 200000
theorem rule_0ff3dfd51d73_37 (fen : Nat) :
    check_0ff3dfd51d73_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_0ff3dfd51d73_37 19999, check_0ff3dfd51d73_37 20000, check_0ff3dfd51d73_37 200000, check_0ff3dfd51d73_37 200001) =
    (false, true, true, false) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第三十八条　违反本条例第十四条第一款规定，公路渡口的经营者未按照规定配备相应的安全检查设备、设施的，由公安机关责令限期改正，给予警告；逾期不改正的，处一千元以上一万元以下罚款。
违反本条例第十四条第二款规定，乡镇渡口的经营者、设置者未在渡船上配备必要的消防设施或者救生设施的，由公安机关责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_0ff3dfd51d73_38 := inBand 100000 1000000
theorem rule_0ff3dfd51d73_38 (fen : Nat) :
    check_0ff3dfd51d73_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0ff3dfd51d73_38 99999, check_0ff3dfd51d73_38 100000, check_0ff3dfd51d73_38 1000000, check_0ff3dfd51d73_38 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第三十九条　违反本条例第十五条规定，港口的经营者未按照规定设置视频监控设备，或者未配备专门人员对出入港口的人员、车辆和物品进行查验的，由公安机关责令限期改正，给予警告；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_0ff3dfd51d73_39 := inBand 200000 1000000
theorem rule_0ff3dfd51d73_39 (fen : Nat) :
    check_0ff3dfd51d73_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0ff3dfd51d73_39 199999, check_0ff3dfd51d73_39 200000, check_0ff3dfd51d73_39 1000000, check_0ff3dfd51d73_39 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第四十一条　违反本条例第三十三条第六项规定，驾驶机动船舶追逐竞驶、醉酒驾驶机动船舶或者实施危害水域公共安全的其他危险驾驶船舶行为的，由公安机关责令停止违法行为，处一千元以上五千元以下罚款。
违反本条例第三十三条第八项规定，在船舶上擅自喷涂、安装、使用执法船舶专用的标志图案、警报器或者警灯的，由公安机关责令改正，收缴警报器、警灯，并处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0ff3dfd51d73_41 := inBand 100000 500000
theorem rule_0ff3dfd51d73_41 (fen : Nat) :
    check_0ff3dfd51d73_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0ff3dfd51d73_41 99999, check_0ff3dfd51d73_41 100000, check_0ff3dfd51d73_41 500000, check_0ff3dfd51d73_41 500001) =
    (false, true, true, false) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文
第十七条　已注册登记的水库有下列情形之一的，水库管理单位应当在三个月内向水行政主管部门办理变更登记：
（一）完成扩建、改建的；
（二）经批准升高等别或者降低等别的；
（三）隶属关系发生变化的。
任一情形 · 「已注册登记的水库有下列情形之一的，水库管理单位应当在三个月内向水行政主管部门办理变更登记：」
-/
def check_d62f180aa3a4_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d62f180aa3a4_17 (x1 x2 x3 : Bool) :
    check_d62f180aa3a4_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d62f180aa3a4_17, and_assoc]
example : (check_d62f180aa3a4_17 false false false, check_d62f180aa3a4_17 false false true, check_d62f180aa3a4_17 true false false) =
    (false, true, true) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文
第十八条　水库大坝实行定期安全鉴定制度。有下列情形之一的，应当对水库大坝进行安全鉴定：
（一）新建以及除险加固水库正式蓄水前；
（二）正常运行的水库，距前次安全鉴定大中型水库已达六年、小型水库已达八年；
（三）水库扩建、改建立项前；
（四）水库遭遇特大洪水、强烈地震等破坏性自然灾害，或者发生重大工程事故以及其他危及大坝安全的事件后三个月内。
任一情形 · 「有下列情形之一的，应当对水库大坝进行安全鉴定：」
-/
def check_d62f180aa3a4_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d62f180aa3a4_18 (x1 x2 x3 x4 : Bool) :
    check_d62f180aa3a4_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d62f180aa3a4_18, and_assoc]
example : (check_d62f180aa3a4_18 false false false false, check_d62f180aa3a4_18 false false false true, check_d62f180aa3a4_18 true false false false) =
    (false, true, true) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文
第四十二条　县级以上地方人民政府及其有关部门、水库主管单位及其管理单位有下列行为之一的，由有权机关对其直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反规划批准建设水库的；
（二）在水库管理范围和集水区域内违法批准建设工程项目以及从事有关活动的；
（三）对影响水库汇水量、水质和水库安全运行等违法行为不予查处或者查处不力的；
（四）不履行安全运行管理责任，造成重大安全责任事故的；
（五）不按照规定对水库注册登记、变更登记、安全鉴定的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「县级以上地方人民政府及其有关部门、水库主管单位及其管理单位有下列行为之一的，由有权机关对其直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d62f180aa3a4_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d62f180aa3a4_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d62f180aa3a4_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d62f180aa3a4_42, and_assoc]
example : (check_d62f180aa3a4_42 false false false false false false, check_d62f180aa3a4_42 false false false false false true, check_d62f180aa3a4_42 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文
第三十四条　违反本条例规定，从事本条例第三十条所列活动的，由水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并可以按照下列规定处以罚款：
（一）种植高秆作物，停靠船只，或者设置网箱、鱼罾、鱼簖等阻水障碍物的，处以二百元以上一千元以下罚款；
（二）修建建筑物、构筑物，设置坝埂，或者堆放砂石、煤炭等物料的，处以五千元以上一万元以下罚款；
（三）取土、挖砂、采石、爆破和倾倒废弃物的，处以二千元以上五千元以下罚款；
（四）在监测断面取水、排污或者在过河设备、气象观测场、监测断面的上空架设线路的，处以二千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ea3356327426_34 := inBand 20000 100000
theorem rule_ea3356327426_34 (fen : Nat) :
    check_ea3356327426_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ea3356327426_34 19999, check_ea3356327426_34 20000, check_ea3356327426_34 100000, check_ea3356327426_34 100001) =
    (false, true, true, false) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文
第七十八条　违反本条例第三十七条第二款规定，未按照规定对医疗卫生机构、传染病疫情防控期间集中医学观察点产生的污水、传染病病人或者疑似传染病病人的排泄物进行严格消毒，由卫生健康主管部门或者生态环境主管部门按照各自的职责责令限期改正，给予警告，并处五千元以上一万元以下罚款；逾期不改正的，处一万元以上三万元以下罚款；造成传染病传播或者环境污染事故的，由原发证部门暂扣或者吊销执业许可证件或者经营许可证件；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_68c7c935e7ba_78 := inBand 500000 1000000
theorem rule_68c7c935e7ba_78 (fen : Nat) :
    check_68c7c935e7ba_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_68c7c935e7ba_78 499999, check_68c7c935e7ba_78 500000, check_68c7c935e7ba_78 1000000, check_68c7c935e7ba_78 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文
第七十九条　违反本条例第四十一条第四款规定，农业投入品使用者不及时清理、回收废旧农用薄膜或者随意弃置农药、肥料等农业投入品的包装废弃物的，由农业农村主管部门责令限期回收，处一万元以上十万元以下罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_68c7c935e7ba_79 := inBand 1000000 10000000
theorem rule_68c7c935e7ba_79 (fen : Nat) :
    check_68c7c935e7ba_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_68c7c935e7ba_79 999999, check_68c7c935e7ba_79 1000000, check_68c7c935e7ba_79 10000000, check_68c7c935e7ba_79 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文
第八十条　违反本条例第五十九条第二款规定，损毁或者擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施的，由生态环境或者城乡供水主管部门责令改正，可以处二百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_68c7c935e7ba_80 := inBand 20000 200000
theorem rule_68c7c935e7ba_80 (fen : Nat) :
    check_68c7c935e7ba_80 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_68c7c935e7ba_80 19999, check_68c7c935e7ba_80 20000, check_68c7c935e7ba_80 200000, check_68c7c935e7ba_80 200001) =
    (false, true, true, false) := by decide

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文
第四十七条　违反本条例第三十八条规定，未安装取水计量设施的，责令限期安装，并按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处五千元以上二万元以下的罚款；情节严重的，吊销取水许可证。
安装的取水计量设施不合格或者运行不正常的，责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，可以处一千元以上一万元以下的罚款；情节严重的，吊销取水许可证。
擅自拆除取水计量设施的，按照本条第一款的规定予以处罚。
擅自更换取水计量设施的，按照本条第二款的规定予以处罚。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_2ec49ccdef84_47 := inBand 500000 2000000
theorem rule_2ec49ccdef84_47 (fen : Nat) :
    check_2ec49ccdef84_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2ec49ccdef84_47 499999, check_2ec49ccdef84_47 500000, check_2ec49ccdef84_47 2000000, check_2ec49ccdef84_47 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文
第四十八条　违反本条例第三十九条第一款规定，未经批准擅自扩大取水的，责令停止违法行为，处二千元以上二万元以下的罚款；情节严重的，吊销取水许可证。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_2ec49ccdef84_48 := inBand 200000 2000000
theorem rule_2ec49ccdef84_48 (fen : Nat) :
    check_2ec49ccdef84_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2ec49ccdef84_48 199999, check_2ec49ccdef84_48 200000, check_2ec49ccdef84_48 2000000, check_2ec49ccdef84_48 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第二十九条　禁止下列危害航道通航安全的行为：
（一）在航道内设置渔具，种植水生植物，或者围河养殖；
（二）在航道内非法设置拦河设施；
（三）向航道和航道保护范围内倾倒砂石、泥土、垃圾以及其他废弃物；
（四）危害、损坏航标、标志标牌和整治建筑物等航道设施；
（五）在航标周围二十米范围内设置非交通、水利标志标牌；
（六）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油（气）、船舶维修、捕鱼等影响通航建筑物正常运行的活动；
（七）在引航道内设置码头、装卸设施、加油（气）站和履行公共管理事务以外的趸船；
（八）法律、法规规定的危害航道通航安全的其他行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_cea0c0e1bcaa_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_cea0c0e1bcaa_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_cea0c0e1bcaa_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_cea0c0e1bcaa_29, and_assoc]
example : (check_cea0c0e1bcaa_29 false false false false false false false false, check_cea0c0e1bcaa_29 false false false false false false false true, check_cea0c0e1bcaa_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第三十条　船舶过闸应当遵守有关过闸船舶管理规定，服从调度指挥，办理过闸登记手续，如实申报船舶实际吃水深度和货种，按照规定缴纳船舶过闸费。
船舶过闸时，禁止下列行为：
（一）未经登记、调度强行进闸，或者冒名登记过闸；
（二）装运危险品的船舶不按照指定水域停靠；
（三）进出船闸时抢档、超越其他船舶；
（四）进出闸室时抛锚、拖锚；
（五）擅自在闸室、闸口或者引航道内滞留；
（六）不在指定的靠船墩或者闸室档位停靠。
禁止行为 · 「船舶过闸时，禁止下列行为：」
-/
def check_cea0c0e1bcaa_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cea0c0e1bcaa_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cea0c0e1bcaa_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cea0c0e1bcaa_30, and_assoc]
example : (check_cea0c0e1bcaa_30 false false false false false false, check_cea0c0e1bcaa_30 false false false false false true, check_cea0c0e1bcaa_30 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第三十一条　有下列情形之一的船舶不得通过船闸：
（一）动力、舵机操纵设备等发生故障，或者船体损坏漏水影响航行安全的；
（二）不具有夜航能力夜间过闸的；
（三）船舶尺度、吃水深度超过船闸公示最大实际通过能力的。
任一情形 · 「有下列情形之一的船舶不得通过船闸：」
-/
def check_cea0c0e1bcaa_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cea0c0e1bcaa_31 (x1 x2 x3 : Bool) :
    check_cea0c0e1bcaa_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cea0c0e1bcaa_31, and_assoc]
example : (check_cea0c0e1bcaa_31 false false false, check_cea0c0e1bcaa_31 false false true, check_cea0c0e1bcaa_31 true false false) =
    (false, true, true) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第四十条　船舶航行应当满足航道的船舶安全通航尺度要求。航道的船舶安全通航尺度，干线航道由省交通运输主管部门发布，支线航道由所在地设区的市交通运输主管部门发布。
设区的市、县（市、区）交通运输综合执法机构应当根据辖区水路交通的具体情况，按照国家有关规定设置内河交通安全标志。
遇有下列情形之一的，设区的市、县（市、区）交通运输综合执法机构可以采取限制或者限时通航、单向通航、封航等交通管制措施，并发布航行通告、航行警告：
（一）恶劣天气、异常水情、自然灾害；
（二）影响通航安全的水上水下活动；
（三）影响航行的内河交通事故；
（四）对航行安全影响较大的其他情形。
任一情形 · 「遇有下列情形之一的，设区的市、县（市、区）交通运输综合执法机构可以采取限制或者限时通航、单向通航、封航等交通管制措施，并发布航行通告、航行警告：」
-/
def check_cea0c0e1bcaa_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cea0c0e1bcaa_40 (x1 x2 x3 x4 : Bool) :
    check_cea0c0e1bcaa_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cea0c0e1bcaa_40, and_assoc]
example : (check_cea0c0e1bcaa_40 false false false false, check_cea0c0e1bcaa_40 false false false true, check_cea0c0e1bcaa_40 true false false false) =
    (false, true, true) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第四十九条　禁止下列影响内河交通安全的行为：
（一）船舶超载运输；
（二）船舶超过核定的航区航行；
（三）船舶擅自超过船舶安全通航尺度航行；
（四）船舶航行时，船员不适任或者不满足最低配员标准；
（五）非载客船舶载运旅客；
（六）载运旅客的客船、渡船，同时装运危险货物航行；
（七）在引航道内擅自打捞沉船、沉物；
（八）在引航道内从事水上货物交易；
（九）法律、法规规定的影响内河交通安全的其他行为。
禁止行为 · 「禁止下列影响内河交通安全的行为：」
-/
def check_cea0c0e1bcaa_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_cea0c0e1bcaa_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cea0c0e1bcaa_49 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_cea0c0e1bcaa_49, and_assoc]
example : (check_cea0c0e1bcaa_49 false false false false false false false false false, check_cea0c0e1bcaa_49 false false false false false false false false true, check_cea0c0e1bcaa_49 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第五十一条　船舶发生交通事故的，应当及时报告所在地交通运输综合执法机构；可能造成水体污染的，还应当报告所在地生态环境部门。
交通运输综合执法机构应当在内河交通事故调查、取证结束后三十日内，依据调查事实和证据作出调查结论，作为处理内河交通事故的证据。调查结论应当书面告知内河交通事故当事人。
日数余量 · 「三十日内」
-/
def check_cea0c0e1bcaa_51 := remaining .day 30
theorem rule_cea0c0e1bcaa_51 (used : Nat) :
    (∃ r : Int, check_cea0c0e1bcaa_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cea0c0e1bcaa_51 .day 29, check_cea0c0e1bcaa_51 .day 30, check_cea0c0e1bcaa_51 .day 31, check_cea0c0e1bcaa_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第六十八条　违反本条例有关规定，按照下列规定予以处罚：
（一）违反本条例第十七条规定，未经依法批准建设港口设施使用港口岸线的，责令限期改正；逾期未改正的，申请人民法院强制拆除违法建设的设施，可以处以一万元以上五万元以下罚款。
（二）违反本条例第十八条规定，未经依法批准建设临时港口设施使用港口岸线，临时使用港口岸线建设永久性设施，或者临时使用港口岸线期满后未恢复岸线原貌的，责令限期改正或者限期拆除；逾期未改正或者未拆除的，可以处以五千元以上三万元以下罚款。
（三）违反本条例第十九条第三款规定，未按照要求疏浚、清障的，责令限期改正；逾期未改正的，可以代为疏浚、清障，费用由责任人承担，并处以二千元以上一万元以下罚款。
（四）违反本条例第二十一条第一款规定，未按照技术标准设置或者维护专设标志的，责令限期改正，处以二千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款。
（五）违反本条例第二十八条第二款规定，施工单位未及时清除影响航道通航条件的残留物的，责令限期清除，处以五千元以上二万元以下罚款；逾期未清除的，处以三万元以上二十万元以下罚款，并依法代为清除，费用由责任人承担。
（六）违反本条例第二十九条规定，危害航道通航安全的，责令限期改正，对单位处以五千元以上五万元以下罚款，对个人处以五百元以上二千元以下罚款。
（七）违反本条例第四十二条第二款规定，未安装或者未正常使用船舶身份自动识别导助航设备的，责令限期改正；逾期未改正的，处以二千元以上一万元以下罚款。
（八）违反本条例第四十九条第三项规定，船舶擅自超过船舶安全通航尺度航行的，责令限期改正，处以五千元以上三万元以下罚款；情节严重的，责令停航，并可以对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月的处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cea0c0e1bcaa_68 := inBand 500000 2000000
theorem rule_cea0c0e1bcaa_68 (fen : Nat) :
    check_cea0c0e1bcaa_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cea0c0e1bcaa_68 499999, check_cea0c0e1bcaa_68 500000, check_cea0c0e1bcaa_68 2000000, check_cea0c0e1bcaa_68 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第六十九条　违反本条例第三十条第二款规定，有下列情形之一的，责令限期改正，对水路运输经营人处以五千元以上三万元以下罚款，对责任船员处以二百元以上一千元以下罚款：
（一）未经登记、调度强行进闸或者冒名登记过闸的；
（二）装运危险品的船舶不按照指定水域停靠的；
（三）进出船闸时抢档、超越其他船舶的；
（四）进出闸室时抛锚、拖锚的；
（五）擅自在闸室、闸口或者引航道内滞留的；
（六）不在指定的靠船墩或者闸室档位停靠的。
任一情形 · 「违反本条例第三十条第二款规定，有下列情形之一的，责令限期改正，对水路运输经营人处以五千元以上三万元以下罚款，对责任船员处以二百元以上一千元以下罚款：」
-/
def check_cea0c0e1bcaa_69 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cea0c0e1bcaa_69 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cea0c0e1bcaa_69 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cea0c0e1bcaa_69, and_assoc]
example : (check_cea0c0e1bcaa_69 false false false false false false, check_cea0c0e1bcaa_69 false false false false false true, check_cea0c0e1bcaa_69 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第四十八条　违反本条例第二十六条第一款规定，填堵或者覆盖河道的，由水行政主管部门责令停止违法行为，限期恢复原状，处五万元以上五十万元以下罚款；逾期未恢复原状的，代为恢复原状，所需费用由违法者承担；构成犯罪的，依法追究刑事责任。
违反本条例第二十六条第二款规定，擅自填堵原有河道的沟叉、贮水湖塘洼淀、废除原有防洪围堤，或者虽经批准但未按照等效等量原则进行补偿的，由城市人民政府责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期未恢复原状或者采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_8acff79b0580_48 := inBand 5000000 50000000
theorem rule_8acff79b0580_48 (fen : Nat) :
    check_8acff79b0580_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8acff79b0580_48 4999999, check_8acff79b0580_48 5000000, check_8acff79b0580_48 50000000, check_8acff79b0580_48 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第四十九条　违反本条例第二十七条第五项规定，在堤防或者护堤地建房的，由水行政主管部门责令停止违法行为，限期改正，处二万元以上十万元以下罚款。
违反本条例第二十七条第五项规定，在堤防或者护堤地垦种、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动的，由水行政主管部门责令停止违法行为，限期改正或者采取其他补救措施，处一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_8acff79b0580_49 := inBand 2000000 10000000
theorem rule_8acff79b0580_49 (fen : Nat) :
    check_8acff79b0580_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8acff79b0580_49 1999999, check_8acff79b0580_49 2000000, check_8acff79b0580_49 10000000, check_8acff79b0580_49 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第五十条　违反本条例第二十八条第一款规定，在涵、闸、泵站、水电站安全警戒区内捕（钓）鱼的，由水行政主管部门责令停止违法行为，可以处二百元以上一千元以下罚款；从事渔业养殖或者停泊船舶、建设水上设施的，由水行政主管部门责令停止违法行为，限期拆除有关设施，可以处一千元以上一万元以下罚款。
违反本条例第二十八条第二款规定，设置鱼罾、鱼簖等捕鱼设施，影响行洪、排涝、输水的，由水行政主管部门责令停止违法行为，限期拆除；逾期不拆除的，依法强制拆除，可以处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8acff79b0580_50 := inBand 100000 1000000
theorem rule_8acff79b0580_50 (fen : Nat) :
    check_8acff79b0580_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8acff79b0580_50 99999, check_8acff79b0580_50 100000, check_8acff79b0580_50 1000000, check_8acff79b0580_50 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第五十一条　违反本条例第三十一条第二款规定，未建设等效替代水域工程，或者违反本条例第三十二条第一款规定，未按照防汛指挥机构的紧急处理决定处置施工围堰、临时阻水设施，或者施工结束后未及时清理现场、清除施工围堰等设施的，由水行政主管部门责令限期改正，处一万元以上十万元以下罚款；逾期不改正的，由水行政主管部门代为实施，所需费用由违法单位和个人承担。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8acff79b0580_51 := inBand 1000000 10000000
theorem rule_8acff79b0580_51 (fen : Nat) :
    check_8acff79b0580_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8acff79b0580_51 999999, check_8acff79b0580_51 1000000, check_8acff79b0580_51 10000000, check_8acff79b0580_51 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第五十二条　违反本条例第三十四条规定，阻断防汛通道的，由水行政主管部门责令限期改正；逾期不改正的，由水行政主管部门代为实施，所需费用由违法单位和个人承担，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8acff79b0580_52 := inBand 1000000 5000000
theorem rule_8acff79b0580_52 (fen : Nat) :
    check_8acff79b0580_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8acff79b0580_52 999999, check_8acff79b0580_52 1000000, check_8acff79b0580_52 5000000, check_8acff79b0580_52 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第五十三条　有下列行为之一的，由水行政主管部门责令停止违法行为，限期改正或者采取其他补救措施，可以给予警告，处一万元以上五万元以下罚款，没收违法所得；构成犯罪的，依法追究刑事责任：
（一）违反本条例第三十五条第一项规定，未经批准或者未按照批准的要求，在河道管理范围内爆破、钻探、挖筑、取土；
（二）违反本条例第三十五条第二项规定，未经批准在河道滩地存放物料或者进行生产经营活动；
（三）违反本条例第三十五条第三项规定，未经批准在河道滩地开采地下资源、进行考古发掘。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8acff79b0580_53 := inBand 1000000 5000000
theorem rule_8acff79b0580_53 (fen : Nat) :
    check_8acff79b0580_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8acff79b0580_53 999999, check_8acff79b0580_53 1000000, check_8acff79b0580_53 5000000, check_8acff79b0580_53 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第五十四条　违反本条例规定，未经许可，或者使用伪造、涂改、买卖、出租、出借或者以其他方式转让的河道采砂许可证采砂的，由水行政主管部门责令停止违法行为，扣押其采砂船舶、机具或者其中的主要采砂设备等工具，可以处五万元以上二十万元以下罚款，没收违法所得；情节严重，或者在禁采区、禁采期采砂的，处二十万元以上五十万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第四十四条规定，未按照河道采砂许可证规定的要求进行采砂作业的，由水行政主管部门责令停止违法行为，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，吊销河道采砂许可证。
运砂船舶、筛砂船舶在河道采砂地点装运和协助非法采砂船舶偷采砂石的，属于与非法采砂船舶共同实施非法采砂行为，按照本条第一款规定处理。
发生在长江流域范围的非法采砂行为，依照《中华人民共和国长江保护法》的有关规定予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_8acff79b0580_54 := inBand 5000000 20000000
theorem rule_8acff79b0580_54 (fen : Nat) :
    check_8acff79b0580_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8acff79b0580_54 4999999, check_8acff79b0580_54 5000000, check_8acff79b0580_54 20000000, check_8acff79b0580_54 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第五十五条　违反本条例第四十五条第一款规定，采砂船舶、机具在禁采区内滞留，或者未取得河道采砂许可证在可采区内滞留的，由水行政主管部门责令驶离；拒不驶离的，予以扣押，拖离至指定地点，可以处三万元以上十万元以下罚款。
违反本条例第四十五条第二款规定，采砂船舶、机具在禁采期内未在指定地点停泊、停放，或者无正当理由擅自离开指定地点的，由水行政主管部门处一万元以上三万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_8acff79b0580_55 := inBand 3000000 10000000
theorem rule_8acff79b0580_55 (fen : Nat) :
    check_8acff79b0580_55 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_8acff79b0580_55 2999999, check_8acff79b0580_55 3000000, check_8acff79b0580_55 10000000, check_8acff79b0580_55 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文
第二十条　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：
（一）英雄烈士近亲属为了维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人以及刑事案件的未成年被害人主张相关权益；
（五）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：」
-/
def check_32614bfcebe5_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_32614bfcebe5_20 (x1 x2 x3 x4 x5 : Bool) :
    check_32614bfcebe5_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_32614bfcebe5_20, and_assoc]
example : (check_32614bfcebe5_20 false false false false false, check_32614bfcebe5_20 false false false false true, check_32614bfcebe5_20 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文
第三十条　法律援助机构负责审查法律援助申请的工作人员中有下列情形之一的，应当回避：
（一）是申请事项的当事人或者当事人的近亲属；
（二）本人或者其近亲属与申请事项有利害关系；
（三）与申请人或者申请事项有其他关系，可能影响公正办理法律援助事项。
任一情形 · 「法律援助机构负责审查法律援助申请的工作人员中有下列情形之一的，应当回避：」
-/
def check_32614bfcebe5_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_32614bfcebe5_30 (x1 x2 x3 : Bool) :
    check_32614bfcebe5_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_32614bfcebe5_30, and_assoc]
example : (check_32614bfcebe5_30 false false false, check_32614bfcebe5_30 false false true, check_32614bfcebe5_30 true false false) =
    (false, true, true) := by decide

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文
第三十五条　申请人、受援人对法律援助机构不予法律援助、终止法律援助的决定有异议的，可以向设立该法律援助机构的司法行政部门提出。
司法行政部门应当自收到异议之日起五日内进行审查，作出维持法律援助机构决定或者责令法律援助机构改正的决定。
日数余量 · 「自收到异议之日起五日内」
-/
def check_32614bfcebe5_35 := remaining .day 5
theorem rule_32614bfcebe5_35 (used : Nat) :
    (∃ r : Int, check_32614bfcebe5_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_32614bfcebe5_35 .day 4, check_32614bfcebe5_35 .day 5, check_32614bfcebe5_35 .day 6, check_32614bfcebe5_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文
第五十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_32614bfcebe5_50 := reached 20250101
theorem rule_32614bfcebe5_50 (d : Nat) (h : check_32614bfcebe5_50 d) (later : Nat) (le : d ≤ later) :
    check_32614bfcebe5_50 later := reached_later h le
example : ¬ check_32614bfcebe5_50 20241231 ∧ check_32614bfcebe5_50 20250101 := by
  unfold check_32614bfcebe5_50 reached
  decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文
第三十一条　地图集（册）、政务服务用图和互联网公益性地图审核，测绘地理信息主管部门可以委托地图内容审查工作机构审查。委托地图内容审查工作机构进行专业审查的，应当告知送审单位，地图内容审查时间，不计算在地图审核的期限内。
地图内容审查工作机构应当在十五个工作日内完成审查工作。负责地图审核的测绘地理信息主管部门应当自接到地图内容审查意见后，在五个工作日内作出审核决定。
工作日数余量 · 「十五个工作日内」
-/
def check_c6c452e0011e_31 := remaining .workday 15
theorem rule_c6c452e0011e_31 (used : Nat) :
    (∃ r : Int, check_c6c452e0011e_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c6c452e0011e_31 .workday 14, check_c6c452e0011e_31 .workday 15, check_c6c452e0011e_31 .workday 16, check_c6c452e0011e_31 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文
第五十条　招标和政府采购的测绘地理信息项目的承包单位应当在合同签订之日起十五个工作日内，将合同文本复印件报测绘地理信息项目所在地测绘地理信息主管部门备案；测绘地理信息项目分包的，应当附具分包合同文本复印件。
工作日数余量 · 「十五个工作日内」
-/
def check_c6c452e0011e_50 := remaining .workday 15
theorem rule_c6c452e0011e_50 (used : Nat) :
    (∃ r : Int, check_c6c452e0011e_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c6c452e0011e_50 .workday 14, check_c6c452e0011e_50 .workday 15, check_c6c452e0011e_50 .workday 16, check_c6c452e0011e_50 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文
第五十九条　违反本条例第二十一条第一款规定，无偿使用测绘成果的单位将测绘成果用于营利活动的，由测绘地理信息主管部门责令改正，没收违法所得，可以并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c6c452e0011e_59 := inBand 1000000 10000000
theorem rule_c6c452e0011e_59 (fen : Nat) :
    check_c6c452e0011e_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c6c452e0011e_59 999999, check_c6c452e0011e_59 1000000, check_c6c452e0011e_59 10000000, check_c6c452e0011e_59 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文
第六十条　违反本条例第三十二条规定，互联网地图服务单位未按照规定期限对互联网地图服务网站进行安全检测的，由测绘地理信息主管部门责令改正；拒不改正，造成严重后果的，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c6c452e0011e_60 := inBand 1000000 10000000
theorem rule_c6c452e0011e_60 (fen : Nat) :
    check_c6c452e0011e_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c6c452e0011e_60 999999, check_c6c452e0011e_60 1000000, check_c6c452e0011e_60 10000000, check_c6c452e0011e_60 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文
第十六条　有审批权的地方人民政府的自然资源行政主管部门应当对海域使用申请进行审核，并征求本级人民政府有关部门的意见，提出建议批准或者不予批准的审核意见，报本级人民政府审批。
省或者设区的市的自然资源行政主管部门对其直接受理的海域使用申请依前款规定进行审核时，应当征求相关的下级人民政府及其自然资源行政主管部门的意见。涉及渔业用海的，县级自然资源行政主管部门还应当征求毗邻该海域的乡（镇）、村的意见。
审批决定应当自受理海域使用申请之日起三十个工作日内作出，但依法需要进行听证、招标、拍卖、海域勘测、专家评审的时间不计算在内。
工作日数余量 · 「自受理海域使用申请之日起三十个工作日内」
-/
def check_4a1e892b9c1c_16 := remaining .workday 30
theorem rule_4a1e892b9c1c_16 (used : Nat) :
    (∃ r : Int, check_4a1e892b9c1c_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_4a1e892b9c1c_16 .workday 29, check_4a1e892b9c1c_16 .workday 30, check_4a1e892b9c1c_16 .workday 31, check_4a1e892b9c1c_16 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文
第三十九条　违反本条例第三十五条第一款规定，非法开采海砂的，由自然资源行政主管部门责令停止开采，没收违法所得，并处三千元以上三万元以下的罚款；情节严重的，处以三万元以上十万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_4a1e892b9c1c_39 := inBand 300000 3000000
theorem rule_4a1e892b9c1c_39 (fen : Nat) :
    check_4a1e892b9c1c_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_4a1e892b9c1c_39 299999, check_4a1e892b9c1c_39 300000, check_4a1e892b9c1c_39 3000000, check_4a1e892b9c1c_39 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文
第三十四条　违反本条例第十九条第一款规定，工程建设项目未采取海洋生态环境保护或者海洋生态修复措施的，由自然资源主管部门和生态环境主管部门按照各自职责，依法责令停止违法作业、采取补救措施，并处以五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_aed9ba28e3b9_34 := inBand 5000000 20000000
theorem rule_aed9ba28e3b9_34 (fen : Nat) :
    check_aed9ba28e3b9_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_aed9ba28e3b9_34 4999999, check_aed9ba28e3b9_34 5000000, check_aed9ba28e3b9_34 20000000, check_aed9ba28e3b9_34 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文
第三十五条　违反本条例第二十六条第二款规定，不处理作业、经营产生的污染物、废弃物，污染海洋环境的，由依法行使海洋生态环境保护监督管理职责的部门责令清除其使用的海域范围内的生活垃圾和其他固体废弃物，并可以处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_aed9ba28e3b9_35 := inBand 200000 1000000
theorem rule_aed9ba28e3b9_35 (fen : Nat) :
    check_aed9ba28e3b9_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_aed9ba28e3b9_35 199999, check_aed9ba28e3b9_35 200000, check_aed9ba28e3b9_35 1000000, check_aed9ba28e3b9_35 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第二十三条　经营者因提供的商品或者服务不符合质量要求履行退货、退款、更换、重作、修理等义务，不得故意拖延或者无理拒绝。
有下列行为之一的，视为故意拖延或者无理拒绝：
（一）对消费者提出的承担责任的要求，五日内不作答复的；
（二）接到有关行政部门或者消费者权益保护委员会要求处理消费者投诉的通知后，五日内不作答复的；
（三）对有关行政部门或者消费者权益保护委员会主持达成的调解协议不履行的；
（四）经有关行政部门依法认定为不合格商品，自消费者提出退货要求之日起超过十五日未退货的；
（五）自国家规定、当事人约定期满之日起或者不符合质量要求的自消费者提出要求之日起，无正当理由拒不履行退货、退款、更换、重作、修理、补足商品数量或者服务次数、赔偿损失等义务超过十五日的；
（六）法律、法规规定的其他行为。
任一情形 · 「有下列行为之一的，视为故意拖延或者无理拒绝：」
-/
def check_5105daa0642a_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5105daa0642a_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5105daa0642a_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5105daa0642a_23, and_assoc]
example : (check_5105daa0642a_23 false false false false false false, check_5105daa0642a_23 false false false false false true, check_5105daa0642a_23 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第二十四条　经营者提供商品或者服务，有下列情形之一的，属于欺诈行为：
（一）在销售的商品中掺杂、掺假，以假充真，以次充好，以不合格商品冒充合格商品；
（二）销售国家明令淘汰并停止销售的商品；
（三）提供商品或者服务时使用不合格计量器具或者破坏计量器具准确度；
（四）骗取消费者价款、费用而不提供或者不按照约定提供商品、服务；
（五）为消费者提供修理、加工、安装、装饰装修等服务时谎报用工用料，损坏、偷换零部件或者材料，使用不合格或者与约定不相符的零部件或者材料，更换不需要更换的零部件，或者偷工减料、加收费用；
（六）从事职业介绍、婚姻介绍、房屋租售、出境出国、家政服务等中介服务时提供虚假信息或者采取欺骗、恶意串通等手段损害消费者权益；
（七）用虚假或者引人误解的宣传误导消费者。
任一情形 · 「经营者提供商品或者服务，有下列情形之一的，属于欺诈行为：」
-/
def check_5105daa0642a_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5105daa0642a_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5105daa0642a_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5105daa0642a_24, and_assoc]
example : (check_5105daa0642a_24 false false false false false false false, check_5105daa0642a_24 false false false false false false true, check_5105daa0642a_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第二十五条　经营者提供商品或者服务，有下列情形之一，且不能证明自己并非欺骗、误导消费者的，属于欺诈行为：
（一）销售或者提供不符合保障人身、财产安全要求的商品或者服务；
（二）销售失效、变质的商品；
（三）销售伪造产地、伪造或者冒用他人的厂名、厂址、篡改生产日期的商品；
（四）销售伪造或者冒用认证标志等质量标志的商品；
（五）销售或者提供侵犯他人注册商标专用权的商品或者服务；
（六）销售伪造或者冒用知名商品特有的名称、包装、装潢的商品。
任一情形 · 「经营者提供商品或者服务，有下列情形之一，且不能证明自己并非欺骗、误导消费者的，属于欺诈行为：」
-/
def check_5105daa0642a_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5105daa0642a_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5105daa0642a_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5105daa0642a_25, and_assoc]
example : (check_5105daa0642a_25 false false false false false false, check_5105daa0642a_25 false false false false false true, check_5105daa0642a_25 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第二十八条　经营者以发行单用途预付卡方式提供商品或者服务的，消费者有权自付款之日起十五日内无理由要求退款，经营者可以扣除其为提供商品或者服务已经产生的合理费用。
经营者未按照约定提供商品或者服务的，应当按照消费者的要求履行约定或者退回预付款。未消费的，应当全额退款并承担预付款的利息；已经消费的，应当按照原约定的优惠方案扣除已经消费的金额，予以退款并承担退款部分的利息。
经营者停业、歇业或者变更经营场所的，应当提前三十日通知已交预付款的消费者，在其经营场所、网站、网店首页等的醒目位置公告经营者的有效联系方式等信息，并依照前款规定承担责任。
经营者未事先通知已交预付款的消费者并作出妥善安排，不提供或者不按照约定提供商品、服务又无法联络的，视为欺诈行为。
日数余量 · 「自付款之日起十五日内」
-/
def check_5105daa0642a_28 := remaining .day 15
theorem rule_5105daa0642a_28 (used : Nat) :
    (∃ r : Int, check_5105daa0642a_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5105daa0642a_28 .day 14, check_5105daa0642a_28 .day 15, check_5105daa0642a_28 .day 16, check_5105daa0642a_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第三十一条　经营者采用网络、电视、广播、电话、邮购、会议推介等方式销售商品，消费者有权自收到商品之日起七日内退货，且无需说明理由，法律、法规另有规定的除外。经营者应当依法履行退货、退款义务。
消费者退货的商品应当完好，保持原有品质、功能，商品的配件、商标标识、使用说明书等齐全。消费者基于查验需要打开商品包装，或者为确认商品的品质、功能而进行合理的调试，不影响商品的完好。
根据国家规定不适用无理由退货的商品，经营者应当明确标注，并在商品销售过程中设置显著的提示环节，供消费者对单次购买行为进行确认。
日数余量 · 「自收到商品之日起七日内」
-/
def check_5105daa0642a_31 := remaining .day 7
theorem rule_5105daa0642a_31 (used : Nat) :
    (∃ r : Int, check_5105daa0642a_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5105daa0642a_31 .day 6, check_5105daa0642a_31 .day 7, check_5105daa0642a_31 .day 8, check_5105daa0642a_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第四十二条　营利性非学历教育培训服务经营者，应当如实告知消费者教育培训内容设置、师资状况、费用标准等情况。法律、行政法规对其有资质资格要求的，应当依法取得资质资格。
营利性非学历教育培训服务经营者有下列情形之一，消费者提出退学要求的，经营者应当自消费者要求提出之日起五日内退还全部教育培训费用，并承担相应的赔偿责任：
（一）以虚假的教育培训成果、就业保证等，诱导消费者；
（二）安排不合格人员从事教育培训授课；
（三）教育培训场所、设施设备不符合安全规定；
（四）以不正当手段迫使消费者终止学业。
任一情形 · 「营利性非学历教育培训服务经营者有下列情形之一，消费者提出退学要求的，经营者应当自消费者要求提出之日起五日内退还全部教育培训费用，并承担相应的赔偿责任：」
-/
def check_5105daa0642a_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5105daa0642a_42 (x1 x2 x3 x4 : Bool) :
    check_5105daa0642a_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5105daa0642a_42, and_assoc]
example : (check_5105daa0642a_42 false false false false, check_5105daa0642a_42 false false false true, check_5105daa0642a_42 true false false false) =
    (false, true, true) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第五十四条　有关行政部门对消费者投诉比较集中的商品或者服务进行监督检查，可以邀请消费者权益保护委员会参加；对消费者权益保护委员会要求了解监督、检查结果的，应当及时提供。
有关国家机关和社会组织对消费者权益保护委员会提出的改进消费者权益保护工作的合理建议，应当认真研究、采纳；对消费者权益保护委员会就保护消费者合法权益提出的查询，应当在五个工作日内答复；对消费者权益保护委员会反映的消费者合法权益受到损害的问题，应当及时通报处理结果。
工作日数余量 · 「五个工作日内」
-/
def check_5105daa0642a_54 := remaining .workday 5
theorem rule_5105daa0642a_54 (used : Nat) :
    (∃ r : Int, check_5105daa0642a_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5105daa0642a_54 .workday 4, check_5105daa0642a_54 .workday 5, check_5105daa0642a_54 .workday 6, check_5105daa0642a_54 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第五十七条　消费者权益保护委员会收到消费者投诉后，应当在七个工作日内作出是否受理的决定。不予受理的，应当向消费者说明理由；决定受理的，应当自受理之日起六十日内调解完毕。需要进行鉴定、检测的，鉴定、检测时间不计算在内。期满未达成调解协议或者达成调解协议的一方当事人不履行的，告知消费者通过其他法定途径解决争议。
工作日数余量 · 「七个工作日内」
-/
def check_5105daa0642a_57 := remaining .workday 7
theorem rule_5105daa0642a_57 (used : Nat) :
    (∃ r : Int, check_5105daa0642a_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_5105daa0642a_57 .workday 6, check_5105daa0642a_57 .workday 7, check_5105daa0642a_57 .workday 8, check_5105daa0642a_57 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第五十八条　有关行政部门收到消费者投诉后，应当自收到投诉之日起七个工作日内予以处理并告知消费者。决定受理的，应当按照职责查处违法行为，依法组织调解、督促指导和解。不予受理的，应当向消费者说明理由；对不属于本部门主管或者管辖的，应当及时告知消费者向有关行政部门投诉。
有关行政部门组织调解的，应当自受理之日起六十日内终结。需要进行鉴定、检测的，鉴定、检测时间不计算在内。
工作日数余量 · 「自收到投诉之日起七个工作日内」
-/
def check_5105daa0642a_58 := remaining .workday 7
theorem rule_5105daa0642a_58 (used : Nat) :
    (∃ r : Int, check_5105daa0642a_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_5105daa0642a_58 .workday 6, check_5105daa0642a_58 .workday 7, check_5105daa0642a_58 .workday 8, check_5105daa0642a_58 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第六十一条　经营者等有下列情形之一的，由市场监督管理部门或者其他有关行政部门责令改正，可以根据情节单处或者并处警告、五千元以上五万元以下的罚款；情节严重的，责令停业整顿：
（一）违反第八条第三款规定，利用通知、声明、店堂告示等方式作出对消费者不公平、不合理的规定的；
（二）违反第十条第三款规定，未按规定核验和复印保存场内经营者、加盟经营者的营业执照、许可证件等资料的；
（三）违反第十四条规定，未按照国家有关规定、商业惯例和消费者要求，出具发票等购货凭证、服务单据或者收费清单的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_5105daa0642a_61 := inBand 500000 5000000
theorem rule_5105daa0642a_61 (fen : Nat) :
    check_5105daa0642a_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5105daa0642a_61 499999, check_5105daa0642a_61 500000, check_5105daa0642a_61 5000000, check_5105daa0642a_61 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第六十二条　经营者违反本条例第二十七条第二款规定，发行超过规定限额预付卡的，由有关行政部门责令限期改正；逾期仍不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_5105daa0642a_62 := inBand 1000000 3000000
theorem rule_5105daa0642a_62 (fen : Nat) :
    check_5105daa0642a_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5105daa0642a_62 999999, check_5105daa0642a_62 1000000, check_5105daa0642a_62 3000000, check_5105daa0642a_62 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第六十三条　经营者有下列情形之一，法律、法规对处罚机关和处罚方式已有规定的，从其规定；法律、法规未作规定的，由市场监督管理部门或者其他有关行政部门责令改正，没收违法所得，可以并处五千元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款，责令停业整顿：
（一）违反第三十条第一款规定，未向消费者提供经营者、商品或服务等相关信息的；
（二）违反第三十五条规定，未经显著方式明示收取费用或者未提供符合卫生条件的免费餐具供消费者选择的；
（三）违反第三十七条规定，使用不符合国家标准的材料和器具的；
（四）违反第四十二条第一款规定，未如实告知消费者教育培训内容设置、师资状况、费用标准等情况的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_5105daa0642a_63 := inBand 500000 5000000
theorem rule_5105daa0642a_63 (fen : Nat) :
    check_5105daa0642a_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5105daa0642a_63 499999, check_5105daa0642a_63 500000, check_5105daa0642a_63 5000000, check_5105daa0642a_63 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第七十七条　机关、团体、企业、事业等单位未按照规定履行消防安全职责，发生火灾事故的，由消防救援机构处一万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员处一千元以上三千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01a9c73ee46d_77 := inBand 1000000 10000000
theorem rule_01a9c73ee46d_77 (fen : Nat) :
    check_01a9c73ee46d_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01a9c73ee46d_77 999999, check_01a9c73ee46d_77 1000000, check_01a9c73ee46d_77 10000000, check_01a9c73ee46d_77 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第七十八条　消防审验技术服务机构出具虚假文件的，由住房和城乡建设主管部门责令改正，处五万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任。
消防审验技术服务机构不按照国家工程建设消防技术标准开展消防审验技术服务活动的，由住房和城乡建设主管部门责令改正，处一万元以上五万元以下罚款，并对直接负责的主管人员和其他直接责任人员处二千元以上一万元以下罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_01a9c73ee46d_78 := inBand 5000000 10000000
theorem rule_01a9c73ee46d_78 (fen : Nat) :
    check_01a9c73ee46d_78 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_01a9c73ee46d_78 4999999, check_01a9c73ee46d_78 5000000, check_01a9c73ee46d_78 10000000, check_01a9c73ee46d_78 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第七十九条　未依法建立单位专职消防队或者建立的专职消防队不符合标准的，由消防救援机构责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01a9c73ee46d_79 := inBand 1000000 10000000
theorem rule_01a9c73ee46d_79 (fen : Nat) :
    check_01a9c73ee46d_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01a9c73ee46d_79 999999, check_01a9c73ee46d_79 1000000, check_01a9c73ee46d_79 10000000, check_01a9c73ee46d_79 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十条　建设工程有关单位违反本条例规定使用不合格消防产品、国家明令淘汰的消防产品或者防火性能不符合消防安全要求的建筑构件、建筑材料、室内装修装饰材料的，由相关监督管理部门根据职责责令限期改正；逾期不改正的，责令停止施工、停止使用，对单位处五千元以上五万元以下罚款，并对直接负责的主管人员和其他直接责任人员处五百元以上二千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_01a9c73ee46d_80 := inBand 500000 5000000
theorem rule_01a9c73ee46d_80 (fen : Nat) :
    check_01a9c73ee46d_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_01a9c73ee46d_80 499999, check_01a9c73ee46d_80 500000, check_01a9c73ee46d_80 5000000, check_01a9c73ee46d_80 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十二条　建筑物外立面装修、装饰、设置广告妨害防火、逃生和灭火救援的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_01a9c73ee46d_82 := inBand 500000 5000000
theorem rule_01a9c73ee46d_82 (fen : Nat) :
    check_01a9c73ee46d_82 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_01a9c73ee46d_82 499999, check_01a9c73ee46d_82 500000, check_01a9c73ee46d_82 5000000, check_01a9c73ee46d_82 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十三条　人员密集场所未按照规定设置消防安全标识的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
人员密集场所的疏散通道、楼梯间及前室的门，未按照规定保持常闭，或者不能保证在火灾时自动关闭的，由消防救援机构责令改正，处警告或者一千元以上二千元以下罚款。
生产、经营、储存易燃易爆危险品的消防安全重点单位，未按照规定指定专业处置人员，设置专用资料箱，配备专用灭火器材、储备专用灭火药剂，或者未保持专用灭火器材和灭火药剂完好有效的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
生产、经营、储存易燃易爆危险品的消防安全重点单位发生事故时，未启动应急救援预案，调派专业处置人员开展和参与相应处置，造成严重后果的，由消防救援机构对单位处五万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_01a9c73ee46d_83 := inBand 100000 500000
theorem rule_01a9c73ee46d_83 (fen : Nat) :
    check_01a9c73ee46d_83 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_01a9c73ee46d_83 99999, check_01a9c73ee46d_83 100000, check_01a9c73ee46d_83 500000, check_01a9c73ee46d_83 500001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十四条　违反规定使用产生烟火的物品的，由消防救援机构对单位处三千元以上三万元以下罚款；对个人处警告或者五百元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_01a9c73ee46d_84 := inBand 300000 3000000
theorem rule_01a9c73ee46d_84 (fen : Nat) :
    check_01a9c73ee46d_84 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_01a9c73ee46d_84 299999, check_01a9c73ee46d_84 300000, check_01a9c73ee46d_84 3000000, check_01a9c73ee46d_84 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十五条　利用船舶或者水上浮动设施开设餐饮、娱乐场所、水上加油点，不符合相应的消防技术标准和管理规定的，责令限期改正；逾期不改正的，责令停止使用，处五千元以上五万元以下罚款。餐饮、娱乐场所由消防救援机构实施处罚，水上加油点由县级以上地方人民政府确定的管理部门实施处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_01a9c73ee46d_85 := inBand 500000 5000000
theorem rule_01a9c73ee46d_85 (fen : Nat) :
    check_01a9c73ee46d_85 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_01a9c73ee46d_85 499999, check_01a9c73ee46d_85 500000, check_01a9c73ee46d_85 5000000, check_01a9c73ee46d_85 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十七条　自动消防系统的操作人员未按照规定取得相应资格上岗作业的，由消防救援机构责令用人单位改正；拒不改正的，对用人单位处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_01a9c73ee46d_87 := inBand 200000 1000000
theorem rule_01a9c73ee46d_87 (fen : Nat) :
    check_01a9c73ee46d_87 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_01a9c73ee46d_87 199999, check_01a9c73ee46d_87 200000, check_01a9c73ee46d_87 1000000, check_01a9c73ee46d_87 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十八条　机关、团体、企业、事业等单位无正当理由拒不配合、协助开展熟悉演练活动或者提供资料的，由消防救援机构责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_01a9c73ee46d_88 := inBand 50000 500000
theorem rule_01a9c73ee46d_88 (fen : Nat) :
    check_01a9c73ee46d_88 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_01a9c73ee46d_88 49999, check_01a9c73ee46d_88 50000, check_01a9c73ee46d_88 500000, check_01a9c73ee46d_88 500001) =
    (false, true, true, false) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十九条　火灾扑灭后，违反规定擅自进入火灾封闭现场或者擅自清理、移动火灾现场物品的，由消防救援机构责令停止违法行为，处警告或者五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_01a9c73ee46d_89 := inBand 50000 100000
theorem rule_01a9c73ee46d_89 (fen : Nat) :
    check_01a9c73ee46d_89 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_01a9c73ee46d_89 49999, check_01a9c73ee46d_89 50000, check_01a9c73ee46d_89 100000, check_01a9c73ee46d_89 100001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文
第三十五条　渔业船舶有下列情形之一的，船舶所有人应当在三十日内向原登记发证机关申请办理注销登记：
（一）船舶所有权转移；
（二）船舶灭失或者失踪满六个月；
（三）船舶报废或者拆解；
（四）改为非渔业船舶；
（五）需要办理注销登记的其他情形。
原登记发证机关发现渔业船舶所有人有前款规定情形之一，未申请办理注销登记的，应当予以公告。自公告之日起三十日期满后，渔业船舶所有人仍不申请办理注销登记的，原登记发证机关应当对其渔业船舶所有权登记和国籍登记予以注销。渔业船舶有抵押情形的，登记机关核准注销登记前，应当通知该渔业船舶登记的债权人。
日数余量 · 「三十日内」
-/
def check_8b440ac3f355_35 := remaining .day 30
theorem rule_8b440ac3f355_35 (used : Nat) :
    (∃ r : Int, check_8b440ac3f355_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8b440ac3f355_35 .day 29, check_8b440ac3f355_35 .day 30, check_8b440ac3f355_35 .day 31, check_8b440ac3f355_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文
第四十四条　违反本条例第七条第一款规定，未按照渔业港口布局规划和渔业港口总体规划建设渔业港口的，由县级以上地方人民政府或者渔业渔政主管部门责令限期改正；逾期不改正的，由作出限期改正决定的机关申请人民法院强制拆除违法建设的设施，并可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8b440ac3f355_44 := inBand 1000000 5000000
theorem rule_8b440ac3f355_44 (fen : Nat) :
    check_8b440ac3f355_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8b440ac3f355_44 999999, check_8b440ac3f355_44 1000000, check_8b440ac3f355_44 5000000, check_8b440ac3f355_44 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文
第四十五条　违反本条例第十二条规定，未经批准建设渔业港口危险货物作业场所的，由县级以上地方人民政府渔业渔政主管部门责令停止建设或者使用，限期改正，并可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8b440ac3f355_45 := inBand 1000000 5000000
theorem rule_8b440ac3f355_45 (fen : Nat) :
    check_8b440ac3f355_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8b440ac3f355_45 999999, check_8b440ac3f355_45 1000000, check_8b440ac3f355_45 5000000, check_8b440ac3f355_45 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文
第四十六条　违反本条例第十四条第一款规定，擅自改变渔业港口的性质、功能或者范围的，由县级以上地方人民政府渔业渔政主管部门责令限期改正，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8b440ac3f355_46 := inBand 1000000 5000000
theorem rule_8b440ac3f355_46 (fen : Nat) :
    check_8b440ac3f355_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8b440ac3f355_46 999999, check_8b440ac3f355_46 1000000, check_8b440ac3f355_46 5000000, check_8b440ac3f355_46 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文
第四十七条　违反本条例第十六条第一款规定，未取得渔业港口经营许可证从事渔业港口经营的，由县级以上地方人民政府渔业渔政主管部门责令停止违法经营，没收违法所得，违法所得十万元以上的，并处违法所得二倍以上五倍以下的罚款；违法所得不足十万元的，并处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_8b440ac3f355_47 := inBand 5000000 20000000
theorem rule_8b440ac3f355_47 (fen : Nat) :
    check_8b440ac3f355_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8b440ac3f355_47 4999999, check_8b440ac3f355_47 5000000, check_8b440ac3f355_47 20000000, check_8b440ac3f355_47 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文
第五十条　违反本条例第三十八条第一款规定，海洋渔业船舶未按照规定安装海洋渔业安全生产信息系统通信终端设备，或者终端设备未处于良好运行状态的，由县级以上地方人民政府渔业渔政主管部门责令改正，处五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_8b440ac3f355_50 := inBand 5000000 20000000
theorem rule_8b440ac3f355_50 (fen : Nat) :
    check_8b440ac3f355_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8b440ac3f355_50 4999999, check_8b440ac3f355_50 5000000, check_8b440ac3f355_50 20000000, check_8b440ac3f355_50 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文
第十三条　依法取得的国有水域滩涂养殖权，可以转让、出租。但有下列情形之一的，不得转让、出租：
（一）水域、滩涂管辖权有争议；
（二）违反养殖证管理规定；
（三）未经水域滩涂养殖权共有人书面同意；
（四）因养殖水域滩涂规划调整等原因，决定收回养殖水面；
（五）法律、法规禁止转让、出租的其他情形。
任一情形 · 「但有下列情形之一的，不得转让、出租：」
-/
def check_9467bd115ba2_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9467bd115ba2_13 (x1 x2 x3 x4 x5 : Bool) :
    check_9467bd115ba2_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9467bd115ba2_13, and_assoc]
example : (check_9467bd115ba2_13 false false false false false, check_9467bd115ba2_13 false false false false true, check_9467bd115ba2_13 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文
第二十三条　有下列情形之一的，不得核发捕捞许可证：
（一）使用已禁止的渔具、捕捞方法；
（二）捕捞限额指标以外的捕捞渔船；
（三）未按照国家规定领取渔业船舶所有权登记证书、国籍证书和检验证书等证件；
（四）法律、法规禁止核发捕捞许可证的其他情形。
任一情形 · 「有下列情形之一的，不得核发捕捞许可证：」
-/
def check_9467bd115ba2_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9467bd115ba2_23 (x1 x2 x3 x4 : Bool) :
    check_9467bd115ba2_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9467bd115ba2_23, and_assoc]
example : (check_9467bd115ba2_23 false false false false, check_9467bd115ba2_23 false false false true, check_9467bd115ba2_23 true false false false) =
    (false, true, true) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文
第三十七条　违反本条例规定，未依法取得捕捞许可证擅自进行捕捞的，由县级以上地方人民政府渔业渔政主管部门或者其所属的渔政渔港监督管理机构没收渔获物和违法所得，并处二十万元以下的罚款；情节严重的，并处二十万元以上二百万元以下的罚款，可以没收渔具和渔船。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_9467bd115ba2_37 := inBand 20000000 200000000
theorem rule_9467bd115ba2_37 (fen : Nat) :
    check_9467bd115ba2_37 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_9467bd115ba2_37 19999999, check_9467bd115ba2_37 20000000, check_9467bd115ba2_37 200000000, check_9467bd115ba2_37 200000001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文
第四十三条　违反本条例规定，携带炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的装置、器具等进入渔业水域的，由县级以上地方人民政府渔业渔政主管部门或者其所属的渔政渔港监督管理机构没收装置、器具等，可以处十万元以下的罚款。
违反本条例规定，携带禁用渔具、小于最小网目尺寸的网具进入禁渔区的，没收渔具，并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_9467bd115ba2_43 := inBand 100000 500000
theorem rule_9467bd115ba2_43 (fen : Nat) :
    check_9467bd115ba2_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9467bd115ba2_43 99999, check_9467bd115ba2_43 100000, check_9467bd115ba2_43 500000, check_9467bd115ba2_43 500001) =
    (false, true, true, false) := by decide

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文
第十九条　本省严格控制占用湿地。
国家重要湿地的占用，按照国家有关规定执行。
禁止占用省级重要湿地，国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目、省重大项目以及无法避让且符合县级以上国土空间规划的线性基础设施除外。涉及自然保护区、风景名胜区、饮用水水源保护区等区域，有关法律法规和国务院另有规定的，从其规定。
建设项目规划选址、选线应当避让湿地，无法避让的应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。
有关部门办理建设项目规划选址、选线审批或者核准手续时，涉及省级重要湿地的，应当征求省林业主管部门意见；涉及一般湿地的，应当按照管理权限征求设区的市、县级林业主管部门的意见。林业主管部门应当在十个工作日内出具相关意见。
工作日数余量 · 「十个工作日内」
-/
def check_76bd6ac33b75_19 := remaining .workday 10
theorem rule_76bd6ac33b75_19 (used : Nat) :
    (∃ r : Int, check_76bd6ac33b75_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_76bd6ac33b75_19 .workday 9, check_76bd6ac33b75_19 .workday 10, check_76bd6ac33b75_19 .workday 11, check_76bd6ac33b75_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文
第四十九条　违反本条例第十六条第二款规定，擅自移动湿地保护标志的，由林业等主管部门按照职责分工责令限期改正，处五百元以上二千元以下罚款；破坏湿地保护标志的，由林业等主管部门按照职责分工责令限期改正，处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_76bd6ac33b75_49 := inBand 50000 200000
theorem rule_76bd6ac33b75_49 (fen : Nat) :
    check_76bd6ac33b75_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_76bd6ac33b75_49 49999, check_76bd6ac33b75_49 50000, check_76bd6ac33b75_49 200000, check_76bd6ac33b75_49 200001) =
    (false, true, true, false) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第四十六条　建设工程开工前，建设单位应当向燃气经营者或者城建档案管理机构查明地下燃气设施的相关情况，燃气经营者或者城建档案管理机构应当在接到查询要求之日起三个工作日内给予书面答复。
工作日数余量 · 「三个工作日内」
-/
def check_bd58f25bb91e_46 := remaining .workday 3
theorem rule_bd58f25bb91e_46 (used : Nat) :
    (∃ r : Int, check_bd58f25bb91e_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bd58f25bb91e_46 .workday 2, check_bd58f25bb91e_46 .workday 3, check_bd58f25bb91e_46 .workday 4, check_bd58f25bb91e_46 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第五十九条　任何单位和个人有权劝阻、举报危害燃气安全的行为。
燃气主管部门应当建立举报和投诉制度，公开举报和投诉电话、信箱或者电子邮件地址，受理有关燃气安全、经营和服务的举报和投诉，并自收到举报或者投诉之日起十五日内予以处理。
日数余量 · 「自收到举报或者投诉之日起十五日内」
-/
def check_bd58f25bb91e_59 := remaining .day 15
theorem rule_bd58f25bb91e_59 (used : Nat) :
    (∃ r : Int, check_bd58f25bb91e_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bd58f25bb91e_59 .day 14, check_bd58f25bb91e_59 .day 15, check_bd58f25bb91e_59 .day 16, check_bd58f25bb91e_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第六十条　违反本条例第十四条规定，由燃气主管部门责令限期改正，并可以处一万元以上五万元以下罚款；逾期不改正的，由燃气主管部门责令停止建设。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bd58f25bb91e_60 := inBand 1000000 5000000
theorem rule_bd58f25bb91e_60 (fen : Nat) :
    check_bd58f25bb91e_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bd58f25bb91e_60 999999, check_bd58f25bb91e_60 1000000, check_bd58f25bb91e_60 5000000, check_bd58f25bb91e_60 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第六十一条　违反本条例第二十三条第二项以及第二十六条第二项、第三项规定，由市场监督管理部门依照有关法律、法规予以处罚。
违反本条例第二十三条第三项至第六项规定，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bd58f25bb91e_61 := inBand 1000000 10000000
theorem rule_bd58f25bb91e_61 (fen : Nat) :
    check_bd58f25bb91e_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bd58f25bb91e_61 999999, check_bd58f25bb91e_61 1000000, check_bd58f25bb91e_61 10000000, check_bd58f25bb91e_61 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第六十二条　违反本条例第二十七条第四款规定，由燃气主管部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证或者燃气供应许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bd58f25bb91e_62 := inBand 1000000 10000000
theorem rule_bd58f25bb91e_62 (fen : Nat) :
    check_bd58f25bb91e_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bd58f25bb91e_62 999999, check_bd58f25bb91e_62 1000000, check_bd58f25bb91e_62 10000000, check_bd58f25bb91e_62 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第六十四条　违反本条例第四十五条第二款第一项规定，由规划主管部门依照有关城乡规划的法律、行政法规的规定进行处罚。
违反本条例第四十五条第二款第二项至第五项规定，由燃气主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_bd58f25bb91e_64 := inBand 5000000 10000000
theorem rule_bd58f25bb91e_64 (fen : Nat) :
    check_bd58f25bb91e_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bd58f25bb91e_64 4999999, check_bd58f25bb91e_64 5000000, check_bd58f25bb91e_64 10000000, check_bd58f25bb91e_64 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文
第五十四条　违反本条例第十一条规定，国家机关、企业事业单位和其他组织未建立卫生管理制度、确定责任人，或者未配备卫生设施，环境卫生未达标的，由卫生行政部门责令限期改正；逾期不改正的，给予警告，并可以处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2229c3ad0e74_54 := inBand 100000 1000000
theorem rule_2229c3ad0e74_54 (fen : Nat) :
    check_2229c3ad0e74_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2229c3ad0e74_54 99999, check_2229c3ad0e74_54 100000, check_2229c3ad0e74_54 1000000, check_2229c3ad0e74_54 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文
第五十六条　违反本条例第三十三条、第三十四条规定，有下列情形之一的，除法律、法规另有处罚规定外，由本条例第三十一条规定的有关部门、机构责令限期改正；逾期不改正，处以一千元以上一万元以下罚款：
（一）禁止吸烟场所所在单位未设置醒目的禁止吸烟警语和标志的；
（二）禁止吸烟场所所在单位未对吸烟者进行劝阻的；
（三）应当划定吸烟区或者设置吸烟室而未划定或者设置的；
（四）吸烟区（室）未与非吸烟区有效分隔的；
（五）吸烟区（室）位于主要通道的；
（六）吸烟区（室）未设置通风换气装置或者设置通风换气装置不符合要求的。
（七）划定吸烟区或者设置吸烟室的单位未设置醒目标志的；
（八）吸烟区（室）未配置烟灰缸（盒）的；
（九）吸烟区（室）未设置吸烟有害健康等控制吸烟宣传警语的。
违反本条例第三十三条、第三十四条规定，在禁止吸烟场所内吸烟的，由本条例第三十一条规定的有关部门、机构责令改正，并处以二十元以上五十元以下罚款。
本条规定的行政处罚，教育、卫生、交通运输、文化、体育等部门可以在其法定权限内委托符合法定条件的组织实施。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2229c3ad0e74_56 := inBand 100000 1000000
theorem rule_2229c3ad0e74_56 (fen : Nat) :
    check_2229c3ad0e74_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2229c3ad0e74_56 99999, check_2229c3ad0e74_56 100000, check_2229c3ad0e74_56 1000000, check_2229c3ad0e74_56 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文
第五十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府卫生行政部门责令限期改正；逾期不改正的，按下列规定予以处罚：
（一）违反第四十二条规定，未落实预防控制措施，病媒生物密度超过国家标准的，处以一千元以上五千元以下的罚款；
（二）违反第四十四条规定，人员聚集场所、易孳生病媒生物场所未建立健全病媒生物预防控制制度，未设置病媒生物预防控制设施，或者未落实专人负责病媒生物预防控制工作的，处以三千元以上一万元以下的罚款；
（三）违反第四十五条、第四十六条规定，从事病媒生物预防控制服务的单位开展病媒生物预防控制，不符合规定技术标准和操作规程，未达到预防控制效果的，处以二千元以上一万元以下的罚款；
（四）违反第四十七条第二款规定，从事病媒生物预防控制服务的单位聘用不合格的人员从事病媒生物预防控制作业的，处以二千元以上二万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_2229c3ad0e74_57 := inBand 100000 500000
theorem rule_2229c3ad0e74_57 (fen : Nat) :
    check_2229c3ad0e74_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2229c3ad0e74_57 99999, check_2229c3ad0e74_57 100000, check_2229c3ad0e74_57 500000, check_2229c3ad0e74_57 500001) =
    (false, true, true, false) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第十五条　  符合成立业主大会条件的，街道办事处（乡镇人民政府）应当在收到建设单位或者十人以上的业主公开联名提出筹备业主大会书面申请后六十日内，组织成立首次业主大会筹备组。
筹备召开首次业主大会会议所需费用由建设单位承担。
日数余量 · 「六十日内」
-/
def check_4ba1afce5484_15 := remaining .day 60
theorem rule_4ba1afce5484_15 (used : Nat) :
    (∃ r : Int, check_4ba1afce5484_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4ba1afce5484_15 .day 59, check_4ba1afce5484_15 .day 60, check_4ba1afce5484_15 .day 61, check_4ba1afce5484_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第十六条　  首次业主大会筹备组由业主、建设单位、街道办事处（乡镇人民政府）、社区居（村）民委员会等派员组成。筹备组中的业主成员由街道办事处（乡镇人民政府）组织业主推荐产生。
筹备组人数应当为五至十一人的单数，其中业主成员应当不少于筹备组人数的百分之六十。筹备组组长由街道办事处（乡镇人民政府）指定人员担任。
筹备组应当自成立之日起七日内，将成员名单在物业管理区域内显著位置进行公示。业主对筹备组成员有异议的，由街道办事处（乡镇人民政府）协调解决。
日数余量 · 「自成立之日起七日内」
-/
def check_4ba1afce5484_16 := remaining .day 7
theorem rule_4ba1afce5484_16 (used : Nat) :
    (∃ r : Int, check_4ba1afce5484_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4ba1afce5484_16 .day 6, check_4ba1afce5484_16 .day 7, check_4ba1afce5484_16 .day 8, check_4ba1afce5484_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第十七条　  首次业主大会筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）拟订管理规约、业主大会议事规则、业主委员会工作规则草案；
（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（四）提出首届业主委员会成员候选人条件、名单和选举办法；
（五）依法确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在物业管理区域内显著位置公告，并书面通知全体业主。业主对业主身份和投票权数等提出异议的，筹备组应当予以复核并告知异议人复核结果。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。
日数余量 · 「自成立之日起九十日内」
-/
def check_4ba1afce5484_17 := remaining .day 90
theorem rule_4ba1afce5484_17 (used : Nat) :
    (∃ r : Int, check_4ba1afce5484_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_4ba1afce5484_17 .day 89, check_4ba1afce5484_17 .day 90, check_4ba1afce5484_17 .day 91, check_4ba1afce5484_17 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第二十二条　  业主委员会应当自选举产生之日起三十日内，持下列材料向物业所在地的县（市、区）物业管理行政主管部门和街道办事处（乡镇人民政府）备案：
（一）业主委员会备案申请书；
（二）业主委员会成员名单；
（三）业主大会议事规则和管理规约；
（四）业主大会会议记录；
（五）其他应当提供的材料。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_4ba1afce5484_22 := remaining .day 30
theorem rule_4ba1afce5484_22 (used : Nat) :
    (∃ r : Int, check_4ba1afce5484_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4ba1afce5484_22 .day 29, check_4ba1afce5484_22 .day 30, check_4ba1afce5484_22 .day 31, check_4ba1afce5484_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第四十一条　物业服务企业应当自物业交接后三十日内，持下列文件向物业所在地的县（市、区）物业管理行政主管部门办理备案手续：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验记录；
（六）交接记录；
（七）其他与承接查验有关的文件。
物业服务企业应当在备案后将物业承接查验情况，在物业管理区域内显著位置公告。
日数余量 · 「三十日内」
-/
def check_4ba1afce5484_41 := remaining .day 30
theorem rule_4ba1afce5484_41 (used : Nat) :
    (∃ r : Int, check_4ba1afce5484_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4ba1afce5484_41 .day 29, check_4ba1afce5484_41 .day 30, check_4ba1afce5484_41 .day 31, check_4ba1afce5484_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第四十二条　  物业服务企业应当将承接查验有关的文件、资料和记录建立档案，并妥善保管。
物业承接查验档案属于全体业主所有。前期物业服务合同终止，业主大会选聘新的物业服务企业的，被解聘的物业服务企业应当在前期物业服务合同终止之日起十日内，在业主委员会的监督确认下，向被选聘的物业服务企业移交物业承接查验档案，或者向业主委员会移交。
日数余量 · 「十日内」
-/
def check_4ba1afce5484_42 := remaining .day 10
theorem rule_4ba1afce5484_42 (used : Nat) :
    (∃ r : Int, check_4ba1afce5484_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4ba1afce5484_42 .day 9, check_4ba1afce5484_42 .day 10, check_4ba1afce5484_42 .day 11, check_4ba1afce5484_42 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第五十七条　物业服务合同终止的，原物业服务企业应当按照约定期限，没有约定期限的应当在物业服务合同终止之日起十五日内，退出物业管理区域，并向业主委员会、决定自行管理的业主或者其指定的人履行下列交接义务：
（一）移交占用的物业共用部分、由前期物业管理开办费购买的物业办公设备等固定资产；
（二）移交本条例第四十条第二款规定的相关资料；
（三）移交物业服务期间形成的物业和设施设备使用、维护、保养、定期检验等技术资料，运行、维护、保养记录；
（四）结清预收、代收和预付、代付的有关费用；
（五）法律、法规规定和物业服务合同约定的其他事项。
物业服务合同终止后，在业主或者业主大会选聘的新物业服务企业或者决定自行管理的业主接管之前，原物业服务企业应当继续处理物业服务事项，维持正常的物业管理秩序，并可以请求业主支付该期间的物业费。
日数余量 · 「十五日内」
-/
def check_4ba1afce5484_57 := remaining .day 15
theorem rule_4ba1afce5484_57 (used : Nat) :
    (∃ r : Int, check_4ba1afce5484_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4ba1afce5484_57 .day 14, check_4ba1afce5484_57 .day 15, check_4ba1afce5484_57 .day 16, check_4ba1afce5484_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第七十九条　业主委员会可以向住宅专项维修资金代管部门提出申请，将不低于住宅专项维修资金百分之八十的款项转存为一年以上的定期存款，住宅专项维修资金代管部门应当自收到申请之日起五个工作日内予以办理。利息计入相关业主的住宅专项维修资金分户账。
住宅专项维修资金代管部门应当将住宅专项维修资金保值增值情况向业主公开，业主有权查询本人的住宅专项维修资金结存情况。
住宅专项维修资金代管部门应当根据维修资金的使用计划和本条第一款、第二款的规定，履行维修资金保值增值的责任。具体办法由省物业管理行政主管部门、省财政行政主管部门自本条例施行之日起一年内制定。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_4ba1afce5484_79 := remaining .workday 5
theorem rule_4ba1afce5484_79 (used : Nat) :
    (∃ r : Int, check_4ba1afce5484_79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4ba1afce5484_79 .workday 4, check_4ba1afce5484_79 .workday 5, check_4ba1afce5484_79 .workday 6, check_4ba1afce5484_79 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第八十四条　违反本条例第四十一条第二款规定，物业服务企业未将物业承接查验情况在物业管理区域内显著位置公告的，由县（市、区）物业管理行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4ba1afce5484_84 := inBand 1000000 10000000
theorem rule_4ba1afce5484_84 (fen : Nat) :
    check_4ba1afce5484_84 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4ba1afce5484_84 999999, check_4ba1afce5484_84 1000000, check_4ba1afce5484_84 10000000, check_4ba1afce5484_84 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第八十六条　违反本条例第五十一条第一款、第二款规定，物业服务企业未在物业管理区域内显著位置公示服务内容、服务标准、收费项目、收费标准、物业费和经营设施收益收支情况、公共水电费分摊情况或者公示失实信息的，由县（市、区）市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4ba1afce5484_86 := inBand 1000000 5000000
theorem rule_4ba1afce5484_86 (fen : Nat) :
    check_4ba1afce5484_86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4ba1afce5484_86 999999, check_4ba1afce5484_86 1000000, check_4ba1afce5484_86 5000000, check_4ba1afce5484_86 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第八十八条　违反本条例第五十七条第一款规定，原物业服务企业未按照规定履行交接义务的，由县（市、区）物业管理行政主管部门责令限期改正；逾期仍不履行交接义务的，对物业服务企业予以通报，处一万元以上十万元以下罚款。
有下列行为之一，由县（市、区）物业管理行政主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款：
（一）违反本条例第五十七条第二款规定，原物业服务企业在业主或者业主大会选聘的新物业服务企业或者决定自行管理的业主接管之前，不维持正常的物业管理秩序的；
（二）违反本条例第五十八条第二款规定，被解聘的物业服务企业拒不撤出物业管理区域的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4ba1afce5484_88 := inBand 1000000 10000000
theorem rule_4ba1afce5484_88 (fen : Nat) :
    check_4ba1afce5484_88 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4ba1afce5484_88 999999, check_4ba1afce5484_88 1000000, check_4ba1afce5484_88 10000000, check_4ba1afce5484_88 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第八十九条　违反本条例第六十三条第三款、第四款规定，建设单位将未出售或者未附赠的车位、车库不优先出租给本区域内业主，或者将多余车位、车库出租给本物业管理区域外使用人的租赁期限超过六个月的，由县（市、区）物业管理行政主管部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上十万元以下罚款。
违反本条例第六十三条第三款规定，建设单位对业主要求承租的车位、车库只售不租的，由县（市、区）物业管理行政主管部门责令限期改正；逾期不改正的，处十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4ba1afce5484_89 := inBand 5000000 10000000
theorem rule_4ba1afce5484_89 (fen : Nat) :
    check_4ba1afce5484_89 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4ba1afce5484_89 4999999, check_4ba1afce5484_89 5000000, check_4ba1afce5484_89 10000000, check_4ba1afce5484_89 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第九十条　违反本条例第六十七条第二款规定，将平时用作停车位的人民防空工程不向业主开放、出租停车位的租赁期限超过三年或者将停车位出售、附赠的，由县级以上人防行政主管部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_4ba1afce5484_90 := inBand 5000000 20000000
theorem rule_4ba1afce5484_90 (fen : Nat) :
    check_4ba1afce5484_90 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_4ba1afce5484_90 4999999, check_4ba1afce5484_90 5000000, check_4ba1afce5484_90 20000000, check_4ba1afce5484_90 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第十七条　特种设备检验机构应当在收到特种设备使用单位检验申请后五个工作日内，与申请人约定现场检验时间，按期实施检验，并在安全技术规范规定的时间内出具检验报告。
工作日数余量 · 「五个工作日内」
-/
def check_0f7841316b79_17 := remaining .workday 5
theorem rule_0f7841316b79_17 (used : Nat) :
    (∃ r : Int, check_0f7841316b79_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0f7841316b79_17 .workday 4, check_0f7841316b79_17 .workday 5, check_0f7841316b79_17 .workday 6, check_0f7841316b79_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第三十五条　特种设备安全监督管理部门在依法履行监督检查职责时，可以进入现场进行检查。有下列情形之一的，特种设备安全监督管理部门应当进行现场检查：
（一）接到举报或者取得涉嫌违法证据的；
（二）特种设备发生严重事故或者事故频发的；
（三）在举办重大活动的场所使用特种设备的；
（四）已经取得特种设备生产许可，需要进行跟踪检查的；
（五）按照上级特种设备安全监督管理部门或者当地人民政府的要求开展安全检查活动的。
任一情形 · 「有下列情形之一的，特种设备安全监督管理部门应当进行现场检查：」
-/
def check_0f7841316b79_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0f7841316b79_35 (x1 x2 x3 x4 x5 : Bool) :
    check_0f7841316b79_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0f7841316b79_35, and_assoc]
example : (check_0f7841316b79_35 false false false false false, check_0f7841316b79_35 false false false false true, check_0f7841316b79_35 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第三十六条　有下列情形之一的，特种设备安全监督管理部门可以决定对有关特种设备予以查封、扣押：
（一）有证据表明特种设备不符合安全技术规范的；
（二）特种设备存在严重事故隐患的；
（三）达到报废条件或者已经报废的特种设备流入市场的。
任一情形 · 「有下列情形之一的，特种设备安全监督管理部门可以决定对有关特种设备予以查封、扣押：」
-/
def check_0f7841316b79_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0f7841316b79_36 (x1 x2 x3 : Bool) :
    check_0f7841316b79_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0f7841316b79_36, and_assoc]
example : (check_0f7841316b79_36 false false false, check_0f7841316b79_36 false false true, check_0f7841316b79_36 true false false) =
    (false, true, true) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第四十一条　违反本条例第九条规定，特种设备销售单位销售相关技术资料和文件不齐全的特种设备的，由特种设备安全监督管理部门责令停止销售，限期改正；逾期未改正的，处二万元以上二十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_0f7841316b79_41 := inBand 2000000 20000000
theorem rule_0f7841316b79_41 (fen : Nat) :
    check_0f7841316b79_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0f7841316b79_41 1999999, check_0f7841316b79_41 2000000, check_0f7841316b79_41 20000000, check_0f7841316b79_41 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第四十二条　违反本条例第十条规定，销售、转让使用过的特种设备，未向购买者或者受让者提供原使用单位的特种设备使用登记注销证明、安全技术档案和监督检验或者定期检验合格证明的，由特种设备安全监督管理部门责令停止销售、转让，限期改正；逾期未改正的，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_0f7841316b79_42 := inBand 2000000 20000000
theorem rule_0f7841316b79_42 (fen : Nat) :
    check_0f7841316b79_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0f7841316b79_42 1999999, check_0f7841316b79_42 2000000, check_0f7841316b79_42 20000000, check_0f7841316b79_42 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第四十三条　违反本条例第十一条规定，有下列行为之一的，由特种设备安全监督管理部门责令改正，可以处二千元以上一万元以下罚款：
（一）特种设备出租单位未向特种设备承租单位提供相关证明的；
（二）证明文件不齐全，特种设备承租单位将特种设备投入使用的；
（三）证明文件不齐全，场地经营管理单位允许特种设备进场使用的。
任一情形 · 「违反本条例第十一条规定，有下列行为之一的，由特种设备安全监督管理部门责令改正，可以处二千元以上一万元以下罚款：」
-/
def check_0f7841316b79_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0f7841316b79_43 (x1 x2 x3 : Bool) :
    check_0f7841316b79_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0f7841316b79_43, and_assoc]
example : (check_0f7841316b79_43 false false false, check_0f7841316b79_43 false false true, check_0f7841316b79_43 true false false) =
    (false, true, true) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第四十五条　违反本条例规定，特种设备检验机构有下列行为之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款：
（一）违反第十七条规定，未按期实施检验或者未在安全技术规范规定的时间内出具检验报告的；
（二）违反第二十七条规定，未提出书面意见的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0f7841316b79_45 := inBand 1000000 5000000
theorem rule_0f7841316b79_45 (fen : Nat) :
    check_0f7841316b79_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0f7841316b79_45 999999, check_0f7841316b79_45 1000000, check_0f7841316b79_45 5000000, check_0f7841316b79_45 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第四十七条　违反本条例第二十六条规定，电梯制造单位未向电梯使用单位提供电梯备品备件，未明示备品备件、维修价格和质保期，未提供必要的电梯安全运行、修理、维护保养的技术帮助，或者设置技术障碍影响电梯正常运行的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0f7841316b79_47 := inBand 1000000 5000000
theorem rule_0f7841316b79_47 (fen : Nat) :
    check_0f7841316b79_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0f7841316b79_47 999999, check_0f7841316b79_47 1000000, check_0f7841316b79_47 5000000, check_0f7841316b79_47 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第四十八条　违反本条例第二十九条规定，电梯使用单位未对电梯层门钥匙、电梯轿厢内操纵箱钥匙和电梯启动钥匙实施统一管理的，由特种设备安全监督管理部门责令限期改正，对电梯使用单位处二千元以上二万元以下罚款，并可以对主要负责人处一千元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0f7841316b79_48 := inBand 200000 2000000
theorem rule_0f7841316b79_48 (fen : Nat) :
    check_0f7841316b79_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0f7841316b79_48 199999, check_0f7841316b79_48 200000, check_0f7841316b79_48 2000000, check_0f7841316b79_48 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文
第三十三条　雇佣他人冒名献血的，由县级以上地方卫生健康行政部门对单位处以五千元以上二万元以下罚款，对个人处以一百元以上一千元以下罚款，所在单位或者上级主管部门应当对有关责任人员给予处分。
伪造、涂改、出卖、转让、出借献血证件的，由县级以上地方卫生健康行政部门处以一百元以上一千元以下罚款；其中以牟利为目的的，由县级以上地方卫生健康行政部门没收违法所得，并处以一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1d40a7474914_33 := inBand 500000 2000000
theorem rule_1d40a7474914_33 (fen : Nat) :
    check_1d40a7474914_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1d40a7474914_33 499999, check_1d40a7474914_33 500000, check_1d40a7474914_33 2000000, check_1d40a7474914_33 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文
第三十五条　医疗机构有下列行为之一的，由县级以上地方卫生健康行政部门给予警告，并处以一千元以上一万元以下罚款：
（一）使用非法机构提供的血液的；
（二）接受单采血浆站或者血液制品生产单位提供的血液及其成分的。
任一情形 · 「医疗机构有下列行为之一的，由县级以上地方卫生健康行政部门给予警告，并处以一千元以上一万元以下罚款：」
-/
def check_1d40a7474914_35 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1d40a7474914_35 (x1 x2 : Bool) :
    check_1d40a7474914_35 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1d40a7474914_35]
example : (check_1d40a7474914_35 false false, check_1d40a7474914_35 false true, check_1d40a7474914_35 true false) =
    (false, true, true) := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文
第三十六条　有下列行为之一的，由县级以上地方卫生健康行政部门予以取缔，没收违法所得，可以并处一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）血站、医疗机构出售无偿献血的血液的；
（三）非法组织他人出卖血液的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1d40a7474914_36 := inBand 1000000 10000000
theorem rule_1d40a7474914_36 (fen : Nat) :
    check_1d40a7474914_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1d40a7474914_36 999999, check_1d40a7474914_36 1000000, check_1d40a7474914_36 10000000, check_1d40a7474914_36 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文
第二十四条　生产经营单位违反本条例第八条、第九条、第十一条规定，有下列情形之一的，由负有安全生产监督管理职责的部门责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
（一）未制定安全风险分级管控制度的；
（二）未组织对安全风险进行辨识评估，确定或者调整安全风险等级的；
（三）未对安全风险制定管控措施的；
（四）未落实安全风险管控措施的。
生产经营单位违反本条例第十条的规定，对较大以上安全风险排查有遗漏的，由负有安全生产监督管理职责的部门责令限期改正；逾期未改正的，处五千元以上二万元以下的罚款，对直接负责的主管人员和其他直接责任人员处一千元以上五千元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_b926d136596c_24 := inBand 10000000 20000000
theorem rule_b926d136596c_24 (fen : Nat) :
    check_b926d136596c_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_b926d136596c_24 9999999, check_b926d136596c_24 10000000, check_b926d136596c_24 20000000, check_b926d136596c_24 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文
第二十五条　生产经营单位违反本条例第十三条、第十四条规定，未定期报告较大以上安全风险的，由负有安全生产监督管理职责的部门责令限期改正；逾期未改正的，处五千元以上二万元以下的罚款，对主要负责人、直接责任人员处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_b926d136596c_25 := inBand 500000 2000000
theorem rule_b926d136596c_25 (fen : Nat) :
    check_b926d136596c_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b926d136596c_25 499999, check_b926d136596c_25 500000, check_b926d136596c_25 2000000, check_b926d136596c_25 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文
第二十九条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_b926d136596c_29 := reached 20241101
theorem rule_b926d136596c_29 (d : Nat) (h : check_b926d136596c_29 d) (later : Nat) (le : d ≤ later) :
    check_b926d136596c_29 later := reached_later h le
example : ¬ check_b926d136596c_29 20241031 ∧ check_b926d136596c_29 20241101 := by
  unfold check_b926d136596c_29 reached
  decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文
第六十八条　实行排污许可重点管理的排污单位依法应当安装、使用、维护污染物排放自动监测设备，开展监控、自动监测，并与生态环境主管部门的监控设备联网。自动监测设备应当通过国家监测仪器适用性检验，其验收的期限、要求等应当按照国家有关规定执行。自动监测设备不能正常运行的，排污单位应当于故障发生后十二小时内向所在地生态环境主管部门报告，并于五个工作日内恢复正常运行；不能正常运行期间，应当按照有关规定采取人工监测的方式进行监测，并向所在地生态环境主管部门报送监测数据。
鼓励其他排污单位安装、使用、维护污染物排放自动监测设备，并与生态环境主管部门的监控设备联网。对未实行自动监测的污染物，排污单位应当按照有关规定进行人工监测，并保存原始监测记录。
排污单位应当按照规定向社会公开自动和人工监测数据。
工作日数余量 · 「五个工作日内」
-/
def check_494db03361b4_68 := remaining .workday 5
theorem rule_494db03361b4_68 (used : Nat) :
    (∃ r : Int, check_494db03361b4_68 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_494db03361b4_68 .workday 4, check_494db03361b4_68 .workday 5, check_494db03361b4_68 .workday 6, check_494db03361b4_68 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文
第八十三条　违反本条例第六十一条第三款规定，室外灯光广告、照明设备不符合国家和省环境照明技术规范的要求，影响周围居民正常生活的，由生态环境主管部门或者设区的市、县级人民政府确定的部门责令限期改正；逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_494db03361b4_83 := inBand 2000000 5000000
theorem rule_494db03361b4_83 (fen : Nat) :
    check_494db03361b4_83 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_494db03361b4_83 1999999, check_494db03361b4_83 2000000, check_494db03361b4_83 5000000, check_494db03361b4_83 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文
第八十四条　违反本条例第六十七条第一款规定，从事生态环境监测设备运营维护、环境污染治理的机构在有关生态环境服务活动中弄虚作假的，由生态环境主管部门或者其他负有生态环境保护监督管理职责的部门没收违法所得，并处十万元以上五十万元以下罚款；情节严重的，并处五十万元以上二百万元以下罚款，有许可证的吊销许可证，禁止从事生态环境监测设备运营维护、环境污染治理业务，报经有批准权的人民政府批准，责令停业、关闭。对直接负责的主管人员和其他直接责任人员由生态环境主管部门或者其他负有生态环境保护监督管理职责的部门处一万元以上五万元以下罚款，五年内禁止从事本款规定的业务；情节严重的，十年内禁止从事本款规定的业务。
违反本条例第六十七条第二款规定，有关单位或者个人指使或者变相指使第三方机构弄虚作假的，由生态环境主管部门或者其他负有生态环境保护监督管理职责的部门责令改正，处十万元以上五十万元以下罚款；对直接负责的主管人员和其他直接责任人员由生态环境主管部门或者其他负有生态环境保护监督管理职责的部门给予警告，并处一万元以上十万元以下罚款。对企业事业单位和其他生产经营者指使其委托的生态环境监测机构弄虚作假的处罚，依照《中华人民共和国生态环境法典》相关规定执行。
罚款区间 · 「五十万元以上二百万元以下罚款」
-/
def check_494db03361b4_84 := inBand 50000000 200000000
theorem rule_494db03361b4_84 (fen : Nat) :
    check_494db03361b4_84 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (check_494db03361b4_84 49999999, check_494db03361b4_84 50000000, check_494db03361b4_84 200000000, check_494db03361b4_84 200000001) =
    (false, true, true, false) := by decide

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文
第三十三条　违反本条例规定，有下列情形之一的，由卫生健康（疾病预防控制）部门责令改正，予以警告，并可以处五百元以上五千元以下罚款：
（一）安排未取得健康合格证明的人员直接从事供、管水工作以及水质处理器、滤芯及其组件的生产、维护的；
（二）涉水产品标签、说明书未按照规定标注技术参数的；
（三）现制现售饮用水水质不符合相应的卫生标准、卫生规范的。
任一情形 · 「违反本条例规定，有下列情形之一的，由卫生健康（疾病预防控制）部门责令改正，予以警告，并可以处五百元以上五千元以下罚款：」
-/
def check_9ee561c83228_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9ee561c83228_33 (x1 x2 x3 : Bool) :
    check_9ee561c83228_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9ee561c83228_33, and_assoc]
example : (check_9ee561c83228_33 false false false, check_9ee561c83228_33 false false true, check_9ee561c83228_33 true false false) =
    (false, true, true) := by decide

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文
第三十四条　违反本条例规定，有下列情形之一的，由卫生健康（疾病预防控制）部门责令改正，没收违法所得，并处五千元以上三万元以下罚款：
（一）集中式供水单位、二次供水设施管理单位、现制现售饮用水经营者使用应当取得而未取得卫生许可的涉水产品的；
（二）涉水产品生产企业未按照卫生许可批准的技术参数组织生产的；
（三）现制现售饮用水经营者、涉水产品经营者擅自增加、减少、改变涉水产品的水处理单元或者部件的。
任一情形 · 「违反本条例规定，有下列情形之一的，由卫生健康（疾病预防控制）部门责令改正，没收违法所得，并处五千元以上三万元以下罚款：」
-/
def check_9ee561c83228_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9ee561c83228_34 (x1 x2 x3 : Bool) :
    check_9ee561c83228_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9ee561c83228_34, and_assoc]
example : (check_9ee561c83228_34 false false false, check_9ee561c83228_34 false false true, check_9ee561c83228_34 true false false) =
    (false, true, true) := by decide

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文
第三十六条　违反本条例规定，二次供水设施管理单位未按照规定管理，导致供水水质不符合国家生活饮用水卫生标准的，由卫生健康（疾病预防控制）、城乡供水部门按照各自职责责令改正，可以处五千元以上二万元以下罚款。
违反本条例规定，集中式供水水质不符合国家生活饮用水卫生标准的，由卫生健康（疾病预防控制）、城乡供水部门按照各自职责责令改正，没收违法所得，对集中式供水单位并处五万元以上二十万元以下罚款，对规模供水加压泵站、管道分质供水单位并处二万元以上五万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；已取得卫生许可证的，原发证部门可以依法吊销卫生许可证；对直接负责的主管人员和其他直接责任人员依法追究责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_9ee561c83228_36 := inBand 500000 2000000
theorem rule_9ee561c83228_36 (fen : Nat) :
    check_9ee561c83228_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9ee561c83228_36 499999, check_9ee561c83228_36 500000, check_9ee561c83228_36 2000000, check_9ee561c83228_36 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文
第三十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_9ee561c83228_39 := reached 20250101
theorem rule_9ee561c83228_39 (d : Nat) (h : check_9ee561c83228_39 d) (later : Nat) (le : d ≤ later) :
    check_9ee561c83228_39 later := reached_later h le
example : ¬ check_9ee561c83228_39 20241231 ∧ check_9ee561c83228_39 20250101 := by
  unfold check_9ee561c83228_39 reached
  decide

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文
第五十八条　违反本条例第三十五条第一款规定，危害电力设施；或者违反本条例第三十五条第二款规定，在电力设施保护区范围内未经同意放飞无人机，或者虽经同意但未采取安全措施危害电力设施的，由电力行政管理部门责令改正；拒不改正的，处一百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_f19cabe5c762_58 := inBand 10000 100000
theorem rule_f19cabe5c762_58 (fen : Nat) :
    check_f19cabe5c762_58 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_f19cabe5c762_58 9999, check_f19cabe5c762_58 10000, check_f19cabe5c762_58 100000, check_f19cabe5c762_58 100001) =
    (false, true, true, false) := by decide

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文
第三十一条　负有知识产权管理职责的部门在查处知识产权违法行为过程中，认为涉嫌构成犯罪，需要移送公安机关处理的，应当在作出移送决定之日起二十四小时内将案件移送公安机关。
公安机关在办理涉嫌知识产权犯罪案件时，认为不构成犯罪或者犯罪事实显著轻微不需要追究刑事责任，但应当给予行政处罚的，应当在作出不予立案或者撤销案件决定之日起七个工作日内将案件移送负有知识产权管理职责的部门。
工作日数余量 · 「七个工作日内」
-/
def check_62f02681b3e1_31 := remaining .workday 7
theorem rule_62f02681b3e1_31 (used : Nat) :
    (∃ r : Int, check_62f02681b3e1_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_62f02681b3e1_31 .workday 6, check_62f02681b3e1_31 .workday 7, check_62f02681b3e1_31 .workday 8, check_62f02681b3e1_31 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文
第六十二条　电子商务平台经营者违反本条例第三十九条第二款规定，对权利人依法维权设置不合理条件或者障碍的，由负有知识产权管理职责的部门根据职责责令限期改正，可以处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_62f02681b3e1_62 := inBand 2000000 10000000
theorem rule_62f02681b3e1_62 (fen : Nat) :
    check_62f02681b3e1_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_62f02681b3e1_62 1999999, check_62f02681b3e1_62 2000000, check_62f02681b3e1_62 10000000, check_62f02681b3e1_62 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文
第六十三条　展会主办方、承办方违反本条例第四十一条第一款第一项至第四项规定，未履行知识产权保护相关义务的，由负有知识产权管理职责的部门根据职责责令限期改正；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_62f02681b3e1_63 := inBand 2000000 10000000
theorem rule_62f02681b3e1_63 (fen : Nat) :
    check_62f02681b3e1_63 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_62f02681b3e1_63 1999999, check_62f02681b3e1_63 2000000, check_62f02681b3e1_63 10000000, check_62f02681b3e1_63 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文
第二十八条　未按照规定办理社会保险登记、变更登记、注销登记，或者未按照规定申报应缴纳的社会保险费数额的，由社会保险行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员可以处以一千元以上五千元以下的罚款；情节特别严重的，对直接负责的主管人员和其他直接责任人员可以处以五千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_5503d16dbad6_28 := inBand 100000 500000
theorem rule_5503d16dbad6_28 (fen : Nat) :
    check_5503d16dbad6_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5503d16dbad6_28 99999, check_5503d16dbad6_28 100000, check_5503d16dbad6_28 500000, check_5503d16dbad6_28 500001) =
    (false, true, true, false) := by decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文
第二十九条　伪造、变造、故意毁灭有关账册、材料，或者不设账册，致使社会保险费缴费基数无法确定的，除依照有关法律、行政法规的规定征缴和加收滞纳金，给予行政处罚、纪律处分、刑事处罚外，由社会保险行政部门或者税务机关对直接负责的主管人员和其他直接责任人员处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5503d16dbad6_29 := inBand 500000 2000000
theorem rule_5503d16dbad6_29 (fen : Nat) :
    check_5503d16dbad6_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5503d16dbad6_29 499999, check_5503d16dbad6_29 500000, check_5503d16dbad6_29 2000000, check_5503d16dbad6_29 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文
第三十一条　缴费单位和有关人员不提供或者不如实提供与缴纳社会保险费有关的用人情况、工资表、财务报表、纳税申报表等资料的，由社会保险行政部门或者税务机关责令限期改正，对缴费单位处以五千元以上二万元以下罚款，并可以对直接负责的主管人员和其他直接责任人员处以一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_5503d16dbad6_31 := inBand 500000 2000000
theorem rule_5503d16dbad6_31 (fen : Nat) :
    check_5503d16dbad6_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5503d16dbad6_31 499999, check_5503d16dbad6_31 500000, check_5503d16dbad6_31 2000000, check_5503d16dbad6_31 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文
第六十一条　公共信用信息工作机构、公共信用信息提供单位、市场信用信息采集单位处理信用信息，应当符合法律、行政法规的规定以及与信用主体的约定，不得有下列行为：
（一）非法买卖、窃取信用信息，以欺诈、利诱、胁迫等手段获取信用信息；
（二）未经授权、强制授权或者一次性授权终身采集、使用自然人的信用信息；
（三）虚构、篡改、违规删除信用信息；
（四）非法提供、披露、使用信用信息；
（五）泄露在业务开展过程中知悉的国家秘密、商业秘密和个人隐私。
禁止行为 · 「公共信用信息工作机构、公共信用信息提供单位、市场信用信息采集单位处理信用信息，应当符合法律、行政法规的规定以及与信用主体的约定，不得有下列行为：」
-/
def check_1e7b9c7ee0a1_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e7b9c7ee0a1_61 (x1 x2 x3 x4 x5 : Bool) :
    check_1e7b9c7ee0a1_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e7b9c7ee0a1_61, and_assoc]
example : (check_1e7b9c7ee0a1_61 false false false false false, check_1e7b9c7ee0a1_61 false false false false true, check_1e7b9c7ee0a1_61 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文
第七十条　违反本条例规定，市场信用信息采集单位有下列行为之一的，由社会信用综合管理部门或者相关监督管理部门按照管理权限责令限期改正，没收违法所得，对单位并处五万元以上十万元以下罚款，情节严重的，处十万元以上二十万元以下罚款；对负有直接责任的工作人员处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；造成信用主体合法权益损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任：
（一）非法买卖、窃取信用信息；
（二）以欺诈、利诱、胁迫等手段非法获取信用信息；
（三）未经授权、强制授权或者一次性授权终身采集、使用自然人的信用信息；
（四）虚构、篡改信用信息；
（五）非法提供、使用信用信息；
（六）泄露在业务开展过程中知悉的国家秘密、商业秘密和个人隐私；
（七）在提供信用服务中虚假评价信用主体信用状况；
（八）信用服务机构明知失信信息停止公示，不停止使用或者未及时在其对外提供服务的平台上撤除该失信信息。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1e7b9c7ee0a1_70 := inBand 5000000 10000000
theorem rule_1e7b9c7ee0a1_70 (fen : Nat) :
    check_1e7b9c7ee0a1_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1e7b9c7ee0a1_70 4999999, check_1e7b9c7ee0a1_70 5000000, check_1e7b9c7ee0a1_70 10000000, check_1e7b9c7ee0a1_70 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文
第五十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a6691669b07e_55 := reached 20240101
theorem rule_a6691669b07e_55 (d : Nat) (h : check_a6691669b07e_55 d) (later : Nat) (le : d ≤ later) :
    check_a6691669b07e_55 later := reached_later h le
example : ¬ check_a6691669b07e_55 20231231 ∧ check_a6691669b07e_55 20240101 := by
  unfold check_a6691669b07e_55 reached
  decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第二十一条　易制毒化学品生产、使用企业应当如实登记本企业生产、使用第一类、第二类易制毒化学品的从业人员的姓名、身份证号码、住址、联系方式等个人信息（以下简称个人信息），并自用工之日起三十日内，将登记信息向所在地县（市、区）应急管理部门、市场监督管理部门和公安机关报告。
日数余量 · 「自用工之日起三十日内」
-/
def check_e3534dd3b7ce_21 := remaining .day 30
theorem rule_e3534dd3b7ce_21 (used : Nat) :
    (∃ r : Int, check_e3534dd3b7ce_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e3534dd3b7ce_21 .day 29, check_e3534dd3b7ce_21 .day 30, check_e3534dd3b7ce_21 .day 31, check_e3534dd3b7ce_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第二十二条　化工企业出租、转让其反应釜等设施设备的，应当按照有关规定如实登记承租或者受让企业名称、营业执照注册号，承租人或者受让人个人信息，出租期限、转让时间，出租或者转让设施设备的主要用途等情况，并自出租或者转让协议签订之日起七日内，将登记信息向所在地县（市、区）应急管理部门和公安机关报告。
日数余量 · 「自出租或者转让协议签订之日起七日内」
-/
def check_e3534dd3b7ce_22 := remaining .day 7
theorem rule_e3534dd3b7ce_22 (used : Nat) :
    (∃ r : Int, check_e3534dd3b7ce_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e3534dd3b7ce_22 .day 6, check_e3534dd3b7ce_22 .day 7, check_e3534dd3b7ce_22 .day 8, check_e3534dd3b7ce_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第三十一条　鼓励吸毒成瘾人员自行戒除毒瘾。吸毒人员可以自行到具有资质的戒毒医疗机构接受戒毒治疗。
戒毒医疗机构应当与自愿戒毒人员或者其监护人签订自愿戒毒协议，登记自愿戒毒人员的个人信息以及吸食毒品类型、戒毒期限等信息，并自协议签订之日起七日内将有关信息向所在地县（市、区）公安机关报告。
公安机关、戒毒医疗机构应当对自愿戒毒人员的个人信息予以保密。
日数余量 · 「自协议签订之日起七日内」
-/
def check_e3534dd3b7ce_31 := remaining .day 7
theorem rule_e3534dd3b7ce_31 (used : Nat) :
    (∃ r : Int, check_e3534dd3b7ce_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e3534dd3b7ce_31 .day 6, check_e3534dd3b7ce_31 .day 7, check_e3534dd3b7ce_31 .day 8, check_e3534dd3b7ce_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第三十二条　符合参加戒毒药物维持治疗条件的戒毒人员，由本人向戒毒药物维持治疗机构提出申请并经登记后，可以参加戒毒药物维持治疗。
戒毒药物维持治疗机构应当将登记参加药物维持治疗人员的个人信息，自登记之日起七日内向所在地县（市、区）公安机关报告。
日数余量 · 「自登记之日起七日内」
-/
def check_e3534dd3b7ce_32 := remaining .day 7
theorem rule_e3534dd3b7ce_32 (used : Nat) :
    (∃ r : Int, check_e3534dd3b7ce_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e3534dd3b7ce_32 .day 6, check_e3534dd3b7ce_32 .day 7, check_e3534dd3b7ce_32 .day 8, check_e3534dd3b7ce_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第五十二条　服务场所违反本条例规定，未在大厅、包间（厢）的显著位置张贴禁毒警示标志，未在显示屏播放禁毒宣传片，或者未对本场所从业人员进行毒品预防教育培训的，由县（市、区）公安机关责令改正，给予警告。
服务场所未填写禁毒巡查记录，或者发现本场所内有贩卖、吸食、注射毒品等违法犯罪活动未立即向公安机关报告的，由县（市、区）公安机关责令改正，给予警告；情节严重的，责令停业整顿一个月至三个月，可以并处一千元以上一万元以下罚款。
服务场所及其从业人员违反本条例规定，为进入本场所的人员实施毒品违法犯罪行为提供条件的，由县（市、区）公安机关没收违法所得和非法财物，责令停业整顿三个月至六个月；情节严重的，对直接负责的主管人员和其他直接责任人员处以一万元以上二万元以下罚款，已经取得经营许可证件的，由原发证机关依法吊销相关经营许可证件。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e3534dd3b7ce_52 := inBand 100000 1000000
theorem rule_e3534dd3b7ce_52 (fen : Nat) :
    check_e3534dd3b7ce_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e3534dd3b7ce_52 99999, check_e3534dd3b7ce_52 100000, check_e3534dd3b7ce_52 1000000, check_e3534dd3b7ce_52 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第五十三条　易制毒化学品生产、使用企业和化工企业违反本条例规定，未如实登记并报告相关信息的，由县（市、区）应急管理部门、市场监督管理部门和公安机关依法记入信用档案，并按照各自职责，责令改正，可以处以五百元以上五千元以下罚款；情节严重的，处以五千元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_e3534dd3b7ce_53 := inBand 50000 500000
theorem rule_e3534dd3b7ce_53 (fen : Nat) :
    check_e3534dd3b7ce_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e3534dd3b7ce_53 49999, check_e3534dd3b7ce_53 50000, check_e3534dd3b7ce_53 500000, check_e3534dd3b7ce_53 500001) =
    (false, true, true, false) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第五十五条　房屋出租人违反本条例规定，发现出租房屋内有吸食、注射毒品等违法活动，未立即向公安机关报告的，由县（市、区）公安机关给予警告，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_e3534dd3b7ce_55 := inBand 20000 50000
theorem rule_e3534dd3b7ce_55 (fen : Nat) :
    check_e3534dd3b7ce_55 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_e3534dd3b7ce_55 19999, check_e3534dd3b7ce_55 20000, check_e3534dd3b7ce_55 50000, check_e3534dd3b7ce_55 50001) =
    (false, true, true, false) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第五十六条　违反规定发布易制毒化学品销售信息的，由县（市、区）公安机关处以五千元以上五万元以下罚款；传授制毒方法，尚未构成犯罪的，由县（市、区）公安机关没收违法所得和非法财物，并处以一万元以上十万元以下罚款。
媒体单位、互联网信息服务提供者违反本条例规定，发现涉毒广告、涉毒销售信息或者传授制毒方法信息，未立即向公安机关报告的，由县（市、区）公安机关处以二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_e3534dd3b7ce_56 := inBand 500000 5000000
theorem rule_e3534dd3b7ce_56 (fen : Nat) :
    check_e3534dd3b7ce_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e3534dd3b7ce_56 499999, check_e3534dd3b7ce_56 500000, check_e3534dd3b7ce_56 5000000, check_e3534dd3b7ce_56 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文
第四十九条　违反本条例第二十六条第一款规定，未向购种者开具销售凭证的，由县级以上地方人民政府农业、林业主管部门责令改正；拒不改正的，由县级以上地方人民政府农业、林业主管部门处以五百元以上二千元以下罚款。
违反本条例第二十六条第二款规定，销售种子的标签没有按照审定公告、引种备案信息标注适宜种植的生态区域的，由县级以上地方人民政府农业、林业主管部门责令改正，并处二千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_29db3561825c_49 := inBand 50000 200000
theorem rule_29db3561825c_49 (fen : Nat) :
    check_29db3561825c_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_29db3561825c_49 49999, check_29db3561825c_49 50000, check_29db3561825c_49 200000, check_29db3561825c_49 200001) =
    (false, true, true, false) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第十六条　从事政策性粮食经营活动，不得有下列行为：
（一）虚报、瞒报政策性粮食收储数量；
（二）擅自串换政策性粮食品种、变更储存地点；
（三）拒不执行或者擅自改变地方政府储备粮轮换计划、动用命令；
（四）因管理不善造成政策性粮食降等、损失、超耗等储存事故；
（五）擅自动用政策性粮食，以政策性粮食作担保、债务清偿或者改变政策性粮食指定用途；
（六）在政策性粮食出库时掺杂使假、以次充好，调换标的，拒不执行出库指令或者阻挠出库；
（七）采取以陈顶新、先收后转等不正当手段套取粮食价差、财政补贴或者骗取政策性粮食贷款；
（八）挤占、挪用政策性粮食贷款；
（九）购买国家限定用途的政策性粮食，违规倒卖或者改变规定用途；
（十）违反法律、法规规定的其他行为。
禁止行为 · 「从事政策性粮食经营活动，不得有下列行为：」
-/
def check_41ab8e815aa6_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_41ab8e815aa6_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_41ab8e815aa6_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_41ab8e815aa6_16, and_assoc]
example : (check_41ab8e815aa6_16 false false false false false false false false false false, check_41ab8e815aa6_16 false false false false false false false false false true, check_41ab8e815aa6_16 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第五十七条　违反本条例第十六条规定的，由粮食部门责令改正，给予警告，没收违法所得，并处以五十万元以上二百万元以下罚款；情节严重的，并处以二百万元以上五百万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上二百万元以下罚款」
-/
def check_41ab8e815aa6_57 := inBand 50000000 200000000
theorem rule_41ab8e815aa6_57 (fen : Nat) :
    check_41ab8e815aa6_57 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (check_41ab8e815aa6_57 49999999, check_41ab8e815aa6_57 50000000, check_41ab8e815aa6_57 200000000, check_41ab8e815aa6_57 200000001) =
    (false, true, true, false) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第五十八条　违反本条例第十七条规定，粮食经营主体未建立粮食经营台账的，由粮食部门责令改正，给予警告，可以并处二十万元以下罚款；情节严重的，并处以二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_41ab8e815aa6_58 := inBand 20000000 50000000
theorem rule_41ab8e815aa6_58 (fen : Nat) :
    check_41ab8e815aa6_58 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_41ab8e815aa6_58 19999999, check_41ab8e815aa6_58 20000000, check_41ab8e815aa6_58 50000000, check_41ab8e815aa6_58 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第五十九条　违反本条例第三十九条规定，未经批准擅自拆除、迁移粮食仓储物流设施或者擅自改变其用途的，由粮食仓储物流设施所在地粮食部门依照职责责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状、不采取其他补救措施的，对单位处五万元以上五十万元以下罚款，对个人处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_41ab8e815aa6_59 := inBand 5000000 50000000
theorem rule_41ab8e815aa6_59 (fen : Nat) :
    check_41ab8e815aa6_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_41ab8e815aa6_59 4999999, check_41ab8e815aa6_59 5000000, check_41ab8e815aa6_59 50000000, check_41ab8e815aa6_59 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第六十条　违反本条例第四十八条规定，粮食经营主体未按照规定定向处置超标粮食的，由粮食等部门责令改正，没收违法所得；违法经营的粮食货值金额不足一万元的，并处以一万元以上五万元以下罚款，货值金额一万元以上的，并处以货值金额一倍以上五倍以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_41ab8e815aa6_60 := inBand 1000000 5000000
theorem rule_41ab8e815aa6_60 (fen : Nat) :
    check_41ab8e815aa6_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_41ab8e815aa6_60 999999, check_41ab8e815aa6_60 1000000, check_41ab8e815aa6_60 5000000, check_41ab8e815aa6_60 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文
第二十七条　精神障碍的住院治疗实行自愿原则。
诊断结论、病情评估表明就诊者为严重精神障碍患者，并有下列情形之一，应当依法对其实施住院治疗：
（一）已经发生伤害自身的行为，或者有伤害自身的危险的；
（二）已经发生危害他人安全的行为，或者有危害他人安全的危险的。
任一情形 · 「诊断结论、病情评估表明就诊者为严重精神障碍患者，并有下列情形之一，应当依法对其实施住院治疗：」
-/
def check_ac36e71ba5c1_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ac36e71ba5c1_27 (x1 x2 : Bool) :
    check_ac36e71ba5c1_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ac36e71ba5c1_27]
example : (check_ac36e71ba5c1_27 false false, check_ac36e71ba5c1_27 false true, check_ac36e71ba5c1_27 true false) =
    (false, true, true) := by decide

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文
第十六条　不可移动红色物质资源保护范围内禁止下列行为：
（一）生产、存储易燃易爆物品、危险化学品、放射性物品等危险物品；
（二）有损不可移动红色物质资源安全的工程建设或者爆破、钻探、挖掘等作业；
（三）违法排放污染物，倾倒、焚烧垃圾和其他废弃物；
（四）有损不可移动红色物质资源环境氛围的商业、娱乐等活动；
（五）其他有损不可移动红色物质资源安全和环境氛围的行为。
禁止行为 · 「不可移动红色物质资源保护范围内禁止下列行为：」
-/
def check_0b778cd6cc46_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0b778cd6cc46_16 (x1 x2 x3 x4 x5 : Bool) :
    check_0b778cd6cc46_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0b778cd6cc46_16, and_assoc]
example : (check_0b778cd6cc46_16 false false false false false, check_0b778cd6cc46_16 false false false false true, check_0b778cd6cc46_16 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文
第五十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_0b778cd6cc46_54 := reached 20240301
theorem rule_0b778cd6cc46_54 (d : Nat) (h : check_0b778cd6cc46_54 d) (later : Nat) (le : d ≤ later) :
    check_0b778cd6cc46_54 later := reached_later h le
example : ¬ check_0b778cd6cc46_54 20240229 ∧ check_0b778cd6cc46_54 20240301 := by
  unfold check_0b778cd6cc46_54 reached
  decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第十五条　有下列情形之一的，政府统计机构、有关部门应当告知政府统计调查对象在规定期限内补正：
（一）未按照统计调查制度规定的方式报送统计资料；
（二）以纸介质方式报送统计调查表，没有填表人、统计调查对象单位负责人签字，或者未加盖单位公章；
（三）以数据电文方式报送统计资料，没有电子签名等身份识别标志；
（四）发现报送的统计数据有错误；
（五）其他按照统计调查制度应当补正的情形。
任一情形 · 「有下列情形之一的，政府统计机构、有关部门应当告知政府统计调查对象在规定期限内补正：」
-/
def check_b2af5621c42d_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b2af5621c42d_15 (x1 x2 x3 x4 x5 : Bool) :
    check_b2af5621c42d_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b2af5621c42d_15, and_assoc]
example : (check_b2af5621c42d_15 false false false false false, check_b2af5621c42d_15 false false false false true, check_b2af5621c42d_15 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第二十六条　有下列情形之一的，政府统计调查对象有权拒绝政府统计调查：
（一）未书面告知统计权利和义务；
（二）统计调查项目及其统计调查制度未经批准或者虽经批准但未依法公布；
（三）统计调查表未标明法定标志或者法定标志不完整；
（四）统计调查表超过有效期限；
（五）现场调查时，统计人员未出示政府统计机构或者有关部门颁发的工作证件。
任一情形 · 「有下列情形之一的，政府统计调查对象有权拒绝政府统计调查：」
-/
def check_b2af5621c42d_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b2af5621c42d_26 (x1 x2 x3 x4 x5 : Bool) :
    check_b2af5621c42d_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b2af5621c42d_26, and_assoc]
example : (check_b2af5621c42d_26 false false false false false, check_b2af5621c42d_26 false false false false true, check_b2af5621c42d_26 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第四十二条　违反本条例第十五条第一项、第二项、第三项规定，政府统计调查对象未在规定期限内补正的，由政府统计机构责令补正，给予警告；拒不补正的，对企业事业单位或者其他组织处以二千元以上一万元以下罚款，对个体工商户处以二百元以上一千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b2af5621c42d_42 := inBand 200000 1000000
theorem rule_b2af5621c42d_42 (fen : Nat) :
    check_b2af5621c42d_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b2af5621c42d_42 199999, check_b2af5621c42d_42 200000, check_b2af5621c42d_42 1000000, check_b2af5621c42d_42 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第四十四条　违反本条例第十九条第二款规定，民间统计调查组织超出委托权限或者范围实施统计调查活动的，由政府统计机构责令改正，给予警告，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b2af5621c42d_44 := inBand 1000000 5000000
theorem rule_b2af5621c42d_44 (fen : Nat) :
    check_b2af5621c42d_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b2af5621c42d_44 999999, check_b2af5621c42d_44 1000000, check_b2af5621c42d_44 5000000, check_b2af5621c42d_44 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第四十五条　违反本条例第二十一条规定，民间统计调查组织者有下列行为之一的，由政府统计机构责令停止调查，给予警告，并处一万元以上五万元以下罚款：
（一）强迫调查对象接受调查；
（二）冒用政府统计调查的名义组织实施调查；
（三）欺骗、蒙蔽调查对象；
（四）未经调查对象同意，对外提供、泄露能够识别或者推断单个调查对象身份的信息和数据。
民间统计调查组织者冒用政府统计调查的名义组织实施调查，情节严重的，由政府统计机构处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b2af5621c42d_45 := inBand 1000000 5000000
theorem rule_b2af5621c42d_45 (fen : Nat) :
    check_b2af5621c42d_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b2af5621c42d_45 999999, check_b2af5621c42d_45 1000000, check_b2af5621c42d_45 5000000, check_b2af5621c42d_45 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第四十七条　违反本条例第二十四条规定，有下列情形之一的，由政府统计机构责令停止发布、公开更正，给予警告，可以处以五千元以上二万元以下罚款：
（一）民间统计调查组织者发布伪造、篡改的民间统计调查资料，发布时不按照要求说明相关内容，或者不注明资料来源；
（二）新闻媒体和其他单位、组织对外发布信息引用民间统计调查资料未注明民间统计调查组织者名称，或者伪造、篡改民间统计调查资料。
任一情形 · 「违反本条例第二十四条规定，有下列情形之一的，由政府统计机构责令停止发布、公开更正，给予警告，可以处以五千元以上二万元以下罚款：」
-/
def check_b2af5621c42d_47 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b2af5621c42d_47 (x1 x2 : Bool) :
    check_b2af5621c42d_47 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b2af5621c42d_47]
example : (check_b2af5621c42d_47 false false, check_b2af5621c42d_47 false true, check_b2af5621c42d_47 true false) =
    (false, true, true) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文
第十五条　县级以上地方人民政府规划主管部门依法对建设工程进行规划审查时，应当就设计方案是否达到项目的绿色建筑等级标准征求同级建设主管部门意见；建设主管部门应当在十个工作日内提出意见。未达到项目绿色建筑等级标准的，不得颁发建设工程规划许可证。
工作日数余量 · 「十个工作日内」
-/
def check_8714c60de370_15 := remaining .workday 10
theorem rule_8714c60de370_15 (used : Nat) :
    (∃ r : Int, check_8714c60de370_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_8714c60de370_15 .workday 9, check_8714c60de370_15 .workday 10, check_8714c60de370_15 .workday 11, check_8714c60de370_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文
第五十三条　违反本条例规定，建设单位有下列行为之一的，由建设主管部门责令限期改正，并处二十万元以上五十万元以下罚款：
（一）明示或者暗示设计单位、施工单位违反绿色建筑标准进行设计、施工的；
（二）使用列入禁止使用目录的技术、工艺、材料和设备的；
（三）对不符合绿色建筑标准的民用建筑项目出具竣工验收合格报告的。
任一情形 · 「违反本条例规定，建设单位有下列行为之一的，由建设主管部门责令限期改正，并处二十万元以上五十万元以下罚款：」
-/
def check_8714c60de370_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8714c60de370_53 (x1 x2 x3 : Bool) :
    check_8714c60de370_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8714c60de370_53, and_assoc]
example : (check_8714c60de370_53 false false false, check_8714c60de370_53 false false true, check_8714c60de370_53 true false false) =
    (false, true, true) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文
第五十四条　违反本条例规定，设计单位未按照规定的绿色建筑等级标准设计或者设计选用列入禁止使用目录的技术、工艺、材料和设备的，由建设主管部门责令限期改正，并处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_8714c60de370_54 := inBand 10000000 30000000
theorem rule_8714c60de370_54 (fen : Nat) :
    check_8714c60de370_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_8714c60de370_54 9999999, check_8714c60de370_54 10000000, check_8714c60de370_54 30000000, check_8714c60de370_54 30000001) =
    (false, true, true, false) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文
第五十五条　违反本条例规定，施工单位有下列行为之一的，由建设主管部门责令限期改正，并处十万元以上二十万元以下罚款：
（一）使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、供暖制冷系统、照明设备、非传统水源利用设施、节水器具的；
（二）使用列入禁止使用目录的技术、工艺、材料和设备的。
任一情形 · 「违反本条例规定，施工单位有下列行为之一的，由建设主管部门责令限期改正，并处十万元以上二十万元以下罚款：」
-/
def check_8714c60de370_55 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8714c60de370_55 (x1 x2 : Bool) :
    check_8714c60de370_55 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8714c60de370_55]
example : (check_8714c60de370_55 false false, check_8714c60de370_55 false true, check_8714c60de370_55 true false) =
    (false, true, true) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文
第五十七条　违反本条例规定，建设单位违反建筑节能标准的，由建设主管部门责令改正，处二十万元以上五十万元以下罚款。
设计单位、施工单位、监理单位违反建筑节能标准的，由建设主管部门责令改正，处十万元以上五十万元以下罚款；情节严重的，由颁发资质证书的部门降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_8714c60de370_57 := inBand 20000000 50000000
theorem rule_8714c60de370_57 (fen : Nat) :
    check_8714c60de370_57 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_8714c60de370_57 19999999, check_8714c60de370_57 20000000, check_8714c60de370_57 50000000, check_8714c60de370_57 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文
第三十二条　违反本条例第十六条第一款规定损毁或者非法占用田间基础设施，或者违反本条例第十七条规定损毁田间基础设施未修复的，由县级以上地方人民政府农业行政主管部门责令停止违法行为，限期恢复原状或者修复；逾期未恢复原状或者修复的，依法赔偿损失，并由县级以上地方人民政府农业行政主管部门处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_997d26a5c758_32 := inBand 200000 1000000
theorem rule_997d26a5c758_32 (fen : Nat) :
    check_997d26a5c758_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_997d26a5c758_32 199999, check_997d26a5c758_32 200000, check_997d26a5c758_32 1000000, check_997d26a5c758_32 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文
第三十五条　违反本条例第三十条规定，损毁、擅自变动耕地质量长期定位监测点的基础设施或者永久性标志的，由县级以上地方人民政府农业行政主管部门责令限期修复；逾期未修复的，依法赔偿损失，并由县级以上地方人民政府农业行政主管部门处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_997d26a5c758_35 := inBand 100000 500000
theorem rule_997d26a5c758_35 (fen : Nat) :
    check_997d26a5c758_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_997d26a5c758_35 99999, check_997d26a5c758_35 100000, check_997d26a5c758_35 500000, check_997d26a5c758_35 500001) =
    (false, true, true, false) := by decide

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文
第二十八条　在职业病诊断、鉴定过程中，劳动者对用人单位提供的工作场所职业病危害接触情况、检测结果等资料有异议的，因劳动者的用人单位解散、破产，无用人单位提供上述资料的，或者职业病诊断鉴定委员会提出意见的，职业病诊断机构、鉴定机构应当书面提请用人单位所在地县级卫生健康部门组织调查，卫生健康部门接到申请之日起三十日内组织调查、作出判定，并及时回复。
调查内容应当包括劳动者职业史、职业病危害接触史、职业病危害因素种类和浓（强）度、接触途径以及方式、职业病防护设施设置、职业病防护用品配备与使用、同岗位人员职业健康监护资料等。
职业病诊断、鉴定过程中，当事人对劳动关系、工种、工作岗位或者在岗时间有争议的，可以依法向劳动合同履行地或者用人单位所在地的劳动人事争议仲裁委员会申请仲裁。
日数余量 · 「三十日内」
-/
def check_c8722aaca1a0_28 := remaining .day 30
theorem rule_c8722aaca1a0_28 (used : Nat) :
    (∃ r : Int, check_c8722aaca1a0_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c8722aaca1a0_28 .day 29, check_c8722aaca1a0_28 .day 30, check_c8722aaca1a0_28 .day 31, check_c8722aaca1a0_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
