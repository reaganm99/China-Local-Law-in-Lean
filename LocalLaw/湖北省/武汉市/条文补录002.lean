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

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文
第四十七条　任何单位和个人不得侵占、损坏或者擅自关闭、闲置、拆除环境卫生设施，不得擅自改变环境卫生设施的使用性质。因城市建设确需拆除环境卫生设施的，建设单位应当事先提出拆迁方案，报城市管理主管部门批准。违反规定的，责令限期恢复原状或者采取其他补救措施。对于侵占、损坏环境卫生设施，情节较重的，可以处二千元以上一万元以下罚款；情节严重的，可以处一万元以上二万元以下罚款。未经批准擅自关闭、闲置、拆除环境卫生设施的，处一万元以上十万元以下罚款；造成损失的，违法行为人应当承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9ac0f760eb03_47 := inBand 200000 1000000
theorem rule_9ac0f760eb03_47 (fen : Nat) :
    check_9ac0f760eb03_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9ac0f760eb03_47 199999, check_9ac0f760eb03_47 200000, check_9ac0f760eb03_47 1000000, check_9ac0f760eb03_47 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文
第四十七条　违反本条例第十五条规定，在府澴河干流的堤顶、堤身行驶机动车的，由水行政主管部门责令改正；拒不改正的，处二千元以下罚款；情节严重或者造成严重后果的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_adeab8e113c9_47 := inBand 200000 2000000
theorem rule_adeab8e113c9_47 (fen : Nat) :
    check_adeab8e113c9_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_adeab8e113c9_47 199999, check_adeab8e113c9_47 200000, check_adeab8e113c9_47 2000000, check_adeab8e113c9_47 2000001) =
    (false, true, true, false) := by decide

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文
第五十一条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_adeab8e113c9_51 := reached 20250301
theorem rule_adeab8e113c9_51 (d : Nat) (h : check_adeab8e113c9_51 d) (later : Nat) (le : d ≤ later) :
    check_adeab8e113c9_51 later := reached_later h le
example : ¬ check_adeab8e113c9_51 20250228 ∧ check_adeab8e113c9_51 20250301 := by
  unfold check_adeab8e113c9_51 reached
  decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文
第二十二条　志愿者、志愿服务组织、志愿服务对象之间，应当就志愿服务的主要内容协商一致。有下列情形之一的，应当签订书面志愿服务协议：
（一）对志愿者人身安全、身心健康等有较高风险的；
（二）需要志愿者连续提供一个月以上专职服务的；
（三）为大型社会活动提供志愿服务的；
（四）组织志愿者在本市行政区域以外开展志愿服务活动的；
（五）志愿服务活动涉及境外人员的；
（六）志愿者、志愿服务组织和志愿服务对象任何一方要求签订书面协议的；
（七）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，应当签订书面志愿服务协议：」
-/
def check_365b5dc7a592_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_365b5dc7a592_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_365b5dc7a592_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_365b5dc7a592_22, and_assoc]
example : (check_365b5dc7a592_22 false false false false false false false, check_365b5dc7a592_22 false false false false false false true, check_365b5dc7a592_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文
第五十三条　违反本条例第十五条规定，危害房屋安全的，由区房屋主管部门责令其采取改正措施，排除危害，并可以处以一千元以上五千元以下罚款；情节严重的，处以五千元以上三万元以下罚款；涉及违法建设的，由城市管理执法部门按照控制和查处违法建设的有关规定予以查处；涉及违规装饰装修的，由建设主管部门按照装饰装修管理的相关规定予以查处。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_de65460be91e_53 := inBand 100000 500000
theorem rule_de65460be91e_53 (fen : Nat) :
    check_de65460be91e_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_de65460be91e_53 99999, check_de65460be91e_53 100000, check_de65460be91e_53 500000, check_de65460be91e_53 500001) =
    (false, true, true, false) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文
第五十五条　房屋安全鉴定单位违反本条例第二十六条规定，未向区房屋主管部门报送《房屋安全鉴定书》的，由房屋所在地的区房屋主管部门责令限期改正；逾期不改正的，可以处以一千元以上五千元以下罚款。
房屋安全鉴定单位出具虚假鉴定书，或者因严重不负责任，出具的鉴定书有重大失实的，由区房屋主管部门处以一万元以上五万元以下罚款，并报请市房屋主管部门将其从房屋安全鉴定单位名录中删除。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_de65460be91e_55 := inBand 100000 500000
theorem rule_de65460be91e_55 (fen : Nat) :
    check_de65460be91e_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_de65460be91e_55 99999, check_de65460be91e_55 100000, check_de65460be91e_55 500000, check_de65460be91e_55 500001) =
    (false, true, true, false) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文
第五十六条　违反本条例第三十九条规定，建设单位在进行隧道、基坑等建筑工程施工作业未采取有效防护措施的，由建设主管部门责令停工整改，并可以处以一万元以上三万元以下罚款；因施工导致周边区域房屋损坏的，依法承担民事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_de65460be91e_56 := inBand 1000000 3000000
theorem rule_de65460be91e_56 (fen : Nat) :
    check_de65460be91e_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_de65460be91e_56 999999, check_de65460be91e_56 1000000, check_de65460be91e_56 3000000, check_de65460be91e_56 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文
第四十二条　托育服务组织有下列情形之一的，由区卫生健康主管部门责令限期改正，并予以通报批评；逾期不改正的，处一千元以上五千元以下罚款：
（一）未按照规定公示相关信息的；
（二）未按照规定报送收托信息的；
（三）未按照规定与婴幼儿监护人签订协议的；
（四）未按照规定办理备案或者变更备案手续的；
（五）提供虚假备案信息的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a361da0f0272_42 := inBand 100000 500000
theorem rule_a361da0f0272_42 (fen : Nat) :
    check_a361da0f0272_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a361da0f0272_42 99999, check_a361da0f0272_42 100000, check_a361da0f0272_42 500000, check_a361da0f0272_42 500001) =
    (false, true, true, false) := by decide

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文
第四十六条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_a361da0f0272_46 := reached 20241001
theorem rule_a361da0f0272_46 (d : Nat) (h : check_a361da0f0272_46 d) (later : Nat) (le : d ≤ later) :
    check_a361da0f0272_46 later := reached_later h le
example : ¬ check_a361da0f0272_46 20240930 ∧ check_a361da0f0272_46 20241001 := by
  unfold check_a361da0f0272_46 reached
  decide

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文
第九条　在技术交易活动中，禁止下列行为：
（一）非法垄断技术；
（二）侵犯他人知识产权以及其他技术权益；
（三）作虚假宣传；
（四）以欺诈、胁迫等手段从事技术交易；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_95c40482375e_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_95c40482375e_9 (x1 x2 x3 x4 x5 : Bool) :
    check_95c40482375e_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_95c40482375e_9, and_assoc]
example : (check_95c40482375e_9 false false false false false, check_95c40482375e_9 false false false false true, check_95c40482375e_9 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文
第二十八条　禁止对从事技术交易活动的单位和个人实施下列行为：
（一）非法占用技术交易场所及其设施、设备；
（二）摊派；
（三）非法收取费用；
（四）增加法律、法规规定以外的义务；
（五）非法扣缴、吊销证照或者强令停业；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止对从事技术交易活动的单位和个人实施下列行为：」
-/
def check_95c40482375e_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_95c40482375e_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_95c40482375e_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_95c40482375e_28, and_assoc]
example : (check_95c40482375e_28 false false false false false false, check_95c40482375e_28 false false false false false true, check_95c40482375e_28 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文
第三十条　个人违反本条例第七条、第八条规定，在禁止吸烟场所吸烟的，由本条例第二十六条规定的有关部门按照职责责令改正，可以处五十元罚款；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_a55396d5dbd2_30 := inBand 20000 50000
theorem rule_a55396d5dbd2_30 (fen : Nat) :
    check_a55396d5dbd2_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_a55396d5dbd2_30 19999, check_a55396d5dbd2_30 20000, check_a55396d5dbd2_30 50000, check_a55396d5dbd2_30 50001) =
    (false, true, true, false) := by decide

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文
第三十一条　禁止吸烟场所的经营者、管理者未履行本条例第十一条规定义务的，由本条例第二十六条规定的有关部门按照职责责令限期改正，处二千元以上五千元以下罚款；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_a55396d5dbd2_31 := inBand 200000 500000
theorem rule_a55396d5dbd2_31 (fen : Nat) :
    check_a55396d5dbd2_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_a55396d5dbd2_31 199999, check_a55396d5dbd2_31 200000, check_a55396d5dbd2_31 500000, check_a55396d5dbd2_31 500001) =
    (false, true, true, false) := by decide

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文
第三十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_a55396d5dbd2_36 := reached 20200101
theorem rule_a55396d5dbd2_36 (d : Nat) (h : check_a55396d5dbd2_36 d) (later : Nat) (le : d ≤ later) :
    check_a55396d5dbd2_36 later := reached_later h le
example : ¬ check_a55396d5dbd2_36 20191231 ∧ check_a55396d5dbd2_36 20200101 := by
  unfold check_a55396d5dbd2_36 reached
  decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文
第二十八条　市、区人民政府及执法机关、相关部门的主管人员和其他工作人员有下列情形之一的，由其所在单位、上级主管部门或者监察机关依法处理：
（一）未履行日常巡查职责的，或者发现违法建设不报告、不制止、不按照规定录入监控平台的；
（二）接到举报后未按照规定受理、登记、处理、回复、保密的；
（三）对查实的违法建设不处理或者未依法处理的；
（四）未按照规定履行协助、配合职责，对属于本部门的职责推诿、拖延或者拒绝履行的；
（五）其他玩忽职守、滥用职权、徇私舞弊的情形。
任一情形 · 「市、区人民政府及执法机关、相关部门的主管人员和其他工作人员有下列情形之一的，由其所在单位、上级主管部门或者监察机关依法处理：」
-/
def check_382b34c31b66_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_382b34c31b66_28 (x1 x2 x3 x4 x5 : Bool) :
    check_382b34c31b66_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_382b34c31b66_28, and_assoc]
