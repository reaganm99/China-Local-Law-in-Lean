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

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文
第五十九条　市人民代表大会及其常务委员会通过的地方性法规，常务委员会法制工作机构应当在通过后十五日内报省人民代表大会常务委员会批准；报请批准的文本资料应当包括提出报请批准的议案，并附地方性法规的文本、说明以及论证情况、听证情况等有关资料。
日数余量 · 「十五日内」
-/
def check_3ff67212623f_59 := remaining .day 15
theorem rule_3ff67212623f_59 (used : Nat) :
    (∃ r : Int, check_3ff67212623f_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3ff67212623f_59 .day 14, check_3ff67212623f_59 .day 15, check_3ff67212623f_59 .day 16, check_3ff67212623f_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文
第三十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_3940ffaaecd4_35 := reached 20240101
theorem rule_3940ffaaecd4_35 (d : Nat) (h : check_3940ffaaecd4_35 d) (later : Nat) (le : d ≤ later) :
    check_3940ffaaecd4_35 later := reached_later h le
example : ¬ check_3940ffaaecd4_35 20231231 ∧ check_3940ffaaecd4_35 20240101 := by
  unfold check_3940ffaaecd4_35 reached
  decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文
第十三条　申报市级传统村落，由所在地乡（镇）人民政府提出申请，经县级人民政府审核同意后，由县级人民政府住房城乡建设主管部门向市人民政府住房城乡建设主管部门提出申请。市人民政府住房城乡建设主管部门自收到申请之日起三十日内，应当组织专家评审委员会进行评审，评审通过且依法公示无异议后，报市人民政府批准公布。
对符合本条例第十一条规定条件的村落，乡（镇）人民政府未申报的，县级人民政府住房城乡建设主管部门可以提出申报建议；乡（镇）人民政府自收到申报建议之日起一年内无正当理由仍不申报的，县级人民政府住房城乡建设主管部门可以直接按照本条第一款的规定报送审批。
已批准的市级传统村落按照国家、省规定的程序与条件，优先推荐申报国家级、省级传统村落。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_d2db3588535e_13 := remaining .day 30
theorem rule_d2db3588535e_13 (used : Nat) :
    (∃ r : Int, check_d2db3588535e_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d2db3588535e_13 .day 29, check_d2db3588535e_13 .day 30, check_d2db3588535e_13 .day 31, check_d2db3588535e_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文
第十五条　有下列情形之一的，乡（镇）人民政府应当主动提出申请，退出市级传统村落保护名录：
（一）因不可抗力导致传统村落严重损毁且无法恢复原状，失去保护价值的；
（二）因保护不力造成传统村落破坏严重，失去保护价值的。
市人民政府住房城乡建设主管部门自收到申请之日起三十日内应当组织专家评审委员会进行评审，经评审认为已不具备传统村落保护价值的，报原批准机关批准退出传统村落保护名录。
若存在应当退出的情形，乡（镇）人民政府未主动申请退出传统村落保护名录，市人民政府住房城乡建设主管部门可以直接组织专家评审委员会进行评审，经评审认为无法采取补救措施恢复原状且失去保护价值的，报原批准机关批准取消传统村落名录认定。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_d2db3588535e_15 := remaining .day 30
theorem rule_d2db3588535e_15 (used : Nat) :
    (∃ r : Int, check_d2db3588535e_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d2db3588535e_15 .day 29, check_d2db3588535e_15 .day 30, check_d2db3588535e_15 .day 31, check_d2db3588535e_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文
第二十一条　经依法批准的传统村落保护与利用规划，不得擅自修改。有下列情形之一，确需修改的，应当按照原审批程序报送审批：
（一）因保护规划所依据的法律法规变化或者上位规划调整，影响原规划实施的；
（二）因自然灾害或者其他不可抗力等情形，确需修改的；
（三）因国家、省、市重大工程建设，确需修改的；
（四）法律、法规规定其他确需修改的。
任一情形 · 「有下列情形之一，确需修改的，应当按照原审批程序报送审批：」
-/
def check_d2db3588535e_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d2db3588535e_21 (x1 x2 x3 x4 : Bool) :
    check_d2db3588535e_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d2db3588535e_21, and_assoc]
example : (check_d2db3588535e_21 false false false false, check_d2db3588535e_21 false false false true, check_d2db3588535e_21 true false false false) =
    (false, true, true) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文
第三十八条　违反本条例规定，有下列行为之一的，由市或者县级人民政府住房城乡建设、文化（文物）、自然资源规划等主管部门或者乡（镇）人民政府依照有关法律、法规的规定追究法律责任：
（一）擅自在传统村落规划范围内新建、改建、扩建、翻建、移建、拆除建（构）筑物的；
（二）擅自在传统村落规划范围内设置标识、大型广告的；
（三）擅自改变传统村落规划范围内建（构）筑物、标识、广告的形式、位置、体量、风格、色调，破坏传统村落景观环境的；
（四）在核心保护区新建、扩建与传统村落保护无关建（构）筑物的；
（五）阻扰维护和修缮传统村落建（构）筑物的；
（六）擅自设置、移动、涂改或者损毁保护标志的；
（七）其他破坏传统村落的行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由市或者县级人民政府住房城乡建设、文化（文物）、自然资源规划等主管部门或者乡（镇）人民政府依照有关法律、法规的规定追究法律责任：」
-/
def check_d2db3588535e_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d2db3588535e_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d2db3588535e_38 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d2db3588535e_38, and_assoc]
example : (check_d2db3588535e_38 false false false false false false false, check_d2db3588535e_38 false false false false false false true, check_d2db3588535e_38 true false false false false false false) =
    (false, true, true) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文
第三十九条　市、县级人民政府有关部门、乡（镇）人民政府及其工作人员违反本条例规定，有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）县级人民政府住房城乡建设主管部门提出申报建议一年后，无正当理由仍不按照规定申报传统村落的；
（二）未按照规定组织编制、修改、公布传统村落保护与利用规划的；
（三）未组织编制传统村落内传统建筑抢救修缮实施方案的；
（四）未落实传统村落保护经费的；
（五）因保护不力造成传统村落格局严重破坏、传统建筑坍塌、损毁的或者保护不力导致从传统村落名录中除名的；
（六）未按照规定落实传统村落消防安全责任的。
任一情形 · 「市、县级人民政府有关部门、乡（镇）人民政府及其工作人员违反本条例规定，有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d2db3588535e_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d2db3588535e_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d2db3588535e_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d2db3588535e_39, and_assoc]
example : (check_d2db3588535e_39 false false false false false false, check_d2db3588535e_39 false false false false false true, check_d2db3588535e_39 true false false false false false) =
    (false, true, true) := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文
