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

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文
第三十六条　区、县（市）住房城乡建设主管部门应当建立重点监管房屋清册，分类设定相应房屋使用安全检查周期，由区、县（市）人民政府指定区、县（市）住房城乡建设主管部门或者乡镇人民政府、街道办事处委托房屋安全鉴定机构对纳入重点监管房屋清册的房屋开展安全检查、评估。房屋安全鉴定机构应当提出安全检查意见、评估结论和相关处理建议，并及时报告区、县（市）住房城乡建设主管部门。
发现应当进行房屋安全鉴定或者外墙面安全性检测的，区、县（市）住房城乡建设主管部门应当自收到报告之日起三日内，向房屋使用安全责任人发出督促鉴定（检测）通知书，明确开展鉴定（检测）的期限。
日数余量 · 「自收到报告之日起三日内」
-/
def check_f55caa1537d5_36 := remaining .day 3
theorem rule_f55caa1537d5_36 (used : Nat) :
    (∃ r : Int, check_f55caa1537d5_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f55caa1537d5_36 .day 2, check_f55caa1537d5_36 .day 3, check_f55caa1537d5_36 .day 4, check_f55caa1537d5_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文
第四十一条　违反本条例第十二条第三款、第四款规定，物业服务人、房屋使用安全责任人未及时设置明显的警示标志或者采取必要的安全防护措施的，由区、县（市）住房城乡建设主管部门责令限期改正；逾期不改正的，对个人处一百元以上一千元以下罚款，对单位处五千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_f55caa1537d5_41 := inBand 10000 100000
theorem rule_f55caa1537d5_41 (fen : Nat) :
    check_f55caa1537d5_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_f55caa1537d5_41 9999, check_f55caa1537d5_41 10000, check_f55caa1537d5_41 100000, check_f55caa1537d5_41 100001) =
    (false, true, true, false) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文
第四十三条　违反本条例第二十四条规定，房屋使用安全责任人未委托进行除建筑幕墙外的其他外墙面安全性检测的，由区、县（市）住房城乡建设主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f55caa1537d5_43 := inBand 100000 1000000
theorem rule_f55caa1537d5_43 (fen : Nat) :
    check_f55caa1537d5_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f55caa1537d5_43 99999, check_f55caa1537d5_43 100000, check_f55caa1537d5_43 1000000, check_f55caa1537d5_43 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文
第四十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_97a4c46834ed_45 := reached 20250101
theorem rule_97a4c46834ed_45 (d : Nat) (h : check_97a4c46834ed_45 d) (later : Nat) (le : d ≤ later) :
    check_97a4c46834ed_45 later := reached_later h le
example : ¬ check_97a4c46834ed_45 20241231 ∧ check_97a4c46834ed_45 20250101 := by
  unfold check_97a4c46834ed_45 reached
  decide

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文
第三十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_920313a43a78_37 := reached 20250301
theorem rule_920313a43a78_37 (d : Nat) (h : check_920313a43a78_37 d) (later : Nat) (le : d ≤ later) :
    check_920313a43a78_37 later := reached_later h le
example : ¬ check_920313a43a78_37 20250228 ∧ check_920313a43a78_37 20250301 := by
  unfold check_920313a43a78_37 reached
  decide

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文
第四十二条　有下列行为之一的，由相关行政执法部门责令改正，并依照有关法律、法规进行处罚：
（一）损毁交通设施、环境卫生设施、道路附属设施、路面井盖、照明等公共设施的；
（二）驾驶机动车时以手持方式使用电话、不按照规定车道行驶、不按照规定变道、超车、让行、使用远光灯、占用应急车道，在禁止鸣喇叭的区域或者路段鸣喇叭的；
（三）驾驶非机动车时不按照交通信号灯指示通行、横过道路不按规定通行、逆向行驶、进入封闭的机动车专用道路，或者电动自行车驾驶人、搭载人不佩戴安全头盔的；
（四）行人在机动车道内行走、滞留，通过路口或者横过道路时不走已设置的人行横道或者过街设施，通过有交通信号灯的人行横道时不按照交通信号灯指示通行，或者跨越、倚坐道路隔离设施的；
（五）在禁止吸烟的公共场所吸烟不听劝阻的；
（六）随地便溺、吐痰，或者乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、口罩等废弃物的；
（七）在公共场所开展娱乐、健身等活动时，不按照有关规定使用音响器材产生干扰周围生活环境的过大音量的；
（八）在建筑物、构筑物的外墙及市政公用设施、管线及其他设施和树木上非法张贴、涂写、刻画的；
（九）向车外抛洒物品的；
（十）刻划、涂污或者以其他方式故意损坏国家保护的文物、名胜古迹的；
（十一）有法律、法规规定的其他应当处罚的不文明行为的。
任一情形 · 「有下列行为之一的，由相关行政执法部门责令改正，并依照有关法律、法规进行处罚：」
-/
def check_6f77528500ac_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_6f77528500ac_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_6f77528500ac_42 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_6f77528500ac_42, and_assoc]
example : (check_6f77528500ac_42 false false false false false false false false false false false, check_6f77528500ac_42 false false false false false false false false false false true, check_6f77528500ac_42 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文
第二十一条　违反本规定第六条规定，文物所有单位或使用单位拒绝与文物行政管理部门签订文物保护单位《使用保护责任书》的，由文物行政管理部门责令其限期改正，逾期不改正的，由文物行政管理部门给予警告，并处以一千元以上五千元以下罚款。造成文物损坏的，责令其赔偿损失。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a32a112b6f94_21 := inBand 100000 500000
theorem rule_a32a112b6f94_21 (fen : Nat) :
    check_a32a112b6f94_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a32a112b6f94_21 99999, check_a32a112b6f94_21 100000, check_a32a112b6f94_21 500000, check_a32a112b6f94_21 500001) =
    (false, true, true, false) := by decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文
第二十二条　违反本规定第九条规定，由文物行政管理部门责令其停止侵害，并由规划行政管理部门根据文物行政管理部门的意见，按照《城市规划法》有关规定处理。对已改变文物原状，情节较轻的，由文物行政管理部门责令建设单位限期整改，恢复原状，并处以二千元以上一万元以下的罚款；情节严重，造成文物损毁的，责令其赔偿损失，并处以一万元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_a32a112b6f94_22 := inBand 200000 1000000
theorem rule_a32a112b6f94_22 (fen : Nat) :
    check_a32a112b6f94_22 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a32a112b6f94_22 199999, check_a32a112b6f94_22 200000, check_a32a112b6f94_22 1000000, check_a32a112b6f94_22 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文
第二十三条　违反本规定第十二条第一款规定，未经批准擅自进行文物考古发掘的，由文物行政管理部门责令其停止违法行为，没收非法所得和一切文物资料，并可处以五千元以上二万元以下的罚款。造成文物损坏的，责令其赔偿损失。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_a32a112b6f94_23 := inBand 500000 2000000
theorem rule_a32a112b6f94_23 (fen : Nat) :
    check_a32a112b6f94_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a32a112b6f94_23 499999, check_a32a112b6f94_23 500000, check_a32a112b6f94_23 2000000, check_a32a112b6f94_23 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文
第二十五条　违反本规定第十七条第一款规定，未经文物行政管理部门审核，擅自销售文物和文物监管物品的，由文物行政管理部门责令其停止违法行为，没收非法所得，并可处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_a32a112b6f94_25 := inBand 100000 1000000
theorem rule_a32a112b6f94_25 (fen : Nat) :
    check_a32a112b6f94_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a32a112b6f94_25 99999, check_a32a112b6f94_25 100000, check_a32a112b6f94_25 1000000, check_a32a112b6f94_25 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文
第四十四条　旅行社有下列情形之一的，旅游主管部门可以依法使用旅游服务质量保证金对旅游者进行赔偿：
（一）因旅行社违反旅游合同约定造成旅游者合法权益受到损害，且旅游合同约定赔偿金额明确的；
（二）旅行社就侵害旅游者合法权益事项与旅游者达成和解协议后，拒绝履行和解协议或者无力赔偿的；
（三）因旅行社破产、解散等原因造成旅游者预交旅游费损失的；
（四）法律、法规规定的其他应当使用旅行社质量保证金赔偿的情形。
任一情形 · 「旅行社有下列情形之一的，旅游主管部门可以依法使用旅游服务质量保证金对旅游者进行赔偿：」
-/
def check_03816d55ea45_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_03816d55ea45_44 (x1 x2 x3 x4 : Bool) :
    check_03816d55ea45_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_03816d55ea45_44, and_assoc]
example : (check_03816d55ea45_44 false false false false, check_03816d55ea45_44 false false false true, check_03816d55ea45_44 true false false false) =
    (false, true, true) := by decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文
第六十条　违反本条例第四十条第二款规定，旅游经营者使用与服务质量等级或者称号的标志相似的攀附性文字及符号进行虚假宣传误导旅游者的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销相关业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_03816d55ea45_60 := inBand 500000 5000000
theorem rule_03816d55ea45_60 (fen : Nat) :
    check_03816d55ea45_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_03816d55ea45_60 499999, check_03816d55ea45_60 500000, check_03816d55ea45_60 5000000, check_03816d55ea45_60 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文
第六十三条　违反本条例第五十条规定，导游、领队人员以不实讲解等手段诱骗、误导旅游者同意减少游览项目、缩短游览时间、参加购物活动或者另行付费旅游项目的，由旅游主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_03816d55ea45_63 := inBand 200000 2000000
theorem rule_03816d55ea45_63 (fen : Nat) :
    check_03816d55ea45_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_03816d55ea45_63 199999, check_03816d55ea45_63 200000, check_03816d55ea45_63 2000000, check_03816d55ea45_63 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文
第三十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_c16ee67cd9bd_33 := reached 20240501
theorem rule_c16ee67cd9bd_33 (d : Nat) (h : check_c16ee67cd9bd_33 d) (later : Nat) (le : d ≤ later) :
    check_c16ee67cd9bd_33 later := reached_later h le
example : ¬ check_c16ee67cd9bd_33 20240430 ∧ check_c16ee67cd9bd_33 20240501 := by
  unfold check_c16ee67cd9bd_33 reached
  decide

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文
第二十五条　机关事务主管部门应当会同发展和改革、财政、审计、监察等部门通过办公用房巡检、公务用车督查、资源节约监测等方式对机关运行资产管理工作开展监督检查，并加强信息共享与工作协同。发现问题的，应当及时向有关机关发送预警或者整改通知，有关机关应当及时核实情况，并在十五个工作日内反馈说明。
机关事务主管部门和财政部门应当按照职责分工，指导和监督各机关对机关运行资产管理的规范性、效率性和效益性开展绩效管理。绩效管理情况作为领导干部经济责任审计以及新增资产配置预算安排的重要参考。
工作日数余量 · 「十五个工作日内」
-/
def check_12d462e179fe_25 := remaining .workday 15
theorem rule_12d462e179fe_25 (used : Nat) :
    (∃ r : Int, check_12d462e179fe_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_12d462e179fe_25 .workday 14, check_12d462e179fe_25 .workday 15, check_12d462e179fe_25 .workday 16, check_12d462e179fe_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文
第三十一条　已备案的培训机构经营者，未达到规定的经营条件从事经营活动的，由交通运输主管部门责令停业整改或者限期整改，可以处一千元以上一万元以下罚款；拒不整改或者整改后仍不达到规定经营条件的，责令关闭。
培训机构关闭后，原备案地交通运输主管部门应当将其从备案培训机构名单中移除，并向社会公布。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_fd259e612740_31 := inBand 100000 1000000
theorem rule_fd259e612740_31 (fen : Nat) :
    check_fd259e612740_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_fd259e612740_31 99999, check_fd259e612740_31 100000, check_fd259e612740_31 1000000, check_fd259e612740_31 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文
第三十二条　违反本条例规定，培训机构未将实际操作培训费用存入银行监管账户等第三方支付平台的，由交通运输主管部门责令改正，处一千元以上二万元以下罚款。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_fd259e612740_32 := inBand 100000 2000000
theorem rule_fd259e612740_32 (fen : Nat) :
    check_fd259e612740_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_fd259e612740_32 99999, check_fd259e612740_32 100000, check_fd259e612740_32 2000000, check_fd259e612740_32 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文
第三十五条　违反本条例规定，教练员有下列情形之一的，由交通运输主管部门责令改正，处二百元以上二千元以下罚款：
（一）私自收取培训费用的；
（二）未按照统一的教学大纲实施教学，或者未在备案的教学场地或者指定的教练线路、时间培训学员的；
（三）未如实填写教学日志、培训记录，或者不按照规定使用培训计时装置的；
（四）除在教练场地利用智能辅助教学系统开展基础和场地驾驶培训外，进行培训时，教练员未随车教练，让学员单独驾驶的；
（五）为不属于受聘培训机构招收的人员提供机动车驾驶员培训教练的；
（六）酒后教学的；
（七）索取、收受或者变相索取、收受学员财物，或者向学员谋取其他利益的。
任一情形 · 「违反本条例规定，教练员有下列情形之一的，由交通运输主管部门责令改正，处二百元以上二千元以下罚款：」
-/
def check_fd259e612740_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fd259e612740_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fd259e612740_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fd259e612740_35, and_assoc]
example : (check_fd259e612740_35 false false false false false false false, check_fd259e612740_35 false false false false false false true, check_fd259e612740_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文
第九条　有下列情形之一的,有关主管部门或单位应当及时向市或区、县（市）档案行政管理部门提供信息：
（一）行政区划的变动；
（二）市、区、县（市）直属单位的建立、变更或者撤销；
（三）列入市、区、县（市）的重点建设项目、重大科学技术研究和技术改造项目以及有关普查项目的立项；
（四）市、区、县（市）及其所属部门举办或承办的具有重大影响的活动；
（五）辖区内发生的重大事件；
（六）档案行政管理部门认为应当提供的其他信息事项。
任一情形 · 「有下列情形之一的,有关主管部门或单位应当及时向市或区、县（市）档案行政管理部门提供信息：」
-/
def check_36b6f5904303_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_36b6f5904303_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_36b6f5904303_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_36b6f5904303_9, and_assoc]
example : (check_36b6f5904303_9 false false false false false false, check_36b6f5904303_9 false false false false false true, check_36b6f5904303_9 true false false false false false) =
    (false, true, true) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文