example : (check_382b34c31b66_28 false false false false false, check_382b34c31b66_28 false false false false true, check_382b34c31b66_28 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文
第三十条　供水、供电、供气、供热、通信等市政公用服务单位违反本条例第十四条第一项规定，知道是违法建设仍办理相关服务手续的，由执法机关责令改正，没收违法所得，可以并处一万元以上三万元以下罚款。
房地产经纪机构违反本条例第十四条第五项规定，知道是违法建设仍提供经纪服务的，由房屋管理部门责令改正，记入信用档案；对房地产经纪人员处一万元罚款；对房地产经纪机构，取消网上签约资格，处三万元罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_382b34c31b66_30 := inBand 1000000 3000000
theorem rule_382b34c31b66_30 (fen : Nat) :
    check_382b34c31b66_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_382b34c31b66_30 999999, check_382b34c31b66_30 1000000, check_382b34c31b66_30 3000000, check_382b34c31b66_30 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文
第三十五条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_382b34c31b66_35 := reached 20211101
theorem rule_382b34c31b66_35 (d : Nat) (h : check_382b34c31b66_35 d) (later : Nat) (le : d ≤ later) :
    check_382b34c31b66_35 later := reached_later h le
example : ¬ check_382b34c31b66_35 20211031 ∧ check_382b34c31b66_35 20211101 := by
  unfold check_382b34c31b66_35 reached
  decide

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文
第五十七条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_0a33ebb02b22_57 := reached 20250801
theorem rule_0a33ebb02b22_57 (d : Nat) (h : check_0a33ebb02b22_57 d) (later : Nat) (le : d ≤ later) :
    check_0a33ebb02b22_57 later := reached_later h le
example : ¬ check_0a33ebb02b22_57 20250731 ∧ check_0a33ebb02b22_57 20250801 := by
  unfold check_0a33ebb02b22_57 reached
  decide

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文
第十条　审计机关进行政府投资项目竣工决算审计，应当自被审计单位按规定提交竣工决算报表等资料之日起九十日内出具审计结论性文书。情况重大复杂确有必要延长审计期限的，经审计机关负责人批准，可以延长六十日；情况特别重大复杂的，经审计机关主要负责人批准，最长可以延长至九十日。被审计单位应当自竣工验收之日起九十日内提交竣工决算报表等资料。
日数余量 · 「自被审计单位按规定提交竣工决算报表等资料之日起九十日内」
-/
def check_d6ecd238b10b_10 := remaining .day 90
theorem rule_d6ecd238b10b_10 (used : Nat) :
    (∃ r : Int, check_d6ecd238b10b_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_d6ecd238b10b_10 .day 89, check_d6ecd238b10b_10 .day 90, check_d6ecd238b10b_10 .day 91, check_d6ecd238b10b_10 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文
第十七条　审计机关对政府投资项目实施审计后，应当提出审计报告，并事先征求被审计单位的意见，被审计单位应当在十日内提出书面意见，未提出意见的，视同无异议，并由审计机关予以注明；提出意见的，审计机关应当进一步核实。
审计机关在审计中认定被审计单位有下列情形之一，依法应当给予处理、处罚的，除应当按照前款规定提出审计报告外，还应当制作审计决定书：
（一）擅自调整建设标准或者擅自扩大建设规模的；
（二）建设概算外工程的；
（三）工程结算多计或者少计工程款项，或者多付工程款的；
（四）施工单位偷工减料或者虚报冒领工程款的；
（五）侵占、挪用、转移、截留建设资金或者基建收入的；
（六）虚报投资完成额、虚列建设成本或者隐匿结余资金的；
（七）应计、应缴而未计、未缴各种税费的；
（八）违反法律、法规规定的其他情形。
审计报告和审计决定书应当送达被审计单位。审计报告和审计决定书自送达之日起生效。
日数余量 · 「十日内」
-/
def check_d6ecd238b10b_17 := remaining .day 10
theorem rule_d6ecd238b10b_17 (used : Nat) :
    (∃ r : Int, check_d6ecd238b10b_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d6ecd238b10b_17 .day 9, check_d6ecd238b10b_17 .day 10, check_d6ecd238b10b_17 .day 11, check_d6ecd238b10b_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文
第二十三条　代建、勘察、设计、施工、监理、咨询、招标代理、采购、供货等相关单位以虚报、冒领、关联交易等手段骗取政府投资项目资金的，由审计机关责令建设单位追回，对相关单位给予警告，没收违法所得，处骗取资金额百分之十以上百分之五十以下罚款，并记入本市社会信用信息公共服务平台，限制其参与政府投资项目的相关活动；对直接负责的主管人员和其他责任人员处以三千元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_d6ecd238b10b_23 := inBand 300000 3000000
theorem rule_d6ecd238b10b_23 (fen : Nat) :
    check_d6ecd238b10b_23 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d6ecd238b10b_23 299999, check_d6ecd238b10b_23 300000, check_d6ecd238b10b_23 3000000, check_d6ecd238b10b_23 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文
第十一条　申请从事文化经营活动的单位和个人必须具备下列条件：
（一）有确定的经营范围；
（二）有齐全的设施和必要的资金；
（三）有经主管部门审核合格的场所；
（四）有具备相应素质的从业人员；
（五）符合法律、法规、行政规章规定的其他条件。
全部条件 · 「申请从事文化经营活动的单位和个人必须具备下列条件：」
-/
def check_1ec5836c191b_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_1ec5836c191b_11 (x1 x2 x3 x4 x5 : Bool) :
    check_1ec5836c191b_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_1ec5836c191b_11, and_assoc]
example : (check_1ec5836c191b_11 true true true true true, check_1ec5836c191b_11 true true true true false, check_1ec5836c191b_11 false true true true true) =
    (true, false, false) := by decide

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文
第十八条　营业性歌厅、舞厅、卡拉ＯＫ厅禁止下列行为：
（一）设置封闭、半封闭式房间或座位；
（二）灯光控制违反有关规定；
（三）擅自延长营业时间；
（四）聘用无经营许可证的乐队和演奏（唱）人员；
（五）雇佣舞伴和陪酒人员；
（六）在营业时间内准许十八周岁以下未成年人进入；
（七）其他违背社会主义公德的行为。
禁止行为 · 「营业性歌厅、舞厅、卡拉ＯＫ厅禁止下列行为：」
-/
def check_1ec5836c191b_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1ec5836c191b_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1ec5836c191b_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1ec5836c191b_18, and_assoc]
example : (check_1ec5836c191b_18 false false false false false false false, check_1ec5836c191b_18 false false false false false false true, check_1ec5836c191b_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文
第二十五条　违反本办法下列规定的，由文化、广播电视、新闻出版行政管理部门按照管理权限给予处罚：
（一）违反本办法第十二条、第十三条、第十四条规定的，责令其停止非法经营，没收非法经营的物品和非法所得，并处以营业额一至二倍的罚款。
（二）违反本办法第十八条规定的，没收非法所得，对有第三项、第四项、第六项、第七项行为的，处以一百元以上五百元以下罚款；对有第一项、第二项、第五项行为的，处以五千元以上一万元以下的罚款；情节严重的，责令停业整顿，直至吊销文化经营许可证。
（三）违反本办法第十九条规定的，给予警告，没收非法经营的物品和非法所得，并处以非法经营出版物总订价五倍以下的罚款；情节严重的，责令停业整顿，直至吊销文化经营许可证。
（四）违反本办法第二十条第一款规定的，没收非法所得，处以非法所得三至五倍的罚款，并可吊销文化经营许可证。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1ec5836c191b_25 := inBand 10000 50000
theorem rule_1ec5836c191b_25 (fen : Nat) :
    check_1ec5836c191b_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1ec5836c191b_25 9999, check_1ec5836c191b_25 10000, check_1ec5836c191b_25 50000, check_1ec5836c191b_25 50001) =
    (false, true, true, false) := by decide

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文
第九条　在文物保护单位保护范围内禁止下列行为：
（一）刻划、涂污、损坏不可移动文物；
（二）刻划、涂污、损毁或者擅自移动文物保护设施、文物保护单位标志；
（三）在文物保护单位本体上设置广告；
（四）在设有禁止标志的区域内吸烟或者用火；
（五）存放易燃、易爆和其他危及文物安全的物品；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在文物保护单位保护范围内禁止下列行为：」
-/
def check_11341d9b6433_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_11341d9b6433_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_11341d9b6433_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_11341d9b6433_9, and_assoc]
example : (check_11341d9b6433_9 false false false false false false, check_11341d9b6433_9 false false false false false true, check_11341d9b6433_9 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文
第五十五条　违反本条例规定，有下列情形之一的，由旅游主管部门责令改正，没收违法所得，处以一千元以上五千元以下罚款；情节严重的，并可责令停业整顿七日至三十日：
（一）旅游景区（点）强行向旅游者销售联票、套票的；
（二）旅游景区（点）强制旅游者接受讲解服务、限制旅行社导游进行正常导游活动，或者强制旅行社聘请旅游景区专职讲解员进行讲解活动的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8ae7d6606ffe_55 := inBand 100000 500000
theorem rule_8ae7d6606ffe_55 (fen : Nat) :
    check_8ae7d6606ffe_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8ae7d6606ffe_55 99999, check_8ae7d6606ffe_55 100000, check_8ae7d6606ffe_55 500000, check_8ae7d6606ffe_55 500001) =
    (false, true, true, false) := by decide

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文
第五十六条　旅游景区（点）有下列情形之一的，由旅游主管部门责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款：
（一）未制订或者未实施游客流量控制方案的；
（二）未公布景区的实时流量或最大承载量的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8ae7d6606ffe_56 := inBand 200000 1000000
theorem rule_8ae7d6606ffe_56 (fen : Nat) :
    check_8ae7d6606ffe_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8ae7d6606ffe_56 199999, check_8ae7d6606ffe_56 200000, check_8ae7d6606ffe_56 1000000, check_8ae7d6606ffe_56 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文
第四十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_b436d893e56e_48 := reached 20250301
theorem rule_b436d893e56e_48 (d : Nat) (h : check_b436d893e56e_48 d) (later : Nat) (le : d ≤ later) :
    check_b436d893e56e_48 later := reached_later h le
example : ¬ check_b436d893e56e_48 20250228 ∧ check_b436d893e56e_48 20250301 := by
  unfold check_b436d893e56e_48 reached
  decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第二十四条　学校、幼儿园及其教职员工不得有下列行为：
（一）侮辱、体罚或者变相体罚学生；
（二）泄露、出卖学生个人以及家庭信息；
（三）组织或者变相组织学生参加剪彩、奠基等商业性活动以及与其年龄、身心健康不相适应的其他活动；
（四）推销或者变相推销教辅材料，强迫或者变相强迫学生参与有偿家教、捐款捐物、购买商品等活动；
（五）法律、法规禁止的其他侵害学生权益的行为。
禁止行为 · 「学校、幼儿园及其教职员工不得有下列行为：」
-/
def check_486b456528a5_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_486b456528a5_24 (x1 x2 x3 x4 x5 : Bool) :
    check_486b456528a5_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_486b456528a5_24, and_assoc]
example : (check_486b456528a5_24 false false false false false, check_486b456528a5_24 false false false false true, check_486b456528a5_24 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文
第三十四条　鼓励单位和个人向生态环境主管部门投诉、举报违反本条例规定的行为。对提供违法行为线索并查证属实的，由生态环境主管部门给予奖励。
生态环境主管部门应当对收到的投诉、举报进行登记并及时核实处理，自接到投诉、举报之日起七个工作日内向投诉、举报人反馈处理情况；对不属于生态环境主管部门职责范围的投诉、举报事项，应当及时移送有权查处的部门处理，并将移送情况告知投诉、举报人。
生态环境主管部门应当公布投诉、举报方式，并为投诉、举报人保密。
工作日数余量 · 「自接到投诉、举报之日起七个工作日内」
-/
def check_3e1c0df76e8c_34 := remaining .workday 7
theorem rule_3e1c0df76e8c_34 (used : Nat) :
    (∃ r : Int, check_3e1c0df76e8c_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_3e1c0df76e8c_34 .workday 6, check_3e1c0df76e8c_34 .workday 7, check_3e1c0df76e8c_34 .workday 8, check_3e1c0df76e8c_34 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文
第三十六条　上道路行驶的机动车排放大气污染物超过本市执行的排放标准的，由公安机关交通管理部门责令改正，可以处二百元罚款。
上道路行驶的机动车排放黑烟等明显可视污染物的，由公安机关交通管理部门暂扣车辆行驶证，责令限期改正，可以处二百元以上一千元以下罚款；改正后并经排放检验合格的，发还车辆行驶证。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3e1c0df76e8c_36 := inBand 20000 100000
theorem rule_3e1c0df76e8c_36 (fen : Nat) :
    check_3e1c0df76e8c_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3e1c0df76e8c_36 19999, check_3e1c0df76e8c_36 20000, check_3e1c0df76e8c_36 100000, check_3e1c0df76e8c_36 100001) =
    (false, true, true, false) := by decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文
第三十七条　机动车所有人或者使用人在车载排放诊断系统报警后，未对机动车进行维修的，由生态环境主管部门责令限期改正；逾期未改正继续上道路行驶的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3e1c0df76e8c_37 := inBand 20000 100000
theorem rule_3e1c0df76e8c_37 (fen : Nat) :
    check_3e1c0df76e8c_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3e1c0df76e8c_37 19999, check_3e1c0df76e8c_37 20000, check_3e1c0df76e8c_37 100000, check_3e1c0df76e8c_37 100001) =
    (false, true, true, false) := by decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文