第三十一条　违反本条例第二十一条第八项规定，市场开办者未按要求劝阻制止占用公共区域经营、违规停放车辆等影响农贸市场内通道畅通行为的，由市场监督管理部门责令限期改正；逾期不改正且造成严重后果的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f239a5ad7142_31 := inBand 50000 200000
theorem rule_f239a5ad7142_31 (fen : Nat) :
    check_f239a5ad7142_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f239a5ad7142_31 49999, check_f239a5ad7142_31 50000, check_f239a5ad7142_31 200000, check_f239a5ad7142_31 200001) =
    (false, true, true, false) := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文
第三十六条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_f239a5ad7142_36 := reached 20230901
theorem rule_f239a5ad7142_36 (d : Nat) (h : check_f239a5ad7142_36 d) (later : Nat) (le : d ≤ later) :
    check_f239a5ad7142_36 later := reached_later h le
example : ¬ check_f239a5ad7142_36 20230831 ∧ check_f239a5ad7142_36 20230901 := by
  unfold check_f239a5ad7142_36 reached
  decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第十八条　禁止在道路临时停车泊位内实施下列行为：
（一）擅自设置、拆除、损坏停车泊位和停车标志、标线等停车设施；
（二）擅自设置充电设施和地桩、地锁等障碍物；
（三）其他非法占用、损坏或者改造道路临时停车泊位，影响其正常使用的行为。
禁止行为 · 「禁止在道路临时停车泊位内实施下列行为：」
-/
def check_845971afebf1_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_845971afebf1_18 (x1 x2 x3 : Bool) :
    check_845971afebf1_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_845971afebf1_18, and_assoc]
example : (check_845971afebf1_18 false false false, check_845971afebf1_18 false false true, check_845971afebf1_18 true false false) =
    (false, true, true) := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第三十七条　违反本条例第二十条规定的，由停车场主管部门责令限期改正；逾期未改正，情节较轻的，处五千元以上二万元以下罚款，情节较重的，处二万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_845971afebf1_37 := inBand 500000 2000000
theorem rule_845971afebf1_37 (fen : Nat) :
    check_845971afebf1_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_845971afebf1_37 499999, check_845971afebf1_37 500000, check_845971afebf1_37 2000000, check_845971afebf1_37 2000001) =
    (false, true, true, false) := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第三十八条　停车场经营者有下列情形之一的，由停车场主管部门按照下列规定处罚：