第十八条　依照《浙江省建设工程勘察设计管理条例》的规定需要进行工程初步设计文件审查的建设项目，建设单位在报送工程初步设计文件审查时，应当同时将建筑节能登记表或者建筑节能评估报告报建设行政主管部门审查。
建设行政主管部门应当在十个工作日内出具民用建筑节能审查意见，但组织专家论证或者评审的，所需时间不计算在内。
城乡规划行政主管部门依法对民用建筑进行规划审查时，建设单位提交建筑节能审查意见的，城乡规划行政主管部门不再就设计方案是否符合民用建筑节能强制性标准征求同级建设行政主管部门的意见。
工作日数余量 · 「十个工作日内」
-/
def check_847d4b1e5572_18 := remaining .workday 10
theorem rule_847d4b1e5572_18 (used : Nat) :
    (∃ r : Int, check_847d4b1e5572_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_847d4b1e5572_18 .workday 9, check_847d4b1e5572_18 .workday 10, check_847d4b1e5572_18 .workday 11, check_847d4b1e5572_18 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文
第三十九条　建设单位违反本条例规定的，由建设行政主管部门责令改正，逾期不改正的，按照下列规定予以处罚：
（一）违反第十九条第二款规定，建筑物围护结构和用能系统作重大变更影响节能效果，未重新进行节能评估和审查的，处二十万元以上五十万元以下罚款；
（二）违反第二十二条第一款规定，未在施工现场进行节能信息公示的，处一万元以上三万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_847d4b1e5572_39 := inBand 20000000 50000000
theorem rule_847d4b1e5572_39 (fen : Nat) :
    check_847d4b1e5572_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_847d4b1e5572_39 19999999, check_847d4b1e5572_39 20000000, check_847d4b1e5572_39 50000000, check_847d4b1e5572_39 50000001) =
    (false, true, true, false) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文
第四十条　违反本条例第二十条第一款规定，施工单位未按照规定在编制施工组织设计时设置建筑节能施工篇（章）或者未按照建筑节能施工篇（章）施工的，由建设行政主管部门责令改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_847d4b1e5572_40 := inBand 5000000 10000000
theorem rule_847d4b1e5572_40 (fen : Nat) :
    check_847d4b1e5572_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_847d4b1e5572_40 4999999, check_847d4b1e5572_40 5000000, check_847d4b1e5572_40 10000000, check_847d4b1e5572_40 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文
第四十二条　国家机关办公建筑使用空调采暖、制冷，室内空调的温度控制不符合本条例第三十四条规定的，由有权机关按照管理权限对直接负责的主管人员和其他责任人员依法给予处分。
公共建筑室内空调的温度控制不符合本条例第三十四条规定的，由能源监察机构责令改正；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_847d4b1e5572_42 := inBand 1000000 3000000
theorem rule_847d4b1e5572_42 (fen : Nat) :
    check_847d4b1e5572_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_847d4b1e5572_42 999999, check_847d4b1e5572_42 1000000, check_847d4b1e5572_42 3000000, check_847d4b1e5572_42 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文
第三十九条　违反本条例第十六条第三款规定，不服从运维单位现场管理又不听劝阻的，由停靠点管理部门责令改正，可以处警告或者五百元以下的罚款。
违反本条例第十六条第四款规定，侵占、破坏停靠点的，由停靠点管理部门责令改正，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c5fc6d525c75_39 := inBand 500000 5000000
theorem rule_c5fc6d525c75_39 (fen : Nat) :
    check_c5fc6d525c75_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c5fc6d525c75_39 499999, check_c5fc6d525c75_39 500000, check_c5fc6d525c75_39 5000000, check_c5fc6d525c75_39 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文
第四十二条　有下列行为之一的，由市交通运输主管部门、国家直属海事管理机构责令船舶经营者或者所有者改正，处一千元以上五千元以下的罚款：
（一）违反本条例第三十一条第二款规定，未给在钱塘江航行的船舶配备相应等级的锚系设备并保持在可用状态；
（二）违反本条例第三十一条第三款规定，在涌潮警报期间，实施载客过潮、拖带过潮等冒险航行行为。
任一情形 · 「有下列行为之一的，由市交通运输主管部门、国家直属海事管理机构责令船舶经营者或者所有者改正，处一千元以上五千元以下的罚款：」
-/
def check_c5fc6d525c75_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c5fc6d525c75_42 (x1 x2 : Bool) :
    check_c5fc6d525c75_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c5fc6d525c75_42]
example : (check_c5fc6d525c75_42 false false, check_c5fc6d525c75_42 false true, check_c5fc6d525c75_42 true false) =
    (false, true, true) := by decide

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文
第十七条　除法律、法规规定的禁止行为外，河湖管理范围内还禁止下列行为：
（一）在涵闸闸口、泵站进出水口停船；
（二）在城市河道沿河护栏、杆线、树木、绿篱等设施或者建（构）筑物上悬挂、晾晒有碍景观的物品。
禁止行为 · 「除法律、法规规定的禁止行为外，河湖管理范围内还禁止下列行为：」
-/
def check_71edcb100373_17 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_71edcb100373_17 (x1 x2 : Bool) :
    check_71edcb100373_17 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_71edcb100373_17]
example : (check_71edcb100373_17 false false, check_71edcb100373_17 false true, check_71edcb100373_17 true false) =
    (false, true, true) := by decide

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文
第三十八条　违反本条例第十七条第一项规定，在涵闸闸口、泵站进出水口停船的，根据管理职责由水行政主管部门或者城市河道管理部门责令改正；拒不改正的，可以处五百元以上五千元以下罚款；涉及内河通航水域、饮用水水源一级保护区的，适用有关法律、法规的规定。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_71edcb100373_38 := inBand 50000 500000
theorem rule_71edcb100373_38 (fen : Nat) :
    check_71edcb100373_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_71edcb100373_38 49999, check_71edcb100373_38 50000, check_71edcb100373_38 500000, check_71edcb100373_38 500001) =
    (false, true, true, false) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第十三条　申请人有下列情形之一的，免予审查经济状况：
（一）患有重大疾病的七十周岁以上老年人；
（二）军人、军属；
(三)见义勇为人员及其近亲属因见义勇为行为权益受损需要维权的；
（四）农村进城务工人员请求支付劳动报酬、工伤赔偿以及解决劳动保障、社会保障、劳动合同纠纷等事项的；
（五）妇女、老年人、残疾人、未成年人、患有重大疾病的人员因家庭暴力、虐待、遗弃和其他严重侵权行为主张权利的；
（六）请求给付赡养费、抚养费、扶养费的。
任一情形 · 「申请人有下列情形之一的，免予审查经济状况：」
-/
def check_d8f27f9cc890_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d8f27f9cc890_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d8f27f9cc890_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d8f27f9cc890_13, and_assoc]
example : (check_d8f27f9cc890_13 false false false false false false, check_d8f27f9cc890_13 false false false false false true, check_d8f27f9cc890_13 true false false false false false) =
    (false, true, true) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第十七条　犯罪嫌疑人、被告人具有下列情形之一而没有委托辩护人的，公安机关、人民检察院、人民法院应当通知法律援助机构指派律师为其提供辩护：
（一）未成年人；
（二）盲、聋、哑人；
（三）尚未完全丧失辨认或者控制自己行为能力的精神病人；
（四）可能被判处无期徒刑、死刑的人。
任一情形 · 「犯罪嫌疑人、被告人具有下列情形之一而没有委托辩护人的，公安机关、人民检察院、人民法院应当通知法律援助机构指派律师为其提供辩护：」
-/
def check_d8f27f9cc890_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d8f27f9cc890_17 (x1 x2 x3 x4 : Bool) :
    check_d8f27f9cc890_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d8f27f9cc890_17, and_assoc]
example : (check_d8f27f9cc890_17 false false false false, check_d8f27f9cc890_17 false false false true, check_d8f27f9cc890_17 true false false false) =
    (false, true, true) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第二十六条　被羁押的犯罪嫌疑人、被告人、服刑人员，强制隔离戒毒人员申请法律援助的，可以通过办理案件的公安机关、人民检察院、人民法院或者所在监狱、看守所、强制隔离戒毒所转交申请，相关单位应当在二十四小时内转交或者告知法律援助机构，并于三日内通知申请人的法定代理人、近亲属或者其委托的其他人员协助提供申请法律援助需提交的有关证件、证明材料。法定代理人或者近亲属无法通知的，相关单位应当在转交申请时一并告知法律援助机构。
