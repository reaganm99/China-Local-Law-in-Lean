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

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文
第三十二条　违反本条例规定有下列行为之一的，由林业和草原主管部门责令停止违法行为，并按照下列规定处罚：
（一）在松花江新发饮用水水源保护区内破坏或者非抚育和更新性质的采伐水源涵养林、水土保持林以及破坏与水源保护相关的其他植被的，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木或者植被，处毁坏树木或者植被价值三倍以上五倍以下的罚款。
（二）在松花江新发饮用水水源一级保护区内从事经济林种植的，限期改正，对单位处二万元以上十万元以下的罚款；对个人处二千元以上二万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_56d712278cb2_32 := inBand 2000000 10000000
theorem rule_56d712278cb2_32 (fen : Nat) :
    check_56d712278cb2_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_56d712278cb2_32 1999999, check_56d712278cb2_32 2000000, check_56d712278cb2_32 10000000, check_56d712278cb2_32 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文
第三十六条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_56d712278cb2_36 := reached 20250801
theorem rule_56d712278cb2_36 (d : Nat) (h : check_56d712278cb2_36 d) (later : Nat) (le : d ≤ later) :
    check_56d712278cb2_36 later := reached_later h le
example : ¬ check_56d712278cb2_36 20250731 ∧ check_56d712278cb2_36 20250801 := by
  unfold check_56d712278cb2_36 reached
  decide

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文
第四十三条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_f97717d27600_43 := reached 20241201
theorem rule_f97717d27600_43 (d : Nat) (h : check_f97717d27600_43 d) (later : Nat) (le : d ≤ later) :
    check_f97717d27600_43 later := reached_later h le
example : ¬ check_f97717d27600_43 20241130 ∧ check_f97717d27600_43 20241201 := by
  unfold check_f97717d27600_43 reached
  decide

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文
第八条　校车服务提供者、配备校车的学校提供校车服务，应当取得校车使用许可。申请取得校车使用许可，应当向市或者县（市）教育部门提交书面申请和证明其符合规定条件的材料。校车服务学校所在地位于阿城区、双城区的，应当向区教育部门提交。
教育部门应当自收到申请材料之日起三个工作日内，分别送同级公安机关交通管理部门、交通运输部门征求意见。公安机关交通管理部门负责对车辆安全状况、驾驶人资格、校车运行方案等事项提出审查意见。交通运输部门负责对道路旅客运输经营企业、城市公共交通企业、取得道路旅客运输经营许可的个体经营者的资质等事项提出审查意见。公安机关交通管理部门和交通运输部门应当在三个工作日内回复意见。
教育部门应当自收到回复意见之日起五个工作日内提出审查意见，报本级人民政府。本级人民政府决定批准的，由公安机关交通管理部门发给校车标牌，并在机动车行驶证上签注校车类型和核载人数；不予批准的，书面说明理由。
工作日数余量 · 「自收到申请材料之日起三个工作日内」
-/
def check_ed2472ebe6fb_8 := remaining .workday 3
theorem rule_ed2472ebe6fb_8 (used : Nat) :
    (∃ r : Int, check_ed2472ebe6fb_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ed2472ebe6fb_8 .workday 2, check_ed2472ebe6fb_8 .workday 3, check_ed2472ebe6fb_8 .workday 4, check_ed2472ebe6fb_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文
第十二条　校车服务提供者或者配备校车的学校应当指派照管人员随校车全程照管乘车学生。
随车照管人员应当符合下列条件：
（一）身心健康，无传染性疾病，无癫痫、精神病等可能危及行车安全的疾病病史；
（二）无犯罪记录；
（三）无酗酒、吸毒行为记录；
（四）掌握日常照管工作和紧急情况下处置和救援的必要知识和技能。
全部条件 · 「随车照管人员应当符合下列条件：」
-/
def check_ed2472ebe6fb_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_ed2472ebe6fb_12 (x1 x2 x3 x4 : Bool) :
    check_ed2472ebe6fb_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_ed2472ebe6fb_12, and_assoc]
example : (check_ed2472ebe6fb_12 true true true true, check_ed2472ebe6fb_12 true true true false, check_ed2472ebe6fb_12 false true true true) =
    (true, false, false) := by decide

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文
第二十四条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_ed2472ebe6fb_24 := reached 20220701
theorem rule_ed2472ebe6fb_24 (d : Nat) (h : check_ed2472ebe6fb_24 d) (later : Nat) (le : d ≤ later) :
    check_ed2472ebe6fb_24 later := reached_later h le