（一）违反本条例第二十七条第一项规定的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款；
（二）违反本条例第二十七条第五项规定的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款；
（三）违反本条例第二十七条第六项规定的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
任一情形 · 「停车场经营者有下列情形之一的，由停车场主管部门按照下列规定处罚：」
-/
def check_845971afebf1_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_845971afebf1_38 (x1 x2 x3 : Bool) :
    check_845971afebf1_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_845971afebf1_38, and_assoc]
example : (check_845971afebf1_38 false false false, check_845971afebf1_38 false false true, check_845971afebf1_38 true false false) =
    (false, true, true) := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第四十条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_845971afebf1_40 := reached 20241201
theorem rule_845971afebf1_40 (d : Nat) (h : check_845971afebf1_40 d) (later : Nat) (le : d ≤ later) :
    check_845971afebf1_40 later := reached_later h le
example : ¬ check_845971afebf1_40 20241130 ∧ check_845971afebf1_40 20241201 := by
  unfold check_845971afebf1_40 reached
  decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第二十九条　市、县级人民政府交通运输主管部门、道路运输管理机构应当建立举报投诉处理制度，公开举报投诉电话，及时核实举报投诉事项，并于接到举报投诉之日起十五日内作出答复。
日数余量 · 「十五日内」
-/
def check_a1349aab887a_29 := remaining .day 15
theorem rule_a1349aab887a_29 (used : Nat) :
    (∃ r : Int, check_a1349aab887a_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a1349aab887a_29 .day 14, check_a1349aab887a_29 .day 15, check_a1349aab887a_29 .day 16, check_a1349aab887a_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第四十条　运营企业违反本条例，有下列行为之一的，由市或者县级道路运输管理机构责令改正，可以并处两百元以上一千元以下的罚款：
（一）未持证上岗或者未文明、安全行车的；
（二）未按照规定报清线路名称、车辆开往方向和停靠站点的。
任一情形 · 「运营企业违反本条例，有下列行为之一的，由市或者县级道路运输管理机构责令改正，可以并处两百元以上一千元以下的罚款：」
-/
def check_a1349aab887a_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a1349aab887a_40 (x1 x2 : Bool) :
    check_a1349aab887a_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a1349aab887a_40]
example : (check_a1349aab887a_40 false false, check_a1349aab887a_40 false true, check_a1349aab887a_40 true false) =
    (false, true, true) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第四十一条　违反本条例规定，擅自拆除、迁移、占用、毁损城市公共汽车客运设施的，由市或者县级道路运输管理机构责令改正，对损坏的设施依法赔偿，并对个人处两百元以上一千元以下的罚款，对单位处两千元以上五千元以下的罚款。
罚款区间 · 「两百元以上一千元以下的罚款」
-/
def check_a1349aab887a_41 := inBand 20000 100000
theorem rule_a1349aab887a_41 (fen : Nat) :
    check_a1349aab887a_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a1349aab887a_41 19999, check_a1349aab887a_41 20000, check_a1349aab887a_41 100000, check_a1349aab887a_41 100001) =
    (false, true, true, false) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第四十二条　运营企业违反本条例规定，有下列行为之一的，由市或者县级道路运输管理机构责令改正，并处一千元以上三千元以下的罚款：
（一）擅自暂停或者终止运营的；
（二）未配备符合要求的相关服务设施和运营标识的；
（三）未按照核准的线路、站点、时间、票价和车型运营的；
（四）未按照信息管理要求，及时提供信息和数据的；
（五）未对从业人员进行职业素质培训的。
任一情形 · 「运营企业违反本条例规定，有下列行为之一的，由市或者县级道路运输管理机构责令改正，并处一千元以上三千元以下的罚款：」
-/
def check_a1349aab887a_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a1349aab887a_42 (x1 x2 x3 x4 x5 : Bool) :
    check_a1349aab887a_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a1349aab887a_42, and_assoc]
example : (check_a1349aab887a_42 false false false false false, check_a1349aab887a_42 false false false false true, check_a1349aab887a_42 true false false false false) =
    (false, true, true) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第四十三条　运营企业违反本条例规定，有下列行为之一的，由市或者县级道路运输管理机构责令改正，并处二千元以上五千元以下的罚款：
（一）投入运营的城市公共汽车不符合规定要求的；
（二）聘用不符合本条例规定的人员从事城市公共汽车客运服务的；
（三）未按照市、县级道路运输管理机构的统一调度，及时组织车辆、人员进行疏运的；
（四）城市公共汽车驾驶员、乘务员在运营中滞站、甩站、拒载、甩客、强行揽客的。
任一情形 · 「运营企业违反本条例规定，有下列行为之一的，由市或者县级道路运输管理机构责令改正，并处二千元以上五千元以下的罚款：」
-/
def check_a1349aab887a_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a1349aab887a_43 (x1 x2 x3 x4 : Bool) :
    check_a1349aab887a_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a1349aab887a_43, and_assoc]