日数余量 · 「三日内」
-/
def check_d8f27f9cc890_26 := remaining .day 3
theorem rule_d8f27f9cc890_26 (used : Nat) :
    (∃ r : Int, check_d8f27f9cc890_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d8f27f9cc890_26 .day 2, check_d8f27f9cc890_26 .day 3, check_d8f27f9cc890_26 .day 4, check_d8f27f9cc890_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第二十七条　法律援助机构应当自受理法律援助申请之日起五个工作日内完成审查，作出是否提供法律援助的决定，并书面通知申请人。
申请人提交的证件、证明材料不齐全的，法律援助机构应当一次性要求申请人作出必要的补充或者说明，申请人未按要求作出补充或者说明的，视为撤销申请。申请人提供相关证明材料确有困难，法律援助机构根据有关情况认为确有必要提供法律援助的，可以决定对其提供法律援助。
工作日数余量 · 「自受理法律援助申请之日起五个工作日内」
-/
def check_d8f27f9cc890_27 := remaining .workday 5
theorem rule_d8f27f9cc890_27 (used : Nat) :
    (∃ r : Int, check_d8f27f9cc890_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d8f27f9cc890_27 .workday 4, check_d8f27f9cc890_27 .workday 5, check_d8f27f9cc890_27 .workday 6, check_d8f27f9cc890_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第三十条　申请人对法律援助机构不予法律援助的决定有异议的，可以自收到决定之日起十五日内向主管该法律援助机构的司法行政部门提出。司法行政部门应当在收到异议之日起五个工作日内进行审查，经审查认为申请人符合法律援助条件的，应当以书面形式责令法律援助机构及时对该申请人提供法律援助，同时通知申请人；认为申请人不符合法律援助条件的，应当维持法律援助机构不予援助的决定，并书面告知申请人。
日数余量 · 「自收到决定之日起十五日内」
-/
def check_d8f27f9cc890_30 := remaining .day 15
theorem rule_d8f27f9cc890_30 (used : Nat) :
    (∃ r : Int, check_d8f27f9cc890_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d8f27f9cc890_30 .day 14, check_d8f27f9cc890_30 .day 15, check_d8f27f9cc890_30 .day 16, check_d8f27f9cc890_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第三十一条　法律援助机构应当自作出给予法律援助决定或者自收到通知辩护公函、通知代理公函之日起三个工作日内，指派法律服务机构安排法律援助人员承办，并函告通知辩护或者通知代理的公安机关、人民检察院、人民法院。
对于可能被判处无期徒刑、死刑的案件，法律援助机构应当指派具有五年以上刑事辩护执业经历的律师担任辩护人。
对于未成年人刑事案件，法律援助机构应当指派熟悉未成年人身心特点的律师担任辩护人。
除通知辩护或者通知代理外，受指派的法律服务机构与受援人应当签订法律援助协议，明确规定免收费用及双方的其他权利义务。
工作日数余量 · 「自作出给予法律援助决定或者自收到通知辩护公函、通知代理公函之日起三个工作日内」
-/
def check_d8f27f9cc890_31 := remaining .workday 3
theorem rule_d8f27f9cc890_31 (used : Nat) :
    (∃ r : Int, check_d8f27f9cc890_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d8f27f9cc890_31 .workday 2, check_d8f27f9cc890_31 .workday 3, check_d8f27f9cc890_31 .workday 4, check_d8f27f9cc890_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第三十八条　法律服务机构或者法律援助人员应当在援助事项办结后十五日内，向指派的法律援助机构提交结案归档材料。法律援助机构应当按照规定向法律援助人员支付办案补贴或者办案费用。
日数余量 · 「十五日内」
-/
def check_d8f27f9cc890_38 := remaining .day 15
theorem rule_d8f27f9cc890_38 (used : Nat) :
    (∃ r : Int, check_d8f27f9cc890_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d8f27f9cc890_38 .day 14, check_d8f27f9cc890_38 .day 15, check_d8f27f9cc890_38 .day 16, check_d8f27f9cc890_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文
第九条　除《浙江省流动人口居住登记条例》第十二条规定的情形外，流动人口拟在本市市区居住三日以上的，应当自到达后三个工作日内，向居住地公安机关或者受公安机关委托的服务管理机构申报居住登记。
工作日数余量 · 「三个工作日内」
-/
def check_d2bfdacd0b66_9 := remaining .workday 3
theorem rule_d2bfdacd0b66_9 (used : Nat) :
    (∃ r : Int, check_d2bfdacd0b66_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d2bfdacd0b66_9 .workday 2, check_d2bfdacd0b66_9 .workday 3, check_d2bfdacd0b66_9 .workday 4, check_d2bfdacd0b66_9 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文
第二十一条　居住证持有人有下列情形之一的，居住证使用功能终止：
（一）不再符合居住证申领条件，不予签注的；
（二）已转为本市市区常住户口的；
（三）居住证持有人死亡的；
（四）法律、法规规定的其他情形。
任一情形 · 「居住证持有人有下列情形之一的，居住证使用功能终止：」
-/
def check_d2bfdacd0b66_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d2bfdacd0b66_21 (x1 x2 x3 x4 : Bool) :
    check_d2bfdacd0b66_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d2bfdacd0b66_21, and_assoc]
example : (check_d2bfdacd0b66_21 false false false false, check_d2bfdacd0b66_21 false false false true, check_d2bfdacd0b66_21 true false false false) =
    (false, true, true) := by decide

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文
第三十二条　违反本条例第二十七条第三款规定，破坏湿地监测设施及场地的，由林业主管部门责令停止违法行为，限期恢复原状；逾期未恢复的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c2bb5514f5c1_32 := inBand 500000 2000000
theorem rule_c2bb5514f5c1_32 (fen : Nat) :
    check_c2bb5514f5c1_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c2bb5514f5c1_32 499999, check_c2bb5514f5c1_32 500000, check_c2bb5514f5c1_32 2000000, check_c2bb5514f5c1_32 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文
第三十三条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_c2bb5514f5c1_33 := reached 20230501
theorem rule_c2bb5514f5c1_33 (d : Nat) (h : check_c2bb5514f5c1_33 d) (later : Nat) (le : d ≤ later) :
    check_c2bb5514f5c1_33 later := reached_later h le
example : ¬ check_c2bb5514f5c1_33 20230430 ∧ check_c2bb5514f5c1_33 20230501 := by
  unfold check_c2bb5514f5c1_33 reached
  decide

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文
第二十二条　建设工程开工前，建设单位或者施工单位应当向燃气经营者或者城建档案管理机构查明地下燃气设施的有关情况。燃气经营者或者城建档案管理机构应当在接到查询要求后三日内书面告知地下燃气设施情况。
日数余量 · 「三日内」
-/
def check_3538b5e4481e_22 := remaining .day 3
theorem rule_3538b5e4481e_22 (used : Nat) :
    (∃ r : Int, check_3538b5e4481e_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3538b5e4481e_22 .day 2, check_3538b5e4481e_22 .day 3, check_3538b5e4481e_22 .day 4, check_3538b5e4481e_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文
第四十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_3538b5e4481e_44 := reached 20220101
theorem rule_3538b5e4481e_44 (d : Nat) (h : check_3538b5e4481e_44 d) (later : Nat) (le : d ≤ later) :
    check_3538b5e4481e_44 later := reached_later h le
example : ¬ check_3538b5e4481e_44 20211231 ∧ check_3538b5e4481e_44 20220101 := by
  unfold check_3538b5e4481e_44 reached
  decide

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文
第二十五条　有下列情形之一的单位，由爱国卫生运动委员会给予通报批评，并可以提请有关部门按管理权限对有关主管人员和直接责任人员予以行政处分：
（一）不履行爱国卫生工作义务的；
（二）不落实爱国卫生工作目标管理责任制的。
任一情形 · 「有下列情形之一的单位，由爱国卫生运动委员会给予通报批评，并可以提请有关部门按管理权限对有关主管人员和直接责任人员予以行政处分：」
-/
def check_e7f66d2f8b24_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e7f66d2f8b24_25 (x1 x2 : Bool) :
    check_e7f66d2f8b24_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e7f66d2f8b24_25]
example : (check_e7f66d2f8b24_25 false false, check_e7f66d2f8b24_25 false true, check_e7f66d2f8b24_25 true false) =
    (false, true, true) := by decide

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文
第二十七条　违反本条例第十九条第二款规定，未采取预防和控制措施造成病媒生物的密度超过国家和省、市规定标准的，由卫生行政主管部门责令限期改正，并可对个人处以五十元以上五百元以下的罚款，对单位处以一千元以上一万元以下的罚款，对单位主要责任人处以二百元以上五百元以下的罚款。逾期不改正的，卫生行政主管部门可以委托病媒生物消杀专业机构杀灭病媒生物，病媒生物消杀费用由该单位、个人支付。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_e7f66d2f8b24_27 := inBand 5000 50000
theorem rule_e7f66d2f8b24_27 (fen : Nat) :
    check_e7f66d2f8b24_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_e7f66d2f8b24_27 4999, check_e7f66d2f8b24_27 5000, check_e7f66d2f8b24_27 50000, check_e7f66d2f8b24_27 50001) =
    (false, true, true, false) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第十条　建设单位应当自取得建设工程规划许可证之日起三十日内，向建设项目所在地的区、县（市）房产主管部门提出划分物业管理区域的申请。
区、县（市）房产主管部门应当会同街道办事处、乡镇人民政府，自收到申请之日起十个工作日内划分物业管理区域，并书面告知建设单位。物业管理区域的划分应当征求相关的居民委员会的意见。
新建物业出售时，建设单位应当将物业管理区域范围在销售现场的显著位置公布，并在房屋买卖合同中明示。
日数余量 · 「自取得建设工程规划许可证之日起三十日内」
-/
def check_2b7f3803d975_10 := remaining .day 30
theorem rule_2b7f3803d975_10 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2b7f3803d975_10 .day 29, check_2b7f3803d975_10 .day 30, check_2b7f3803d975_10 .day 31, check_2b7f3803d975_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第十二条　有下列情形之一的，业主委员会可以向所在地的区、县（市）房产主管部门提出物业管理区域调整方案：
（一）因河道、城市道路等物理分割或者习惯形成的两个以上相对独立区域，能明确分清共用配套设施设备管理维护责任，并经业主大会同意，划分为两个以上物业管理区域的；
（二）两个以上独立物业管理区域经各自业主大会同意，归并为一个物业管理区域的。
区、县（市）房产主管部门应当征求所在地的街道办事处、乡镇人民政府及相关的居民委员会的意见，自收到材料之日起二十个工作日内作出决定。
工作日数余量 · 「自收到材料之日起二十个工作日内」
-/
def check_2b7f3803d975_12 := remaining .workday 20
theorem rule_2b7f3803d975_12 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_2b7f3803d975_12 .workday 19, check_2b7f3803d975_12 .workday 20, check_2b7f3803d975_12 .workday 21, check_2b7f3803d975_12 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第十八条　一个物业管理区域内的全体业主可以成立一个业主大会。
物业管理区域内只有一个业主或者全体业主一致同意的，可以不成立业主大会，由业主共同履行业主大会职责。
业主大会定期会议应当按照业主大会议事规则的约定召开。
有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）经百分之二十以上业主提议的；
（二）发生重大事故或者物业管理紧急情况需要及时处理的；
（三）区、县（市）房产主管部门或者街道办事处、乡镇人民政府经调查发现业主大会的决定违反业主大会议事规则的约定的；
（四）法律、法规规定或者管理规约、业主大会议事规则约定的其他情形。
任一情形 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_2b7f3803d975_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b7f3803d975_18 (x1 x2 x3 x4 : Bool) :
    check_2b7f3803d975_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b7f3803d975_18, and_assoc]
example : (check_2b7f3803d975_18 false false false false, check_2b7f3803d975_18 false false false true, check_2b7f3803d975_18 true false false false) =
    (false, true, true) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第二十九条　业主委员会会议由主任或者其委托的副主任按照业主大会议事规则的约定或者业主大会的决定组织召开。经三分之一以上业主委员会成员提议召开业主委员会会议的，由提议的成员按照业主大会议事规则的约定组织召开。业主委员会召开会议，应当提前告知相关的居民委员会，并接受其指导和监督。
业主委员会会议应当有过半数的成员出席，作出的决定应当经全体成员过半数同意并签字确认。业主委员会成员不得委托他人参加会议。业主委员会应当自作出决定之日起三日内将决定内容向全体业主公布，并告知相关的居民委员会。
业主委员会会议应当制作会议记录，并由出席的成员签名确认。业主委员会会议记录应当妥善保存，保存时间按照业主大会议事规则或者业主大会的决定确定。业主委员会会议记录的示范文本由市房产主管部门制定。
日数余量 · 「自作出决定之日起三日内」
-/
def check_2b7f3803d975_29 := remaining .day 3
theorem rule_2b7f3803d975_29 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2b7f3803d975_29 .day 2, check_2b7f3803d975_29 .day 3, check_2b7f3803d975_29 .day 4, check_2b7f3803d975_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第三十条　业主委员会应当及时向全体业主公开下列信息，公开时间不得少于十五日：
（一）业主委员会成员和专职工作人员的姓名、职务、联系方式等信息；
（二）管理规约、业主大会议事规则；
（三）业主大会、业主委员会的决定；
（四）物业服务合同；
（五）每半年度共有收入筹集、使用的详细情况；
（六）每半年度使用业主大会、业主委员会印章情况；
（七）依照法律、法规规定以及按照管理规约、业主大会议事规则的约定，应当向业主公开的其他信息。
业主委员会应当按照有关规定，在本市物业管理信息网络系统填报前款规定的信息。前款规定的信息有变更的，业主委员会应当依照前款规定将变更后的信息向全体业主公开，并自变更之日起七日内重新填报。
日数余量 · 「自变更之日起七日内」
-/
def check_2b7f3803d975_30 := remaining .day 7
theorem rule_2b7f3803d975_30 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2b7f3803d975_30 .day 6, check_2b7f3803d975_30 .day 7, check_2b7f3803d975_30 .day 8, check_2b7f3803d975_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第三十二条　业主委员会成员、候补成员任职期间有下列情形之一的，其职务自行终止，由业主委员会确认并向全体业主公布：
（一）不再是本物业管理区域业主的；
（二）被依法认定为无民事行为能力或者限制民事行为能力的；
（三）被依法追究刑事责任的；
（四）本人以书面形式提出辞职的；
（五）法律、法规规定以及业主大会议事规则约定的其他情形。
任一情形 · 「业主委员会成员、候补成员任职期间有下列情形之一的，其职务自行终止，由业主委员会确认并向全体业主公布：」
-/
def check_2b7f3803d975_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2b7f3803d975_32 (x1 x2 x3 x4 x5 : Bool) :
    check_2b7f3803d975_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2b7f3803d975_32, and_assoc]
example : (check_2b7f3803d975_32 false false false false false, check_2b7f3803d975_32 false false false false true, check_2b7f3803d975_32 true false false false false) =
    (false, true, true) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第三十四条　业主委员会任期届满或者因缺额等原因在任期内终止的，应当在任期届满或者终止之日起十日内，在物业管理委员会监督下，将下列资料和财物移交给新一届业主委员会；新一届业主委员会尚未选举产生的，应当移交给物业管理委员会；尚未成立物业管理委员会的，应当移交给相关的居民委员会：
（一）业主委员会会议材料和由业主委员会保管的档案资料、印章；
（二）所有财务会计资料；
（三）由业主委员会保管的属于全体业主共有的财物；
（四）应当移交的其他资料。
业主委员会成员在任期内职务终止的，应当自终止之日起七日内向业主委员会移交前款规定的资料及财物。
日数余量 · 「十日内」
-/
def check_2b7f3803d975_34 := remaining .day 10
theorem rule_2b7f3803d975_34 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2b7f3803d975_34 .day 9, check_2b7f3803d975_34 .day 10, check_2b7f3803d975_34 .day 11, check_2b7f3803d975_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第三十九条　物业管理委员会由街道办事处、乡镇人民政府、居民委员会、建设单位各指派一名代表和业主代表组成，成员人数应当为七人以上十一人以下的单数，业主代表的人数不得少于总人数的二分之一；已经成立业主大会的，建设单位可以不再指派人员参加。
业主代表人选应当符合本条例规定的参选业主委员会成员的条件，由街道办事处、乡镇人民政府通过听取业主意见、召开座谈会等方式，在自愿参加的业主中推荐产生。街道办事处、乡镇人民政府应当在物业管理委员会成立前，在物业管理区域内公示物业管理委员会成员名单，公示时间不得少于七日；业主有异议的，可以向街道办事处、乡镇人民政府提出。
物业管理委员会主任由街道办事处、乡镇人民政府指派的代表担任。街道办事处、乡镇人民政府应当自物业管理委员会成立之日起三日内，在物业管理区域内以书面形式向全体业主公布其成员名单。
日数余量 · 「自物业管理委员会成立之日起三日内」
-/
def check_2b7f3803d975_39 := remaining .day 3
theorem rule_2b7f3803d975_39 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2b7f3803d975_39 .day 2, check_2b7f3803d975_39 .day 3, check_2b7f3803d975_39 .day 4, check_2b7f3803d975_39 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第四十五条　物业交付给业主前，建设单位和物业服务人应当在街道办事处、乡镇人民政府监督下，按照规定移交有关图纸资料，共同查验新建物业共有部分。查验合格的，订立物业承接查验协议；查验不合格的，建设单位应当在三十日内或者在约定期限内返修，并按照规定重新查验。
物业服务人擅自承接未经查验或者查验不合格的物业，因共有部分缺陷给他人造成损害的，应当依法承担相应的法律责任。
承接查验的具体办法由市人民政府另行制定。
日数余量 · 「三十日内」
-/
def check_2b7f3803d975_45 := remaining .day 30
theorem rule_2b7f3803d975_45 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2b7f3803d975_45 .day 29, check_2b7f3803d975_45 .day 30, check_2b7f3803d975_45 .day 31, check_2b7f3803d975_45 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第四十七条　新建物业办理房屋所有权首次登记时，建设单位应当将物业管理区域内依法属于业主共有的道路、绿地、其他公共场所、公用设施和物业服务用房及其占用范围内的建设用地使用权，按照国家和省、市有关规定一并申请登记为业主共有。
建设单位应当在登记后六十日内，在物业管理区域内主要出入口等显著位置长期公开物业管理区域的建设工程总平面图和承接查验信息，并在图上标明或者文字辅助说明业主共有的道路、绿地、其他公共场所、公用设施和物业服务用房的位置与面积。物业服务人应当对长期公开的建设工程总平面图做好相应维护管理工作。
日数余量 · 「六十日内」
-/
def check_2b7f3803d975_47 := remaining .day 60
theorem rule_2b7f3803d975_47 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_2b7f3803d975_47 .day 59, check_2b7f3803d975_47 .day 60, check_2b7f3803d975_47 .day 61, check_2b7f3803d975_47 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第四十九条　鼓励采用公开招标方式选聘物业服务人。
物业服务人应当在物业服务合同订立之日起十五日内，将合同副本及相关资料报送所在地的区、县（市）房产主管部门备案。
物业服务合同履行期间，业主提出解聘物业服务人的，应当按照法定程序共同决定。
物业服务合同期限届满前，业主委员会应当与物业服务人协商合同续订。物业服务人同意续聘的，业主委员会应当组织召开业主大会会议决定是否续聘。业主大会决定续聘的，应当在原合同期限届满前续订物业服务合同；业主大会决定选聘新的物业服务人的，由业主委员会拟定选聘方案，经业主大会表决通过后，以书面形式向全体业主公示。
日数余量 · 「十五日内」
-/
def check_2b7f3803d975_49 := remaining .day 15
theorem rule_2b7f3803d975_49 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2b7f3803d975_49 .day 14, check_2b7f3803d975_49 .day 15, check_2b7f3803d975_49 .day 16, check_2b7f3803d975_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第五十条　物业服务人应当按照物业服务合同的约定向物业管理区域派驻负责人员和必要的工作人员，履行下列义务：
（一）提供清洁卫生、绿化养护、秩序维护等基本服务；
（二）依法维护、管理物业管理区域内的公用设施；
（三）建立日常管理档案及共有部分的资料档案；
（四）采取合理措施保护业主、非业主使用人的人身、财产安全；
（五）法律、法规规定和物业服务合同约定的其他义务。
物业服务人不得强制业主、非业主使用人通过提供人脸、指纹等生物信息方式进入物业管理区域或者使用共有部分，不得泄露在物业服务中获取的业主、非业主使用人个人信息，不得强制业主、非业主使用人购买其提供或者指定的商品或者服务，不得侵害业主、非业主使用人的人身、财产权利。
物业服务人应当通过本市物业管理信息网络系统或者其他约定方式，听取业主、非业主使用人的意见和建议，并建立投诉受理制度，公开投诉电话等投诉方式，及时接受业主、非业主使用人投诉。物业服务人应当自收到投诉之日起十日内作出答复。投诉人对答复有异议的，可以向房产等有关部门投诉。
日数余量 · 「自收到投诉之日起十日内」
-/
def check_2b7f3803d975_50 := remaining .day 10
theorem rule_2b7f3803d975_50 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2b7f3803d975_50 .day 9, check_2b7f3803d975_50 .day 10, check_2b7f3803d975_50 .day 11, check_2b7f3803d975_50 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第五十七条　物业服务合同终止且业主大会选聘新的物业服务人或者决定自行管理的，原物业服务人应当自终止之日起十五日内退出物业管理区域，向业主委员会、决定自行管理的业主或者其指定的人移交共有部分和物业管理档案资料、物业承接查验资料，以及受委托管理的共有收入等相关财物，合同另有约定的从其约定。前期物业服务合同终止的，移交应当在街道办事处、乡镇人民政府监督下进行。
业主大会选聘新的物业服务人的，业主委员会应当在订立物业服务合同后十日内，与新物业服务人对共有部分进行承接查验；查验合格的，订立承接查验协议，并按照规定移交物业承接查验资料。
原物业服务人不得以业主欠交物业费、其他纠纷未解决、阶段工作未完成、物业服务合同未履行完毕等理由拒绝退出物业管理区域。业主不得以原物业服务人已退出本物业管理区域为由，拒绝支付相应的物业费。
日数余量 · 「自终止之日起十五日内」
-/
def check_2b7f3803d975_57 := remaining .day 15
theorem rule_2b7f3803d975_57 (used : Nat) :
    (∃ r : Int, check_2b7f3803d975_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2b7f3803d975_57 .day 14, check_2b7f3803d975_57 .day 15, check_2b7f3803d975_57 .day 16, check_2b7f3803d975_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第八十三条　建设单位违反本条例规定，有下列情形之一的，由区、县（市）房产主管部门责令限期改正；逾期不改正的，按照下列规定予以处罚：
（一）未按照规定报送筹备首次业主大会会议所需的有关资料的，处一万元以上三万元以下罚款；
（二）未按照规定交存首次业主大会会议筹备经费的，处应交存筹备经费的一倍以上三倍以下罚款；
（三）未按照规定移交有关图纸资料和查验新建物业共有部分的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_2b7f3803d975_83 := inBand 1000000 3000000
theorem rule_2b7f3803d975_83 (fen : Nat) :
    check_2b7f3803d975_83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2b7f3803d975_83 999999, check_2b7f3803d975_83 1000000, check_2b7f3803d975_83 3000000, check_2b7f3803d975_83 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第八十四条　物业服务人违反本条例规定，有下列情形之一的，由区、县（市）房产主管部门责令限期改正，可以给予警告或者按照下列规定予以处罚：
（一）未按照规定办理物业服务合同备案或者伪造、篡改备案相关资料的，处五千元以上五万元以下罚款；
（二）以业主拖欠物业费为由，实施停止供水、供电、供气、供热等行为的，处一万元以上五万元以下罚款；
（三）无正当理由拒绝退出物业管理项目的，处十万元以上三十万元以下罚款；
（四）未按照规定开设共有收入专门账户的，处一万元以上三万元以下罚款。
任一情形 · 「物业服务人违反本条例规定，有下列情形之一的，由区、县（市）房产主管部门责令限期改正，可以给予警告或者按照下列规定予以处罚：」
-/
def check_2b7f3803d975_84 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b7f3803d975_84 (x1 x2 x3 x4 : Bool) :
    check_2b7f3803d975_84 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b7f3803d975_84, and_assoc]
example : (check_2b7f3803d975_84 false false false false, check_2b7f3803d975_84 false false false true, check_2b7f3803d975_84 true false false false) =
    (false, true, true) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第八十六条　业主、非业主使用人违反本条例规定，有下列情形之一的，由有关主管部门按照下列规定予以处罚：
（一）将无防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方的，由区、县（市）房产主管部门责令改正，处一万元以上五万元以下罚款；
（二）违反消防安全管理规定为电动汽车、电动摩托车、电动自行车充电的，由消防救援机构责令改正，处五十元以上二百元以下罚款。
任一情形 · 「业主、非业主使用人违反本条例规定，有下列情形之一的，由有关主管部门按照下列规定予以处罚：」
-/
def check_2b7f3803d975_86 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2b7f3803d975_86 (x1 x2 : Bool) :
    check_2b7f3803d975_86 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2b7f3803d975_86]
example : (check_2b7f3803d975_86 false false, check_2b7f3803d975_86 false true, check_2b7f3803d975_86 true false) =
    (false, true, true) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第八十七条　房产主管部门、街道办事处、乡镇人民政府和其他有关管理部门的工作人员在物业管理活动监督管理中，有下列情形之一的，由其所在单位、主管部门、上级机关或者监察机关依法给予处分：
（一）违法实施行政许可或者行政处罚的；
（二）不依照法律、行政法规、省的地方性法规和本条例规定履行职责的；
（三）发现违法行为不及时查处，或者包庇、纵容违法行为，造成严重后果的；
（四）其他玩忽职守、滥用职权、徇私舞弊的情形。
任一情形 · 「房产主管部门、街道办事处、乡镇人民政府和其他有关管理部门的工作人员在物业管理活动监督管理中，有下列情形之一的，由其所在单位、主管部门、上级机关或者监察机关依法给予处分：」
-/
def check_2b7f3803d975_87 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b7f3803d975_87 (x1 x2 x3 x4 : Bool) :
    check_2b7f3803d975_87 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b7f3803d975_87, and_assoc]