第三十八条　违反本条例第十一条第一款规定，拒绝备案登记或者在备案登记中弄虚作假的，由生态环境主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反本条例规定，使用排放不合格的非道路移动机械，或者在用重型汽车、非道路移动机械未加装、更换符合要求的排放控制系统或者采取其他有效措施的，由生态环境主管部门责令改正，处每辆五千元罚款。
违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，处每辆五千元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3e1c0df76e8c_38 := inBand 100000 500000
theorem rule_3e1c0df76e8c_38 (fen : Nat) :
    check_3e1c0df76e8c_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3e1c0df76e8c_38 99999, check_3e1c0df76e8c_38 100000, check_3e1c0df76e8c_38 500000, check_3e1c0df76e8c_38 500001) =
    (false, true, true, false) := by decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文
第三十九条　机动车排放检验机构违反本条例第十八条第一款有关规定的，由生态环境主管部门责令改正，依照下列规定处理：
（一）未按照规定的业务范围、机构地址、检验地址或者有效期限开展机动车排放检验的，没收收取的检验费用，处二万元以上五万元以下罚款，并可以责令停业整顿；
（二）在机动车排放检验活动中弄虚作假、出具虚假报告的，没收违法所得，并处十万元以上五十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款，五年内禁止从事机动车排放检验业务；情节严重的，并处五十万元以上二百万元以下罚款，有许可证的吊销许可证，禁止从事机动车排放检验业务，报经有批准权的人民政府批准，责令停业、关闭，直接负责的主管人员和其他直接责任人员十年内禁止从事机动车排放检验业务；
（三）未使用符合法律、行政法规规定和国家标准的设施、设备，或者未按照国家、省和本市规定的排放检验方法、技术规范进行检验，导致机动车排放检验数据失真的，责令改正，没收违法所得，并处二万元以上二十万元以下罚款；拒不改正的，报经有批准权的人民政府批准，责令停业；
（四）未向市生态环境主管部门实时传送检验数据，未建立机动车排放检验档案，或者未按照国家规定保存检验信息和有关技术资料的，处五千元以上二万元以下罚款，并可以责令停业整顿；
（五）经营或者参与经营机动车维修业务的，参与排放检验中介活动的，没收违法所得，处二万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_3e1c0df76e8c_39 := inBand 10000000 50000000
theorem rule_3e1c0df76e8c_39 (fen : Nat) :
    check_3e1c0df76e8c_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_3e1c0df76e8c_39 9999999, check_3e1c0df76e8c_39 10000000, check_3e1c0df76e8c_39 50000000, check_3e1c0df76e8c_39 50000001) =
    (false, true, true, false) := by decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文
第四十条　违反本条例第二十六条第三款规定，机动车和非道路移动机械的所有人或者使用人拒绝抽测的，由生态环境主管部门责令改正，可以对个人处二百元以上一千元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3e1c0df76e8c_40 := inBand 20000 100000
theorem rule_3e1c0df76e8c_40 (fen : Nat) :
    check_3e1c0df76e8c_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3e1c0df76e8c_40 19999, check_3e1c0df76e8c_40 20000, check_3e1c0df76e8c_40 100000, check_3e1c0df76e8c_40 100001) =
    (false, true, true, false) := by decide

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文
第三十七条　对破坏森林资源的行为，《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和《湖北省林业管理办法》等法律、法规己作处罚规定的，从其规定。违反本办法，有下列行为之一的单位和个人，由区以上林业主管部门予以处罚：
（一）损毁或者未经批准采伐和采集古树、名木或者林区内有特殊价值的植物资源的，按照《武汉市古树名木和古树后续资源保护条例》的规定予以处罚；
（二）进行毁林开垦、采石、采砂、采土、采种和违反操作技术规程采脂、挖笋、掘根、剥树皮及过度修枝等活动，或者在未成林造林地、幼林地和封山育林区内放牧、砍柴、狩猎和从事影响林木生长的生产经营活动，或者经批准临时占用林地的用地单位未采取相应的保护措施，致使森林、林木、林地受到毁坏的，依法赔偿损失，责令停止违法行为，补种毁坏株数一至三倍的树木，可以处毁坏林木价值一至五倍的罚款；
（三）在二十五度以上坡地开垦种植农作物的，责令限期退耕还林；逾期不退耕还林的，按照还林所需费用的二至三倍处以罚款；
（四）未经批准，擅自在林区从事木材经营、加工的，没收非法经营、加工的木材和违法所得，并按照违法所得的一至二倍处以罚款；
（五）经营、加工无采伐许可证采伐的木材的，没收非法所得，并按照非法所得的一至二倍处以罚款；
（六）不按照规定缴纳森林植被恢复费的，责令限期缴纳；逾期缴纳的，按日加收相当于全部应缴费用的千分之五滞纳金。
任一情形 · 「违反本办法，有下列行为之一的单位和个人，由区以上林业主管部门予以处罚：」
-/
def check_5119c85ef7da_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5119c85ef7da_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5119c85ef7da_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5119c85ef7da_37, and_assoc]
example : (check_5119c85ef7da_37 false false false false false false, check_5119c85ef7da_37 false false false false false true, check_5119c85ef7da_37 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文
第十条　在本市水上设置或者迁移储油船（趸)、加油船，设置或者迁移单位应当报公安机关消防机构对消防安全情况进行审核。
在本市水上设置或者迁移码头、渡口、趸船，设置或者迁移单位应当在报经有关主管部门批准之日起十日内向公安机关备案。
日数余量 · 「十日内」
-/
def check_8cc97f50a3f3_10 := remaining .day 10
theorem rule_8cc97f50a3f3_10 (used : Nat) :
    (∃ r : Int, check_8cc97f50a3f3_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8cc97f50a3f3_10 .day 9, check_8cc97f50a3f3_10 .day 10, check_8cc97f50a3f3_10 .day 11, check_8cc97f50a3f3_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文
第十二条　在本市水上举办大型文娱、体育、商贸等活动，承办单位必须在举办前十日将安全方案报公安机关。公安机关应当在五日内对安全条件进行勘察、审核并作出答复。
日数余量 · 「五日内」
-/
def check_8cc97f50a3f3_12 := remaining .day 5
theorem rule_8cc97f50a3f3_12 (used : Nat) :
    (∃ r : Int, check_8cc97f50a3f3_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8cc97f50a3f3_12 .day 4, check_8cc97f50a3f3_12 .day 5, check_8cc97f50a3f3_12 .day 6, check_8cc97f50a3f3_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文
第二十条　有下列情形之一的，公安机关在立即告知海事机构的同时，可以对有关船舶进行检查：
(一)存在水上重大治安灾害事故隐患；
(二)保护水上重大治安灾害事故现场需要；
(三)水上重大安全保卫工作需要；
(四)侦查重大刑事案件或者追截犯罪嫌疑人需要；
(五)法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，公安机关在立即告知海事机构的同时，可以对有关船舶进行检查：」
-/
def check_8cc97f50a3f3_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8cc97f50a3f3_20 (x1 x2 x3 x4 x5 : Bool) :
    check_8cc97f50a3f3_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8cc97f50a3f3_20, and_assoc]
example : (check_8cc97f50a3f3_20 false false false false false, check_8cc97f50a3f3_20 false false false false true, check_8cc97f50a3f3_20 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文
第二十二条　有下列行为之一，尚不够刑事处罚的，由公安机关予以处罚：
(一)违反本条例第六条第一款规定，本市籍船舶未按规定办理船舶户籍登记的，责令限期补办，逾期不补办的，处以二百元以上一千元以下罚款；
(二)违反本条例第六条第四款规定，非本市籍船舶未办理登记的，责令限期补办，逾期不补办的，处以二百元以上一千元以下罚款；
(三)违反本条例第七条第一款规定，未办理《船民证》的，责令限期补办，逾期不补办的，处以一百元以上五百元以下罚款；
(四)违反本条例第八条第一款规定，从事营运的船舶未按照有关规定配置通讯、消防、救生、应急照明设施和保安器材的，责令限期改正，逾期不改正的处以一千元以上三千元以下罚款；
(五)违反本条例第六条第三款、第十条第二款规定，转让、报废船舶，或者设置、迁移码头、渡口、趸船未按规定向公安机关备案的，责令限期改正，逾期不改正的处以二百元以上一千元以下罚款；
(六)违反本条例第十五条第二款规定，在禁止游泳的区域游泳又不听劝阻的，予以警告或者处以五十元以下罚款；
(七)违反本条例第十八条第五项规定的，责令停止违法行为，赔偿损失，并处以五百元以上二千元以下罚款。
任一情形 · 「有下列行为之一，尚不够刑事处罚的，由公安机关予以处罚：」
-/
def check_8cc97f50a3f3_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8cc97f50a3f3_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8cc97f50a3f3_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8cc97f50a3f3_22, and_assoc]
example : (check_8cc97f50a3f3_22 false false false false false false false, check_8cc97f50a3f3_22 false false false false false false true, check_8cc97f50a3f3_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文
第二十二条　市水行政主管部门应当根据本市地下水的分布、开发利用情况以及地质环境条件，划定本市行政区域内地下水的禁止开采区、限制开采区，报省人民政府批准后向社会公布。在地下水禁止开采区和限制开采区内，不得新建地下水取水工程。禁止开采区内已有的取水工程，应当限期封闭；限制开采区内已有的取水工程，应当逐年削减取水量。
在地下水禁止开采区以外的地区有下列情形之一的，禁止取用地下水：
（一）城市公共供水管网能够满足用水需要的；
（二）地下水已受到严重污染的；
（三）可能对水功能区水域使用功能造成重大损害的；
（四）取水、退水布局不合理的；
（五）地质水文状况不适宜取用地下水的；
（六）法律、法规规定禁止取用地下水的其他情形。
任一情形 · 「在地下水禁止开采区以外的地区有下列情形之一的，禁止取用地下水：」
-/
def check_41e768e84e07_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_41e768e84e07_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_41e768e84e07_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_41e768e84e07_22, and_assoc]
example : (check_41e768e84e07_22 false false false false false false, check_41e768e84e07_22 false false false false false true, check_41e768e84e07_22 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文
第四十九条　违反本条例规定，破坏、擅自移动水功能区标志的，由生态环境主管部门责令停止违法行为，按照损毁程度责令赔偿，处五百元以上二千元以下罚款。
违反本条例规定，在水功能区从事不符合水功能区划要求的开发利用活动，对水域使用功能造成严重影响的，由生态环境主管部门责令停止违法行为，限期采取补救措施，并可处五万元以上十万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_41e768e84e07_49 := inBand 50000 200000
theorem rule_41e768e84e07_49 (fen : Nat) :
    check_41e768e84e07_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_41e768e84e07_49 49999, check_41e768e84e07_49 50000, check_41e768e84e07_49 200000, check_41e768e84e07_49 200001) =
    (false, true, true, false) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文
第五十条　违反本条例规定，未经批准擅自取水或者未按照批准的条件取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款；未按照批准的条件取水情节严重的，吊销其取水许可证。
违反本条例规定，未经批准擅自取用地下水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上二十万元以下罚款；在地下水禁止开采区、限制开采区范围内擅自取用地下水的，处五万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_41e768e84e07_50 := inBand 2000000 10000000
theorem rule_41e768e84e07_50 (fen : Nat) :
    check_41e768e84e07_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_41e768e84e07_50 1999999, check_41e768e84e07_50 2000000, check_41e768e84e07_50 10000000, check_41e768e84e07_50 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文
第五十一条　违反本条例规定，在饮用水水源保护区内设置排污口的，由区人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款，责令限制生产、停产整治。
违反本条例规定，未经生态环境主管部门批准，擅自在江河、湖泊、水库、人工水道新建、改建、扩大排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款，责令限制生产、停产整治。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_41e768e84e07_51 := inBand 50000000 100000000
theorem rule_41e768e84e07_51 (fen : Nat) :
    check_41e768e84e07_51 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_41e768e84e07_51 49999999, check_41e768e84e07_51 50000000, check_41e768e84e07_51 100000000, check_41e768e84e07_51 100000001) =
    (false, true, true, false) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文