example : (check_a1349aab887a_43 false false false false, check_a1349aab887a_43 false false false true, check_a1349aab887a_43 true false false false) =
    (false, true, true) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第四十五条　运营企业违反本条例规定，未按照规定将智能化信息管理系统与行业信息管理系统互联互通的，由市或者县级道路运输管理机构责令改正，并处五千元以上一万元以下的罚款；情节严重的，由市或者县级人民政府收回城市公共汽车客运线路运营权。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_a1349aab887a_45 := inBand 500000 1000000
theorem rule_a1349aab887a_45 (fen : Nat) :
    check_a1349aab887a_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a1349aab887a_45 499999, check_a1349aab887a_45 500000, check_a1349aab887a_45 1000000, check_a1349aab887a_45 1000001) =
    (false, true, true, false) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第四十六条　运营企业违反本条例规定，转让、出租或者变相转让、出租城市公共汽车客运线路运营权的，由市或者县级道路运输管理机构责令改正，并处一万元以上两万元以下的罚款；情节严重的，由市或者县级人民政府收回城市公共汽车客运线路运营权。
罚款区间 · 「一万元以上两万元以下的罚款」
-/
def check_a1349aab887a_46 := inBand 1000000 2000000
theorem rule_a1349aab887a_46 (fen : Nat) :
    check_a1349aab887a_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_a1349aab887a_46 999999, check_a1349aab887a_46 1000000, check_a1349aab887a_46 2000000, check_a1349aab887a_46 2000001) =
    (false, true, true, false) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第四十九条　本条例自2017年 11月1日起施行。
施行日 · 「本条例自2017年11月1日起施行。」
-/
def check_a1349aab887a_49 := reached 20171101
theorem rule_a1349aab887a_49 (d : Nat) (h : check_a1349aab887a_49 d) (later : Nat) (le : d ≤ later) :
    check_a1349aab887a_49 later := reached_later h le
example : ¬ check_a1349aab887a_49 20171031 ∧ check_a1349aab887a_49 20171101 := by
  unfold check_a1349aab887a_49 reached
  decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第二十九条　设置户外广告应当符合城市容貌标准和户外广告设置技术规范。有下列情形之一的，禁止设置户外广告：
（一）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（二）妨碍生产或者人民生活，损害市容市貌的；
（三）在国家机关、文物保护单位、风景名胜区等的建筑控制地带或者市、县级人民政府禁止设置户外广告的区域设置的；
（四）法律、法规以及规划禁止设置户外广告的其他情形。
任一情形 · 「有下列情形之一的，禁止设置户外广告：」
-/
def check_efa1d446a626_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_efa1d446a626_29 (x1 x2 x3 x4 : Bool) :
    check_efa1d446a626_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_efa1d446a626_29, and_assoc]
example : (check_efa1d446a626_29 false false false false, check_efa1d446a626_29 false false false true, check_efa1d446a626_29 true false false false) =
    (false, true, true) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十一条　有下列情形之一的，由市容环境卫生主管部门责令改正或者限期清除；拒不改正或者清除的，可处五十元以上二百元以下罚款：
（一）违反本条例第十四条规定，不符合城市容貌标准的；
（二）违反本条例第十五条第一款规定，附属设施设置不规范的；
（三）违反本条例第十五条第二款规定，空调外机的冷却水未引入室内或者下水道，随意排放的；
（四）违反本条例第三十三条第二款规定，刻画、涂写或者擅自张贴、悬挂宣传品的；
（五）违反本条例第四十二条第一款规定，在非指定场所抛撒、焚烧祭祀用品的；
（六）违反本条例第四十三条规定，饲养宠物影响环境卫生和周围居民正常生活的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_efa1d446a626_51 := inBand 5000 20000
theorem rule_efa1d446a626_51 (fen : Nat) :
    check_efa1d446a626_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_efa1d446a626_51 4999, check_efa1d446a626_51 5000, check_efa1d446a626_51 20000, check_efa1d446a626_51 20001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十二条　违反本条例第十七条第二款、第三款规定，擅自挖掘城市道路的，由市容环境卫生主管部门责令限期改正，可处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_efa1d446a626_52 := inBand 200000 2000000