example : (check_2b7f3803d975_87 false false false false, check_2b7f3803d975_87 false false false true, check_2b7f3803d975_87 true false false false) =
    (false, true, true) := by decide

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文
第九十一条　违反本条例第三十三条第四款规定，未保持扬尘在线监测设施正常运行，或者擅自拆除、闲置的，由生态环境、城乡建设、规划和自然资源、交通运输等部门按照职责责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f0b4232fc984_91 := inBand 1000000 10000000
theorem rule_f0b4232fc984_91 (fen : Nat) :
    check_f0b4232fc984_91 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f0b4232fc984_91 999999, check_f0b4232fc984_91 1000000, check_f0b4232fc984_91 10000000, check_f0b4232fc984_91 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文
第六十三条　生活垃圾分类投放管理责任人违反本条例第三十二条第一款第三项规定的，由市容环卫主管部门责令改正，可以处五百元以上五千元以下的罚款；情节严重的，处五千元以上三万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_29d522835563_63 := inBand 50000 500000
theorem rule_29d522835563_63 (fen : Nat) :
    check_29d522835563_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_29d522835563_63 49999, check_29d522835563_63 50000, check_29d522835563_63 500000, check_29d522835563_63 500001) =
    (false, true, true, false) := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文
第六十五条　生活垃圾收集、运输单位违反本条例第四十条第三项规定的，由市容环卫主管部门责令改正，可以处五千元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_29d522835563_65 := inBand 500000 3000000
theorem rule_29d522835563_65 (fen : Nat) :
    check_29d522835563_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_29d522835563_65 499999, check_29d522835563_65 500000, check_29d522835563_65 3000000, check_29d522835563_65 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第三十九条　违反本条例规定，有下列情形之一的，由市场监督管理部门按照下列规定予以处罚：