example : ¬ check_ed2472ebe6fb_24 20220630 ∧ check_ed2472ebe6fb_24 20220701 := by
  unfold check_ed2472ebe6fb_24 reached
  decide

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文
第六条　档案管理实行登记制度。
机关、团体、企业事业单位和其他组织应当在接到档案行政管理部门档案登记的书面通知之日起三十日内，办理登记手续。
登记事项发生变化应当在变化之日起十五日内，向原登记部门办理变更或者撤销登记手续。
日数余量 · 「三十日内」
-/
def check_0dff670eab84_6 := remaining .day 30
theorem rule_0dff670eab84_6 (used : Nat) :
    (∃ r : Int, check_0dff670eab84_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0dff670eab84_6 .day 29, check_0dff670eab84_6 .day 30, check_0dff670eab84_6 .day 31, check_0dff670eab84_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文
第二十六条　违反本条例规定有下列行为之一的，由市或者区、县（市）档案行政管理部门责令限期改正；逾期不改正的，对单位处以二千元以上五千元以下罚款；对直接责任人员处以一百元以上五百元以下罚款：
（一）未按规定报送档案目录、档案统计报表的；
（二）未按规定向档案馆移交材料和物品的。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_0dff670eab84_26 := inBand 200000 500000
theorem rule_0dff670eab84_26 (fen : Nat) :
    check_0dff670eab84_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_0dff670eab84_26 199999, check_0dff670eab84_26 200000, check_0dff670eab84_26 500000, check_0dff670eab84_26 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文
第三十条　违反本条例规定，在丧事活动中摆放、焚烧冥币和纸人、纸马（牛）等扎糊的封建迷信丧葬用品或者从事扮巫婆、神汉等封建迷信活动，在城镇街道或者其他公共场所停放遗体、搭设灵棚的，由市或者区、县（市）民政部门责令停止违法行为，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1b7ca53c8619_30 := inBand 20000 100000
theorem rule_1b7ca53c8619_30 (fen : Nat) :
    check_1b7ca53c8619_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1b7ca53c8619_30 19999, check_1b7ca53c8619_30 20000, check_1b7ca53c8619_30 100000, check_1b7ca53c8619_30 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文
第四十四条　有关单位及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员由任免机关或者监察机关按照管理权限给予处理：
（一）对民营企业设置不平等标准或者条件的；
（二）未按照规定受理、办理民营企业诉求或者反馈办理结果的；
（三）违反法律、法规规定或者合同约定迟延向民营企业支付货物、服务、工程等账款的；
（四）以行政区划调整、机构或者职能调整、政府换届以及相关责任人更替等为由不履行或者不适当履行约定义务的；
（五）实施本条例第三十五条禁止行为的；
（六）其他违反本条例规定的行为。
任一情形 · 「有关单位及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员由任免机关或者监察机关按照管理权限给予处理：」
-/
def check_afde33c0db01_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_afde33c0db01_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_afde33c0db01_44 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_afde33c0db01_44, and_assoc]
example : (check_afde33c0db01_44 false false false false false false, check_afde33c0db01_44 false false false false false true, check_afde33c0db01_44 true false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文
第九条　设立水生态监测站点应当具备下列条件：
（一）具有专用水生态监测站房及附属设施；
（二）具有采样和分析仪器、通信传输设备；
（三）具有从事水生态监测的专业技术人员；
（四）法律、法规规定的其他条件。
全部条件 · 「设立水生态监测站点应当具备下列条件：」
-/
def check_06f057ae29d9_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_06f057ae29d9_9 (x1 x2 x3 x4 : Bool) :
    check_06f057ae29d9_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_06f057ae29d9_9, and_assoc]
example : (check_06f057ae29d9_9 true true true true, check_06f057ae29d9_9 true true true false, check_06f057ae29d9_9 false true true true) =
    (true, false, false) := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文
第二十七条　水行政主管部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予处分：
（一）擅自移动、撤销水生态监测站点或者改变水生态监测站点用途的；
（二）未按照规定发布水生态监测信息的；
（三）未按照规定编制年度水生态评价报告的；
（四）漏报、迟报、瞒报、虚报水生态监测资料的；
（五）丢失、毁坏水生态监测资料的；
（六）不依法履行职责的其他行为。
任一情形 · 「水行政主管部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予处分：」
-/
def check_06f057ae29d9_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_06f057ae29d9_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_06f057ae29d9_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_06f057ae29d9_27, and_assoc]
example : (check_06f057ae29d9_27 false false false false false false, check_06f057ae29d9_27 false false false false false true, check_06f057ae29d9_27 true false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文
第二十八条　违反本条例规定，新建、改建、扩建水利水电工程需要建设而未配套建设水生态监测系统，或者配套建设的水生态监测系统未与主体工程同时验收、同时投入使用的，由水行政主管部门责令限期采取补救措施，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_06f057ae29d9_28 := inBand 500000 2000000
theorem rule_06f057ae29d9_28 (fen : Nat) :
    check_06f057ae29d9_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_06f057ae29d9_28 499999, check_06f057ae29d9_28 500000, check_06f057ae29d9_28 2000000, check_06f057ae29d9_28 2000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文
第三十条　违反本条例规定，在水生态监测环境保护范围内有下列行为之一的，由水行政主管部门责令停止违法行为，按照下列规定处罚：
（一）擅自移动或者使用水生态监测设施设备的，处一千元以上五千元以下罚款；
（二）停靠船只的，处一千元以上二千元以下罚款；
（三）放养家禽或者家畜的，处五百元以上一千元以下罚款。
任一情形 · 「违反本条例规定，在水生态监测环境保护范围内有下列行为之一的，由水行政主管部门责令停止违法行为，按照下列规定处罚：」
-/
def check_06f057ae29d9_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_06f057ae29d9_30 (x1 x2 x3 : Bool) :
    check_06f057ae29d9_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_06f057ae29d9_30, and_assoc]
example : (check_06f057ae29d9_30 false false false, check_06f057ae29d9_30 false false true, check_06f057ae29d9_30 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文
第三十一条　违反本条例规定，在水生态监测环境保护范围内有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，按照下列规定处罚：
（一）修建建筑物、堆放物料的，处二千元以上五千元以下罚款；
（二）取土、挖砂、采石、探矿、淘金、进行爆破作业的，处二千元以上一万元以下罚款；
（三）在监测断面、过河设备上空架设高压线路的，处一千元以上五千元以下罚款。
任一情形 · 「违反本条例规定，在水生态监测环境保护范围内有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，按照下列规定处罚：」
-/
def check_06f057ae29d9_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_06f057ae29d9_31 (x1 x2 x3 : Bool) :
    check_06f057ae29d9_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_06f057ae29d9_31, and_assoc]