第五十三条　违反本条例规定，在江河、湖泊、水库、渠道最高水位线以下的滩地和岸坡堆放、存贮固体废弃物、其他污染物的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例规定，在江河、湖泊、水库、渠道最高水位线以下的滩地和岸坡破坏植被，或者在崩塌、滑坡危险区、泥石流易发区从事取土、挖砂、采石等可能造成水土流失活动的，由水行政主管部门责令停止违法行为，没收违法所得，对个人处一千元以上一万元以下罚款，对单位处二万元以上二十万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_41e768e84e07_53 := inBand 10000000 100000000
theorem rule_41e768e84e07_53 (fen : Nat) :
    check_41e768e84e07_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_41e768e84e07_53 9999999, check_41e768e84e07_53 10000000, check_41e768e84e07_53 100000000, check_41e768e84e07_53 100000001) =
    (false, true, true, false) := by decide

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文
第三十六条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_2113465f2545_36 := reached 20260601
theorem rule_2113465f2545_36 (d : Nat) (h : check_2113465f2545_36 d) (later : Nat) (le : d ≤ later) :
    check_2113465f2545_36 later := reached_later h le
example : ¬ check_2113465f2545_36 20260531 ∧ check_2113465f2545_36 20260601 := by
  unfold check_2113465f2545_36 reached
  decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文
第十二条　刑事诉讼中有下列情形之一的，公民可以向法律援助机构申请法律援助：
（一）犯罪嫌疑人在被侦查机关第一次讯问后或者采取强制措施之日起，因经济困难没有聘请律师的；
（二）公诉案件中的被害人及其法定代理人或者近亲属，自案件移送审查起诉之日起，因经济困难没有委托诉讼代理人的；
（三）自诉案件的自诉人及其法定代理人，自案件被人民法院受理之日起，因经济困难没有委托诉讼代理人的。
任一情形 · 「刑事诉讼中有下列情形之一的，公民可以向法律援助机构申请法律援助：」
-/
def check_f08b8d734dc0_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f08b8d734dc0_12 (x1 x2 x3 : Bool) :
    check_f08b8d734dc0_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f08b8d734dc0_12, and_assoc]
example : (check_f08b8d734dc0_12 false false false, check_f08b8d734dc0_12 false false true, check_f08b8d734dc0_12 true false false) =
    (false, true, true) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文
第十七条　没有委托辩护人的犯罪嫌疑人、被告人，具有下列情形之一的，申请法律援助时无须出具经济困难承诺书：
（一）有证据证明犯罪嫌疑人、被告人属于一级或者二级智力残疾的；
（二）共同犯罪案件中，其他犯罪嫌疑人、被告人已委托辩护人的；
（三）人民检察院抗诉的；
（四）案件具有重大社会影响的。
任一情形 · 「没有委托辩护人的犯罪嫌疑人、被告人，具有下列情形之一的，申请法律援助时无须出具经济困难承诺书：」
-/
def check_f08b8d734dc0_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f08b8d734dc0_17 (x1 x2 x3 x4 : Bool) :
    check_f08b8d734dc0_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f08b8d734dc0_17, and_assoc]
example : (check_f08b8d734dc0_17 false false false false, check_f08b8d734dc0_17 false false false true, check_f08b8d734dc0_17 true false false false) =
    (false, true, true) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文
第二十条　法律援助机构中负责审查和批准法律援助申请的工作人员有下列情形之一的，应当回避，当事人也可以向法律援助机构申请其回避：
（一）是所申请事项的当事人或者当事人的近亲属；
（二）与所申请事项有其他利害关系，可能影响公正办理该申请的。
任一情形 · 「法律援助机构中负责审查和批准法律援助申请的工作人员有下列情形之一的，应当回避，当事人也可以向法律援助机构申请其回避：」
-/
def check_f08b8d734dc0_20 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f08b8d734dc0_20 (x1 x2 : Bool) :
    check_f08b8d734dc0_20 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f08b8d734dc0_20]
example : (check_f08b8d734dc0_20 false false, check_f08b8d734dc0_20 false true, check_f08b8d734dc0_20 true false) =
    (false, true, true) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文
第二十一条　对申请人提出的法律援助申请，法律援助机构应当自收到申请之日起5个工作日内作出受理或者不予受理的决定，并书面通知申请人。决定受理的，由申请人与法律援助机构签订《法律援助协议书》，明确各方的权利、义务；决定不予受理的，应书面告知申请人理由。
申请人对法律援助机构作出的不予受理的决定有异议的，可以向该法律援助机构的同级司法行政部门提出。司法行政部门应当自收到异议之日起5个工作日内进行审查，经审查认为申请人符合法律援助条件的，应当以书面形式责令法律援助机构对该申请人提供法律援助；认为申请人不符合法律援助条件的，应当维持法律援助机构的决定，并书面告知申请人理由。
工作日数余量 · 「自收到申请之日起5个工作日内」
-/
def check_f08b8d734dc0_21 := remaining .workday 5
theorem rule_f08b8d734dc0_21 (used : Nat) :
    (∃ r : Int, check_f08b8d734dc0_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f08b8d734dc0_21 .workday 4, check_f08b8d734dc0_21 .workday 5, check_f08b8d734dc0_21 .workday 6, check_f08b8d734dc0_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文
第二十二条　公安机关、人民检察院、人民法院在办理刑事案件过程中，对于符合法律援助条件的公民，应当告知其有权申请法律援助；对被羁押的犯罪嫌疑人、被告人提出的法律援助申请，应当在收到申请24小时内转交有关法律援助机构；对具有《中华人民共和国刑事诉讼法》规定通知辩护或者代理情形的，应当在发现该情形之日起3日内通知所在地同级司法行政机关所属法律援助机构。
日数余量 · 「3日内」
-/
def check_f08b8d734dc0_22 := remaining .day 3
theorem rule_f08b8d734dc0_22 (used : Nat) :
    (∃ r : Int, check_f08b8d734dc0_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f08b8d734dc0_22 .day 2, check_f08b8d734dc0_22 .day 3, check_f08b8d734dc0_22 .day 4, check_f08b8d734dc0_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文
第二十八条　法律援助人员在办理法律援助案件时，遇有下列情形之一的，应当向法律援助机构报告，法律援助机构经审查核实的，应当终止该项法律援助服务：
（一）受援人不符合法律援助条件，以欺骗、隐瞒事实或者其他不正当手段获得法律援助的；
（二）受援人的经济收入状况发生变化，不再符合法律援助条件的；
（三）案件终止审理或者已被撤销的；
（四）受援人又自行委托律师或者其他代理人的；
（五）受援人要求终止法律援助的。
任一情形 · 「法律援助人员在办理法律援助案件时，遇有下列情形之一的，应当向法律援助机构报告，法律援助机构经审查核实的，应当终止该项法律援助服务：」
-/
def check_f08b8d734dc0_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f08b8d734dc0_28 (x1 x2 x3 x4 x5 : Bool) :
    check_f08b8d734dc0_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f08b8d734dc0_28, and_assoc]
example : (check_f08b8d734dc0_28 false false false false false, check_f08b8d734dc0_28 false false false false true, check_f08b8d734dc0_28 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文
第四十六条　有下列行为之一的，依照《中华人民共和国测绘法》、《湖北省测绘管理条例》等法律、法规的规定予以处理：
（一）未经批准，擅自建立相对独立的平面坐标系统的；
（二）建立地理信息系统，采用不符合国家和本省、市标准的基础地理信息数据的；
（三）应当送审而未送审，擅自印刷、出版、发行、展示、登载地图的；
（四）境外组织或者个人擅自在本市从事测绘活动的；
（五）擅自发布本市行政区域内重要地理信息数据的；
（六）承担测绘项目的单位未按照规定履行登记手续的；
（七）经批准使用属于国家秘密的基础测绘成果的单位，擅自改变使用目的和范围的；
（八）其他违反测绘法律、法规的行为。
任一情形 · 「有下列行为之一的，依照《中华人民共和国测绘法》、《湖北省测绘管理条例》等法律、法规的规定予以处理：」
-/
def check_b34aa2023799_46 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b34aa2023799_46 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b34aa2023799_46 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b34aa2023799_46, and_assoc]
example : (check_b34aa2023799_46 false false false false false false false false, check_b34aa2023799_46 false false false false false false false true, check_b34aa2023799_46 true false false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文
第四十八条　未按照规定向市测绘主管部门汇交测绘成果副本或者测绘成果目录的，由市测绘主管部门责令限期汇交；逾期不汇交的，对测绘项目出资人处以重测所需费用一倍以上二倍以下的罚款；承担财政资金投资的测绘项目的单位逾期不汇交的，处五万元以上二十万元以下罚款，暂扣测绘资质证书，自暂扣测绘资质证书之日起六个月内仍不汇交测绘成果资料的，提请发证机关吊销其测绘资质证书，并对负有直接责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b34aa2023799_48 := inBand 5000000 20000000
theorem rule_b34aa2023799_48 (fen : Nat) :
    check_b34aa2023799_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b34aa2023799_48 4999999, check_b34aa2023799_48 5000000, check_b34aa2023799_48 20000000, check_b34aa2023799_48 20000001) =
    (false, true, true, false) := by decide

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文
第二十八条　违反本条例规定，有下列行为之一的，由水行政主管部门责令停止违法行为，限期恢复原状，并处五万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款；有违法所得的，没收违法所得；逾期不恢复原状的，由水行政主管部门代为恢复原状，所需费用由违法行为人承担：
（一）违法填占湖泊的；
（二）在湖泊水域范围内违法建设建筑物、构筑物的。
有前款第一项、第二项行为，违反《中华人民共和国湿地保护法》等法律、法规规定的，依照有关规定予以处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5f86a9b1f830_28 := inBand 5000000 10000000
theorem rule_5f86a9b1f830_28 (fen : Nat) :
    check_5f86a9b1f830_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5f86a9b1f830_28 4999999, check_5f86a9b1f830_28 5000000, check_5f86a9b1f830_28 10000000, check_5f86a9b1f830_28 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文
第二十九条　违反本条例规定，在湖泊水域范围内进行采石、爆破等侵害湖泊活动的，由水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；拒不恢复原状或者不采取其他补救措施的，由水行政主管部门代为恢复原状或者采取其他补救措施，所需费用由违法行为人承担。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_5f86a9b1f830_29 := inBand 200000 1000000
theorem rule_5f86a9b1f830_29 (fen : Nat) :
    check_5f86a9b1f830_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5f86a9b1f830_29 199999, check_5f86a9b1f830_29 200000, check_5f86a9b1f830_29 1000000, check_5f86a9b1f830_29 1000001) =
    (false, true, true, false) := by decide

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文
第三十条　经批准占用湖泊施工，工程完工后未按照许可要求，在规定时间内将占用的湖泊水域恢复原状的，由水行政主管部门责令限期恢复原状，并处五万元以上十万元以下罚款；逾期不恢复原状的，由水行政主管部门代为恢复原状，所需费用由违法行为人承担。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5f86a9b1f830_30 := inBand 5000000 10000000
theorem rule_5f86a9b1f830_30 (fen : Nat) :
    check_5f86a9b1f830_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5f86a9b1f830_30 4999999, check_5f86a9b1f830_30 5000000, check_5f86a9b1f830_30 10000000, check_5f86a9b1f830_30 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第十四条　燃气工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收报告及相关文件报燃气主管部门备案。符合法定条件的，燃气主管部门应当在十个工作日内颁发《燃气工程竣工验收备案证》；不符合法定条件的，责令建设单位限期整改，重新组织竣工验收。