（一）电梯生产单位将国家明令淘汰或者已经报废的零部件用于电梯安装、改造、修理的，责令停止违法行为，没收违法使用的零部件，并处三万元以上三十万元以下罚款；有违法所得的，没收违法所得；
（二）电梯制造单位设置影响电梯安全运行的技术障碍的，责令改正，处五万元以上二十万元以下罚款；
（三）受委托从事电梯安装、改造、修理的单位转委托或者变相转委托其业务的，责令改正，处一万元以上十万元以下罚款；
（四）电梯制造单位未按照规定安装智慧电梯系统或者未配备统一接口的，处一万元以上十万元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由市场监督管理部门按照下列规定予以处罚：」
-/
def check_def53be66664_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_def53be66664_39 (x1 x2 x3 x4 : Bool) :
    check_def53be66664_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_def53be66664_39, and_assoc]
example : (check_def53be66664_39 false false false false, check_def53be66664_39 false false false true, check_def53be66664_39 true false false false) =
    (false, true, true) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第四十条　电梯使用单位违反本条例规定，有下列情形之一的，由市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款：
（一）未按照规定配备电梯安全管理人员的；
（二）未保持应急救援通道畅通或者未确保智慧电梯系统、紧急报警或者通话装置有效使用的；
（三）未按照规定张贴应急救援电话的；
（四）未按照规定设置视频监控系统的；
（五）未对维护保养进行确认的。
发生乘客被困故障时，电梯使用单位未按照规定组织救援的，由市场监督管理部门处五千元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_def53be66664_40 := inBand 1000000 5000000
theorem rule_def53be66664_40 (fen : Nat) :
    check_def53be66664_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_def53be66664_40 999999, check_def53be66664_40 1000000, check_def53be66664_40 5000000, check_def53be66664_40 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第四十一条　电梯维护保养单位违反本条例规定的，由市场监督管理部门按照下列规定予以处罚：
（一）未经电梯使用单位书面同意，转包、分包维护保养业务的，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；
（二）未按照规定公示维护保养信息的，责令限期改正；逾期不改正的，处三千元以上三万元以下罚款；
（三）使用未附有产品质量合格证明的零部件，或者未按照规定处置电梯故障的，责令改正，处一万元以上十万元以下罚款；
（四）维护保养后的电梯不符合安全技术要求的，责令改正，处一万元以上十万元以下罚款；
（五）接到乘客被困报告后，未在规定时限内实施救援的，处一万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_def53be66664_41 := inBand 300000 3000000
theorem rule_def53be66664_41 (fen : Nat) :
    check_def53be66664_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_def53be66664_41 299999, check_def53be66664_41 300000, check_def53be66664_41 3000000, check_def53be66664_41 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第四十二条　电梯检验机构违反本条例规定，接到电梯使用单位定期检验要求后未及时开展检验的，由市场监督管理部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_def53be66664_42 := inBand 1000000 5000000
theorem rule_def53be66664_42 (fen : Nat) :
    check_def53be66664_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_def53be66664_42 999999, check_def53be66664_42 1000000, check_def53be66664_42 5000000, check_def53be66664_42 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文
第五十二条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_903ecd00d8eb_52 := reached 20241201
theorem rule_903ecd00d8eb_52 (d : Nat) (h : check_903ecd00d8eb_52 d) (later : Nat) (le : d ≤ later) :
    check_903ecd00d8eb_52 later := reached_later h le
example : ¬ check_903ecd00d8eb_52 20241130 ∧ check_903ecd00d8eb_52 20241201 := by
  unfold check_903ecd00d8eb_52 reached
  decide

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文
第三十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_4b9eec68d12d_36 := reached 20250101
theorem rule_4b9eec68d12d_36 (d : Nat) (h : check_4b9eec68d12d_36 d) (later : Nat) (le : d ≤ later) :
    check_4b9eec68d12d_36 later := reached_later h le
example : ¬ check_4b9eec68d12d_36 20241231 ∧ check_4b9eec68d12d_36 20250101 := by
  unfold check_4b9eec68d12d_36 reached
  decide

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文
第二十六条　国家机关作出将信用主体列入本市范围内实施的严重失信主体名单决定前，应当告知信用主体作出决定的事由、依据和依法享有的权利；信用主体提出异议的，应当在五个工作日内核实并反馈结果。
国家机关将信用主体列入严重失信主体名单，应当制作决定文书，载明事由、依据、失信惩戒措施提示、移出条件和程序以及救济措施等。
工作日数余量 · 「五个工作日内」
-/
def check_0c87d3256e78_26 := remaining .workday 5
theorem rule_0c87d3256e78_26 (used : Nat) :
    (∃ r : Int, check_0c87d3256e78_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0c87d3256e78_26 .workday 4, check_0c87d3256e78_26 .workday 5, check_0c87d3256e78_26 .workday 6, check_0c87d3256e78_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文
第十二条　违反本规定第三条、第四条规定燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款。
违反本规定第三条规定销售烟花爆竹的，由安全生产监督管理部门责令停止销售活动，没收非法销售的烟花爆竹及违法所得，对批发经营者并处二万元以上十万元以下罚款，对零售经营者并处三千元以上三万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_77609b694217_12 := inBand 10000 50000
theorem rule_77609b694217_12 (fen : Nat) :
    check_77609b694217_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_77609b694217_12 9999, check_77609b694217_12 10000, check_77609b694217_12 50000, check_77609b694217_12 50001) =
    (false, true, true, false) := by decide

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文
第十三条　违反本规定第七条规定，未经许可举办焰火晚会或者其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_77609b694217_13 := inBand 1000000 5000000
theorem rule_77609b694217_13 (fen : Nat) :
    check_77609b694217_13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_77609b694217_13 999999, check_77609b694217_13 1000000, check_77609b694217_13 5000000, check_77609b694217_13 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文
第五十一条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_5a09125f22fb_51 := remaining .day 15
theorem rule_5a09125f22fb_51 (used : Nat) :
    (∃ r : Int, check_5a09125f22fb_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5a09125f22fb_51 .day 14, check_5a09125f22fb_51 .day 15, check_5a09125f22fb_51 .day 16, check_5a09125f22fb_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文
第三十三条　医疗机构认为住院治疗的精神障碍患者可以出院的，应当立即告知患者及其监护人。由监护人办理出院手续的，监护人应当在三日内到医疗机构办理手续。
前款规定的患者属于流浪乞讨人员的，民政、公安、城市管理等部门应当及时进行甄别和确认其身份。经甄别属于非本市户籍的流浪乞讨人员的，可以移交救助站实施救助；不属于救助对象的，相关部门应当协助医疗机构做好精神障碍患者出院工作。
日数余量 · 「三日内」
-/
def check_75bf4d77c42c_33 := remaining .day 3
theorem rule_75bf4d77c42c_33 (used : Nat) :
    (∃ r : Int, check_75bf4d77c42c_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_75bf4d77c42c_33 .day 2, check_75bf4d77c42c_33 .day 3, check_75bf4d77c42c_33 .day 4, check_75bf4d77c42c_33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文
第二十五条　绩效管理机构应当将绩效目标考核结果告知绩效责任单位，并告知其申请复核的权利。
绩效责任单位有异议的，可以自收到之日起三个工作日内，向绩效管理机构申请复核。绩效管理机构收到申请后，应当进行复核，并在十个工作日内作出复核决定。
工作日数余量 · 「自收到之日起三个工作日内」
-/
def check_1fa10459c64f_25 := remaining .workday 3
theorem rule_1fa10459c64f_25 (used : Nat) :
    (∃ r : Int, check_1fa10459c64f_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1fa10459c64f_25 .workday 2, check_1fa10459c64f_25 .workday 3, check_1fa10459c64f_25 .workday 4, check_1fa10459c64f_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文
第十四条　在良渚古城遗址保护区域内，禁止下列行为：
（一）在保护范围内进行采砂、采石、取土、打井、挖建沟渠池塘、平整土丘、深翻土地等作业或者种植危害地下文物安全的植物；
（二）擅自新建、改建、扩建建筑物、构筑物；
（三）设置不符合良渚古城遗址相关规划要求的设施；
（四）破坏、侵占或者擅自移动良渚古城遗址保护设施、监测设施；
（五）刻划、涂污或者擅自移动、拆除良渚古城遗址保护标志、界桩、标识牌；
（六）其他损害良渚古城遗址的行为。
禁止行为 · 「在良渚古城遗址保护区域内，禁止下列行为：」
-/
def check_89cebb83f849_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_89cebb83f849_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_89cebb83f849_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_89cebb83f849_14, and_assoc]
example : (check_89cebb83f849_14 false false false false false false, check_89cebb83f849_14 false false false false false true, check_89cebb83f849_14 true false false false false false) =
    (false, true, true) := by decide

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文
第三十七条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_89cebb83f849_37 := reached 20260601
theorem rule_89cebb83f849_37 (d : Nat) (h : check_89cebb83f849_37 d) (later : Nat) (le : d ≤ later) :
    check_89cebb83f849_37 later := reached_later h le
example : ¬ check_89cebb83f849_37 20260531 ∧ check_89cebb83f849_37 20260601 := by
  unfold check_89cebb83f849_37 reached
  decide

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文
第二十六条　进入湘湖度假区的单位和个人，应当自觉遵守湘湖度假区有关管理规定，服从现场管理，爱护公共设施，遵守公共秩序，维护环境卫生。
湘湖度假区内禁止下列行为：
（一）随意倾倒垃圾；
（二）刻划、污损景物、设施；
（三）在规定区域外搭设帐篷；
（四）在湖区洗澡、洗涤物品、清洗车辆；
（五）擅自捕捞水生动物、植物或者在规定区域外垂钓、游泳；
（六）擅自向湖区、山林投放动物或者植物；
（七）擅自在湖区投放、使用游乐设施、运动船艇；
（八）在山林防火期内，在山林防火区野外用火；
（九）擅自占用、开垦、填埋湿地；
（十）擅自开山、采石、挖沙、取土、采矿等；
（十一）其他破坏湘湖度假区自然资源、人文资源或者生态环境的行为。
禁止行为 · 「湘湖度假区内禁止下列行为：」
-/
def check_88206e577cde_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_88206e577cde_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_88206e577cde_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_88206e577cde_26, and_assoc]
example : (check_88206e577cde_26 false false false false false false false false false false false, check_88206e577cde_26 false false false false false false false false false false true, check_88206e577cde_26 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文
第三十条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_88206e577cde_30 := reached 20190101
theorem rule_88206e577cde_30 (d : Nat) (h : check_88206e577cde_30 d) (later : Nat) (le : d ≤ later) :
    check_88206e577cde_30 later := reached_later h le
example : ¬ check_88206e577cde_30 20181231 ∧ check_88206e577cde_30 20190101 := by
  unfold check_88206e577cde_30 reached
  decide

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文
第八条　有下列情形之一的，不再担任街道居民议事会成员：
（一）因犯罪受到刑事处罚，或者因违规违纪受到党纪政务处分造成恶劣社会影响的；
（二）未经批准连续两次或者累计三次缺席街道居民议事会会议的；
（三）向人大街道工委申请退出并被接受的；
（四）有其他不再符合第六条规定情形的。
任一情形 · 「有下列情形之一的，不再担任街道居民议事会成员：」
-/
def check_5cd558f4c739_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5cd558f4c739_8 (x1 x2 x3 x4 : Bool) :
    check_5cd558f4c739_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5cd558f4c739_8, and_assoc]
example : (check_5cd558f4c739_8 false false false false, check_5cd558f4c739_8 false false false true, check_5cd558f4c739_8 true false false false) =
    (false, true, true) := by decide

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文
第二十条　本规定自2023年1月1日起施行。
施行日 · 「本规定自2023年1月1日起施行。」
-/
def check_5cd558f4c739_20 := reached 20230101
theorem rule_5cd558f4c739_20 (d : Nat) (h : check_5cd558f4c739_20 d) (later : Nat) (le : d ≤ later) :
    check_5cd558f4c739_20 later := reached_later h le
example : ¬ check_5cd558f4c739_20 20221231 ∧ check_5cd558f4c739_20 20230101 := by
  unfold check_5cd558f4c739_20 reached
  decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文
第三十条　违反本条例规定，有下列行为之一的，处以二十元以上二百元以下的罚款:
（一）向西湖内吐痰、丢抛烟蒂、瓜皮、果壳、纸屑和其他废弃物的；
（二）在西湖内洗澡、便溺、洗涤污物和擅自游泳及其他污染水体行为的；
（三）在西湖规定的垂钓区外垂钓鱼、虾等水生动物和在西湖内擅自捕鱼、采摘水生植物的；
（四）船舶擅自进入水面绿化区，尚未造成严重损失的。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_e397102dc86f_30 := inBand 2000 20000
theorem rule_e397102dc86f_30 (fen : Nat) :
    check_e397102dc86f_30 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_e397102dc86f_30 1999, check_e397102dc86f_30 2000, check_e397102dc86f_30 20000, check_e397102dc86f_30 20001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文
第三十一条　违反本条例规定，有下列行为之一的，除按实际造成的损失赔偿外，并处以五百元以上二千元以下罚款:
（一）在西湖水域及沿岸清洗机动车辆或洗涤残留有毒有害物容器污染水质的；
（二）在西湖水域和岸坡任意倾倒或堆放垃圾、粪便、废土污染水质的；
（三）在西湖内捕杀飞禽的；
（四）船舶擅自进入水面绿化区，造成严重损失的；
（五）擅自拆动或损坏西湖内码头、湖坎、堤坝、涵洞、闸门、引水工程等设施，开沟挖渠损害西湖景观的。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e397102dc86f_31 := inBand 50000 200000
theorem rule_e397102dc86f_31 (fen : Nat) :
    check_e397102dc86f_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e397102dc86f_31 49999, check_e397102dc86f_31 50000, check_e397102dc86f_31 200000, check_e397102dc86f_31 200001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文
第三十三条　违反本条例第十四条、十八条、二十一条规定的，处以一百元以上五百元以下的罚款；违反第二十条规定的，处以一千元以上二千元以下的罚款；情节严重的，可吊销经营许可证。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_e397102dc86f_33 := inBand 10000 50000
theorem rule_e397102dc86f_33 (fen : Nat) :
    check_e397102dc86f_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e397102dc86f_33 9999, check_e397102dc86f_33 10000, check_e397102dc86f_33 50000, check_e397102dc86f_33 50001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文
第三十五条　违反本条例第二十六条规定，在西湖内擅自捕鱼情节严重的，或造成严重损失的，除赔偿损失外，没收渔获物、渔具，并处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_e397102dc86f_35 := inBand 50000 500000
theorem rule_e397102dc86f_35 (fen : Nat) :
    check_e397102dc86f_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e397102dc86f_35 49999, check_e397102dc86f_35 50000, check_e397102dc86f_35 500000, check_e397102dc86f_35 500001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文
第三十六条　违反本条例规定，有下列行为之一的，责令限期拆除、停用，并对单位处以二千元以上一万元以下罚款；对个人处以五百元以上一千元以下罚款:
（一）在西湖上游溪流两岸10米内设置厕所、粪缸、垃圾箱等污染水体设施的；
（二）堵截上游水源，开凿集水井的；
（三）向西湖水域排放泥沙或擅自填埋、侵占西湖水面和主要溪流河床的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e397102dc86f_36 := inBand 200000 1000000
theorem rule_e397102dc86f_36 (fen : Nat) :
    check_e397102dc86f_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e397102dc86f_36 199999, check_e397102dc86f_36 200000, check_e397102dc86f_36 1000000, check_e397102dc86f_36 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文
第四十二条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_102a912afffd_42 := reached 20220301
theorem rule_102a912afffd_42 (d : Nat) (h : check_102a912afffd_42 d) (later : Nat) (le : d ≤ later) :
    check_102a912afffd_42 later := reached_later h le
example : ¬ check_102a912afffd_42 20220228 ∧ check_102a912afffd_42 20220301 := by
  unfold check_102a912afffd_42 reached
  decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文
第十七条　有下列行为之一的，依照《中华人民共和国土地管理法》的有关规定追究法律责任：
（一）未经批准、骗取批准或超过批准用地数量，非法占用西湖龙井茶基地的；
（二）买卖或以其他形式非法转让西湖龙井茶基地的；
（三）非法批准征收、使用西湖龙井茶基地的。
任一情形 · 「有下列行为之一的，依照《中华人民共和国土地管理法》的有关规定追究法律责任：」
-/
def check_175d35d3724c_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_175d35d3724c_17 (x1 x2 x3 : Bool) :
    check_175d35d3724c_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_175d35d3724c_17, and_assoc]