theorem rule_efa1d446a626_52 (fen : Nat) :
    check_efa1d446a626_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_efa1d446a626_52 199999, check_efa1d446a626_52 200000, check_efa1d446a626_52 2000000, check_efa1d446a626_52 2000001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十三条　违反本条例第十九条规定，擅自搭建设施、摆摊设点、堆放物料、兜售物品、生产加工、营销宣传、摆酒设宴等影响市容和环境卫生或者占用城市道路开展棋牌等娱乐活动的，由市容环境卫生主管部门责令改正或者清除；拒不改正或者清除，情节严重或者造成严重后果的，处个人五十元以上二百元以下罚款，单位五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_efa1d446a626_53 := inBand 5000 20000
theorem rule_efa1d446a626_53 (fen : Nat) :
    check_efa1d446a626_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_efa1d446a626_53 4999, check_efa1d446a626_53 5000, check_efa1d446a626_53 20000, check_efa1d446a626_53 20001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十四条　违反本条例第二十二条规定，临街和广场周边的经营者超出门窗、外墙摆卖物品，进行其他经营活动或者向街面、广场倾倒排放污水的，由市容环境卫生主管部门责令改正或者清除；拒不改正或者清除，情节严重或者造成严重后果的，处个人五十元以上二百元以下罚款，单位五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_efa1d446a626_54 := inBand 5000 20000
theorem rule_efa1d446a626_54 (fen : Nat) :
    check_efa1d446a626_54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_efa1d446a626_54 4999, check_efa1d446a626_54 5000, check_efa1d446a626_54 20000, check_efa1d446a626_54 20001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十五条　违反本条例第二十五条规定，擅自设置隔离设施、接坡的，由市容环境卫生主管部门责令限期改正，可处一千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_efa1d446a626_55 := inBand 100000 2000000
theorem rule_efa1d446a626_55 (fen : Nat) :
    check_efa1d446a626_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_efa1d446a626_55 99999, check_efa1d446a626_55 100000, check_efa1d446a626_55 2000000, check_efa1d446a626_55 2000001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十六条　违反本条例第二十九条规定，设置户外广告不符合城市容貌标准或者户外广告设置技术规范的，由市容环境卫生主管部门责令限期改造或者拆除，逾期未改造或者拆除的，可处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_efa1d446a626_56 := inBand 100000 1000000
theorem rule_efa1d446a626_56 (fen : Nat) :
    check_efa1d446a626_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_efa1d446a626_56 99999, check_efa1d446a626_56 100000, check_efa1d446a626_56 1000000, check_efa1d446a626_56 1000001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十七条　违反本条例第三十条规定，擅自设置大型户外广告，影响市容的，由市容环境卫生主管部门责令其停止违法行为，限期拆除，可处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_efa1d446a626_57 := inBand 100000 1000000
theorem rule_efa1d446a626_57 (fen : Nat) :
    check_efa1d446a626_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_efa1d446a626_57 99999, check_efa1d446a626_57 100000, check_efa1d446a626_57 1000000, check_efa1d446a626_57 1000001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十八条　违反本条例第三十一条规定，未保持广告及其设施外形美观、安全牢固和亮化设施功能完备或者户外广告外型污损、图文残缺、灯光显示不完整等影响市容未及时修复、更换的，由市容环境卫生主管部门责令限期改正，逾期未改正的，可处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_efa1d446a626_58 := inBand 20000 200000
theorem rule_efa1d446a626_58 (fen : Nat) :
    check_efa1d446a626_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_efa1d446a626_58 19999, check_efa1d446a626_58 20000, check_efa1d446a626_58 200000, check_efa1d446a626_58 200001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第五十九条　违反本条例第三十二条规定，设置招牌不符合城市容貌标准或者相关技术规范的，由市容环境卫生主管部门责令限期改正，逾期未改正的，可处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_efa1d446a626_59 := inBand 20000 100000
theorem rule_efa1d446a626_59 (fen : Nat) :
    check_efa1d446a626_59 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_efa1d446a626_59 19999, check_efa1d446a626_59 20000, check_efa1d446a626_59 100000, check_efa1d446a626_59 100001) =
    (false, true, true, false) := by decide

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文
第三十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_18b744163704_38 := reached 20200901
theorem rule_18b744163704_38 (d : Nat) (h : check_18b744163704_38 d) (later : Nat) (le : d ≤ later) :
    check_18b744163704_38 later := reached_later h le
example : ¬ check_18b744163704_38 20200831 ∧ check_18b744163704_38 20200901 := by
  unfold check_18b744163704_38 reached
  decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文