未经验收或者验收不合格的燃气工程不得投入使用。
建设单位取得备案证后，应当按照规定向城建档案管理机构移交建设工程档案。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_6d4f35d209c5_14 := remaining .day 15
theorem rule_6d4f35d209c5_14 (used : Nat) :
    (∃ r : Int, check_6d4f35d209c5_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6d4f35d209c5_14 .day 14, check_6d4f35d209c5_14 .day 15, check_6d4f35d209c5_14 .day 16, check_6d4f35d209c5_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第三十条　市燃气主管部门应当会同市国土规划等有关部门，按照国家、省相关技术规范划定燃气设施安全保护范围并向社会公布。
在燃气设施保护范围内，禁止下列危及燃气设施安全的行为：
（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
（二）进行爆破、取土等作业或者动用明火；
（三）倾倒、排放腐蚀性物质；
（四）放置易燃易爆危险物品或者种植深根植物；
（五）其他危及燃气设施安全的行为。
禁止行为 · 「在燃气设施保护范围内，禁止下列危及燃气设施安全的行为：」
-/
def check_6d4f35d209c5_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6d4f35d209c5_30 (x1 x2 x3 x4 x5 : Bool) :
    check_6d4f35d209c5_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6d4f35d209c5_30, and_assoc]
example : (check_6d4f35d209c5_30 false false false false false, check_6d4f35d209c5_30 false false false false true, check_6d4f35d209c5_30 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第五十条　燃气经营者有下列行为之一的，由市燃气管理机构或者区燃气主管部门按照下列规定予以处罚：
（一）违反本条例第十六条第四项、第十七条第二、三项规定，向不具备安全条件的用户供气，拒绝报装、改装申请，拒绝供气或者擅自限制用户用气量的，责令限期改正，处一万元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款；
（二）违反本条例第十八条第四项规定，销售不合格或者超过检修周期的钢瓶充装的瓶装气的，责令改正，处五千元以上一万元以下罚款；
（三）违反本条例第十八条第六项规定，未按照技术标准充装燃气、充装前未对钢瓶称重，或者未按规定抽取残液的，责令改正，处一千元以上五千元以下罚款；
（四）违反本条例第十八条第八、九项规定，未逐瓶检重检漏、未出具凭据或者未配备称重器具的，责令改正，处一千元以上五千元以下罚款；
（五）违反本条例第二十条第二、三项规定，向不符合条件的储气瓶加气或者向汽车储气瓶以外的其他气瓶、装置加气的，责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款；
（六）未按照本条例第三十六条规定履行安全管理职责的，责令改正，处一千元以上五千元以下罚款。
任一情形 · 「燃气经营者有下列行为之一的，由市燃气管理机构或者区燃气主管部门按照下列规定予以处罚：」
-/
def check_6d4f35d209c5_50 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6d4f35d209c5_50 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6d4f35d209c5_50 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6d4f35d209c5_50, and_assoc]
example : (check_6d4f35d209c5_50 false false false false false false, check_6d4f35d209c5_50 false false false false false true, check_6d4f35d209c5_50 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第五十一条　违反本条例规定，有下列行为之一的，由市燃气管理机构或者区燃气主管部门按照下列规定予以处罚：
（一）违反第二十六条、第二十七条规定，燃气燃烧器具安装维修企业未取得资质从事燃气燃烧器具安装维修业务或者聘用未取得岗位证书的人员从事安装维修的，责令停止违法行为，处一万元以上三万元以下罚款；有违法所得的，没收违法所得；
（二）违反第二十九条规定，燃气器具安装维修企业未按规定检查、维修燃气报警（切断）装置的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；
（三）违反第三十七条第二项规定，擅自在燃气表前管道上加装辅助装置的，责令限期改正，对单位处一万元以上三万元以下罚款，对个人处一千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市燃气管理机构或者区燃气主管部门按照下列规定予以处罚：」
-/
def check_6d4f35d209c5_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6d4f35d209c5_51 (x1 x2 x3 : Bool) :
    check_6d4f35d209c5_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6d4f35d209c5_51, and_assoc]
example : (check_6d4f35d209c5_51 false false false, check_6d4f35d209c5_51 false false true, check_6d4f35d209c5_51 true false false) =
    (false, true, true) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第五十二条　燃气经营企业、燃气供气场站不符合燃气经营许可条件的，由燃气主管部门责令限期整改，整改不合格的，处五千元以上三万元以下罚款；存在重大安全隐患的，责令停产停业整改；拒不整改或者整改不合格的，可以吊销燃气经营许可证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6d4f35d209c5_52 := inBand 500000 3000000
theorem rule_6d4f35d209c5_52 (fen : Nat) :
    check_6d4f35d209c5_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6d4f35d209c5_52 499999, check_6d4f35d209c5_52 500000, check_6d4f35d209c5_52 3000000, check_6d4f35d209c5_52 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文
第四十二条　本条例自2017年8月1日起施行。
施行日 · 「本条例自2017年8月1日起施行。」
-/
def check_bdb807bda002_42 := reached 20170801
theorem rule_bdb807bda002_42 (d : Nat) (h : check_bdb807bda002_42 d) (later : Nat) (le : d ≤ later) :
    check_bdb807bda002_42 later := reached_later h le
example : ¬ check_bdb807bda002_42 20170731 ∧ check_bdb807bda002_42 20170801 := by
  unfold check_bdb807bda002_42 reached
  decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第十二条　物业管理区域划定后不得擅自调整。需要调整的，应当由人数占比百分之二十以上的业主向区房屋主管部门提出调整方案，并在方案中明确新划分的物业管理区域和配套设施设备的配置以及管理、维护责任。区房屋主管部门应当自收到调整方案之日起三十日内，征求区规划主管部门、街道办事处、乡镇人民政府、居（村）民委员会以及相关业主意见，并予以答复。