example : (check_175d35d3724c_17 false false false, check_175d35d3724c_17 false false true, check_175d35d3724c_17 true false false) =
    (false, true, true) := by decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文
第十八条　违反本条例规定，擅自移动、破坏西湖龙井茶基地保护标志的，由农业行政主管部门责令恢复原状，赔偿损失，并处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_175d35d3724c_18 := inBand 10000 50000
theorem rule_175d35d3724c_18 (fen : Nat) :
    check_175d35d3724c_18 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_175d35d3724c_18 9999, check_175d35d3724c_18 10000, check_175d35d3724c_18 50000, check_175d35d3724c_18 50001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文
第二十条　违反本条例规定，侵占、损坏西湖龙井茶基地的基础设施的，由农业行政主管部门责令恢复原状、赔偿损失，并处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_175d35d3724c_20 := inBand 50000 500000
theorem rule_175d35d3724c_20 (fen : Nat) :
    check_175d35d3724c_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_175d35d3724c_20 49999, check_175d35d3724c_20 50000, check_175d35d3724c_20 500000, check_175d35d3724c_20 500001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文
第二十一条　违反本条例第十二条第一款规定的，由农业行政主管部门给予警告或者处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_175d35d3724c_21 := inBand 50000 500000
theorem rule_175d35d3724c_21 (fen : Nat) :
    check_175d35d3724c_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_175d35d3724c_21 49999, check_175d35d3724c_21 50000, check_175d35d3724c_21 500000, check_175d35d3724c_21 500001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文
第二十二条　违反本条例第十二条第二款、第三款规定的，由土地行政主管部门责令限期恢复原状，赔偿损失，并处以被毁坏西湖龙井茶基地每平方米十元以上三十元以下的罚款。
罚款区间 · 「十元以上三十元以下的罚款」
-/
def check_175d35d3724c_22 := inBand 1000 3000
theorem rule_175d35d3724c_22 (fen : Nat) :
    check_175d35d3724c_22 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_175d35d3724c_22 999, check_175d35d3724c_22 1000, check_175d35d3724c_22 3000, check_175d35d3724c_22 3001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第十一条　办理机动车转移登记或者注销登记后，原机动车所有人申请办理机动车登记的，可以申请使用原机动车号牌号码。
申请使用原机动车号牌号码应当符合下列条件：
（一）在办理转移登记或者注销登记后六个月内提出申请；
（二）机动车所有人拥有原机动车三年以上；
（三）涉及原机动车的道路交通安全违法行为和交通事故已处理完毕；
（四）符合本市机动车登记的其他条件。
全部条件 · 「申请使用原机动车号牌号码应当符合下列条件：」
-/
def check_77762c64847f_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_77762c64847f_11 (x1 x2 x3 x4 : Bool) :
    check_77762c64847f_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_77762c64847f_11, and_assoc]
example : (check_77762c64847f_11 true true true true, check_77762c64847f_11 true true true false, check_77762c64847f_11 false true true true) =
    (true, false, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第十四条　残疾人机动轮椅车上道路行驶前，应当向其所有人住所地的公安机关交通管理部门申请登记。
每名下肢残疾人只能登记一辆残疾人机动轮椅车。残疾人机动轮椅车登记应当符合下列条件：
（一）下肢残障且上肢功能正常，并持有《中华人民共和国残疾人证》；
（二）年满十六周岁；
（三）无妨碍安全驾驶的其他疾病或者身体缺陷。
全部条件 · 「残疾人机动轮椅车登记应当符合下列条件：」
-/
def check_77762c64847f_14 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_77762c64847f_14 (x1 x2 x3 : Bool) :
    check_77762c64847f_14 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_77762c64847f_14, and_assoc]
example : (check_77762c64847f_14 true true true, check_77762c64847f_14 true true false, check_77762c64847f_14 false true true) =
    (true, false, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第十七条　上道路行驶的人力三轮车、电动自行车、残疾人机动轮椅车应当按照规定悬挂车辆号牌并保持车辆号牌端正、清晰、完整。车辆号牌或者行驶证遗失、损坏的，车辆所有人应当携带本人身份证明和车辆，及时向公安机关交通管理部门申请补发。
任何单位和个人不得有下列行为：
（一）擅自改变非机动车已登记的结构、构造或者特征；
（二）改动、拆除电动自行车限速装置；
（三）伪造、变造或者使用伪造、变造的非机动车号牌、行驶证、车架编码；
（四）使用其他车辆的号牌、行驶证。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_77762c64847f_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_77762c64847f_17 (x1 x2 x3 x4 : Bool) :
    check_77762c64847f_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_77762c64847f_17, and_assoc]
example : (check_77762c64847f_17 false false false false, check_77762c64847f_17 false false false true, check_77762c64847f_17 true false false false) =
    (false, true, true) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第二十九条　在不影响行人、车辆通行的情况下，公安机关交通管理部门会同有关部门可以在城市道路范围内施划停车泊位。
有下列情形之一的，在城市道路范围内已施划的停车泊位应当予以撤除：
（一）停车泊位已影响行人、车辆通行的；
（二）道路周边的停车场（库）能够满足停车需求的。
任一情形 · 「有下列情形之一的，在城市道路范围内已施划的停车泊位应当予以撤除：」
-/
def check_77762c64847f_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_77762c64847f_29 (x1 x2 : Bool) :
    check_77762c64847f_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_77762c64847f_29]
example : (check_77762c64847f_29 false false, check_77762c64847f_29 false true, check_77762c64847f_29 true false) =
    (false, true, true) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第五十八条　违反本条例规定，有下列情形之一的，由公安机关交通管理部门处警告或者五元以上五十元以下罚款：
（一）在夜间或者遇有雾、雨、雪、冰雹、沙尘等低能见度情况下，驾驶电动自行车、残疾人机动轮椅车不开启照明灯光的；
（二）故意遮挡、污损非机动车号牌的；
（三）将残疾人机动轮椅车交由非下肢残疾人驾驶的；
（四）伪造、变造或者使用伪造、变造非机动车车架编码的。
有前款第二项情形的，由公安机关交通管理部门责令其恢复原状。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_77762c64847f_58 := inBand 500 5000
theorem rule_77762c64847f_58 (fen : Nat) :
    check_77762c64847f_58 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_77762c64847f_58 499, check_77762c64847f_58 500, check_77762c64847f_58 5000, check_77762c64847f_58 5001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第六十一条　违反本条例第十二条规定的，由公安机关交通管理部门责令其限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_77762c64847f_61 := inBand 50000 200000
theorem rule_77762c64847f_61 (fen : Nat) :
    check_77762c64847f_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_77762c64847f_61 49999, check_77762c64847f_61 50000, check_77762c64847f_61 200000, check_77762c64847f_61 200001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第六十三条　违反本条例第十五条规定，未在显著位置张贴有关机动车、非机动车不予登记或者禁止通行的告示的，由市场监管主管部门责令改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_77762c64847f_63 := inBand 20000 100000
theorem rule_77762c64847f_63 (fen : Nat) :
    check_77762c64847f_63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_77762c64847f_63 19999, check_77762c64847f_63 20000, check_77762c64847f_63 100000, check_77762c64847f_63 100001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第六十四条　违反本条例第十八条规定，驾驶依法不予登记的车辆或者机具上道路行驶的，由公安机关交通管理部门处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_77762c64847f_64 := inBand 2000 20000
theorem rule_77762c64847f_64 (fen : Nat) :
    check_77762c64847f_64 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_77762c64847f_64 1999, check_77762c64847f_64 2000, check_77762c64847f_64 20000, check_77762c64847f_64 20001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第六十六条　违反本条例第二十三条规定，横跨道路设置管线、公益宣传牌（栏）、横幅等设施，遮挡路灯、交通信号灯、交通标志，妨碍安全视距或者影响道路通行的，由公安机关交通管理部门责令设置人排除妨碍；拒不执行的，处五百元以上二千元以下罚款，并强制排除妨碍，所需费用由设置人承担。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_77762c64847f_66 := inBand 50000 200000
theorem rule_77762c64847f_66 (fen : Nat) :
    check_77762c64847f_66 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_77762c64847f_66 49999, check_77762c64847f_66 50000, check_77762c64847f_66 200000, check_77762c64847f_66 200001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第六十七条　道路作业单位或者作业人员在道路上作业违反本条例第二十四条规定，影响道路交通安全的，由公安机关交通管理部门责令其停止违法行为，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_77762c64847f_67 := inBand 50000 200000
theorem rule_77762c64847f_67 (fen : Nat) :
    check_77762c64847f_67 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_77762c64847f_67 49999, check_77762c64847f_67 50000, check_77762c64847f_67 200000, check_77762c64847f_67 200001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第六十八条　违反本条例第三十一条规定，驾驶燃油助力车、正三轮摩托车、营运人力三轮车以及市和区、县（市）人民政府规定的其他车辆在禁止其通行的道路上行驶的，由公安机关交通管理部门对非机动车驾驶人处二十元以上五十元以下罚款，对机动车驾驶人处五十元以上二百元以下罚款。非机动车驾驶人拒绝接受罚款处罚的，可以扣留其非机动车。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_77762c64847f_68 := inBand 2000 5000