第十四条　业主大会可以采用现场集体讨论、书面征求意见或者依托电子信息技术等方式召开。
表决事项在提交业主共同决定前，应当将拟表决时间、表决方式、表决内容等在物业服务区域显著位置和通过互联网方式公示，公示期不得少于十五日，同时应当告知街道办事处（乡镇人民政府）。
表决应当采用记名投票方式进行。业主签收书面表决票或者在投票表决期间登录电子投票表决系统的，视为参与表决。业主参与表决，应当作出同意、不同意、弃权的意思表示，未作出明确意思表示的视为弃权。
业主的表决情况及统计结果应当在三日内由业主委员会在物业服务区域显著位置公告，并通过互联网方式告知业主，公告期不少于三十日。
日数余量 · 「三日内」
-/
def check_098003c0081d_14 := remaining .day 3
theorem rule_098003c0081d_14 (used : Nat) :
    (∃ r : Int, check_098003c0081d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_098003c0081d_14 .day 2, check_098003c0081d_14 .day 3, check_098003c0081d_14 .day 4, check_098003c0081d_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文
第三十四条　利用共有部分产生的收入，在扣除合理成本后，收益属于全体业主所有，纳入业主共有资金账户管理。业主共有资金包括：
（一）利用业主共有部分从事经营活动产生的收益；
（二）因业主的共有部分被侵占、损害所得的赔偿费用；
（三）共有部分被依法占用、征收、征用的补偿费用；
（四）共有收益的孳息；
（五）其他依法属于业主共有的收益。
业主大会成立前，前期物业服务人应当设立业主共有资金专门账户。业主大会设立业主共有资金账户后十五日内，前期物业服务人应当将业主共有资金转入业主大会设立的业主共有资金账户。业主共有资金不得存入私人账户。
日数余量 · 「十五日内」
-/
def check_098003c0081d_34 := remaining .day 15
theorem rule_098003c0081d_34 (used : Nat) :
    (∃ r : Int, check_098003c0081d_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_098003c0081d_34 .day 14, check_098003c0081d_34 .day 15, check_098003c0081d_34 .day 16, check_098003c0081d_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文
第三十九条　业主委员会成员未履行本条例规定相关职责的，由物业所在地街道办事处（乡镇人民政府）责令限期履行；逾期未履行的，予以通报。
业主委员会成员有违反本条例第二十二条规定行为之一的，由物业所在地的县级人民政府住房城乡建设主管部门给予警告，可处五千元以上二万元以下罚款，有违法所得的，没收违法所得。给业主造成损害的，应当承担相应的赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_098003c0081d_39 := inBand 500000 2000000
theorem rule_098003c0081d_39 (fen : Nat) :
    check_098003c0081d_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_098003c0081d_39 499999, check_098003c0081d_39 500000, check_098003c0081d_39 2000000, check_098003c0081d_39 2000001) =
    (false, true, true, false) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文
第四十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_098003c0081d_42 := reached 20250101
theorem rule_098003c0081d_42 (d : Nat) (h : check_098003c0081d_42 d) (later : Nat) (le : d ≤ later) :
    check_098003c0081d_42 later := reached_later h le
example : ¬ check_098003c0081d_42 20241231 ∧ check_098003c0081d_42 20250101 := by
  unfold check_098003c0081d_42 reached
  decide

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文
第十九条　在进行建设工程或者生产作业中，任何单位或者个人发现红色文化遗存，应当立即停止建设或者生产，保护现场，并及时报告当地县级人民政府文化体育和旅游部门。
县级人民政府文化体育和旅游部门接到报告后，应当在二十四小时内赶赴现场，并在七日内提出处理意见。县级人民政府文化体育和旅游部门可以报请县级人民政府通知公安机关保护现场；发现重要文物的，应当依法上报。
日数余量 · 「七日内」
-/
def check_79bd50ab3973_19 := remaining .day 7
theorem rule_79bd50ab3973_19 (used : Nat) :
    (∃ r : Int, check_79bd50ab3973_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_79bd50ab3973_19 .day 6, check_79bd50ab3973_19 .day 7, check_79bd50ab3973_19 .day 8, check_79bd50ab3973_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文
第三十二条　违反本条例规定，在不可移动红色文化遗存保护范围内建坟、建窑的，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_79bd50ab3973_32 := inBand 100000 1000000
theorem rule_79bd50ab3973_32 (fen : Nat) :
    check_79bd50ab3973_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_79bd50ab3973_32 99999, check_79bd50ab3973_32 100000, check_79bd50ab3973_32 1000000, check_79bd50ab3973_32 1000001) =
    (false, true, true, false) := by decide

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文
第三十五条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_79bd50ab3973_35 := reached 20211101
theorem rule_79bd50ab3973_35 (d : Nat) (h : check_79bd50ab3973_35 d) (later : Nat) (le : d ≤ later) :
    check_79bd50ab3973_35 later := reached_later h le
example : ¬ check_79bd50ab3973_35 20211031 ∧ check_79bd50ab3973_35 20211101 := by
  unfold check_79bd50ab3973_35 reached
  decide

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文
第十条　周边保护区内禁止下列行为：
（一）擅自围（开）垦、烧荒、填埋莲花湖湿地；
（二）投放有毒有害物质、倾倒固体废弃物、擅自排放污水；
（三）使用剧毒、高残留农药；
（四）法律、法规禁止的其他行为。
禁止行为 · 「周边保护区内禁止下列行为：」
-/
def check_720f7a871de1_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_720f7a871de1_10 (x1 x2 x3 x4 : Bool) :
    check_720f7a871de1_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_720f7a871de1_10, and_assoc]