物业管理区域调整方案由业主依照下列规定共同决定：
（一）一个物业管理区域拆分为多个物业管理区域的，由本物业管理区域内业主共同决定；
（二）多个物业管理区域合并为一个物业管理区域的，由各物业管理区域的业主共同决定。
区房屋主管部门应当将调整后的物业管理区域向全体业主公告。
日数余量 · 「自收到调整方案之日起三十日内」
-/
def check_e20e554c4e88_12 := remaining .day 30
theorem rule_e20e554c4e88_12 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e20e554c4e88_12 .day 29, check_e20e554c4e88_12 .day 30, check_e20e554c4e88_12 .day 31, check_e20e554c4e88_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第十六条　建设单位应当在取得房屋预售许可或者现售备案前，与选聘的物业服务企业签订前期物业服务合同，并自签订合同之日起十五日内向区房屋主管部门备案。
前期物业服务合同应当包括物业服务内容、服务标准、收费标准、收费方式、收费起始时间、合同终止情形等内容。
前期物业服务合同生效之日至物业交付业主之日的前期物业服务费，由建设单位承担。物业交付之后的前期物业服务费，由业主承担。
前期物业服务合同约定的期限未满，但业主委员会或者业主与新物业服务企业签订的物业服务合同生效的，前期物业服务合同终止。
日数余量 · 「自签订合同之日起十五日内」
-/
def check_e20e554c4e88_16 := remaining .day 15
theorem rule_e20e554c4e88_16 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e20e554c4e88_16 .day 14, check_e20e554c4e88_16 .day 15, check_e20e554c4e88_16 .day 16, check_e20e554c4e88_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第二十条　物业交付十五日前，建设单位和前期物业服务企业应当完成物业共用部位、共用设施设备承接查验，移交承接查验资料，并签订物业承接查验协议，作为前期物业服务合同补充协议。物业承接查验结果应当向业主公告。
前期物业服务企业应当自物业承接查验完成之日起三十日内，持下列资料向区房屋主管部门备案：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验、交接记录；
（六）其他有关承接查验资料。
日数余量 · 「自物业承接查验完成之日起三十日内」
-/
def check_e20e554c4e88_20 := remaining .day 30
theorem rule_e20e554c4e88_20 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e20e554c4e88_20 .day 29, check_e20e554c4e88_20 .day 30, check_e20e554c4e88_20 .day 31, check_e20e554c4e88_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第二十四条　符合召开首次业主大会会议条件的，建设单位应当书面报告街道办事处、乡镇人民政府或者区房屋主管部门；业主也可以向街道办事处、乡镇人民政府或者区房屋主管部门提出召开业主大会会议的书面报告。区房屋主管部门收到书面报告的，应当在五个工作日内书面通知街道办事处、乡镇人民政府。
街道办事处、乡镇人民政府应当自收到报告或者通知之日起三十日内，组织成立业主大会会议筹备组，筹备召开首次业主大会会议。
业主大会会议筹备组由街道党工委、办事处或者乡镇党委、人民政府和业主、居（村）民委员会、建设单位的代表组成。筹备组组长由街道党工委、办事处或者乡镇党委、人民政府的代表担任。
工作日数余量 · 「五个工作日内」
-/
def check_e20e554c4e88_24 := remaining .workday 5
theorem rule_e20e554c4e88_24 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e20e554c4e88_24 .workday 4, check_e20e554c4e88_24 .workday 5, check_e20e554c4e88_24 .workday 6, check_e20e554c4e88_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第二十五条　业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则并选举产生业主委员会之日起成立，业主大会会议筹备组的职责同时终止。
前期物业服务企业应当自业主大会成立之日起十日内，向业主委员会移交物业承接查验档案；三十日内，移交物业管理区域的基本资料、公共收益和业主委员会办公用房，报告共用部位、共用设施设备的使用、经营和收益情况。
日数余量 · 「自业主大会成立之日起十日内」
-/
def check_e20e554c4e88_25 := remaining .day 10
theorem rule_e20e554c4e88_25 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e20e554c4e88_25 .day 9, check_e20e554c4e88_25 .day 10, check_e20e554c4e88_25 .day 11, check_e20e554c4e88_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第二十六条　业主大会会议讨论决定下列应当由业主共同决定的事项：
（一）制定和修改管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；
（二）选举业主委员会、更换业主委员会委员或者撤销业主委员会委员职务；
（三）选聘、续聘和解聘物业服务企业或者决定自行管理物业；
（四）审议物业服务费标准、物业服务费支付方式和物业服务合同草案；
（五）使用建筑物及其附属设施的维修资金；
（六）筹集建筑物及其附属设施的维修资金；
（七）改建、重建建筑物及其附属设施；
（八）改变共有部分的用途或者利用共有部分从事经营活动；
（九）公共收益的管理、分配、使用；
（十）业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会委员津贴的来源、支付标准；
（十一）改变或者撤销业主委员会作出的决定；
（十二）调整物业管理区域；
（十三）法律、法规规定的其他事项。
业主大会决定前款所列事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项所列事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意；决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主大会的决定应当自作出之日起三日内在物业管理区域内显著位置予以公布，并向街道办事处、乡镇人民政府备案。
日数余量 · 「自作出之日起三日内」
-/
def check_e20e554c4e88_26 := remaining .day 3
theorem rule_e20e554c4e88_26 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e20e554c4e88_26 .day 2, check_e20e554c4e88_26 .day 3, check_e20e554c4e88_26 .day 4, check_e20e554c4e88_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第三十一条　业主委员会由五至十一人单数组成，每届任期不超过五年。业主委员会委员可以连选连任。
业主委员会应当自选举产生之日起七日内召开首次会议，推选业主委员会主任和副主任。
业主委员会可以设立候补委员，候补委员人数不得超过委员人数的百分之五十。候补委员可以列席业主委员会会议，但不具有表决权。业主委员会任期内出现缺员时，由候补委员按照得票数的顺序自动进行递补。
业主委员会委员和候补委员名单应当在物业管理区域内显著位置公告。
业主委员会应当自业主大会成立之日起或者自选举产生之日起三十日内，就业主大会决定、决议以及业主委员会委员和候补委员的名单、基本情况、书面承诺向街道办事处、乡镇人民政府备案，并持备案证明向公安机关申请刻制业主大会和业主委员会印章。业主大会印章根据业主大会的决定使用。业主委员会印章经半数以上委员签字同意方可使用。
日数余量 · 「自选举产生之日起七日内」
-/
def check_e20e554c4e88_31 := remaining .day 7
theorem rule_e20e554c4e88_31 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e20e554c4e88_31 .day 6, check_e20e554c4e88_31 .day 7, check_e20e554c4e88_31 .day 8, check_e20e554c4e88_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第三十五条　业主委员会讨论、决定物业管理区域公共事项，应当召开业主委员会会议，并于会议召开七日前在物业管理区域内显著位置公布会议的内容和议程，听取业主意见和建议。
业主委员会决定事项，应当经全体委员半数以上签字同意。
业主委员会应当将决定自作出之日起三日内在物业管理区域内显著位置予以公布。
日数余量 · 「自作出之日起三日内」
-/
def check_e20e554c4e88_35 := remaining .day 3
theorem rule_e20e554c4e88_35 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e20e554c4e88_35 .day 2, check_e20e554c4e88_35 .day 3, check_e20e554c4e88_35 .day 4, check_e20e554c4e88_35 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第三十八条　业主委员会应当自任期届满之日起十日内，将其保管的印章、档案资料、财务资料以及其他属于全体业主所有的财物，移交给新一届业主委员会。新一届业主委员会未产生的，移交给居（村）民委员会代管。
业主委员会委员职务在任期内终止的，应当自终止之日起三日内将其保管的前款所列财物移交业主委员会。
违反前两款的规定拒不移交的，街道办事处、乡镇人民政府应当责令其移交，公安机关应当依法协助。
日数余量 · 「自任期届满之日起十日内」
-/
def check_e20e554c4e88_38 := remaining .day 10
theorem rule_e20e554c4e88_38 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e20e554c4e88_38 .day 9, check_e20e554c4e88_38 .day 10, check_e20e554c4e88_38 .day 11, check_e20e554c4e88_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第四十三条　鼓励业主大会采取招投标的方式选聘物业服务企业。市房屋主管部门应当建立物业管理招投标平台，为物业管理招投标当事人提供指导和服务。
业主委员会应当与业主大会决定选聘的物业服务企业签订物业服务合同。
物业服务企业应当自物业服务合同签订之日起十五日内，将物业服务合同报区房屋主管部门备案。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_e20e554c4e88_43 := remaining .day 15
theorem rule_e20e554c4e88_43 (used : Nat) :
    (∃ r : Int, check_e20e554c4e88_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e20e554c4e88_43 .day 14, check_e20e554c4e88_43 .day 15, check_e20e554c4e88_43 .day 16, check_e20e554c4e88_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第四十六条　物业管理区域内有下列情形之一的，物业服务企业应当按照有关规定及时向街道办事处、乡镇人民政府或者相关部门、专业经营单位报告：
（一）发生火灾、水患、爆炸或者自然灾害；
（二）发生传染病疫情或者群体性不明原因疾病；
（三）建筑物及其附属设施设备出现安全隐患，严重危及业主、物业使用人及建筑物安全；
（四）物业服务人员撤离物业管理区域，造成物业服务中断，严重影响业主和物业使用人正常生活；
（五）发生群体性事件；
（六）其他可能对业主、物业使用人正常生活造成严重影响的隐患或者事件。
任一情形 · 「物业管理区域内有下列情形之一的，物业服务企业应当按照有关规定及时向街道办事处、乡镇人民政府或者相关部门、专业经营单位报告：」
-/
def check_e20e554c4e88_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e20e554c4e88_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e20e554c4e88_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e20e554c4e88_46, and_assoc]
example : (check_e20e554c4e88_46 false false false false false false, check_e20e554c4e88_46 false false false false false true, check_e20e554c4e88_46 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第七十五条　物业服务企业或者其他管理人违反本条例第三十九条第二款规定，未单独开设账户的，由区房屋主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e20e554c4e88_75 := inBand 1000000 3000000
theorem rule_e20e554c4e88_75 (fen : Nat) :
    check_e20e554c4e88_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e20e554c4e88_75 999999, check_e20e554c4e88_75 1000000, check_e20e554c4e88_75 3000000, check_e20e554c4e88_75 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第七十七条　物业服务企业违反本条例第四十五条规定，减少服务内容，降低服务质量，严重影响业主和物业使用人正常生活的，由区房屋主管部门责令限期改正，处一万元以上三万元以下罚款；中断或者以限时限量等方式变相中断供水、供电、供气、供热以及实施损害业主合法权益的其他行为的，责令限期改正，处一万元以上五万元以下罚款，逾期不改正的按照原处罚数额按日连续处罚。
原物业服务企业违反本条例第五十一条第一款规定的，不得请求业主支付物业服务合同终止后的物业服务费；造成业主损失的，赔偿损失；拒不退出物业管理区域、不办理交接手续的，由区房屋主管部门责令限期改正，处五万元以上十万元以下罚款，逾期不改正的按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e20e554c4e88_77 := inBand 1000000 3000000
theorem rule_e20e554c4e88_77 (fen : Nat) :
    check_e20e554c4e88_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e20e554c4e88_77 999999, check_e20e554c4e88_77 1000000, check_e20e554c4e88_77 3000000, check_e20e554c4e88_77 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第七十八条　违反本条例第五十三条规定的，由有关部门依照下列规定予以查处；危害房屋安全的，由区房屋主管部门依法予以处理：
（一）有第五十三条第一项、第二项所列行为之一的，由装饰装修行业主管部门依法予以处理；
（二）有第五十三条第三项所列行为的，由城市管理执法部门、街道办事处、乡镇人民政府、装饰装修行业主管部门按照规定职责依法予以处理；
（三）有第五十三条第四项所列行为之一的，由城市管理执法部门责令限期改正；逾期不改正的，处三千元以上三万元以下罚款；
（四）有第五十三条第五项所列行为之一的，由城市管理执法部门、街道办事处、乡镇人民政府按照各自职责依法予以处理；
（五）有第五十三条第六项至第十五项所列行为之一的，由房屋管理、公安、生态环境、城市管理执法、建设、园林、水务、消防救援等部门按照各自职责依法予以处理。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_e20e554c4e88_78 := inBand 300000 3000000
theorem rule_e20e554c4e88_78 (fen : Nat) :
    check_e20e554c4e88_78 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_e20e554c4e88_78 299999, check_e20e554c4e88_78 300000, check_e20e554c4e88_78 3000000, check_e20e554c4e88_78 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第七十九条　物业服务企业违反本条例第五十四条第三款规定的，由公安机关责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e20e554c4e88_79 := inBand 100000 500000
theorem rule_e20e554c4e88_79 (fen : Nat) :
    check_e20e554c4e88_79 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e20e554c4e88_79 99999, check_e20e554c4e88_79 100000, check_e20e554c4e88_79 500000, check_e20e554c4e88_79 500001) =
    (false, true, true, false) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第八十一条　建设单位违反本条例第五十九条第一款规定，未依法交存住宅专项维修资金的，由房屋主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_e20e554c4e88_81 := inBand 5000000 20000000
theorem rule_e20e554c4e88_81 (fen : Nat) :
    check_e20e554c4e88_81 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e20e554c4e88_81 4999999, check_e20e554c4e88_81 5000000, check_e20e554c4e88_81 20000000, check_e20e554c4e88_81 20000001) =
    (false, true, true, false) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第八十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_e20e554c4e88_83 := reached 20260101
theorem rule_e20e554c4e88_83 (d : Nat) (h : check_e20e554c4e88_83 d) (later : Nat) (le : d ≤ later) :
    check_e20e554c4e88_83 later := reached_later h le
example : ¬ check_e20e554c4e88_83 20251231 ∧ check_e20e554c4e88_83 20260101 := by
  unfold check_e20e554c4e88_83 reached
  decide

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文
第三十八条　本条例自2023年6月14日起施行。
施行日 · 「本条例自2023年6月14日起施行。」
-/
def check_6e3473c9354e_38 := reached 20230614
theorem rule_6e3473c9354e_38 (d : Nat) (h : check_6e3473c9354e_38 d) (later : Nat) (le : d ≤ later) :
    check_6e3473c9354e_38 later := reached_later h le
example : ¬ check_6e3473c9354e_38 20230613 ∧ check_6e3473c9354e_38 20230614 := by
  unfold check_6e3473c9354e_38 reached
  decide

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文
第四十六条　知识产权中介服务机构应当合法经营，客观、公正开展中介服务，不得有下列行为：
（一）在服务中弄虚作假；
（二）与委托人串通牟取不正当利益；
（三）就同一事务接受有利益冲突的双方当事人的委托，或者指派承办人员代理与其本人及近亲属有利益冲突的案件；
（四）以不正当手段招揽业务；
（五）未经委托人同意披露其商业秘密；
（六）损害当事人合法权益或者公共利益的其他行为。
禁止行为 · 「知识产权中介服务机构应当合法经营，客观、公正开展中介服务，不得有下列行为：」
-/
def check_be4e22bd5afe_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_be4e22bd5afe_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_be4e22bd5afe_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_be4e22bd5afe_46, and_assoc]
example : (check_be4e22bd5afe_46 false false false false false false, check_be4e22bd5afe_46 false false false false false true, check_be4e22bd5afe_46 true false false false false false) =
    (false, true, true) := by decide

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文
第十三条　违反本规定，服务业经营者使用含磷洗涤用品开展经营性服务的，由工商行政管理部门或者有关主管部门予以警告，责令其停止使用，对个人可处一千元以上五千元以下罚款；对单位可处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4ed78de65167_13 := inBand 100000 500000
theorem rule_4ed78de65167_13 (fen : Nat) :
    check_4ed78de65167_13 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4ed78de65167_13 99999, check_4ed78de65167_13 100000, check_4ed78de65167_13 500000, check_4ed78de65167_13 500001) =
    (false, true, true, false) := by decide

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文
第十七条　本规定自2018年2月1日起施行。
施行日 · 「本规定自2018年2月1日起施行。」
-/
def check_4ed78de65167_17 := reached 20180201
theorem rule_4ed78de65167_17 (d : Nat) (h : check_4ed78de65167_17 d) (later : Nat) (le : d ≤ later) :
    check_4ed78de65167_17 later := reached_later h le
example : ¬ check_4ed78de65167_17 20180131 ∧ check_4ed78de65167_17 20180201 := by
  unfold check_4ed78de65167_17 reached
  decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第二十七条　生产、经营、购买、储存和进出口易制毒化学品的单位应当建立出入库登记制度，在出库、入库后的五个工作日内将品种、数量、流向、用途等信息录入公安机关的易制毒化学品监管系统，并按照国务院《易制毒化学品管理条例》规定向应急管理部门备案。