theorem rule_77762c64847f_68 (fen : Nat) :
    check_77762c64847f_68 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_77762c64847f_68 1999, check_77762c64847f_68 2000, check_77762c64847f_68 5000, check_77762c64847f_68 5001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第六十九条　违反本条例第四十四条规定，道路运输单位未建立、实施道路交通安全管理责任制，或者实施道路交通安全管理责任制违反规定的，由公安机关交通管理部门责令其限期改正；逾期不改正的，对单位处五千元以上一万元以下罚款，对直接负责的主管人员处一千元以上三千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_77762c64847f_69 := inBand 500000 1000000
theorem rule_77762c64847f_69 (fen : Nat) :
    check_77762c64847f_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_77762c64847f_69 499999, check_77762c64847f_69 500000, check_77762c64847f_69 1000000, check_77762c64847f_69 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文
第三十四条　市和区、县（市）人民政府及其有关部门的工作人员在钱塘江综合保护与发展工作中有下列行为之一的，由有权机关依法进行调查处理：
（一）违法实施行政许可的；
（二）违法实施行政处罚或者监督检查的；
（三）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「市和区、县（市）人民政府及其有关部门的工作人员在钱塘江综合保护与发展工作中有下列行为之一的，由有权机关依法进行调查处理：」
-/
def check_151e28daca59_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_151e28daca59_34 (x1 x2 x3 : Bool) :
    check_151e28daca59_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_151e28daca59_34, and_assoc]
example : (check_151e28daca59_34 false false false, check_151e28daca59_34 false false true, check_151e28daca59_34 true false false) =
    (false, true, true) := by decide

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文
第三十七条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_151e28daca59_37 := reached 20201001
theorem rule_151e28daca59_37 (d : Nat) (h : check_151e28daca59_37 d) (later : Nat) (le : d ≤ later) :
    check_151e28daca59_37 later := reached_later h le
example : ¬ check_151e28daca59_37 20200930 ∧ check_151e28daca59_37 20201001 := by
  unfold check_151e28daca59_37 reached
  decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文
第九条　犬类主管部门应自接到养犬申请报告之日起15日内作出决定，符合条件的，核发《养犬许可证》和犬牌。对不符合条件的，给予书面答复，并说明理由。
申请人购犬后，应携犬到农业部门接受验审、进行免疫接种，并领取《犬类免疫证》。《养犬许可证》每年注册1次。养犬者在注册时应当出示《养犬许可证》和《犬类免疫证》。《养犬许可证》注册时间、地点及要求由犬类主管部门予以公告。
日数余量 · 「自接到养犬申请报告之日起15日内」
-/
def check_f08faaa45063_9 := remaining .day 15
theorem rule_f08faaa45063_9 (used : Nat) :
    (∃ r : Int, check_f08faaa45063_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f08faaa45063_9 .day 14, check_f08faaa45063_9 .day 15, check_f08faaa45063_9 .day 16, check_f08faaa45063_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文
第十四条　重点限养区内不得设置犬类养殖场。
一般限养区内经批准开办的犬类养殖场应当符合下列条件：
（一）在饮用水水源保护区外；
（二）与居民居住点距离在500米以上；
（三）场舍结构牢固，外墙高度在3米以上；
（四）具备冲洗、消毒和污水、污物无害化处理设施；
（五）配备一定数量的、具有助理兽医师以上职称的兽医人员。
全部条件 · 「一般限养区内经批准开办的犬类养殖场应当符合下列条件：」
-/
def check_f08faaa45063_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_f08faaa45063_14 (x1 x2 x3 x4 x5 : Bool) :
    check_f08faaa45063_14 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_f08faaa45063_14, and_assoc]
example : (check_f08faaa45063_14 true true true true true, check_f08faaa45063_14 true true true true false, check_f08faaa45063_14 false true true true true) =
    (true, false, false) := by decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文
第十六条　犬只伤人或致人患病的，养犬人应当将被伤者送至卫生防疫部门诊治，依法负担全部医疗费用和赔偿损失，并由犬类主管部门捕杀或没收其犬只，吊销《养犬许可证》，对养犬人处以2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_f08faaa45063_16 := inBand 200000 500000
theorem rule_f08faaa45063_16 (fen : Nat) :
    check_f08faaa45063_16 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_f08faaa45063_16 199999, check_f08faaa45063_16 200000, check_f08faaa45063_16 500000, check_f08faaa45063_16 500001) =
    (false, true, true, false) := by decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文
第十七条　未经批准擅自养犬的，由犬类主管部门没收或者捕杀犬只，对单位养犬的，处以5000元以上10000以下的罚款，对个人养犬的，处以3000元以上5000元以下的罚款。
罚款区间 · 「3000元以上5000元以下的罚款」
-/
def check_f08faaa45063_17 := inBand 300000 500000
theorem rule_f08faaa45063_17 (fen : Nat) :
    check_f08faaa45063_17 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_f08faaa45063_17 299999, check_f08faaa45063_17 300000, check_f08faaa45063_17 500000, check_f08faaa45063_17 500001) =
    (false, true, true, false) := by decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文
第十八条　有下列行为之一的，由犬类主管部门暂扣犬只，对养犬人处以200元以上1000元以下的罚款；情节严重的，没收犬只，吊销《养犬许可证》；
（一）携犬进入公共场所或者乘坐公共交通工具的；
（二）违反规定携犬出户的；
（三）养犬侵扰他人正常生活经教育不改的；
（四）不按期为犬注射预防狂犬病疫苗的；
（五）不按期注册验审，或者私自繁衍犬只的；
（六）不按规定办理注销手续的；
（七）重点限养区内，养犬人对犬在户外排泄粪便未及时清除的。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_f08faaa45063_18 := inBand 20000 100000
theorem rule_f08faaa45063_18 (fen : Nat) :
    check_f08faaa45063_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f08faaa45063_18 19999, check_f08faaa45063_18 20000, check_f08faaa45063_18 100000, check_f08faaa45063_18 100001) =
    (false, true, true, false) := by decide

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文
第三十二条　禁止下列扰乱院前医疗急救秩序的行为：
（一）擅自设立急救中心或者冒用急救中心名称、标志从事院前医疗急救活动；
（二）擅自设置其他形式的急救服务电话，擅自从事与院前医疗急救相关的救治转送服务；
（三）假冒救护车名义从事院前医疗急救活动；
（四）故意拨打“120”电话提供虚假信息或者恶意呼救；
（五）阻碍执行急救任务的救护车通行；
（六）侮辱、殴打、阻挠急救工作人员，或者以其他方式妨碍施救工作；
（七）其他扰乱院前医疗急救秩序、违反治安管理规定的行为。
禁止行为 · 「禁止下列扰乱院前医疗急救秩序的行为：」
-/
def check_599f0ad5879f_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_599f0ad5879f_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_599f0ad5879f_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_599f0ad5879f_32, and_assoc]
example : (check_599f0ad5879f_32 false false false false false false false, check_599f0ad5879f_32 false false false false false false true, check_599f0ad5879f_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文
第十条　生态环境主管部门应当在十个工作日内完成信息核对，符合登记要求的，按照规定发放环保标牌和信息采集卡。非道路移动机械环保标牌和信息采集卡应当按照规定悬挂、张贴在机械显著位置。
非道路移动机械已经悬挂市场监督管理、农业农村等部门按照有关规定发放的管理标牌的，可以不再悬挂环保标牌。
工作日数余量 · 「十个工作日内」
-/
def check_3e7d1a287ad5_10 := remaining .workday 10
theorem rule_3e7d1a287ad5_10 (used : Nat) :
    (∃ r : Int, check_3e7d1a287ad5_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3e7d1a287ad5_10 .workday 9, check_3e7d1a287ad5_10 .workday 10, check_3e7d1a287ad5_10 .workday 11, check_3e7d1a287ad5_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文
第二十一条　违反本规定第十五条规定，非道路移动机械排放检验机构未按照规定报送检验数据的，由生态环境主管部门责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3e7d1a287ad5_21 := inBand 500000 5000000
theorem rule_3e7d1a287ad5_21 (fen : Nat) :
    check_3e7d1a287ad5_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3e7d1a287ad5_21 499999, check_3e7d1a287ad5_21 500000, check_3e7d1a287ad5_21 5000000, check_3e7d1a287ad5_21 5000001) =
    (false, true, true, false) := by decide

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文
第八条　杭州老字号应当符合下列条件：
（一）从创立或者准予注册时起已满四十年；
（二）具有鲜明的杭州地域文化特征；
（三）面向居民生活提供经济、文化价值较高的产品或者服务；
（四）在所属行业或者领域具有代表性，得到广泛的社会认同。
全部条件 · 「杭州老字号应当符合下列条件：」
-/
def check_c161619ed6b6_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_c161619ed6b6_8 (x1 x2 x3 x4 : Bool) :
    check_c161619ed6b6_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_c161619ed6b6_8, and_assoc]
example : (check_c161619ed6b6_8 true true true true, check_c161619ed6b6_8 true true true false, check_c161619ed6b6_8 false true true true) =
    (true, false, false) := by decide

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文
第九条　杭州老字号市场主体应当符合下列条件：
（一）在本市依法设立；
（二）依法拥有与申报的杭州老字号相一致的字号，或者与申报的杭州老字号相一致的注册商标专用权、使用权；
（三）与申报的杭州老字号相一致的业务连续经营十年以上；
（四）经营状况正常；
（五）未被列入严重失信主体名单且在申报之日前三年内无严重违法记录。
全部条件 · 「杭州老字号市场主体应当符合下列条件：」
-/
def check_c161619ed6b6_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_c161619ed6b6_9 (x1 x2 x3 x4 x5 : Bool) :
    check_c161619ed6b6_9 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_c161619ed6b6_9, and_assoc]
example : (check_c161619ed6b6_9 true true true true true, check_c161619ed6b6_9 true true true true false, check_c161619ed6b6_9 false true true true true) =
    (true, false, false) := by decide

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文
第三十七条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_c161619ed6b6_37 := reached 20240701
theorem rule_c161619ed6b6_37 (d : Nat) (h : check_c161619ed6b6_37 d) (later : Nat) (le : d ≤ later) :
    check_c161619ed6b6_37 later := reached_later h le
example : ¬ check_c161619ed6b6_37 20240630 ∧ check_c161619ed6b6_37 20240701 := by
  unfold check_c161619ed6b6_37 reached
  decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第二十七条　在风景区内禁止下列行为：
（一）擅自占用、围圈、填埋、堵截、遮掩水体、水面；
（二）开山、采石、挖沙、取土、采矿、倾倒废土等；
（三）攀折、刻划、钉拴、摇晃竹木，损坏绿地草坪，擅自采摘花草、竹笋、果实；
（四）捕猎野生动物或擅自捕捞水生动植物；
（五）在景物上涂写、刻划、张贴等；
（六）损坏游览、服务等公共设施和其他设施；
（七）在山林内烧山、野炊等野外用火，丢弃火种，燃放烟花爆竹，堆放易燃易爆危险物品等；
（八）在山林禁火区或者山林防火期内吸烟、随地丢弃烟蒂，超过规定范围烧香点烛等；
（九）随意倾倒垃圾、废渣、废水等污染物，焚烧垃圾、枯枝落叶等废弃物或堆积焦泥灰；
（十）饲养家禽家畜；
（十一）超出规定区域布设帐篷、摆放桌椅；
（十二）其他破坏风景名胜资源、有碍景观、妨碍游览、违反公共秩序的行为。
禁止行为 · 「在风景区内禁止下列行为：」
-/
def check_c7039608f55f_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_c7039608f55f_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_c7039608f55f_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_c7039608f55f_27, and_assoc]
example : (check_c7039608f55f_27 false false false false false false false false false false false false, check_c7039608f55f_27 false false false false false false false false false false false true, check_c7039608f55f_27 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十条　违反本条例第十八条规定的，责令其停止违法行为，恢复原状，并处以一千元以上一万元以下的罚款；不能恢复原状的，处以一万元以上十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_c7039608f55f_50 := inBand 100000 1000000
theorem rule_c7039608f55f_50 (fen : Nat) :
    check_c7039608f55f_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c7039608f55f_50 99999, check_c7039608f55f_50 100000, check_c7039608f55f_50 1000000, check_c7039608f55f_50 1000001) =
    (false, true, true, false) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十二条　违反本条例第二十四条规定的，责令其停止违法行为，限期改正，并处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c7039608f55f_52 := inBand 500000 5000000
theorem rule_c7039608f55f_52 (fen : Nat) :
    check_c7039608f55f_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c7039608f55f_52 499999, check_c7039608f55f_52 500000, check_c7039608f55f_52 5000000, check_c7039608f55f_52 5000001) =
    (false, true, true, false) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十三条　违反本条例第二十六条第二款规定的，责令其停止违法行为，恢复原状，并处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_c7039608f55f_53 := inBand 200000 2000000