example : (check_06f057ae29d9_31 false false false, check_06f057ae29d9_31 false false true, check_06f057ae29d9_31 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第十七条　水行政主管部门应当在受理建设单位申请之日起十个工作日内，将审查意见书面通知申请单位，或者按照管理权限报上级主管部门审批。
工作日数余量 · 「十个工作日内」
-/
def check_1011717703fe_17 := remaining .workday 10
theorem rule_1011717703fe_17 (used : Nat) :
    (∃ r : Int, check_1011717703fe_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1011717703fe_17 .workday 9, check_1011717703fe_17 .workday 10, check_1011717703fe_17 .workday 11, check_1011717703fe_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第三十五条　违反本条例规定有下列行为之一的，由水行政主管部门责令其停止违法行为、采取补救措施、限期清除障碍；对有第（一）项所列行为的，予以警告或者处以三千元以下的罚款；对有第（二）、（三）、（四）项所列行为的，处以五千元以上五万元以下的罚款：
（一）在河道管理范围内倾倒带有杂物、融雪剂的冰雪，擅自堆放物料，或者在堤身及护堤地内埋葬、晒粮的；
（二）在河道管理范围内倾倒废弃物，种植高棵树木、农作物的；
（三）在堤身及护堤地内建房、打井、挖掘草皮、取土挖洞、扒道口、开采地下资源、进行考古发掘及开展集市贸易活动的；
（四）损坏防洪工程、水文监测、防洪照明通讯等设施的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_1011717703fe_35 := inBand 500000 5000000
theorem rule_1011717703fe_35 (fen : Nat) :
    check_1011717703fe_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1011717703fe_35 499999, check_1011717703fe_35 500000, check_1011717703fe_35 5000000, check_1011717703fe_35 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第三十六条　违反本条例规定有下列行为之一的，由水行政主管部门责令其停止违法行为、限期补办有关手续或者拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，由水行政主管部门强行拆除，所需费用由违法单位或者个人负担，并处以一万元以上十万元以下的罚款：
（一）未经水行政主管部门批准，在河道管理范围内进行工程建设的；
（二）未经水行政主管部门批准，在河道管理范围内爆破、钻探、挖洞、打桩、开渠、挖筑渔池的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1011717703fe_36 := inBand 1000000 10000000
theorem rule_1011717703fe_36 (fen : Nat) :
    check_1011717703fe_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1011717703fe_36 999999, check_1011717703fe_36 1000000, check_1011717703fe_36 10000000, check_1011717703fe_36 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第三十七条　违反本条例规定，擅自占用河道管理范围内水域或者陆域进行经营活动的，由水行政主管部门责令停止违法行为，限期改正，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1011717703fe_37 := inBand 1000000 5000000
theorem rule_1011717703fe_37 (fen : Nat) :
    check_1011717703fe_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1011717703fe_37 999999, check_1011717703fe_37 1000000, check_1011717703fe_37 5000000, check_1011717703fe_37 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第三十八条　违反本条例规定未办理《河道采砂许可证》擅自采砂，或者在禁采区、禁采期采砂的，由具有管辖权的水行政主管部门责令停止违法行为，没收违法所得，并处以五万元以上十万元以下的罚款;在禁采区、禁采期采砂情节严重的，吊销《河道采砂许可证》。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_1011717703fe_38 := inBand 5000000 10000000
theorem rule_1011717703fe_38 (fen : Nat) :
    check_1011717703fe_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1011717703fe_38 4999999, check_1011717703fe_38 5000000, check_1011717703fe_38 10000000, check_1011717703fe_38 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第三十九条　违反本条例规定未按照《河道采砂许可证》的规定采砂或者未对开采后的河床进行平复的，由水行政主管部门责令限期改正，没收违法所得，处以一万元以上三万元以下的罚款；情节严重的，吊销《河道采砂许可证》。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_1011717703fe_39 := inBand 1000000 3000000
theorem rule_1011717703fe_39 (fen : Nat) :
    check_1011717703fe_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1011717703fe_39 999999, check_1011717703fe_39 1000000, check_1011717703fe_39 3000000, check_1011717703fe_39 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第四十二条　违反本条例规定出租、转让、出售《河道采砂许可证》和采砂场地的，由水行政主管部门没收违法所得，并处以一万元以上三万元以下的罚款，收缴《河道采砂许可证》。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_1011717703fe_42 := inBand 1000000 3000000
theorem rule_1011717703fe_42 (fen : Nat) :
    check_1011717703fe_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1011717703fe_42 999999, check_1011717703fe_42 1000000, check_1011717703fe_42 3000000, check_1011717703fe_42 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文
第四十三条　违反本条例规定，易招致或者孳生病媒生物的场所未指定人员负责病媒生物预防控制工作，未设置病媒生物防范和消杀设施的，由爱卫办对责任单位处以五百元以上一千元以下罚款，对直接责任人员处以五十元以上一百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_1f3345a79058_43 := inBand 50000 100000
theorem rule_1f3345a79058_43 (fen : Nat) :
    check_1f3345a79058_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1f3345a79058_43 49999, check_1f3345a79058_43 50000, check_1f3345a79058_43 100000, check_1f3345a79058_43 100001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文
第四十五条　违反本条例规定，在传染病疫情防控期间，有下列行为之一，构成违反治安管理行为的，由公安机关依法给予处罚：
（一）组织或者个人不服从人民政府发布的决定、命令或者不配合其依法采取的应急处置措施的；
（二）组织或者个人不配合依法采取的调查、检验、采集样本、隔离治疗、医学观察等措施的；
（三）组织或者个人故意隐瞒真实情况或者提供虚假信息的。
任一情形 · 「违反本条例规定，在传染病疫情防控期间，有下列行为之一，构成违反治安管理行为的，由公安机关依法给予处罚：」
-/
def check_1f3345a79058_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1f3345a79058_45 (x1 x2 x3 : Bool) :
    check_1f3345a79058_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1f3345a79058_45, and_assoc]
example : (check_1f3345a79058_45 false false false, check_1f3345a79058_45 false false true, check_1f3345a79058_45 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文
第二十七条　违反本条例规定，生活垃圾分类投放管理责任人有下列行为之一的，责令限期整改；逾期不改正的，处五百元以上五千元以下罚款：
（一）未建立责任区生活垃圾分类投放日常管理制度，或者未在显著位置公示管理制度以及分类标准、投放指南，明确不同种类生活垃圾的投放时间、地点的；
（二）未根据生活垃圾产生量和分类方法，按照相关规定设置生活垃圾分类收集容器和设施，或者未对分类收集容器、设施进行日常维护的；
（三）未配备生活垃圾分类督导人员的；
（四）未开展生活垃圾分类知识宣传，指导、监督生活垃圾投放人按照生活垃圾分类标准分类投放的，或者对投放人拒不改正，未按照规定报告的；
（五）未及时制止混合已分类生活垃圾行为的；
（六）未分类收集、贮存生活垃圾，或者未将需要运输的生活垃圾，分类转运至生活垃圾收集运输交付点的；
（七）未建立生活垃圾分类投放管理台账，或者未准确记录责任区内产生的生活垃圾类别、数量、去向等情况的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c24cfc0948b1_27 := inBand 50000 500000
theorem rule_c24cfc0948b1_27 (fen : Nat) :
    check_c24cfc0948b1_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c24cfc0948b1_27 49999, check_c24cfc0948b1_27 50000, check_c24cfc0948b1_27 500000, check_c24cfc0948b1_27 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第七条　任何单位或者个人发现危害电梯安全的行为或者电梯存在事故隐患的，可以向特种设备安全监督管理部门举报。
特种设备安全监督管理部门应当公布举报电话，接受举报。属于本部门职责的，应当在五个工作日内完成核查、处理，并向举报人反馈；不属于本部门职责的，应当在两个工作日内移交有权处理的部门，并告知举报人。有权处理的部门应当及时处理。
工作日数余量 · 「五个工作日内」
-/
def check_7772e4cc1411_7 := remaining .workday 5
theorem rule_7772e4cc1411_7 (used : Nat) :
    (∃ r : Int, check_7772e4cc1411_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7772e4cc1411_7 .workday 4, check_7772e4cc1411_7 .workday 5, check_7772e4cc1411_7 .workday 6, check_7772e4cc1411_7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第十七条　电梯使用管理单位应当履行下列义务：
（一）在电梯投入使用前或者投入使用后三十日内，向所在地区、县（市）特种设备安全监督管理部门办理使用登记；
（二）设置电梯安全管理机构或者配备取得电梯特种设备作业人员证的专职安全管理人员，并明确电梯安全管理人员日常安全管理职责，对其履行职责情况进行监督；
（三）建立电梯安全技术档案和安全管理制度；
（四）在电梯轿厢内或者出入口的显著位置张贴真实有效的电梯使用标志、安全注意事项和警示标志；
（五）确保电梯紧急报警装置即时应答、配备的视频监控设施有效运行；
（六）巡视电梯日常运行情况，并做好记录；
（七）对配置的备用电源定期进行维护；
（八）确保安全管理人员规范保管厅门钥匙、机房钥匙和安全提示牌；
（九）在电梯安装、改造、修理、检验、维护保养和应急救援时，协助落实安全防护措施；
（十）配合有关部门进行事故调查处理，做好事故善后处理工作。
学校、机场、车站、医院、商场、体育场馆、旅游景点等人员密集场所的电梯使用管理单位，应当配备视频监控设施。
居民住宅小区的物业服务企业退出项目管理前，应当按照规定向业主委员会移交完整的电梯安全技术档案；未成立业主委员会的，向所在地街道办事处、乡镇人民政府移交。
日数余量 · 「三十日内」
-/
def check_7772e4cc1411_17 := remaining .day 30
theorem rule_7772e4cc1411_17 (used : Nat) :
    (∃ r : Int, check_7772e4cc1411_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7772e4cc1411_17 .day 29, check_7772e4cc1411_17 .day 30, check_7772e4cc1411_17 .day 31, check_7772e4cc1411_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第三十条　电梯维护保养单位应当具备相应的资质，有固定的办公场所，配备必要的维护保养、应急救援仪器设备和专业技术人员等。
电梯维护保养单位应当将单位名称、主要负责人、资质范围、办公地点、作业人员、承接项目、应急救援电话等信息告知市特种设备安全监督管理部门。相关信息发生变更的，应当自变更之日起三个工作日内重新告知。
工作日数余量 · 「自变更之日起三个工作日内」
-/
def check_7772e4cc1411_30 := remaining .workday 3
theorem rule_7772e4cc1411_30 (used : Nat) :
    (∃ r : Int, check_7772e4cc1411_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_7772e4cc1411_30 .workday 2, check_7772e4cc1411_30 .workday 3, check_7772e4cc1411_30 .workday 4, check_7772e4cc1411_30 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第三十三条　电梯维护保养单位应当履行下列义务：
（一）对维护保养的电梯每年度至少进行一次自行检查，并向电梯使用管理单位出具自行检查记录或者报告。
（二）建立每部电梯的维护保养记录和故障处置记录，经电梯使用管理单位签字确认后归入电梯安全技术档案，并至少保存四年。
（三）设立应急救援电话，保证即时应答。
（四）在电梯轿厢显著位置公示电梯维护保养单位等信息。
（五）进行电梯维护保养时，作业人员不少于两人，并落实现场安全防护措施，保证作业安全。
（六）维护保养后三日内，在电梯轿厢显著位置公布最近一次维护保养信息，信息应当包括维护保养作业人员、维护保养时间和项目等。
（七）不得设置技术障碍，影响电梯正常运行。
（八）不得将维护保养业务再委托其他单位。
（九）不得出借、出租相关资质证书。
（十）发现事故隐患立即告知电梯使用管理单位；发现严重事故隐患的，还应当向所在地区、县（市）特种设备安全监督管理部门报告。
（十一）定期对维护保养作业人员进行技术培训，培训记录应当至少保存两年。
（十二）制定电梯应急措施和救援预案，每半年至少对维护保养的不同类别（类型）电梯进行一次应急演练。
（十三）协助电梯使用管理单位制定电梯安全管理制度、电梯应急措施和救援预案。
日数余量 · 「三日内」
-/
def check_7772e4cc1411_33 := remaining .day 3
theorem rule_7772e4cc1411_33 (used : Nat) :
    (∃ r : Int, check_7772e4cc1411_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7772e4cc1411_33 .day 2, check_7772e4cc1411_33 .day 3, check_7772e4cc1411_33 .day 4, check_7772e4cc1411_33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第三十五条　电梯维护保养合同终止的，电梯维护保养单位应当在合同终止之日起两个工作日内告知所在地区、县（市）特种设备安全监督管理部门。
工作日数余量 · 「两个工作日内」
-/
def check_7772e4cc1411_35 := remaining .workday 2
theorem rule_7772e4cc1411_35 (used : Nat) :
    (∃ r : Int, check_7772e4cc1411_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_7772e4cc1411_35 .workday 1, check_7772e4cc1411_35 .workday 2, check_7772e4cc1411_35 .workday 3, check_7772e4cc1411_35 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第三十七条　电梯需要停用一年以上或者停用期超过下次检验日期的，电梯使用管理单位应当在停用后三十日内向所在地区、县（市）特种设备安全监督管理部门报告；重新启用前，电梯使用管理单位应当组织进行全面检查，向电梯检验机构提出检验要求，并向所在地区、县（市）特种设备安全监督管理部门报告。
移装电梯的，电梯使用管理单位应当向电梯检验机构提出检验要求，并办理注销和使用登记手续。
日数余量 · 「三十日内」
-/
def check_7772e4cc1411_37 := remaining .day 30
theorem rule_7772e4cc1411_37 (used : Nat) :
    (∃ r : Int, check_7772e4cc1411_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7772e4cc1411_37 .day 29, check_7772e4cc1411_37 .day 30, check_7772e4cc1411_37 .day 31, check_7772e4cc1411_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第三十八条　电梯检验机构及其检验人员应当按照安全技术规范的要求对电梯进行检验。经检验合格的，应当在十个工作日内出具检验报告，并发放电梯使用标志。
检验过程中，发现电梯存在不合格项目的，电梯检验机构应当在现场检验结束时，向受检单位出具特种设备检验意见通知书，提出限期整改要求；受检单位逾期未整改或者整改后仍不合格的，电梯检验机构应当出具检验不合格报告，并告知所在地区、县（市）特种设备安全监督管理部门，由所在地区、县（市）特种设备安全监督管理部门依法处理。
工作日数余量 · 「十个工作日内」
-/
def check_7772e4cc1411_38 := remaining .workday 10
theorem rule_7772e4cc1411_38 (used : Nat) :
    (∃ r : Int, check_7772e4cc1411_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_7772e4cc1411_38 .workday 9, check_7772e4cc1411_38 .workday 10, check_7772e4cc1411_38 .workday 11, check_7772e4cc1411_38 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第四十条　有下列情形之一的，电梯所有权人、电梯使用管理单位可以委托电梯检验机构对电梯进行安全评估，并根据评估结论确定对电梯继续使用或者更新、改造、修理：
（一）故障频率较高影响正常使用的；
（二）遭遇水浸、火灾、地震等灾害影响的；
（三）电梯使用十五年以上的；
（四）电梯所有权人、电梯使用管理单位认为需要更新、改造、修理的。
任一情形 · 「有下列情形之一的，电梯所有权人、电梯使用管理单位可以委托电梯检验机构对电梯进行安全评估，并根据评估结论确定对电梯继续使用或者更新、改造、修理：」
-/
def check_7772e4cc1411_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7772e4cc1411_40 (x1 x2 x3 x4 : Bool) :
    check_7772e4cc1411_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7772e4cc1411_40, and_assoc]
example : (check_7772e4cc1411_40 false false false false, check_7772e4cc1411_40 false false false true, check_7772e4cc1411_40 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第五十三条　有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）接到举报后未依法及时处理的；
（二）发现在用电梯存在严重事故隐患未依法处理的；
（三）妨碍电梯事故救援或者事故调查处理的；
（四）发现危害电梯安全的行为未依法进行查处的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_7772e4cc1411_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7772e4cc1411_53 (x1 x2 x3 x4 x5 : Bool) :
    check_7772e4cc1411_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7772e4cc1411_53, and_assoc]
example : (check_7772e4cc1411_53 false false false false false, check_7772e4cc1411_53 false false false false true, check_7772e4cc1411_53 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第五十四条　电梯安装、改造、修理单位违反本条例规定，有下列情形之一的，由特种设备安全监督管理部门按照职责权限予以处罚：
（一）设置影响电梯使用、维护保养等涉及电梯安全运行的技术障碍的，责令限期改正；逾期未改正的，处以一万元以上十万元以下罚款。
（二）将安装、改造、修理业务再委托给其他单位的，责令改正，处以五万元以上十万元以下罚款。
（三）电梯改造单位完成电梯改造后未按照规定出具质量证明书，更换电梯产品铭牌，标明相关信息的，责令限期改正；逾期未改正的，处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7772e4cc1411_54 := inBand 1000000 10000000
theorem rule_7772e4cc1411_54 (fen : Nat) :
    check_7772e4cc1411_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7772e4cc1411_54 999999, check_7772e4cc1411_54 1000000, check_7772e4cc1411_54 10000000, check_7772e4cc1411_54 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第五十五条　电梯使用管理单位违反本条例规定，有下列情形之一的，由特种设备安全监督管理部门按照职责权限予以处罚：
（一）伪造电梯使用标志的，处以五万元罚款。
（二）电梯紧急报警装置未即时应答、视频监控设施未有效运行的，责令改正，处以一万元以上二万元以下罚款。
（三）安全管理人员未规范保管厅门钥匙、机房钥匙和安全提示牌的，责令改正，处以一万元以上二万元以下罚款。
（四）发生电梯故障乘客被困时，未在规定时间内通知电梯维护保养单位或者未赶赴现场组织实施救援的，处以一万元以上二万元以下罚款。
（五）未与维护保养单位签订维护保养合同的，责令限期改正；逾期未改正的，处以一万元以上二万元以下罚款。
（六）移装电梯未进行检验的，责令限期改正；逾期未改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7772e4cc1411_55 := inBand 1000000 3000000
theorem rule_7772e4cc1411_55 (fen : Nat) :
    check_7772e4cc1411_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7772e4cc1411_55 999999, check_7772e4cc1411_55 1000000, check_7772e4cc1411_55 3000000, check_7772e4cc1411_55 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第五十六条　物业服务企业违反本条例规定，有下列情形之一的，由房产管理部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款：
（一）未将结转滚存的电梯费中的基础费用于电梯的更新、改造和修理的；
（二）未按照规定公布电梯费使用情况的；
（三）以业主未交纳物业服务费为由限制业主乘用电梯的；
（四）未对电梯费中包含综合保险费的电梯投保电梯安全责任保险，或者未将投保的相关情况进行公示的；
（五）未将签订的维护保养合同及维护保养单位的相关情况进行公示的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7772e4cc1411_56 := inBand 1000000 5000000
theorem rule_7772e4cc1411_56 (fen : Nat) :
    check_7772e4cc1411_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7772e4cc1411_56 999999, check_7772e4cc1411_56 1000000, check_7772e4cc1411_56 5000000, check_7772e4cc1411_56 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第五十七条　电梯维护保养单位违反本条例规定，有下列情形之一的，由特种设备安全监督管理部门按照职责权限予以处罚：
（一）未将相关信息告知市特种设备安全监督管理部门的，责令限期改正；逾期未改正的，处以一万元以上二万元以下罚款。
（二）未向电梯使用管理单位出具自行检查记录、报告的，责令改正，处以一万元以上二万元以下罚款。
（三）未在电梯轿厢显著位置公示电梯维护保养单位等信息的，责令限期改正；逾期未改正的，处以五千元以上一万元以下罚款。
（四）维护保养后，未按照规定公布维护保养信息的，责令限期改正；逾期未改正的，处以五千元以上一万元以下罚款。
（五）设置技术障碍，影响电梯正常运行的，责令改正，处以二万元以上三万元以下罚款；情节严重的，处以三万元以上五万元以下罚款。
（六）出借、出租相关资质证书的，责令改正，处以一万元以上二万元以下罚款；情节严重的，处以二万元以上三万元以下罚款。
（七）发现事故隐患未及时告知、报告的，责令改正，处以一万元以上二万元以下罚款。
（八）未定期对维护保养作业人员进行技术培训的，责令改正，处以一万元以上二万元以下罚款。
（九）未制定电梯应急措施和救援预案，或者未按照规定进行应急演练的，责令改正，处以一万元以上二万元以下罚款。
（十）未将应急救援情况和故障原因分析报告及时上报所在地区、县（市）特种设备安全监督管理部门的，责令限期改正；逾期未改正的，处以五千元以上一万元以下罚款。
（十一）电梯维护保养合同终止，未按照规定告知所在地区、县（市）特种设备安全监督管理部门的，责令限期改正；逾期未改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_7772e4cc1411_57 := inBand 3000000 5000000
theorem rule_7772e4cc1411_57 (fen : Nat) :
    check_7772e4cc1411_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_7772e4cc1411_57 2999999, check_7772e4cc1411_57 3000000, check_7772e4cc1411_57 5000000, check_7772e4cc1411_57 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第五十八条　电梯检验机构及其检验人员有下列情形之一的，由市特种设备安全监督管理部门责令改正，对机构处以五万元罚款，对直接负责的主管人员和其他直接责任人员处以五千元以上一万元以下罚款：
（一）对检验合格的电梯未在十个工作日内出具检验报告，或者未按照规定发放电梯使用标志的；
（二）发现电梯存在不合格项目时，未按照规定出具特种设备检验意见通知书的；
（三）受检单位逾期未整改或者整改后仍不合格时，未按照规定出具检验不合格报告，或者未告知特种设备安全监督管理部门的。
任一情形 · 「电梯检验机构及其检验人员有下列情形之一的，由市特种设备安全监督管理部门责令改正，对机构处以五万元罚款，对直接负责的主管人员和其他直接责任人员处以五千元以上一万元以下罚款：」
-/
def check_7772e4cc1411_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7772e4cc1411_58 (x1 x2 x3 : Bool) :
    check_7772e4cc1411_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7772e4cc1411_58, and_assoc]
example : (check_7772e4cc1411_58 false false false, check_7772e4cc1411_58 false false true, check_7772e4cc1411_58 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第二十四条　水源枢纽工程保护区内不得有下列行为：
（一）侵占或者损坏水源枢纽工程；
（二）爆破、打井、取土、挖砂、埋坟、挖沟、筑坝、设障、建造建筑物、放牧、垦种、养殖；
（三）非大坝管理人员操作输水闸门、泄洪闸门和相关设施；
（四）搬动护坡石，堵塞观测井；
（五）其他危害水源枢纽工程安全的行为。
禁止行为 · 「水源枢纽工程保护区内不得有下列行为：」
-/
def check_11efe21df3fe_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_11efe21df3fe_24 (x1 x2 x3 x4 x5 : Bool) :
    check_11efe21df3fe_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_11efe21df3fe_24, and_assoc]
example : (check_11efe21df3fe_24 false false false false false, check_11efe21df3fe_24 false false false false true, check_11efe21df3fe_24 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第三十五条　违反本条例规定有下列行为之一的,由市环境保护行政主管部门或者其委托的单位责令停止违法行为，处以十万元以上五十万元以下罚款，并报经市人民政府批准，依法责令拆除或者关闭：
（一）在一级保护区内新建、改建、扩建与水源保护无关的建设项目的；
（二）在二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在准保护区内新建和扩建化工、印染、酿造、化学制浆、农药、电镀以及其他严重污染水体的生产项目，或者改建建设项目增加排污量的。
任一情形 · 「违反本条例规定有下列行为之一的,由市环境保护行政主管部门或者其委托的单位责令停止违法行为，处以十万元以上五十万元以下罚款，并报经市人民政府批准，依法责令拆除或者关闭：」
-/
def check_11efe21df3fe_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_11efe21df3fe_35 (x1 x2 x3 : Bool) :
    check_11efe21df3fe_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_11efe21df3fe_35, and_assoc]
example : (check_11efe21df3fe_35 false false false, check_11efe21df3fe_35 false false true, check_11efe21df3fe_35 true false false) =
    (false, true, true) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第三十六条　在水源保护区内设置化工原料、矿物油类及有毒有害矿产品的贮存场所，建设生活垃圾、工业固体废物和危险废物的堆放场所和转运站，建设无隔离设施的输油管道的，由市环境保护行政主管部门或者其委托的单位责令停止违法行为，限期拆除，恢复原状，处以五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_11efe21df3fe_36 := inBand 5000000 50000000
theorem rule_11efe21df3fe_36 (fen : Nat) :
    check_11efe21df3fe_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_11efe21df3fe_36 4999999, check_11efe21df3fe_36 5000000, check_11efe21df3fe_36 50000000, check_11efe21df3fe_36 50000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第三十七条　在水源保护区内设置排污口的，由市人民政府责令限期拆除，处以十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处以五十万元以上一百万元以下罚款，并可以责令停产整顿。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_11efe21df3fe_37 := inBand 10000000 50000000
theorem rule_11efe21df3fe_37 (fen : Nat) :
    check_11efe21df3fe_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_11efe21df3fe_37 9999999, check_11efe21df3fe_37 10000000, check_11efe21df3fe_37 50000000, check_11efe21df3fe_37 50000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第三十八条　违反本条例规定有下列行为之一的，由市环境保护行政主管部门或者其委托的单位按照下列规定处罚：
（一）在水源保护区和准保护区内使用剧毒、高残留农药的，责令停止违法行为，限期采取治理措施，消除污染，处以一千元以上二万元以下罚款；
（二）在水源保护区和准保护区内向水体排放油类、酸液、碱液，向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水或者其他废弃物的，责令停止违法行为，限期采取治理措施，消除污染，处以二万元以上二十万元以下罚款；逾期未采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；
（三）在水源保护区和准保护区内向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下，向水体排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水，利用渗井、渗坑、裂隙或者溶洞排放、倾倒含有毒污染物的废水、含病原体的污水或者其他废弃物的，责令停止违法行为，限期采取治理措施，消除污染，处以五万元以上五十万元以下罚款；逾期未采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；
（四）在水源保护区和准保护区内水体清洗装贮过油类、有毒污染物的车辆或者容器的，违反国家有关规定或者标准，向水体排放含低放射性物质的废水、热废水或者含病原体的污水的，责令停止违法行为，限期采取治理措施，消除污染，处以一万元以上十万元以下罚款；逾期未采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；
（五）在水源保护区和准保护区内设置含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣的堆放场所的，设置贮存工业废水、医疗废水和生活污水的坑塘、沟渠等场所的，责令停止违法行为，限期采取治理措施，消除污染，处以一万元以上十万元以下罚款；
（六）在水源保护区和准保护区内利用不符合国家农田灌溉水质标准的水进行灌溉的，责令停止违法行为，处以一千元以上五千元以下罚款；
（七）在水源保护区和准保护区内向指定地点以外区域倾倒或者排放垃圾、污水、粪便的，责令改正，处以二十元以上五百元以下罚款；
（八）在水源保护区内水体中清洗船舶、车辆或者进行肥水养殖，在距水体50米范围内进行畜禽养殖的，责令停止违法行为，处以一万元以上十万元以下罚款；
（九）在二级保护区内从事网箱养殖、旅游经营活动的，责令停止违法行为，限期采取治理措施，处以二万元以上五万元以下罚款；
（十）在一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体活动的，责令停止违法行为，处以二万元以上十万元以下罚款。个人在一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体活动的，责令停止违法行为，可以处以二百元以下罚款。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_11efe21df3fe_38 := inBand 100000 2000000
theorem rule_11efe21df3fe_38 (fen : Nat) :
    check_11efe21df3fe_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_11efe21df3fe_38 99999, check_11efe21df3fe_38 100000, check_11efe21df3fe_38 2000000, check_11efe21df3fe_38 2000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第四十条　违反本条例规定有下列行为之一的，由市水务行政主管部门或者其委托的单位按照下列规定处罚：
（一）在水源枢纽工程保护区内爆破、打井、取土、挖砂、埋坟、挖沟、筑坝、设障、建造建筑物的，责令停止违法行为，恢复原状，处以五千元以上一万元以下罚款；
（二）在水源枢纽工程保护区内放牧、垦种、养殖的，责令停止违法行为，处以五百元以上一千元以下罚款；
（三）在输水管线设施安全保护区内爆破、挖坑、取土、埋坟,堆放垃圾、物料,修建池塘、道路、建筑物、构筑物等影响输水管线设施安全或者占压输水管线设施的，责令停止违法行为，恢复原状，处以五千元以上一万元以下罚款；
（四）非大坝管理人员操作输水闸门、泄洪闸门和相关设施，搬动水源枢纽工程护坡石、堵塞观测井的，责令停止违法行为，处以一千元以上五千元以下罚款；
（五）在水库灌溉洞出口和溢洪道出口至下游1000米范围内从事养殖、捕鱼、游泳、划船等活动的，责令停止违法行为，处以一百元以上五千元以下罚款；
（六）在水源保护区和准保护区内毒鱼、炸鱼、电鱼的，责令停止违法行为，没收工具和违法所得，处以一万元以上五万元以下罚款；
（七）在水源保护区内围水造田的，责令停止违法行为，限期恢复原状，处以一万元以上五万元以下罚款；
（八）在一级保护区内挖砂、取土、埋坟、丢弃及掩埋动物尸体，放养畜禽、与水源保护无关或者产生污染的船舶下水、在水体中清洗衣物或者其他器具、水上训练以及其他水上体育、娱乐活动的，责令停止违法行为，处以一千元以上一万元以下罚款；
（九）妨碍、阻挠城市供水企业对输水管线设施进行维护、抢修的，责令改正；拒不改正的，处以一千元以上一万元以下罚款。
任一情形 · 「违反本条例规定有下列行为之一的，由市水务行政主管部门或者其委托的单位按照下列规定处罚：」
-/
def check_11efe21df3fe_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_11efe21df3fe_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_11efe21df3fe_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_11efe21df3fe_40, and_assoc]
example : (check_11efe21df3fe_40 false false false false false false false false false, check_11efe21df3fe_40 false false false false false false false false true, check_11efe21df3fe_40 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第四十一条　违反本条例规定移动、占用、损毁地理界标和警示标志及保护水源宣传牌的，由水源地环境保护机构、水库管理机构或者市水务行政主管部门委托的单位责令停止违法行为，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_11efe21df3fe_41 := inBand 100000 1000000
theorem rule_11efe21df3fe_41 (fen : Nat) :
    check_11efe21df3fe_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_11efe21df3fe_41 99999, check_11efe21df3fe_41 100000, check_11efe21df3fe_41 1000000, check_11efe21df3fe_41 1000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第四十三条　市环境保护、水务等有关行政主管部门、水库管理机构、水源地环境保护机构和受委托的单位，未依法履行职责有下列情形之一的，由具有行政处分权的部门责令改正，对主管人员和其他直接责任人依法给予行政处分，造成损失的，依法承担赔偿责任：
（一）未依法履行职责，造成水体污染的；
（二）保护措施不当，造成水源枢纽工程损坏的；
（三）对水源保护区和准保护区、水源枢纽工程保护区巡查不到位，发生违反本条例规定行为未及时制止并依法查处的；
（四）对水源枢纽工程维修、养护不利，影响安全的；
（五）其他玩忽职守、滥用职权、徇私舞弊或者渎职、失职的行为。
任一情形 · 「市环境保护、水务等有关行政主管部门、水库管理机构、水源地环境保护机构和受委托的单位，未依法履行职责有下列情形之一的，由具有行政处分权的部门责令改正，对主管人员和其他直接责任人依法给予行政处分，造成损失的，依法承担赔偿责任：」
-/
def check_11efe21df3fe_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_11efe21df3fe_43 (x1 x2 x3 x4 x5 : Bool) :
    check_11efe21df3fe_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_11efe21df3fe_43, and_assoc]
example : (check_11efe21df3fe_43 false false false false false, check_11efe21df3fe_43 false false false false true, check_11efe21df3fe_43 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文
第三十九条　社会信用主体认为其社会信用信息的归集、采集、共享、公开、使用或者失信行为的认定、惩戒存在错误、侵犯其合法权益的，可以向市社会信用主管部门、公共信用信息提供单位等提出书面异议申请。
受理异议单位应当在五个工作日内按照相关规定对异议申请进行核查和处理，经核实有误的信息应当及时予以更正或者撤销，损害社会信用主体合法权益的，应当采取有效措施消除不良影响。对异议申请的处理结果和理由应当及时告知异议申请人。
工作日数余量 · 「五个工作日内」
-/
def check_94544702489d_39 := remaining .workday 5
theorem rule_94544702489d_39 (used : Nat) :
    (∃ r : Int, check_94544702489d_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_94544702489d_39 .workday 4, check_94544702489d_39 .workday 5, check_94544702489d_39 .workday 6, check_94544702489d_39 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文
第五条　地方性法规草案有下列情形之一的，可以举行听证会：
（一）设定行政许可事项的；
（二）设定对财产采取行政强制措施的；
（三）设定收费、补偿项目或者调整标准的；
（四）设定较大数额罚款的；
（五）需要进一步了解情况、广泛听取意见的。
任一情形 · 「地方性法规草案有下列情形之一的，可以举行听证会：」
-/
def check_38db80434386_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_38db80434386_5 (x1 x2 x3 x4 x5 : Bool) :
    check_38db80434386_5 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_38db80434386_5, and_assoc]
example : (check_38db80434386_5 false false false false false, check_38db80434386_5 false false false false true, check_38db80434386_5 true false false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文
第四十一条　规章草案有下列情形之一的，应当举行听证会：
（一）设定收费、补偿项目或者调整标准的；
（二）设定对财产采取行政强制措施的；
（三）设定较大数额罚款的；
（四）有关机关、组织或者公民对其有重大意见分歧的。
任一情形 · 「规章草案有下列情形之一的，应当举行听证会：」
-/
def check_38db80434386_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_38db80434386_41 (x1 x2 x3 x4 : Bool) :
    check_38db80434386_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_38db80434386_41, and_assoc]
example : (check_38db80434386_41 false false false false, check_38db80434386_41 false false false true, check_38db80434386_41 true false false false) =
    (false, true, true) := by decide

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文
第九条　任何组织和个人有权对违法建设进行投诉、举报。
区、县（市）人民政府应当建立健全违法建设投诉、举报受理制度，向社会公布举报电话、电子邮箱。
防控查处机关应当及时调查处理投诉、举报案件，并于七日内将处理情况反馈投诉、举报人，并为投诉、举报人保密。
日数余量 · 「七日内」
-/
def check_348b32b5451e_9 := remaining .day 7
theorem rule_348b32b5451e_9 (used : Nat) :
    (∃ r : Int, check_348b32b5451e_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_348b32b5451e_9 .day 6, check_348b32b5451e_9 .day 7, check_348b32b5451e_9 .day 8, check_348b32b5451e_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文
第十三条　防控查处机关发现违法建设或者接到报告、投诉、举报后，应当在二十四小时内到达现场调查取证，属于本机关职责范围的，应当在两个工作日内立案查处；不属于本机关职责范围的，应当立即将案件移送有权机关进行处理。
工作日数余量 · 「两个工作日内」
-/
def check_348b32b5451e_13 := remaining .workday 2
theorem rule_348b32b5451e_13 (used : Nat) :
    (∃ r : Int, check_348b32b5451e_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_348b32b5451e_13 .workday 1, check_348b32b5451e_13 .workday 2, check_348b32b5451e_13 .workday 3, check_348b32b5451e_13 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文
第二十六条　物业服务企业违反本条例规定，发现违法建设不予劝阻、制止或者劝阻、制止无效不报告的，由负责城市管理行政执法的部门处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_348b32b5451e_26 := inBand 200000 500000
theorem rule_348b32b5451e_26 (fen : Nat) :
    check_348b32b5451e_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_348b32b5451e_26 199999, check_348b32b5451e_26 200000, check_348b32b5451e_26 500000, check_348b32b5451e_26 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文
第九条　任何组织和个人都有保护遗址的义务，有权举报和制止破坏遗址的行为。
区文物、公安等部门应当公布举报、投诉电话，及时受理公众举报、投诉，并在十五日内将处理情况告知实名举报、投诉人。
日数余量 · 「十五日内」
-/
def check_0413cc6581f6_9 := remaining .day 15
theorem rule_0413cc6581f6_9 (used : Nat) :
    (∃ r : Int, check_0413cc6581f6_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0413cc6581f6_9 .day 14, check_0413cc6581f6_9 .day 15, check_0413cc6581f6_9 .day 16, check_0413cc6581f6_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文
第三十条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_0413cc6581f6_30 := reached 20210601
theorem rule_0413cc6581f6_30 (d : Nat) (h : check_0413cc6581f6_30 d) (later : Nat) (le : d ≤ later) :
    check_0413cc6581f6_30 later := reached_later h le
example : ¬ check_0413cc6581f6_30 20210531 ∧ check_0413cc6581f6_30 20210601 := by
  unfold check_0413cc6581f6_30 reached
  decide

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文
第二十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_f83d7fcb1036_28 := reached 20250501
theorem rule_f83d7fcb1036_28 (d : Nat) (h : check_f83d7fcb1036_28 d) (later : Nat) (le : d ≤ later) :
    check_f83d7fcb1036_28 later := reached_later h le
example : ¬ check_f83d7fcb1036_28 20250430 ∧ check_f83d7fcb1036_28 20250501 := by
  unfold check_f83d7fcb1036_28 reached
  decide

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文
第二十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_3f0691cf53a6_26 := reached 20250301
theorem rule_3f0691cf53a6_26 (d : Nat) (h : check_3f0691cf53a6_26 d) (later : Nat) (le : d ≤ later) :
    check_3f0691cf53a6_26 later := reached_later h le
example : ¬ check_3f0691cf53a6_26 20250228 ∧ check_3f0691cf53a6_26 20250301 := by
  unfold check_3f0691cf53a6_26 reached
  decide

end LocalLaw.Supplement