工作日数余量 · 「五个工作日内」
-/
def check_88dc54c14d2b_27 := remaining .workday 5
theorem rule_88dc54c14d2b_27 (used : Nat) :
    (∃ r : Int, check_88dc54c14d2b_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_88dc54c14d2b_27 .workday 4, check_88dc54c14d2b_27 .workday 5, check_88dc54c14d2b_27 .workday 6, check_88dc54c14d2b_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第四十二条　强制隔离戒毒场所应当与强制隔离戒毒人员现居住地或者户籍所在地的有关部门和单位加强合作，开展信息对接、所内帮教、戒毒效果回访评估等活动。
强制隔离戒毒场所按照规定对戒毒人员的戒毒康复、现实表现、适应社会能力等情况进行综合评估后，应当提出是否提前、按期解除强制隔离戒毒或者延长强制隔离戒毒期限的意见，并按规定程序报原强制戒毒决定机关批准。
强制隔离戒毒场所应当在强制隔离戒毒人员解除强制隔离戒毒七日前，告知解除强制隔离戒毒决定机关，并通知其家属、所在单位、居住地或者户籍地派出所按期将其领回。
强制隔离戒毒场所应当自强制隔离戒毒人员出所之日起三日内，向其居住地或者户籍所在地的街道办事处、乡（镇）人民政府移交有关法律文书和诊断评估结果等材料。
日数余量 · 「自强制隔离戒毒人员出所之日起三日内」
-/
def check_88dc54c14d2b_42 := remaining .day 3
theorem rule_88dc54c14d2b_42 (used : Nat) :
    (∃ r : Int, check_88dc54c14d2b_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_88dc54c14d2b_42 .day 2, check_88dc54c14d2b_42 .day 3, check_88dc54c14d2b_42 .day 4, check_88dc54c14d2b_42 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第五十二条　违反本条例第二十三条第二款规定，交通运输经营单位未定期组织本单位驾驶人员进行吸毒检测的，由公安机关责令改正，给予警告。交通运输经营单位发现驾驶人员有吸毒行为，未停止其驾驶工作、未向交通运输管理部门和公安机关报告的，由公安机关责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_88dc54c14d2b_52 := inBand 1000000 5000000
theorem rule_88dc54c14d2b_52 (fen : Nat) :
    check_88dc54c14d2b_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_88dc54c14d2b_52 999999, check_88dc54c14d2b_52 1000000, check_88dc54c14d2b_52 5000000, check_88dc54c14d2b_52 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第五十三条　违反本条例第二十五条规定，易制毒化学品使用企业转让国务院《易制毒化学品管理条例》规定的三类易制毒化学品，未及时向公安机关报告易制毒化学品品种、数量、受让人名称的，由公安机关给予警告，责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_88dc54c14d2b_53 := inBand 1000000 5000000
theorem rule_88dc54c14d2b_53 (fen : Nat) :
    check_88dc54c14d2b_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_88dc54c14d2b_53 999999, check_88dc54c14d2b_53 1000000, check_88dc54c14d2b_53 5000000, check_88dc54c14d2b_53 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第五十四条　违反本条例第二十六条规定，生产、经营、使用、存储国务院《易制毒化学品管理条例》规定的第一类易制毒化学品、醋酸酐和苯乙酸以及麻醉药品和精神药品的单位安装的视频监控设施和报警装置未与公安机关联网的，由公安机关责令改正；拒不改正的，对单位处一万元以上五万元以下罚款，对直接负责的主管人员和其他直接责任人员处一千元以上三千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_88dc54c14d2b_54 := inBand 1000000 5000000
theorem rule_88dc54c14d2b_54 (fen : Nat) :
    check_88dc54c14d2b_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_88dc54c14d2b_54 999999, check_88dc54c14d2b_54 1000000, check_88dc54c14d2b_54 5000000, check_88dc54c14d2b_54 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第五十五条　违反本条例第二十九条第一款规定，药品零售企业未严格执行含麻黄素等特殊药品复方制剂销售管理规定的，或者发现一个月内三次以上购买含麻黄素等特殊药品复方制剂，未向市场监督管理部门报告的，由市场监督管理部门给予警告，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
违反本条例第二十九条第二款规定，药品生产、批发企业发现出售的含麻黄素等特殊药品复方制剂被用于非法目的，未立即停止销售并向市场监督管理部门或者公安机关报告的，由市场监督管理部门或者公安机关给予警告，处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_88dc54c14d2b_55 := inBand 200000 500000
theorem rule_88dc54c14d2b_55 (fen : Nat) :
    check_88dc54c14d2b_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_88dc54c14d2b_55 199999, check_88dc54c14d2b_55 200000, check_88dc54c14d2b_55 500000, check_88dc54c14d2b_55 500001) =
    (false, true, true, false) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第五十八条　本条例自2019年6月26日起施行。
施行日 · 「本条例自2019年6月26日起施行。」
-/
def check_88dc54c14d2b_58 := reached 20190626
theorem rule_88dc54c14d2b_58 (d : Nat) (h : check_88dc54c14d2b_58 d) (later : Nat) (le : d ≤ later) :
    check_88dc54c14d2b_58 later := reached_later h le
example : ¬ check_88dc54c14d2b_58 20190625 ∧ check_88dc54c14d2b_58 20190626 := by
  unfold check_88dc54c14d2b_58 reached
  decide

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文
第四十八条　行政管理部门及其工作人员，有下列行为之一的，由有关主管部门责令限期改正，追回有关资金和违法所得，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）违反规定发放或者故意拖延发放科技研发经费的；
（二）贪污、侵占、挪用、虚报、冒领、截留科技研发经费的。
任一情形 · 「行政管理部门及其工作人员，有下列行为之一的，由有关主管部门责令限期改正，追回有关资金和违法所得，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_7255433f243b_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7255433f243b_48 (x1 x2 : Bool) :
    check_7255433f243b_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7255433f243b_48]
example : (check_7255433f243b_48 false false, check_7255433f243b_48 false true, check_7255433f243b_48 true false) =
    (false, true, true) := by decide

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文
第三十六条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_f4d256f462ea_36 := reached 20240601
theorem rule_f4d256f462ea_36 (d : Nat) (h : check_f4d256f462ea_36 d) (later : Nat) (le : d ≤ later) :
    check_f4d256f462ea_36 later := reached_later h le
example : ¬ check_f4d256f462ea_36 20240531 ∧ check_f4d256f462ea_36 20240601 := by
  unfold check_f4d256f462ea_36 reached
  decide

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文
第十七条　有下列情形之一的，由农业行政主管部门予以处理：
（一）违反本条例第八条第一款规定，农药销售者销售禁用的农药的，责令停止销售，没收违法所得、违法销售的农药和用于违法销售的工具、设备等，违法销售的农药货值金额不足一万元的，并处五千元以上五万元以下罚款，货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，吊销农药经营许可证。
（二）违反本条例第八条第一款规定，蔬菜生产者使用禁用的农药的，责令改正，没收禁用的农药，蔬菜生产者为农产品生产企业、食品和食用农产品仓储企业和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，蔬菜生产者为个人的，处一万元以下罚款。。
（三）违反本条例第九条第二款规定，农药销售人员不履行有关服务义务的，对经营单位处以二百元以上三千元以下罚款。
（四）违反本条例第十条规定，蔬菜生产者未严格执行国家有关蔬菜农药安全使用规定的，责令改正，蔬菜生产者为农产品生产企业和农民专业合作社等单位的，处五万元以上十万元以下罚款，蔬菜生产者为个人的，处一万元以下罚款。
（五）违反本条例第十一条第二款规定，不进行蔬菜农药残留自检或者不委托依法设立的检测机构检测的，责令改正，处以二百元以上二千元以下罚款；拒不改正的，加倍处罚。
（六）对经抽检认定为农药残留超标的在园蔬菜，根据其农药残留超标程度，分别予以责令延期采收、禁止上市销售、进行无害化处理或者销毁等处理。
（七）违反本条例第十二条第二款规定，蔬菜农药残留检测机构伪造检测结果的，责令改正，没收违法所得，并处以五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处以一万元以上五万元以下罚款；情节严重的，撤销其检测资格；给他人造成损失的，依法承担赔偿责任。出具检测结果不实，造成损害的，依法承担赔偿责任；造成重大损害的，并撤销其检测资格。从事蔬菜农药残留检测工作的人员不依法履行检测职责的，予以警告，责令限期改正，并处以二百元以上二千元以下罚款，情节严重的，取消其从事检测工作的资格。
（八）违反本条例第十三条第一款规定，蔬菜批发市场、集贸市场举办单位和超市等蔬菜经营单位不在本经营场所当日如实公示蔬菜农药残留自检结果的，予以警告，责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款，并向社会公告处罚结果。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_640f15fe7b1d_17 := inBand 500000 5000000
theorem rule_640f15fe7b1d_17 (fen : Nat) :
    check_640f15fe7b1d_17 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_640f15fe7b1d_17 499999, check_640f15fe7b1d_17 500000, check_640f15fe7b1d_17 5000000, check_640f15fe7b1d_17 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文
第十八条　蔬菜批发市场、集贸市场举办单位和超市等蔬菜经营单位销售的蔬菜经依法设立的检测机构抽检认定为农药残留超标的，由市场监督管理部门没收违法所得和违法经营的蔬菜，并可以没收用于违法销售的工具、设备等物品；违法销售的蔬菜金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销经营许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_640f15fe7b1d_18 := inBand 5000000 10000000
theorem rule_640f15fe7b1d_18 (fen : Nat) :
    check_640f15fe7b1d_18 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_640f15fe7b1d_18 4999999, check_640f15fe7b1d_18 5000000, check_640f15fe7b1d_18 10000000, check_640f15fe7b1d_18 10000001) =
    (false, true, true, false) := by decide

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文
第二十三条　市、区人民政府有关部门派出（驻）机构及其工作人员违反本条例规定，有下列情形之一的，街道办事处可以向其派出（驻）部门提出处理建议，由其派出（驻）部门依法处理;情节严重的，依法给予行政处分：
（一）不配合街道办事处工作、未依法履行职责的；
（二）拒绝街道办事处对其进行工作考核的；
（三）不服从街道办事处日常管理和指挥调度的。
任一情形 · 「市、区人民政府有关部门派出（驻）机构及其工作人员违反本条例规定，有下列情形之一的，街道办事处可以向其派出（驻）部门提出处理建议，由其派出（驻）部门依法处理;情节严重的，依法给予行政处分：」
-/
def check_c6903295ebfb_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c6903295ebfb_23 (x1 x2 x3 : Bool) :
    check_c6903295ebfb_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c6903295ebfb_23, and_assoc]
example : (check_c6903295ebfb_23 false false false, check_c6903295ebfb_23 false false true, check_c6903295ebfb_23 true false false) =
    (false, true, true) := by decide

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文
第二十四条　本条例自2018年6月15日起施行。
施行日 · 「本条例自2018年6月15日起施行。」
-/
def check_c6903295ebfb_24 := reached 20180615
theorem rule_c6903295ebfb_24 (d : Nat) (h : check_c6903295ebfb_24 d) (later : Nat) (le : d ≤ later) :
    check_c6903295ebfb_24 later := reached_later h le
example : ¬ check_c6903295ebfb_24 20180614 ∧ check_c6903295ebfb_24 20180615 := by
  unfold check_c6903295ebfb_24 reached
  decide

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文
第七条　符合本条例规定，有下列行为之一且事迹突出的，应当确认为见义勇为：
（一）制止正在危害国家安全、公共安全或者扰乱公共秩序的违法犯罪行为的；
（二）制止正在侵害他人人身安全或者国家、集体、他人财产安全的违法犯罪行为的；
（三）发生自然灾害或者事故灾难时，抢险、救灾、救人，保护国家、集体财产或者他人人身、财产安全的；
（四）其他应当确认为见义勇为行为的。
任一情形 · 「符合本条例规定，有下列行为之一且事迹突出的，应当确认为见义勇为：」
-/
def check_1de8a7f27c28_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1de8a7f27c28_7 (x1 x2 x3 x4 : Bool) :
    check_1de8a7f27c28_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1de8a7f27c28_7, and_assoc]
example : (check_1de8a7f27c28_7 false false false false, check_1de8a7f27c28_7 false false false true, check_1de8a7f27c28_7 true false false false) =
    (false, true, true) := by decide

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文
第三十七条　有下列情形之一的，由有关部门按照管理权限责令限期改正，并对主管人员或者直接责任人员给予相应处分：
（一）拒绝、拖延支付见义勇为受伤人员医疗费用的；
（二）拒绝、拖延支付、发放见义勇为人员负伤治疗期间工资、奖金和补贴的；
（三）对符合伤残等级评定、工伤认定、因公牺牲和追认烈士条件的见义勇为人员，不按照国家规定予以确认、追认，不予抚恤优待或者拖延、推诿的；
（四）在见义勇为确认工作中，有关单位和个人拒不出具证明材料或者出具虚假证明的；
（五）对恐吓、侮辱、歧视、殴打、诬告、陷害、报复见义勇为人员及其近亲属，不依法及时处理的。
任一情形 · 「有下列情形之一的，由有关部门按照管理权限责令限期改正，并对主管人员或者直接责任人员给予相应处分：」
-/
def check_1de8a7f27c28_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1de8a7f27c28_37 (x1 x2 x3 x4 x5 : Bool) :
    check_1de8a7f27c28_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1de8a7f27c28_37, and_assoc]