theorem rule_c7039608f55f_53 (fen : Nat) :
    check_c7039608f55f_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c7039608f55f_53 199999, check_c7039608f55f_53 200000, check_c7039608f55f_53 2000000, check_c7039608f55f_53 2000001) =
    (false, true, true, false) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十四条　对有本条例第二十七条所列行为之一的，按以下规定予以处罚：
（一）有第（一）项中占用、围圈、填埋、遮掩水体、水面行为的，责令其限期改正，恢复原状，并按非法侵占的水域面积处以每平方米二百元的罚款；堵截水体、水面的，责令其限期改正，恢复原状，并处以五百元以上五千元以下的罚款；
（二）有第（二）项行为的，责令其停止违法行为，恢复原状，并处以五千元以上五万元以下的罚款，不能恢复原状的，处以五万元以上十万元以下的罚款；
（三）有第（三）、（五）、（六）、（九）、（十）、（十一）、（十二）项行为之一的，责令其停止违法行为，限期改正，采取补救措施，并可处以二十元以上一千元以下的罚款，造成损失的还应赔偿经济损失；
（四）有第（四）项行为的，没收捕猎工具、捕猎物和违法所得，并可处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_c7039608f55f_54 := inBand 50000 500000
theorem rule_c7039608f55f_54 (fen : Nat) :
    check_c7039608f55f_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c7039608f55f_54 49999, check_c7039608f55f_54 50000, check_c7039608f55f_54 500000, check_c7039608f55f_54 500001) =
    (false, true, true, false) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十五条　违反本条例第三十七条规定的，责令其停止违法行为，限期拆除或补办相关审批手续，并处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_c7039608f55f_55 := inBand 200000 1000000
theorem rule_c7039608f55f_55 (fen : Nat) :
    check_c7039608f55f_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c7039608f55f_55 199999, check_c7039608f55f_55 200000, check_c7039608f55f_55 1000000, check_c7039608f55f_55 1000001) =
    (false, true, true, false) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十六条　违反本条例第四十四条规定的，责令其停止违法行为，恢复原状，并按以下规定予以处罚：
（一）在风景区内擅自搭棚、设摊、设点、扩面经营、超出指定地点和区域进行经营活动的，或违反风景区管委会根据本条例第四十三条第二款作出的限制性规定的，处以二百元以上二千元以下的罚款；
（二）在规定的营业地点、区域外揽客、兜售商品或提供服务的，或在景物周围圈占摄影位置的，处以二十元以上二百元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_c7039608f55f_56 := inBand 20000 200000
theorem rule_c7039608f55f_56 (fen : Nat) :
    check_c7039608f55f_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c7039608f55f_56 19999, check_c7039608f55f_56 20000, check_c7039608f55f_56 200000, check_c7039608f55f_56 200001) =
    (false, true, true, false) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十七条　违反本条例第四十五条规定的，责令其限期改正，并按以下规定予以处罚：
（一）电瓶车未经风景区管委会批准，擅自在风景区内营运、行驶的，处以二百元以下的罚款；
（二）驾驶员未经风景区管委会批准，擅自在风景区内驾驶电瓶车的，处以二百元以上一千元以下的罚款；
（三）电瓶车未按指定路线行驶或未在规定地点停放的，可处以二百元罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c7039608f55f_57 := inBand 20000 100000
theorem rule_c7039608f55f_57 (fen : Nat) :
    check_c7039608f55f_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c7039608f55f_57 19999, check_c7039608f55f_57 20000, check_c7039608f55f_57 100000, check_c7039608f55f_57 100001) =
    (false, true, true, false) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十八条　违反本条例第四十六条规定的，责令其停止违法行为，限期改正，并对举办者处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_c7039608f55f_58 := inBand 200000 1000000
theorem rule_c7039608f55f_58 (fen : Nat) :
    check_c7039608f55f_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c7039608f55f_58 199999, check_c7039608f55f_58 200000, check_c7039608f55f_58 1000000, check_c7039608f55f_58 1000001) =
    (false, true, true, false) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第六十条　违反本条例第四十九条第一款规定的，责令其停止违法行为，限期恢复原状，并处以二千元以上二万元以下的罚款。
违反本条例第四十九条第二款规定的，责令其停止违法行为，恢复原状。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_c7039608f55f_60 := inBand 200000 2000000
theorem rule_c7039608f55f_60 (fen : Nat) :
    check_c7039608f55f_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c7039608f55f_60 199999, check_c7039608f55f_60 200000, check_c7039608f55f_60 2000000, check_c7039608f55f_60 2000001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第三十二条　湿地公园内禁止下列行为：
（一）攀折花草、竹木，擅自采摘柿子、青梅、枇杷、竹笋等；
（二）随地吐痰、便溺，随意涂写、刻划、张贴；
（三）野炊，超过规定范围烧香点烛，超出规定区域布设帐篷、摆放座椅；
（四）损坏湿地公园设施，损坏草坪、植被；
（五）在湿地公园水域游泳、洗澡、洗涤污物，清洗机动车辆和船舶；
（六）烧荒、开（围）垦、排干湿地、永久性截断湿地水源；
（七）擅自填埋湿地，擅自采砂、采矿、取土；
（八）擅自养殖水产；
（九）贮存、倾倒、堆放、丢弃、遗撒固体废物；
（十）法律、法规规定的其他破坏湿地资源、生态环境、生态功能和人文历史风貌资源的行为。
禁止行为 · 「湿地公园内禁止下列行为：」
-/
def check_4a4ad3f009f2_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4a4ad3f009f2_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4a4ad3f009f2_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4a4ad3f009f2_32, and_assoc]
example : (check_4a4ad3f009f2_32 false false false false false false false false false false, check_4a4ad3f009f2_32 false false false false false false false false false true, check_4a4ad3f009f2_32 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第四十九条　违反本条例第十六条第二款规定，擅自在湿地公园内设置通信、监控等设施设备的，由管理机构责令限期改正，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_4a4ad3f009f2_49 := inBand 300000 3000000
theorem rule_4a4ad3f009f2_49 (fen : Nat) :
    check_4a4ad3f009f2_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_4a4ad3f009f2_49 299999, check_4a4ad3f009f2_49 300000, check_4a4ad3f009f2_49 3000000, check_4a4ad3f009f2_49 3000001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十条　违反本条例第二十条第二款规定，擅自占用、围圈、堵截、遮掩湿地公园内水体、水面的，由管理机构责令限期改正，恢复原状，处五千元以上五万元以下罚款；不能恢复原状的，处五万元以上五十万元以下罚款。建设项目违法占用国家重要湿地、开（围）垦、填埋自然湿地、排干自然湿地、永久性截断自然湿地水源的，按照国家有关规定处理。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4a4ad3f009f2_50 := inBand 500000 5000000
theorem rule_4a4ad3f009f2_50 (fen : Nat) :
    check_4a4ad3f009f2_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4a4ad3f009f2_50 499999, check_4a4ad3f009f2_50 500000, check_4a4ad3f009f2_50 5000000, check_4a4ad3f009f2_50 5000001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十一条　违反本条例第二十三条第二款规定，擅自在湿地公园内放生除外来物种以外的其他动物的，由管理机构责令改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4a4ad3f009f2_51 := inBand 50000 500000
theorem rule_4a4ad3f009f2_51 (fen : Nat) :
    check_4a4ad3f009f2_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4a4ad3f009f2_51 49999, check_4a4ad3f009f2_51 50000, check_4a4ad3f009f2_51 500000, check_4a4ad3f009f2_51 500001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十二条　违反本条例第二十四条第二款规定，擅自捕捉水生动物的，由管理机构责令停止违法行为，没收渔获物，可以并处五百元以上五千元以下罚款；情节严重的，并可以没收垂钓、捕捉工具。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4a4ad3f009f2_52 := inBand 50000 500000
theorem rule_4a4ad3f009f2_52 (fen : Nat) :
    check_4a4ad3f009f2_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4a4ad3f009f2_52 49999, check_4a4ad3f009f2_52 50000, check_4a4ad3f009f2_52 500000, check_4a4ad3f009f2_52 500001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十四条　违反本条例第二十八条规定，擅自改变湿地公园地形地貌的，由管理机构责令停止违法行为，恢复原状，处三千元以上三万元以下罚款；不能恢复原状的，处三万元以上三十万元以下罚款。建设项目违法占用国家重要湿地、开（围）垦、填埋自然湿地、排干自然湿地、永久性截断自然湿地水源的，按照国家有关规定处理。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_4a4ad3f009f2_54 := inBand 300000 3000000
theorem rule_4a4ad3f009f2_54 (fen : Nat) :
    check_4a4ad3f009f2_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_4a4ad3f009f2_54 299999, check_4a4ad3f009f2_54 300000, check_4a4ad3f009f2_54 3000000, check_4a4ad3f009f2_54 3000001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十五条　违反本条例第三十一条第三款规定，侵占、损毁列入保护名录的建（构）筑物、遗迹、遗址的，由管理机构责令改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_4a4ad3f009f2_55 := inBand 2000000 20000000
theorem rule_4a4ad3f009f2_55 (fen : Nat) :
    check_4a4ad3f009f2_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4a4ad3f009f2_55 1999999, check_4a4ad3f009f2_55 2000000, check_4a4ad3f009f2_55 20000000, check_4a4ad3f009f2_55 20000001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十六条　违反本条例第三十二条第一项、第三项规定的，由管理机构责令停止违法行为，可以处五十元以上五百元以下罚款；违反第四项、第五项规定的，由管理机构责令停止违法行为，可以处五百元以上五千元以下罚款；违反第八项规定的，由管理机构责令停止违法行为，处五千元以上五万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_4a4ad3f009f2_56 := inBand 5000 50000
theorem rule_4a4ad3f009f2_56 (fen : Nat) :
    check_4a4ad3f009f2_56 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_4a4ad3f009f2_56 4999, check_4a4ad3f009f2_56 5000, check_4a4ad3f009f2_56 50000, check_4a4ad3f009f2_56 50001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十七条　违反本条例第三十九条第二款规定，车辆未按照规定路线行驶或者未在规定区域停放的，由管理机构责令改正，可以处一百元以上五百元以下罚款；车辆驶入禁止或者限制车辆进入区域的，由管理机构责令改正，可以处五百元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4a4ad3f009f2_57 := inBand 10000 50000
theorem rule_4a4ad3f009f2_57 (fen : Nat) :
    check_4a4ad3f009f2_57 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4a4ad3f009f2_57 9999, check_4a4ad3f009f2_57 10000, check_4a4ad3f009f2_57 50000, check_4a4ad3f009f2_57 50001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十八条　违反本条例第四十一条第二款规定，有擅自搭棚、设摊、设点、扩大经营面积等行为的，由管理机构责令限期改正，恢复原状，可以处五百元以上五千元以下罚款。
违反本条例第四十一条第三款规定，在湿地公园或者其外围保护地带内的经营服务场所外揽客、兜售商品或者提供服务的，分别由管理机构或者所在地的区人民政府确定的部门责令限期改正，可以处五十元以上五百元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4a4ad3f009f2_58 := inBand 50000 500000
theorem rule_4a4ad3f009f2_58 (fen : Nat) :
    check_4a4ad3f009f2_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4a4ad3f009f2_58 49999, check_4a4ad3f009f2_58 50000, check_4a4ad3f009f2_58 500000, check_4a4ad3f009f2_58 500001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第六十条　违反本条例第四十三条规定，擅自在湿地公园内举办大型群众性活动以外的其他活动的，由管理机构责令停止违法行为，处二千元以上二万元以下罚款；造成湿地资源、生态环境或者人文历史风貌资源破坏的，还应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4a4ad3f009f2_60 := inBand 200000 2000000
theorem rule_4a4ad3f009f2_60 (fen : Nat) :
    check_4a4ad3f009f2_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4a4ad3f009f2_60 199999, check_4a4ad3f009f2_60 200000, check_4a4ad3f009f2_60 2000000, check_4a4ad3f009f2_60 2000001) =
    (false, true, true, false) := by decide

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文
第三十四条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_d85438399aa2_34 := reached 20260701
theorem rule_d85438399aa2_34 (d : Nat) (h : check_d85438399aa2_34 d) (later : Nat) (le : d ≤ later) :
    check_d85438399aa2_34 later := reached_later h le
example : ¬ check_d85438399aa2_34 20260630 ∧ check_d85438399aa2_34 20260701 := by
  unfold check_d85438399aa2_34 reached
  decide

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文
第三十七条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_8ae7a8bb0dd5_37 := reached 20241001
theorem rule_8ae7a8bb0dd5_37 (d : Nat) (h : check_8ae7a8bb0dd5_37 d) (later : Nat) (le : d ≤ later) :
    check_8ae7a8bb0dd5_37 later := reached_later h le
example : ¬ check_8ae7a8bb0dd5_37 20240930 ∧ check_8ae7a8bb0dd5_37 20241001 := by
  unfold check_8ae7a8bb0dd5_37 reached
  decide

end LocalLaw.Supplement