example : (check_720f7a871de1_10 false false false false, check_720f7a871de1_10 false false false true, check_720f7a871de1_10 true false false false) =
    (false, true, true) := by decide

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文
第十一条　核心保护区内禁止下列行为：
（一）擅自修建建（构）筑物、搭建临时设施、安装铺设管（杆）线等；
（二）修建坟墓；
（三）擅自网鱼、捕捞其他水生生物；
（四）清洗车辆或者在水体清洗储存过油类、有毒有害物质的容器以及医疗、生活器具；
（五）使用除作业、管理、执法、救援船舶以外的燃油机动船舶；
（六）燃放烟花爆竹、野炊、制作烟熏制品、焚烧祭祀用品等野外用火；
（七）本条例第十条第一、二、三项禁止的行为和法律、法规禁止的其他行为。
禁止行为 · 「核心保护区内禁止下列行为：」
-/
def check_720f7a871de1_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_720f7a871de1_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_720f7a871de1_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_720f7a871de1_11, and_assoc]
example : (check_720f7a871de1_11 false false false false false false false, check_720f7a871de1_11 false false false false false false true, check_720f7a871de1_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文
第二十八条　违反本条例第十一条第五项规定，使用燃油机动船舶的，责令停止违法行为，限期移除，有违法所得的，没收违法所得，并视其情节轻重处两千元以上一万元以下的罚款。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def check_720f7a871de1_28 := inBand 200000 1000000
theorem rule_720f7a871de1_28 (fen : Nat) :
    check_720f7a871de1_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_720f7a871de1_28 199999, check_720f7a871de1_28 200000, check_720f7a871de1_28 1000000, check_720f7a871de1_28 1000001) =
    (false, true, true, false) := by decide

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文
第三十条　违反本条例第二十条规定，擅自移动或者损毁莲花湖湿地核心保护区或者周边保护区界桩的，责令停止违法行为，限期恢复原状，并视其情节轻重处一百元以上五千元以下的罚款。
罚款区间 · 「一百元以上五千元以下的罚款」
-/
def check_720f7a871de1_30 := inBand 10000 500000
theorem rule_720f7a871de1_30 (fen : Nat) :
    check_720f7a871de1_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (check_720f7a871de1_30 9999, check_720f7a871de1_30 10000, check_720f7a871de1_30 500000, check_720f7a871de1_30 500001) =
    (false, true, true, false) := by decide

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文
第三十一条　违反本条例第二十四条规定，擅自搭建经营设施、摆摊设点的，责令停止违法行为，限期拆除或者清理，恢复原状，有违法所得的，没收违法所得，情节严重或者造成严重后果的，并处个人五十元以上两百元以下的罚款，单位五百元以上二千元以下的罚款。
罚款区间 · 「五十元以上两百元以下的罚款」
-/
def check_720f7a871de1_31 := inBand 5000 20000
theorem rule_720f7a871de1_31 (fen : Nat) :
    check_720f7a871de1_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_720f7a871de1_31 4999, check_720f7a871de1_31 5000, check_720f7a871de1_31 20000, check_720f7a871de1_31 20001) =
    (false, true, true, false) := by decide

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文
第十五条　市、县（市、区）人民政府自然资源规划、住房城乡建设、市场监督管理、生态环境、应急管理、市直园区管委会等部门（单位）在日常工作中发现违法建设，应当及时劝阻，并自发现违法建设之日起三个工作日内将有关情况书面告知查处机关。
工作日数余量 · 「自发现违法建设之日起三个工作日内」
-/
def check_6ac9d1651f08_15 := remaining .workday 3
theorem rule_6ac9d1651f08_15 (used : Nat) :
    (∃ r : Int, check_6ac9d1651f08_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_6ac9d1651f08_15 .workday 2, check_6ac9d1651f08_15 .workday 3, check_6ac9d1651f08_15 .workday 4, check_6ac9d1651f08_15 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文
第十九条　违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：
（一）取得建设工程规划许可证，但未按规划许可证的规定进行建设，在限期内采取局部拆除等整改措施，能够符合规划许可证要求的；
（二）未取得建设工程规划许可证即开工建设，但已取得自然资源规划部门的建设工程设计方案审核决定，且建设内容符合或者采取局部拆除等整改措施后能够符合审核决定要求的；
前款规定以外的违法建设，均属于无法采取改正措施消除对规划实施影响的情形。
任一情形 · 「违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：」
-/
def check_6ac9d1651f08_19 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6ac9d1651f08_19 (x1 x2 : Bool) :
    check_6ac9d1651f08_19 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6ac9d1651f08_19]