example : (check_1de8a7f27c28_37 false false false false false, check_1de8a7f27c28_37 false false false false true, check_1de8a7f27c28_37 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第五十一条　在轨道交通安全保护区内进行下列作业，有关部门在实施行政许可时，应当就申请人的作业方案和安全防护方案书面征求轨道交通建设或者运营单位的意见。轨道交通建设或者运营单位应当在十五个工作日内出具书面回复意见。作业方案和安全防护方案应当由具有专业资质的单位编制。作业技术复杂或者对轨道交通安全有较大影响的，有关部门应当组织专家进行评审：
（一）新建、扩建、改建或者拆除建（构）筑物；
（二）敷设管线、挖掘、钻孔、爆破、桩基施工、地基加固、基坑施工、灌浆、喷锚、地下顶进作业；
（三）打井、挖沙、采石、取土、堆土、疏浚河道；
（四）其他影响轨道交通安全的作业。
被许可人应当按照许可的作业方案和安全防护方案组织施工。
工作日数余量 · 「十五个工作日内」
-/
def check_172e9ad8f38b_51 := remaining .workday 15
theorem rule_172e9ad8f38b_51 (used : Nat) :
    (∃ r : Int, check_172e9ad8f38b_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_172e9ad8f38b_51 .workday 14, check_172e9ad8f38b_51 .workday 15, check_172e9ad8f38b_51 .workday 16, check_172e9ad8f38b_51 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第六十四条　违反本条例第二十四条的规定，轨道交通建设不符合运营功能配置规范的，未配置安全可靠的运营、服务设施或者未建设完善的安全监测和施救保障系统的，由市交通运输主管部门责令轨道交通建设单位限期改正；逾期不改正的，处一万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员建议有关部门和单位依法依规给予处分。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_172e9ad8f38b_64 := inBand 1000000 5000000
theorem rule_172e9ad8f38b_64 (fen : Nat) :
    check_172e9ad8f38b_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_172e9ad8f38b_64 999999, check_172e9ad8f38b_64 1000000, check_172e9ad8f38b_64 5000000, check_172e9ad8f38b_64 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第六十五条　轨道交通运营单位违反本条例规定的，由市交通运输主管部门依照下列规定处罚：
（一）违反第二十六条规定，轨道交通工程项目未经安全评估投入运营的，责令限期改正，对运营单位处二万元以上三万元以下罚款，并对其主要负责人处一万元以下罚款；有严重安全隐患的，责令暂停运营；
（二）违反第二十九条第二款规定，未按照规定公布或者告知乘客有关事项的，责令限期改正；逾期不改正的，处一万元以下罚款；
（三）违反第三十一条规定，未按照规定检查和维护轨道交通设施的，责令限期改正；逾期不改正的，处五千元以上三万元以下罚款，并可对其主要负责人处一万元以下罚款；
（四）违反第三十三条第一款规定，安排未经考核合格或者未通过安全背景审查的列车驾驶、行车调度和值班、信号、通信等重点岗位工作人员上岗的，责令限期改正；逾期未改正的，对轨道交通运营单位处五千元以上三万元以下罚款，并可对其主要负责人处一万元以下罚款。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_172e9ad8f38b_65 := inBand 2000000 3000000
theorem rule_172e9ad8f38b_65 (fen : Nat) :
    check_172e9ad8f38b_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_172e9ad8f38b_65 1999999, check_172e9ad8f38b_65 2000000, check_172e9ad8f38b_65 3000000, check_172e9ad8f38b_65 3000001) =
    (false, true, true, false) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第六十六条　违反本条例第三十八条规定的，由轨道交通运营单位依照下列规定处罚：
（一）有第一项、第六项至第十项、第十二项行为之一的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（二）有第二项行为之一的，处一百元以下罚款；情节严重的，处二百元以下罚款。在车站、列车内吸烟的，依照《武汉市控制吸烟条例》有关规定进行处罚；
（三）有第三项行为之一的，责令清除，并按每处五十元的标准予以罚款；
（四）有第四项、第五项或者第十一项行为之一的，拒绝其乘车；已乘车的，责令下车，并可以处一百元以下罚款。
违反本条例第四十一条规定，无乘车凭证、持无效乘车凭证乘车的，轨道交通运营单位可以按照线网最高单程票价补收票款；冒用他人的乘车证件或者使用伪造、变造的乘车凭证乘车的，除补收票款外，由轨道交通运营单位处线网最高单程票价五倍至十倍的罚款；违反治安管理规定的，由公安机关依法处理。
轨道交通运营单位的工作人员依法取得行政执法资格后，方可实施本条规定的行政处罚。市交通运输主管部门应当对轨道交通运营单位的执法活动进行指导、监督和检查。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_172e9ad8f38b_66 := inBand 5000 20000
theorem rule_172e9ad8f38b_66 (fen : Nat) :
    check_172e9ad8f38b_66 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_172e9ad8f38b_66 4999, check_172e9ad8f38b_66 5000, check_172e9ad8f38b_66 20000, check_172e9ad8f38b_66 20001) =
    (false, true, true, false) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第六十七条　违反本条例第五十一条第二款、第五十二条第一款规定在安全保护区内作业，未按照许可的作业方案、安全防护方案组织施工或者未履行告知义务的，由有关部门责令改正，对单位处二万元以上五万元以下罚款，对个人处五千元以上一万元以下罚款；造成危害轨道交通安全后果的，由有关部门责令整改，对单位处五万元以上二十万元以下罚款，对个人处一万元以上三万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_172e9ad8f38b_67 := inBand 2000000 5000000
theorem rule_172e9ad8f38b_67 (fen : Nat) :
    check_172e9ad8f38b_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_172e9ad8f38b_67 1999999, check_172e9ad8f38b_67 2000000, check_172e9ad8f38b_67 5000000, check_172e9ad8f38b_67 5000001) =
    (false, true, true, false) := by decide

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文
第十二条　有下列情形之一的遗体，不宜捐献：
（一）捐献人死于甲类传染病或者国家规定按照甲类传染病管理的其他传染病的；
（二）遗体不能利用的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的遗体，不宜捐献：」
-/
def check_40e4c52f193b_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_40e4c52f193b_12 (x1 x2 x3 : Bool) :
    check_40e4c52f193b_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_40e4c52f193b_12, and_assoc]
example : (check_40e4c52f193b_12 false false false, check_40e4c52f193b_12 false false true, check_40e4c52f193b_12 true false false) =
    (false, true, true) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文
第十六条　预算工作委员会应当对市本级预算草案编制情况开展调查研究，可以选取部分部门预算草案、重点支出和重大投资项目开展专题调研，分析当年预算执行情况和下一年预算安排情况，并将调研分析情况交由市财政部门研究处理。市财政部门应当在十日内书面反馈研究处理情况。
日数余量 · 「十日内」
-/
def check_335eeeeaddca_16 := remaining .day 10
theorem rule_335eeeeaddca_16 (used : Nat) :
    (∃ r : Int, check_335eeeeaddca_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_335eeeeaddca_16 .day 9, check_335eeeeaddca_16 .day 10, check_335eeeeaddca_16 .day 11, check_335eeeeaddca_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文
第二十七条　预算工作委员会应当定期开展预算执行情况分析，向市人民政府有关部门通报预算联网监督中发现的问题。有关部门应当在二十日内书面反馈研究处理情况。
日数余量 · 「二十日内」
-/
def check_335eeeeaddca_27 := remaining .day 20
theorem rule_335eeeeaddca_27 (used : Nat) :
    (∃ r : Int, check_335eeeeaddca_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_335eeeeaddca_27 .day 19, check_335eeeeaddca_27 .day 20, check_335eeeeaddca_27 .day 21, check_335eeeeaddca_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文
第四十九条　在市人大常委会会议结束后的十五日内，市人大常委会将审计工作报告及整改情况报告的审议意见向社会公布，市人民政府及市审计机关应当将审计工作报告、整改情况报告向社会公开，整改报告部门应当将本部门整改情况报告向社会公开。
日数余量 · 「十五日内」
-/
def check_335eeeeaddca_49 := remaining .day 15
theorem rule_335eeeeaddca_49 (used : Nat) :
    (∃ r : Int, check_335eeeeaddca_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_335eeeeaddca_49 .day 14, check_335eeeeaddca_49 .day 15, check_335eeeeaddca_49 .day 16, check_335eeeeaddca_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文
第五十一条　市人民政府及有关部门违反本条例规定，有下列行为之一的，由有关机关依法作出处理：
（一）未按规定报送预算草案、预算调整方案、决算草案、预算执行情况报告、审计工作报告、整改情况报告及相关材料的；
（二）未按规定对市人大常委会就决算、预算执行、预算调整、审计工作报告、整改情况报告提出的审议意见或者作出的决议进行研究处理的；
（三）未按规定编制预算绩效目标、项目支出预算执行未实现绩效目标并造成重大损失的，以及预算绩效管理中隐瞒情况、弄虚作假的；
（四）未按规定期限和要求整改或者拒不整改审计查出问题的，整改中弄虚作假的，不如实报告整改情况的；
（五）未按规定对预算联网监督中发现问题进行整改的；
（六）应当追究违法违纪责任而未追究的；
（七）其他违反本条例规定的行为。
任一情形 · 「市人民政府及有关部门违反本条例规定，有下列行为之一的，由有关机关依法作出处理：」
-/
def check_335eeeeaddca_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_335eeeeaddca_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_335eeeeaddca_51 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_335eeeeaddca_51, and_assoc]
example : (check_335eeeeaddca_51 false false false false false false false, check_335eeeeaddca_51 false false false false false false true, check_335eeeeaddca_51 true false false false false false false) =
    (false, true, true) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文
第五十五条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_335eeeeaddca_55 := reached 20220601
theorem rule_335eeeeaddca_55 (d : Nat) (h : check_335eeeeaddca_55 d) (later : Nat) (le : d ≤ later) :
    check_335eeeeaddca_55 later := reached_later h le
example : ¬ check_335eeeeaddca_55 20220531 ∧ check_335eeeeaddca_55 20220601 := by
  unfold check_335eeeeaddca_55 reached
  decide

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文
第十二条　国家工作人员应当自觉接受预防职务犯罪的教育和监督，忠实履行法定职责，做到公正执法、廉洁从政，不得有下列行为：
（一）索取、收受贿赂；
（二）贪污、挪用、私分公共财产；
（三）滥用职权、玩忽职守、徇私舞弊；
（四）非法拘禁、刑讯逼供、报复陷害；
（五）其他违反职务廉洁性的行为。
禁止行为 · 「国家工作人员应当自觉接受预防职务犯罪的教育和监督，忠实履行法定职责，做到公正执法、廉洁从政，不得有下列行为：」
-/
def check_2017ff9a155f_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2017ff9a155f_12 (x1 x2 x3 x4 x5 : Bool) :
    check_2017ff9a155f_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2017ff9a155f_12, and_assoc]
example : (check_2017ff9a155f_12 false false false false false, check_2017ff9a155f_12 false false false false true, check_2017ff9a155f_12 true false false false false) =
    (false, true, true) := by decide

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文
第三十四条　台湾事务办事机构接到台湾同胞投资者或者台湾同胞投资企业投诉后，应当及时调查，依法办理。台湾事务办事机构对应当由政府其他有关部门处理的投诉事项，应当在七日内转交并督促其他有关部门处理。
其他有关部门在接到投诉或者接到台湾事务办事机构转交的投诉事项后，应当及时调查，依法处理，在三十日内将处理意见答复投诉人，同时告知同级台湾事务办事机构。
投诉事项重大，或者投诉事项需由几个部门共同处理的，台湾事务办事机构可以提请同级人民政府或者上级台湾事务办事机构依法处理。
日数余量 · 「七日内」
-/
def check_22888001b60e_34 := remaining .day 7
theorem rule_22888001b60e_34 (used : Nat) :
    (∃ r : Int, check_22888001b60e_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_22888001b60e_34 .day 6, check_22888001b60e_34 .day 7, check_22888001b60e_34 .day 8, check_22888001b60e_34 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