example : (check_6ac9d1651f08_19 false false, check_6ac9d1651f08_19 false true, check_6ac9d1651f08_19 true false) =
    (false, true, true) := by decide

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文
第三十五条　违反本条例第十二条规定，承接违法建设施工工程的，由查处机关责令改正；拒不改正的，没收违法所得，对单位处二万元以上十万元以下的罚款，对个人处二千元以上一万元以下的罚款。向违法建设提供水、电、气等接驳服务的，由查处机关责令改正，可以处一千元以上五千元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_6ac9d1651f08_35 := inBand 2000000 10000000
theorem rule_6ac9d1651f08_35 (fen : Nat) :
    check_6ac9d1651f08_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_6ac9d1651f08_35 1999999, check_6ac9d1651f08_35 2000000, check_6ac9d1651f08_35 10000000, check_6ac9d1651f08_35 10000001) =
    (false, true, true, false) := by decide

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文
第三十六条　违反本条例第十三条第一款规定，物业服务人发现违法建设不按照规定报告的，由查处机关责令改正，处二千元以上一万元以下的罚款。
违反本条例第十三条第二款规定，物业服务人不制止违法建设施工人员、施工设备和原料材料进入物业服务区域的，由查处机关责令改正，处一万元以上三万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6ac9d1651f08_36 := inBand 200000 1000000
theorem rule_6ac9d1651f08_36 (fen : Nat) :
    check_6ac9d1651f08_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6ac9d1651f08_36 199999, check_6ac9d1651f08_36 200000, check_6ac9d1651f08_36 1000000, check_6ac9d1651f08_36 1000001) =
    (false, true, true, false) := by decide

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文
第三十八条　违反本条例第二十二条规定，未经查处机关同意进入经依法查处的违法建设施工的，由查处机关责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_6ac9d1651f08_38 := inBand 500000 3000000
theorem rule_6ac9d1651f08_38 (fen : Nat) :
    check_6ac9d1651f08_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6ac9d1651f08_38 499999, check_6ac9d1651f08_38 500000, check_6ac9d1651f08_38 3000000, check_6ac9d1651f08_38 3000001) =
    (false, true, true, false) := by decide

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文
第三十条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_545de03d9714_30 := reached 20251201
theorem rule_545de03d9714_30 (d : Nat) (h : check_545de03d9714_30 d) (later : Nat) (le : d ≤ later) :
    check_545de03d9714_30 later := reached_later h le
example : ¬ check_545de03d9714_30 20251130 ∧ check_545de03d9714_30 20251201 := by
  unfold check_545de03d9714_30 reached
  decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第三十七条　违反本条例第十六条第四款规定的，由所在地生态环境主管部门责令停止违法行为，恢复原状；情节严重的，对个人处二千元以上五千元以下的罚款，对单位处五千元以上二万元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_2e4ec1da35e5_37 := inBand 200000 500000
theorem rule_2e4ec1da35e5_37 (fen : Nat) :
    check_2e4ec1da35e5_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_2e4ec1da35e5_37 199999, check_2e4ec1da35e5_37 200000, check_2e4ec1da35e5_37 500000, check_2e4ec1da35e5_37 500001) =
    (false, true, true, false) := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第三十八条　违反本条例第十九条第八项规定的，由所在地生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十九条第十项规定的，由所在地生态环境主管部门会同有关部门责令停止违法行为，依法没收违法所得并处三万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_2e4ec1da35e5_38 := inBand 10000000 50000000
theorem rule_2e4ec1da35e5_38 (fen : Nat) :
    check_2e4ec1da35e5_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2e4ec1da35e5_38 9999999, check_2e4ec1da35e5_38 10000000, check_2e4ec1da35e5_38 50000000, check_2e4ec1da35e5_38 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
