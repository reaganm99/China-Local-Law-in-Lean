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

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文
第二十一条　市人民政府住房城乡建设主管部门应当会同有关部门，对传统村落保护和利用状况进行定期检查和跟踪监测，有下列情形之一的，应当向传统村落所在地县（市、区）人民政府发出警示通报：
（一）保护范围内传统建筑遭到严重破坏，造成村落保护价值比申报时大幅下降的；
（二）传统格局或者整体风貌与申报时相比出现较大程度破坏，但仍具备一定保护价值的；
（三）重要历史环境要素与申报时相比破坏严重，对村落保护造成重大影响的；
（四）传统文化或者非物质文化遗产几近消失，对文化传承造成严重影响的；
（五）空心化极其严重，对村落活态传承造成严重影响的；
（六）列入传统村落名录后，自公布之日起一年以上未启动保护工作的；
（七）列入传统村落名录后，自公布之日起两年内未编制完成传统村落保护发展规划的；
（八）未按照督查要求进行整改的。
任一情形 · 「市人民政府住房城乡建设主管部门应当会同有关部门，对传统村落保护和利用状况进行定期检查和跟踪监测，有下列情形之一的，应当向传统村落所在地县（市、区）人民政府发出警示通报：」
-/
def check_67f62a34b363_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_67f62a34b363_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_67f62a34b363_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_67f62a34b363_21, and_assoc]
example : (check_67f62a34b363_21 false false false false false false false false, check_67f62a34b363_21 false false false false false false false true, check_67f62a34b363_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文
第二十四条　违反本条例第十条第一款规定，在传统村落核心保护范围内设置标识、户外广告等不符合传统村落保护发展规划要求的，并与传统村落整体风貌不相协调的，由县（市、区）人民政府城市管理综合执法主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上三万元以下罚款，对个人并处五百元以上两千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_67f62a34b363_24 := inBand 1000000 3000000
theorem rule_67f62a34b363_24 (fen : Nat) :
    check_67f62a34b363_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_67f62a34b363_24 999999, check_67f62a34b363_24 1000000, check_67f62a34b363_24 3000000, check_67f62a34b363_24 3000001) =
    (false, true, true, false) := by decide

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文
第二十五条　违反本条例第十四条第四款规定，擅自拆除、迁移列入保护名录的传统风貌建筑的，由县（市、区）人民政府住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上二十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_67f62a34b363_25 := inBand 5000000 20000000
theorem rule_67f62a34b363_25 (fen : Nat) :
    check_67f62a34b363_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_67f62a34b363_25 4999999, check_67f62a34b363_25 5000000, check_67f62a34b363_25 20000000, check_67f62a34b363_25 20000001) =
    (false, true, true, false) := by decide

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文
第二十七条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_67f62a34b363_27 := reached 20250701
theorem rule_67f62a34b363_27 (d : Nat) (h : check_67f62a34b363_27 d) (later : Nat) (le : d ≤ later) :
    check_67f62a34b363_27 later := reached_later h le
example : ¬ check_67f62a34b363_27 20250630 ∧ check_67f62a34b363_27 20250701 := by
  unfold check_67f62a34b363_27 reached
  decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第十七条　业主大会会议可以采用集体讨论、书面征求意见或者电子投票等方式表决事项。
电子投票视为业主真实意思表示，与书面投票具有同等法律效力。电子投票应当采用房地产行政主管部门提供的信息平台进行，并核实业主身份。
业主大会会议表决结果经公开统计和核实后，会议召集人应当在七日内将表决结果公开征求全体业主意见，并将征求意见情况在物业管理区域显著位置和信息化系统公示。采用集体讨论或者电子投票等方式的，应当将征求意见情况在物业管理区域公示十五日以上，业主有权查阅相关资料。
业主大会会议召开时，物业服务人应当予以协助，并在物业管理区域提供相应的人力、场地支持。
日数余量 · 「七日内」
-/
def check_5f4a28452e50_17 := remaining .day 7
theorem rule_5f4a28452e50_17 (used : Nat) :
    (∃ r : Int, check_5f4a28452e50_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5f4a28452e50_17 .day 6, check_5f4a28452e50_17 .day 7, check_5f4a28452e50_17 .day 8, check_5f4a28452e50_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第二十八条　物业管理委员会作为临时机构，推动符合条件的物业管理区域成立业主大会、选举产生业主委员会，办理由业主共同决定的相关事务。
物业管理委员会自业主委员会选举产生之日起停止履行职责，并在十日内与业主委员会办理移交手续后解散。
日数余量 · 「十日内」
-/
def check_5f4a28452e50_28 := remaining .day 10
theorem rule_5f4a28452e50_28 (used : Nat) :
    (∃ r : Int, check_5f4a28452e50_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5f4a28452e50_28 .day 9, check_5f4a28452e50_28 .day 10, check_5f4a28452e50_28 .day 11, check_5f4a28452e50_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第二十九条　物业管理委员会成员有下列情形之一的，应当予以更换，并将更换后的物业管理委员会成员的基本情况向全体业主公示十五日：
（一）物业管理委员会成员申请辞职；
（二）居民委员会代表或者村民委员会代表因工作变动或者其他原因不能履行职责；
（三）公示期间有异议，经核实异议成立；
（四）有法律法规规定的业主委员会委员不得从事的行为。
任一情形 · 「物业管理委员会成员有下列情形之一的，应当予以更换，并将更换后的物业管理委员会成员的基本情况向全体业主公示十五日：」
-/
def check_5f4a28452e50_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5f4a28452e50_29 (x1 x2 x3 x4 : Bool) :
    check_5f4a28452e50_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5f4a28452e50_29, and_assoc]
example : (check_5f4a28452e50_29 false false false false, check_5f4a28452e50_29 false false false true, check_5f4a28452e50_29 true false false false) =
    (false, true, true) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第三十一条　物业管理委员会会议由主任或者受主任委托的副主任召集和主持。三分之一以上成员提出召开物业管理委员会会议的，主任或者受主任委托的副主任应当组织召开会议。
会议应当有全体成员的过半数且过半数业主代表成员参加，业主代表成员不得委托代理人参加会议。物业管理委员会确定的事项应当由过半数的成员签字同意。会议结束后三日内，物业管理委员会应当将会议情况以及确定事项在物业管理区域显著位置和信息化系统公示十日。
公示期间，业主对物业管理委员会确定的事项有异议的，物业所在地街道办事处或者乡镇人民政府应当研究处理并作出答复。
日数余量 · 「三日内」
-/
def check_5f4a28452e50_31 := remaining .day 3
theorem rule_5f4a28452e50_31 (used : Nat) :
    (∃ r : Int, check_5f4a28452e50_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5f4a28452e50_31 .day 2, check_5f4a28452e50_31 .day 3, check_5f4a28452e50_31 .day 4, check_5f4a28452e50_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第三十二条　物业管理委员会成立之后，建设单位或者物业服务人应当在十日内向街道办事处或者乡镇人民政府提交包含全部业主姓名、房号和专有部分面积的业主清册。
建设单位、物业服务人拒不提供业主清册的，街道办事处或者乡镇人民政府可以向不动产登记机构查询业主姓名、房号和专有部分面积，不动产登记机构应当无偿提供。
物业管理委员会解散后，应当将收集的资料移交给业主委员会。
日数余量 · 「十日内」
-/
def check_5f4a28452e50_32 := remaining .day 10
theorem rule_5f4a28452e50_32 (used : Nat) :
    (∃ r : Int, check_5f4a28452e50_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5f4a28452e50_32 .day 9, check_5f4a28452e50_32 .day 10, check_5f4a28452e50_32 .day 11, check_5f4a28452e50_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第四十条　不再续聘的物业服务人应当在物业服务合同终止之日起三十日内与业主委员会或者物业管理委员会办理项目交接，退出物业管理区域，不得强行提供物业服务并向业主收取物业服务费用。在办理交接至退出物业管理区域期间，物业服务人应当维持正常的物业管理秩序。
新物业服务人承接物业时，应当在业主委员会或者物业管理委员会的监督下与原物业服务人共同对物业共用部位、共用设施设备进行查验交接，并按照法律法规的规定办理移交手续。
日数余量 · 「三十日内」
-/
def check_5f4a28452e50_40 := remaining .day 30
theorem rule_5f4a28452e50_40 (used : Nat) :
    (∃ r : Int, check_5f4a28452e50_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5f4a28452e50_40 .day 29, check_5f4a28452e50_40 .day 30, check_5f4a28452e50_40 .day 31, check_5f4a28452e50_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第四十八条　物业服务人不得有下列行为：
（一）指定业主购买特定商品或者服务；
（二）以签订虚假合同的方式出租物业共用部位、共用设施设备；
（三）限制通讯、有线电视等单位依法实施网络接入或者改造；
（四）除法律法规和政府相关规定，或者管理规约、物业服务合同约定外，限制业主及其车辆进入物业管理区域；
（五）发现业主或者物业使用人实施违法建设或者违反管理规约的行为，不劝阻、不报告；
（六）协助业主或者物业使用人实施违法建设或者违反管理规约的行为；
（七）将应当由物业服务人或者他人承担的用水、用电、用气等费用列入业主公摊费用；
（八）违法违规收费；
（九）法律法规规定的其他禁止行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_5f4a28452e50_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5f4a28452e50_48 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5f4a28452e50_48 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5f4a28452e50_48, and_assoc]
example : (check_5f4a28452e50_48 false false false false false false false false false, check_5f4a28452e50_48 false false false false false false false false true, check_5f4a28452e50_48 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第六十条　建设单位违反本条例第三十五条第二款规定，拒不履行物业承接查验义务的，由县级人民政府房地产行政主管部门给予警告，并责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_5f4a28452e50_60 := inBand 5000000 20000000
theorem rule_5f4a28452e50_60 (fen : Nat) :
    check_5f4a28452e50_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5f4a28452e50_60 4999999, check_5f4a28452e50_60 5000000, check_5f4a28452e50_60 20000000, check_5f4a28452e50_60 20000001) =
    (false, true, true, false) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第六十一条　原物业服务人违反本条例第四十一条规定，拒不办理查验、移交，或者拒绝、拖延办理项目交接的，由县级以上地方人民政府房地产行政主管部门责令限期改正；逾期不改正的，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5f4a28452e50_61 := inBand 1000000 10000000
theorem rule_5f4a28452e50_61 (fen : Nat) :
    check_5f4a28452e50_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5f4a28452e50_61 999999, check_5f4a28452e50_61 1000000, check_5f4a28452e50_61 10000000, check_5f4a28452e50_61 10000001) =
    (false, true, true, false) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第六十二条　违反本条例第四十七条第一项规定的，由县级人民政府城市管理综合执法部门责令改正，清除污物，处五十元以上二百元以下罚款。
违反本条例第四十七条第二项、第三项规定的，由公安机关责令改正，对单位处一千元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
违反本条例第四十七条第四项规定，干扰他人正常生活的，由公安机关处警告；警告后不改正的，或者放任动物恐吓攻击他人的，由公安机关处二百元以上五百元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_5f4a28452e50_62 := inBand 100000 200000
theorem rule_5f4a28452e50_62 (fen : Nat) :
    check_5f4a28452e50_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_5f4a28452e50_62 99999, check_5f4a28452e50_62 100000, check_5f4a28452e50_62 200000, check_5f4a28452e50_62 200001) =
    (false, true, true, false) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第六十三条　物业服务人违反本条例第四十八条有关规定的，由县级人民政府房地产行政主管部门按照下列规定处罚：
（一）违反第一项规定的，责令限期改正，并处五万元以上二十万元以下罚款；
（二）违反第二项规定的，责令限期改正，并处五万元以上十万元以下罚款；
（三）违反第三项规定的，责令限期改正，并处三万元以上五万元以下罚款；
（四）违反第四项、第五项、第六项规定的，责令限期改正，并处一万元以上五万元以下罚款。
物业服务人违反本条例第四十八条第七项、第八项规定的，由县级人民政府市场监督管理部门责令限期改正，并处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_5f4a28452e50_63 := inBand 5000000 20000000
theorem rule_5f4a28452e50_63 (fen : Nat) :
    check_5f4a28452e50_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5f4a28452e50_63 4999999, check_5f4a28452e50_63 5000000, check_5f4a28452e50_63 20000000, check_5f4a28452e50_63 20000001) =
    (false, true, true, false) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第六十四条　物业服务人或者其工作人员违反本条例第四十九条第一款规定的，由县级人民政府房地产行政主管部门按照下列规定处罚：
（一）违反第一项、第二项、第三项规定的，责令限期改正，没收违法所得，并处五万元以上十五万元以下罚款；
（二）违反第四项、第五项、第六项规定的，责令限期改正；逾期不改正的，处以二万元以上五万元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_5f4a28452e50_64 := inBand 5000000 15000000
theorem rule_5f4a28452e50_64 (fen : Nat) :
    check_5f4a28452e50_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_5f4a28452e50_64 4999999, check_5f4a28452e50_64 5000000, check_5f4a28452e50_64 15000000, check_5f4a28452e50_64 15000001) =
    (false, true, true, false) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第六十五条　违反本条例第五十一条第一款规定的，由消防救援机构责令立即改正；拒不改正的，对单位处一千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5f4a28452e50_65 := inBand 100000 500000
theorem rule_5f4a28452e50_65 (fen : Nat) :
    check_5f4a28452e50_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5f4a28452e50_65 99999, check_5f4a28452e50_65 100000, check_5f4a28452e50_65 500000, check_5f4a28452e50_65 500001) =
    (false, true, true, false) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第六十八条　本条例自2023年2月1日起施行。
施行日 · 「本条例自2023年2月1日起施行。」
-/
def check_5f4a28452e50_68 := reached 20230201
theorem rule_5f4a28452e50_68 (d : Nat) (h : check_5f4a28452e50_68 d) (later : Nat) (le : d ≤ later) :
    check_5f4a28452e50_68 later := reached_later h le
example : ¬ check_5f4a28452e50_68 20230131 ∧ check_5f4a28452e50_68 20230201 := by
  unfold check_5f4a28452e50_68 reached
  decide

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文
第四十条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_91177504fb57_40 := reached 20260201
theorem rule_91177504fb57_40 (d : Nat) (h : check_91177504fb57_40 d) (later : Nat) (le : d ≤ later) :
    check_91177504fb57_40 later := reached_later h le
example : ¬ check_91177504fb57_40 20260131 ∧ check_91177504fb57_40 20260201 := by
  unfold check_91177504fb57_40 reached
  decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文
第六十六条　常务委员会应当在地方性法规公布后的十五日内将常务委员会发布的公告、法规文本及其说明的纸质版本和电子版本报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_90a8829823c6_66 := remaining .day 15
theorem rule_90a8829823c6_66 (used : Nat) :
    (∃ r : Int, check_90a8829823c6_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_90a8829823c6_66 .day 14, check_90a8829823c6_66 .day 15, check_90a8829823c6_66 .day 16, check_90a8829823c6_66 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文
第七十二条　地方性法规解释应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_90a8829823c6_72 := remaining .day 15
theorem rule_90a8829823c6_72 (used : Nat) :
    (∃ r : Int, check_90a8829823c6_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_90a8829823c6_72 .day 14, check_90a8829823c6_72 .day 15, check_90a8829823c6_72 .day 16, check_90a8829823c6_72 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文
第十二条　具有下列情形之一的，不得担任网格员：
（一）因犯罪受过刑事处罚或者涉嫌犯罪尚未结案的；
（二）曾被开除公职的；
（三）被依法列为失信联合惩戒对象的；
（四）法律法规规定的其他情形。
任一情形 · 「具有下列情形之一的，不得担任网格员：」
-/
def check_8b3dcc4daedd_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8b3dcc4daedd_12 (x1 x2 x3 x4 : Bool) :
    check_8b3dcc4daedd_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8b3dcc4daedd_12, and_assoc]
example : (check_8b3dcc4daedd_12 false false false false, check_8b3dcc4daedd_12 false false false true, check_8b3dcc4daedd_12 true false false false) =
    (false, true, true) := by decide

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文
第十四条　网格员不得有下列行为：
（一）泄露国家秘密、工作秘密、商业秘密或者个人信息；
（二）利用职务之便为自己或者他人谋取私利；
（三）在工作中弄虚作假、推过诿责；
（四）态度蛮横、行为粗暴或者故意刁难服务管理对象；
（五）其他违法违纪行为。
禁止行为 · 「网格员不得有下列行为：」
-/
def check_8b3dcc4daedd_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8b3dcc4daedd_14 (x1 x2 x3 x4 x5 : Bool) :
    check_8b3dcc4daedd_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8b3dcc4daedd_14, and_assoc]
example : (check_8b3dcc4daedd_14 false false false false false, check_8b3dcc4daedd_14 false false false false true, check_8b3dcc4daedd_14 true false false false false) =
    (false, true, true) := by decide

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文
第四十二条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_8b3dcc4daedd_42 := reached 20230601
theorem rule_8b3dcc4daedd_42 (d : Nat) (h : check_8b3dcc4daedd_42 d) (later : Nat) (le : d ≤ later) :
    check_8b3dcc4daedd_42 later := reached_later h le
example : ¬ check_8b3dcc4daedd_42 20230531 ∧ check_8b3dcc4daedd_42 20230601 := by
  unfold check_8b3dcc4daedd_42 reached
  decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第二十三条　违反本条例第十三条规定，物业服务人未建立建筑垃圾管理工作台账的，由县（市、区）人民政府建筑垃圾主管部门责令改正；拒不改正的，处五百元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2fe13f818a82_23 := inBand 50000 500000
theorem rule_2fe13f818a82_23 (fen : Nat) :
    check_2fe13f818a82_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2fe13f818a82_23 49999, check_2fe13f818a82_23 50000, check_2fe13f818a82_23 500000, check_2fe13f818a82_23 500001) =
    (false, true, true, false) := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第二十四条　违反本条例第十五条规定的，由县（市、区）人民政府建筑垃圾主管部门按照以下规定进行处罚：
（一）运输单位使用未取得建筑垃圾运输资质的车辆运输建筑垃圾的，依法采取措施予以制止，处十万元以上三十万元以下罚款；
（二）运输建筑垃圾的车辆不整洁或者带泥污染道路的，责令限期改正，处二千元以上五千元以下罚款；
（三）运输建筑垃圾的车辆在运输过程中未采取密闭或者其他有效措施防止遗撒建筑垃圾的，责令限期改正，处五千元以上二万元以下罚款；
（四）未按照建筑垃圾处理方案确定的路线进行运输的，责令改正，对运输单位处一万元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶；
（五）未将建筑垃圾运输至经核准的建筑垃圾消纳场、资源化利用场或者核准处置地点，对运输单位处五千元以上五万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_2fe13f818a82_24 := inBand 10000000 30000000
theorem rule_2fe13f818a82_24 (fen : Nat) :
    check_2fe13f818a82_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_2fe13f818a82_24 9999999, check_2fe13f818a82_24 10000000, check_2fe13f818a82_24 30000000, check_2fe13f818a82_24 30000001) =
    (false, true, true, false) := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第二十五条　违反本条例第十六条规定，擅自将市外的建筑垃圾转移至本市行政区域内处置的，或者擅自将市内的建筑垃圾转移至本市行政区域外处置的，由县（市、区）人民政府建筑垃圾主管部门责令停止违法行为，没收违法所得，处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_2fe13f818a82_25 := inBand 10000000 100000000
theorem rule_2fe13f818a82_25 (fen : Nat) :
    check_2fe13f818a82_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_2fe13f818a82_25 9999999, check_2fe13f818a82_25 10000000, check_2fe13f818a82_25 100000000, check_2fe13f818a82_25 100000001) =
    (false, true, true, false) := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第二十六条　违反本条例第十九条第一款规定，建筑垃圾消纳场运营单位未在停止消纳三十日前书面报告所在地县（市、区）人民政府建筑垃圾主管部门的，由所在地县（市、区）人民政府建筑垃圾主管部门责令限期改正，处二千元以上二万元以下罚款。
违反本条例第十九条第二款规定，建筑垃圾消纳场运营单位擅自关闭、闲置、拆除消纳场，或者无正当理由拒绝消纳建筑垃圾的，由所在地县（市、区）人民政府建筑垃圾主管部门责令限期改正，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十九条第三款规定，建筑垃圾消纳场停止消纳后，原运营单位未按规定进行生态修复的，由县（市、区）人民政府建筑垃圾主管部门责令限期改正，处五万元以上二十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2fe13f818a82_26 := inBand 200000 2000000
theorem rule_2fe13f818a82_26 (fen : Nat) :
    check_2fe13f818a82_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2fe13f818a82_26 199999, check_2fe13f818a82_26 200000, check_2fe13f818a82_26 2000000, check_2fe13f818a82_26 2000001) =
    (false, true, true, false) := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第二十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_2fe13f818a82_27 := reached 20250301
theorem rule_2fe13f818a82_27 (d : Nat) (h : check_2fe13f818a82_27 d) (later : Nat) (le : d ≤ later) :
    check_2fe13f818a82_27 later := reached_later h le
example : ¬ check_2fe13f818a82_27 20250228 ∧ check_2fe13f818a82_27 20250301 := by
  unfold check_2fe13f818a82_27 reached
  decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第十三条　市人民政府应当根据国家城市容貌标准，结合本市的城市风貌定位，制定本市城市容貌标准。
城市建筑物、构筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等容貌建设与管理，应当符合本市的城市容貌标准。
违反第二款规定，建筑物或者其他设施不符合城市容貌标准的，责令限期改造；逾期未改造的，对单位处一万元以上三万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e48ce5b602c7_13 := inBand 1000000 3000000
theorem rule_e48ce5b602c7_13 (fen : Nat) :
    check_e48ce5b602c7_13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e48ce5b602c7_13 999999, check_e48ce5b602c7_13 1000000, check_e48ce5b602c7_13 3000000, check_e48ce5b602c7_13 3000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第十四条　在主要街道临街的建筑物外立面或者顶部装饰装修、搭建雨棚、遮阳蓬帐，安装太阳能板、空调外机、防盗网等设施设备，建筑物的所有权人、使用人应当按照城市容貌标准统一规范设置。
主要街道临街的建筑物或者构筑物的外立面、屋顶、阳台、窗外、平台、外走廊，不得堆放、吊挂影响市容的物品。
违反第一款规定的，责令限期改造；逾期未改造的，对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款。
违反第二款规定的，责令限期改正；逾期未改正的，对单位可以处警告或者五百元以上五千元以下罚款，对个人可以处警告或者一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e48ce5b602c7_14 := inBand 100000 500000
theorem rule_e48ce5b602c7_14 (fen : Nat) :
    check_e48ce5b602c7_14 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e48ce5b602c7_14 99999, check_e48ce5b602c7_14 100000, check_e48ce5b602c7_14 500000, check_e48ce5b602c7_14 500001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第十五条　城市道路及其附属设施污损、移位、缺失的，应当及时清洗、修复、更换。
经依法批准挖掘城市道路的，应当设置明显标志和防污、安全防围设施。挖掘完工后，应当及时拆除临时设施、清理现场、恢复原状，防止影响市容。
市区范围内的闲置土地、待建用地，其临街一侧应当设置围墙或者围挡。
违反第二款规定的，责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
违反第三款规定的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e48ce5b602c7_15 := inBand 500000 2000000
theorem rule_e48ce5b602c7_15 (fen : Nat) :
    check_e48ce5b602c7_15 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e48ce5b602c7_15 499999, check_e48ce5b602c7_15 500000, check_e48ce5b602c7_15 2000000, check_e48ce5b602c7_15 2000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第十六条　任何单位和个人不得擅自占用城市道路、地下通道、人行天桥及其他公共场所和道路临时停车泊位从事设摊经营、兜售物品等活动。
禁止占用城市道路、公共场所从事洗车、加工、维修、废品收购、屠宰等活动。
违反第一款规定的，责令改正；拒不改正的，对单位处五百元以上三千元以下罚款，对个人处五十元以上二百元以下罚款。
违反第二款规定的，责令改正；拒不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e48ce5b602c7_16 := inBand 5000 20000
theorem rule_e48ce5b602c7_16 (fen : Nat) :
    check_e48ce5b602c7_16 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e48ce5b602c7_16 4999, check_e48ce5b602c7_16 5000, check_e48ce5b602c7_16 20000, check_e48ce5b602c7_16 20001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第十八条　在城市交通主干道、主要街道，任何单位和个人不得有下列影响市容的行为：
（一）擅自在道路路缘设置接坡；
（二）擅自在人行道上施划临时停车泊位；
（三）在划定的公共临时停车泊位上随意涂写标志，设置地锁、水泥墩等其他障碍物。
违反规定的，责令限期改正；逾期未改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e48ce5b602c7_18 := inBand 100000 500000
theorem rule_e48ce5b602c7_18 (fen : Nat) :
    check_e48ce5b602c7_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e48ce5b602c7_18 99999, check_e48ce5b602c7_18 100000, check_e48ce5b602c7_18 500000, check_e48ce5b602c7_18 500001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第十九条　任何单位和个人不得擅自在树木、建筑物、构筑物、道路、电线杆、灯柱或者其他设施上张挂、张贴；不得在城市建筑物、设施以及树木上刻画、涂写。
各级人民政府应当设置公共张贴栏，满足公众发布信息需要，并负责日常管理和保洁。
违反第一款规定的，责令限期改正；逾期未改正的，对单位可以处警告或者五百元以上三千元以下罚款，对个人可以处警告或者五十元以上五百元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_e48ce5b602c7_19 := inBand 50000 300000
theorem rule_e48ce5b602c7_19 (fen : Nat) :
    check_e48ce5b602c7_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e48ce5b602c7_19 49999, check_e48ce5b602c7_19 50000, check_e48ce5b602c7_19 300000, check_e48ce5b602c7_19 300001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第二十条　已建成城市地下综合管廊的，新建管线的铺（架）设应当统一纳入地下综合管廊；尚未建成地下综合管廊的，新建管线设施应当埋地敷设。
现有架空管线应当按照城市容貌标准，逐步改造或者采取隐蔽措施，并定期维护。
废弃杆、管、箱等设施，所有权人或者管理人应当及时清除。
违反第三款规定的，责令限期清除；逾期未清除的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e48ce5b602c7_20 := inBand 100000 500000
theorem rule_e48ce5b602c7_20 (fen : Nat) :
    check_e48ce5b602c7_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e48ce5b602c7_20 99999, check_e48ce5b602c7_20 100000, check_e48ce5b602c7_20 500000, check_e48ce5b602c7_20 500001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第二十七条　从事新区开发、旧城改建、住宅小区开发建设、道路拓建以及其他大型公用建筑建设的单位，应当按照规划条件和环境卫生设施设计、验收标准，配套建设生活垃圾中转站、公共厕所等公共环境卫生设施，并在显著位置予以公示。投资或者建设单位在预售或者现售商品楼宇过程中，应当将配套建设的公共环境卫生设施在规划总平面图、销售广告、建设项目沙盘等载体予以明确标示。
配套建设的公共环境卫生设施应当与主体工程同时竣工验收、同时投入使用。建设工程分期建设的，配套建设的环境卫生设施应当与首期工程同时竣工验收、同时投入使用。
配套建设的公共环境卫生设施不符合规划条件的，建设单位不得组织竣工验收。
县级市容和环境卫生行政主管部门应当参与配套建设的环境卫生设施工程的设计审查和竣工验收。
违反第一款规定，未在显著位置公示配套建设的生活垃圾中转站、公共厕所等公共环境卫生设施，未将配套建设的公共环境卫生设施在规划总平面图、销售广告、建设项目沙盘等载体予以明确标示的，责令限期改正，并处一万元以上三万元以下罚款。
违反第二款规定，配套建设的环境卫生设施未与主体工程同时竣工验收、同时投入使用，或者分期建设的建设工程配套建设的环境卫生设施未与首期工程同时竣工验收、同时投入使用的，责令限期改正，并处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e48ce5b602c7_27 := inBand 1000000 3000000
theorem rule_e48ce5b602c7_27 (fen : Nat) :
    check_e48ce5b602c7_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e48ce5b602c7_27 999999, check_e48ce5b602c7_27 1000000, check_e48ce5b602c7_27 3000000, check_e48ce5b602c7_27 3000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第二十八条　城市环境卫生设施的责任单位和个人，应当加强对环境卫生设施的管理，定期进行保养、维修、更新。
任何单位和个人不得损坏垃圾收集容器。
违反第二款规定的，责令停止违法行为，恢复原状，并可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e48ce5b602c7_28 := inBand 20000 100000
theorem rule_e48ce5b602c7_28 (fen : Nat) :
    check_e48ce5b602c7_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e48ce5b602c7_28 19999, check_e48ce5b602c7_28 20000, check_e48ce5b602c7_28 100000, check_e48ce5b602c7_28 100001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第二十九条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮核、纸屑、烟蒂、口香糖、塑料等废弃物；
（三）乱扔动物尸体；
（四）在市区的屋顶、天台使用粪便、粪水种植植物；
（五）乱倒垃圾、污水、粪便；
（六）在露天场所、垃圾收集容器内焚烧垃圾或者其他废弃物；
（七）其他影响城市环境卫生的行为。
违反第一款第一项、第二项、第四项规定的，责令改正；拒不改正的，可以处警告或者五十元以上二百元以下罚款。
违反第一款第三项规定的，责令清理，处以每头（只）五十元以上五百元以下罚款。
违反第一款第五项规定的，责令停止违法行为，限期改正，并对单位处五千元以上五万元以下罚款，对个人处二百元罚款。
违反第一款第六项规定的，责令停止违法行为，并对单位处五千元以上五万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e48ce5b602c7_29 := inBand 5000 20000
theorem rule_e48ce5b602c7_29 (fen : Nat) :
    check_e48ce5b602c7_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e48ce5b602c7_29 4999, check_e48ce5b602c7_29 5000, check_e48ce5b602c7_29 20000, check_e48ce5b602c7_29 20001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十条　本市生活垃圾应当分类投放、收集、运输和处置，具体办法由市人民政府另行制定。
任何单位和个人应当按照规定的时间、地点等要求，将生活垃圾投放到指定的垃圾容器或者收集场所。
违反第二款规定，未将生活垃圾投放到指定的垃圾容器或者收集场所的，责令改正；拒不改正的，对单位处五千元以上五万元以下罚款，对个人处二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_e48ce5b602c7_30 := inBand 500000 5000000
theorem rule_e48ce5b602c7_30 (fen : Nat) :
    check_e48ce5b602c7_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e48ce5b602c7_30 499999, check_e48ce5b602c7_30 500000, check_e48ce5b602c7_30 5000000, check_e48ce5b602c7_30 5000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十一条　收集、运输生活垃圾的单位或者经营者应当将生活垃圾运输至市容和环境卫生行政主管部门指定的转运或者处置设施，做到及时清运、日产日清，减少对环境的二次污染。
禁止将市外垃圾偷运至本市倾倒、填埋。
违反第一款规定的，责令改正；拒不改正的，处五千元以上五万元以下罚款。
违反第二款规定的，处五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_e48ce5b602c7_31 := inBand 500000 5000000
theorem rule_e48ce5b602c7_31 (fen : Nat) :
    check_e48ce5b602c7_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e48ce5b602c7_31 499999, check_e48ce5b602c7_31 500000, check_e48ce5b602c7_31 5000000, check_e48ce5b602c7_31 5000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十三条　集贸市场和其他商品交易市场的开办者、经营管理者应当保持经营场所的环境卫生整洁，场内无乱扔垃圾，无积存的污迹、污水，无鼠蝇蚊蟑等病媒生物孳生地，无乱堆放杂物。
违反规定的，责令改正；拒不改正的，对市场的开办者或者经营管理者处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_e48ce5b602c7_33 := inBand 500000 1000000
theorem rule_e48ce5b602c7_33 (fen : Nat) :
    check_e48ce5b602c7_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e48ce5b602c7_33 499999, check_e48ce5b602c7_33 500000, check_e48ce5b602c7_33 1000000, check_e48ce5b602c7_33 1000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十四条　在市容和环境卫生行政主管部门指定区域和规定时间段内从事经营的临时摊点或者举办文化商贸会展等活动的，经营者或者举办单位应当保持场所和周围环境卫生整洁，不得遗留废弃物。
违反规定的，责令改正；拒不改正的，对单位可以处一千元以上五千元以下罚款，对个人可以处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e48ce5b602c7_34 := inBand 100000 500000
theorem rule_e48ce5b602c7_34 (fen : Nat) :
    check_e48ce5b602c7_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e48ce5b602c7_34 99999, check_e48ce5b602c7_34 100000, check_e48ce5b602c7_34 500000, check_e48ce5b602c7_34 500001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十七条　城市道路上运输煤碳、水泥、矿土、砂石、灰浆、垃圾等散装、流体物料的车辆，应当采取密闭、覆盖或者其他有效措施，并配备卫星定位装置，按规定的时间、路线行驶，不得沿途泄漏、遗撒和飞扬。
对未实现密闭运输或者未配备卫星定位装置的车辆，县级以上人民政府相关主管部门不予运输及处置核准。
违反第一款规定的，运输煤炭、水泥、矿土、砂石、灰浆、垃圾等散装、流体物料的车辆未采取密闭运输、未配备卫星定位装置、或者未按照规定的时间、路线要求行驶的，由县级以上人民政府确定的监督管理部门责令改正，处五千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_e48ce5b602c7_37 := inBand 500000 2000000
theorem rule_e48ce5b602c7_37 (fen : Nat) :
    check_e48ce5b602c7_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e48ce5b602c7_37 499999, check_e48ce5b602c7_37 500000, check_e48ce5b602c7_37 2000000, check_e48ce5b602c7_37 2000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十八条　建筑施工单位在施工时应当遵守下列规定：
（一）施工工地应当设置硬质密闭围挡；
（二）采取覆盖、分段作业、择时施工、洒水抑尘等有效防尘降尘措施；
（三）施工现场进出路口实行硬底化，并对施工现场进出路口及进出车辆进行冲洗和清理，防止出场车辆带泥污染道路；
（四）禁止将泥浆水、油污等直接排入城市雨水或者污水管道。
违反第一款第一项、第二项规定的，责令改正，并处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
违反第一款第三项、第四项规定的，责令限期改正，并处二千元以上五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e48ce5b602c7_38 := inBand 1000000 10000000
theorem rule_e48ce5b602c7_38 (fen : Nat) :
    check_e48ce5b602c7_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e48ce5b602c7_38 999999, check_e48ce5b602c7_38 1000000, check_e48ce5b602c7_38 10000000, check_e48ce5b602c7_38 10000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十九条　化粪池所属物业的所有人或者管理人，应当定期维护、疏通、清掏化粪池，防止渗漏、溢出。粪渣应当密闭运送到指定的地方处置，严禁向下水道倾倒。
违反规定，向下水道倾倒粪渣的，责令改正，并可以处二百元以上一千元以下罚款。不能或者不及时疏通、清除的，当有关单位求助或者接到有关投诉时，市容和环境卫生行政主管部门或者街道办事处、乡镇人民政府应当及时组织疏通、清除。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e48ce5b602c7_39 := inBand 20000 100000
theorem rule_e48ce5b602c7_39 (fen : Nat) :
    check_e48ce5b602c7_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e48ce5b602c7_39 19999, check_e48ce5b602c7_39 20000, check_e48ce5b602c7_39 100000, check_e48ce5b602c7_39 100001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第四十四条　在城市公共水域卫生管理范围内，任何单位和个人禁止下列破坏环境卫生的行为：
（一）建造和开放、使用直接将粪便排入水域的直排式厕所；
（二）清扫、冲洗码头、车船和道路、建筑物、构筑物以及相关设备、设施时，将垃圾、渣土、沙石等扫、冲至水域；
（三）设置农贸市场；
（四）在划定的禁止水域垂钓、捕鱼、捕鸟、游泳；
（五）其他破坏水域环境卫生的行为。
违反第一款第一项规定，建造直排式厕所的，责令限期拆除，处五千元以上二万元以下罚款；开放、使用直排式厕所的，处一千元以上一万元以下罚款。
违反第一款第二项规定的，处一千元以上五千元以下罚款。
违反第一款第三项规定的，责令限期拆除，处三万元以上五万元以下罚款。
违反第一款第四项规定的，责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e48ce5b602c7_44 := inBand 500000 2000000
theorem rule_e48ce5b602c7_44 (fen : Nat) :
    check_e48ce5b602c7_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e48ce5b602c7_44 499999, check_e48ce5b602c7_44 500000, check_e48ce5b602c7_44 2000000, check_e48ce5b602c7_44 2000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第四十五条　从事客运、旅游、观光、娱乐等活动的船舶经营者，应当遵守下列规定：
（一）配备污水储存柜、粪便储存柜和垃圾收集容器，不得向水体排放含油污水、压载水、生活污水，倾倒生活垃圾等废弃物；
（二）设置警示标志告知乘客不得向水体排放污水、乱扔垃圾等废弃物；
（三）不得设置直排式厕所。
违反第一款第一项规定，不依法配备污水储存柜、粪便储存柜和垃圾收集容器的，处五百元以上二千元以下罚款。
违反第一款第三项规定的，处一千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e48ce5b602c7_45 := inBand 50000 200000
theorem rule_e48ce5b602c7_45 (fen : Nat) :
    check_e48ce5b602c7_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e48ce5b602c7_45 49999, check_e48ce5b602c7_45 50000, check_e48ce5b602c7_45 200000, check_e48ce5b602c7_45 200001) =
    (false, true, true, false) := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文
第二十九条　违反本条例第十六条规定，擅自将市外的生活垃圾转移至本市处理的，或者擅自将市内的生活垃圾转移至市外处理的，由城市生活垃圾管理主管部门责令停止违法行为，没收违法所得，处十万元以上一百万元以下的罚款。
违反本条例第十六条规定，有下列非法协助转移生活垃圾行为之一的，由城市生活垃圾管理主管部门责令停止违法行为，没收违法所得，对个人处五万元以上十万元以下的罚款，对单位处十万元以上五十万元以下的罚款；情节严重或者造成严重后果的，没收违法所得，对个人处十万元以上五十万元以下的罚款，对单位处五十万元以上一百万元以下的罚款：
（一）为非法异地转移生活垃圾提供路线指引、协助联系受纳场地的；
（二）擅自为非法异地转移生活垃圾提供受纳场地的；
（三）为非法异地转移生活垃圾提供运输车辆或者（装卸）工具的；
（四）为非法异地转移生活垃圾提供虚假或者非必要（违法）的证明材料，掩盖非法异地转移生活垃圾行为的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6192db53dcf2_29 := inBand 5000000 10000000
theorem rule_6192db53dcf2_29 (fen : Nat) :
    check_6192db53dcf2_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6192db53dcf2_29 4999999, check_6192db53dcf2_29 5000000, check_6192db53dcf2_29 10000000, check_6192db53dcf2_29 10000001) =
    (false, true, true, false) := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文
第三十条　违反本条例第十八条第一款规定的，由城市生活垃圾管理主管部门责令停止违法行为，没收违法所得，处十万元以上一百万元以下的罚款。
违反本条例第十八条第二款规定的，由城市生活垃圾管理主管部门对单位处一万元以上十万元以下的罚款，对个人处五百元以上二万元以下的罚款。
违反本条例第十八条第三款规定的，由农业农村、市场监督管理等部门依据各自职责依法予以查处。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_6192db53dcf2_30 := inBand 10000000 100000000
theorem rule_6192db53dcf2_30 (fen : Nat) :
    check_6192db53dcf2_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6192db53dcf2_30 9999999, check_6192db53dcf2_30 10000000, check_6192db53dcf2_30 100000000, check_6192db53dcf2_30 100000001) =
    (false, true, true, false) := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文
第三十三条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_6192db53dcf2_33 := reached 20210901
theorem rule_6192db53dcf2_33 (d : Nat) (h : check_6192db53dcf2_33 d) (later : Nat) (le : d ≤ later) :
    check_6192db53dcf2_33 later := reached_later h le
example : ¬ check_6192db53dcf2_33 20210831 ∧ check_6192db53dcf2_33 20210901 := by
  unfold check_6192db53dcf2_33 reached
  decide

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文
第三十八条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_d5f9d5512713_38 := reached 20201101
theorem rule_d5f9d5512713_38 (d : Nat) (h : check_d5f9d5512713_38 d) (later : Nat) (le : d ≤ later) :
    check_d5f9d5512713_38 later := reached_later h le
example : ¬ check_d5f9d5512713_38 20201031 ∧ check_d5f9d5512713_38 20201101 := by
  unfold check_d5f9d5512713_38 reached
  decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文
第十九条　在村庄规划确定的建设用地范围内进行乡镇企业、村庄公共设施、村庄公益事业建设的，建设单位或者个人应当持村民委员会出具的书面意见、建设项目批准（核准、备案）文件、建设工程设计方案或者简要设计说明等材料，向乡镇人民政府提出书面申请。乡镇人民政府应当自受理申请材料之日起十个工作日内提出审查意见，报城市、县人民政府自然资源主管部门核发乡村建设规划许可证。对符合条件的，城市、县人民政府自然资源主管部门或者经依法委托的乡镇人民政府应当在二十个工作日内核发。不符合条件的，应当依法作出不予许可的书面决定，并说明理由。
乡村建设规划许可证应当载明建设项目位置、建设范围、建设规模和主要功能等内容。
工作日数余量 · 「自受理申请材料之日起十个工作日内」
-/
def check_410b59294965_19 := remaining .workday 10
theorem rule_410b59294965_19 (used : Nat) :
    (∃ r : Int, check_410b59294965_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_410b59294965_19 .workday 9, check_410b59294965_19 .workday 10, check_410b59294965_19 .workday 11, check_410b59294965_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文
第二十七条　村庄建设禁止下列行为：
（一）未经批准或者采取欺骗手段骗取批准，非法占用土地建设住宅；
（二）未依法取得乡村建设规划许可证，擅自建设房屋或者其他建筑物、构筑物；
（三）擅自改变乡村建设规划许可证许可的用地范围、面积、规模等进行建设；
（四）其他法律法规禁止的行为。
禁止行为 · 「村庄建设禁止下列行为：」
-/
def check_410b59294965_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_410b59294965_27 (x1 x2 x3 x4 : Bool) :
    check_410b59294965_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_410b59294965_27, and_assoc]
example : (check_410b59294965_27 false false false false, check_410b59294965_27 false false false true, check_410b59294965_27 true false false false) =
    (false, true, true) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文
第三十八条　农村村民未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡镇人民政府责令停止建设、限期改正，当事人应当自接到停止建设通知书之日起立即停止建设，并在十五日内采取改正措施，消除对规划实施的影响；对逾期不改正或者无法采取改正措施消除影响的，作出行政处理决定的机关可以责令限期拆除。
日数余量 · 「十五日内」
-/
def check_410b59294965_38 := remaining .day 15
theorem rule_410b59294965_38 (used : Nat) :
    (∃ r : Int, check_410b59294965_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_410b59294965_38 .day 14, check_410b59294965_38 .day 15, check_410b59294965_38 .day 16, check_410b59294965_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文
第四十二条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_410b59294965_42 := reached 20200901
theorem rule_410b59294965_42 (d : Nat) (h : check_410b59294965_42 d) (later : Nat) (le : d ≤ later) :
    check_410b59294965_42 later := reached_later h le
example : ¬ check_410b59294965_42 20200831 ∧ check_410b59294965_42 20200901 := by
  unfold check_410b59294965_42 reached
  decide

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文
第二十五条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_c8a1bde6f8be_25 := reached 20240301
theorem rule_c8a1bde6f8be_25 (d : Nat) (h : check_c8a1bde6f8be_25 d) (later : Nat) (le : d ≤ later) :
    check_c8a1bde6f8be_25 later := reached_later h le
example : ¬ check_c8a1bde6f8be_25 20240229 ∧ check_c8a1bde6f8be_25 20240301 := by
  unfold check_c8a1bde6f8be_25 reached
  decide

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文
第三十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_c8746c05a9b6_32 := reached 20250501
theorem rule_c8746c05a9b6_32 (d : Nat) (h : check_c8746c05a9b6_32 d) (later : Nat) (le : d ≤ later) :
    check_c8746c05a9b6_32 later := reached_later h le
example : ¬ check_c8746c05a9b6_32 20250430 ∧ check_c8746c05a9b6_32 20250501 := by
  unfold check_c8746c05a9b6_32 reached
  decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文
第三十一条　违反本条例第二十一条第一项规定的，由生态环境主管部门报县级以上人民政府责令停业、关闭或者限期拆除、恢复原状，生态环境主管部门可以对单位处五千元以上一万元以下罚款，对个人处五百元以上一千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_7cddae4f5473_31 := inBand 500000 1000000
theorem rule_7cddae4f5473_31 (fen : Nat) :
    check_7cddae4f5473_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7cddae4f5473_31 499999, check_7cddae4f5473_31 500000, check_7cddae4f5473_31 1000000, check_7cddae4f5473_31 1000001) =
    (false, true, true, false) := by decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文
第三十二条　违反本条例下列规定，由生态环境主管部门责令改正，并可以按以下规定处罚：
（一）违反本条例第十七条第三款规定的，责令恢复原状；情节严重的，处一千元以上一万元以下罚款；
（二）违反本条例第二十一条第二项、第二十一条第六项堆积工业废渣、第二十一条第九项和第十项规定的，对单位处五千元以上一万元以下罚款，对个人处五百元以上一千元以下罚款；
（三）违反本条例第二十一条第三项放养畜禽和第七项使用含磷洗涤剂、化肥规定的，由生态环境主管部门责令改正。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_7cddae4f5473_32 := inBand 100000 1000000
theorem rule_7cddae4f5473_32 (fen : Nat) :
    check_7cddae4f5473_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7cddae4f5473_32 99999, check_7cddae4f5473_32 100000, check_7cddae4f5473_32 1000000, check_7cddae4f5473_32 1000001) =
    (false, true, true, false) := by decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文
第三十三条　违反本条例第二十一条第七项规定使用剧毒或者高残留农药的，由农业农村主管部门责令改正，对单位处五万元以上十万元以下罚款；对个人处五千元以上一万元以下罚款。
违反本条例第十九条、第二十一条第八项规定，在饮用水源准保护区和分散式饮用水源地保护范围内滥用抗生素、激素类化学药品或者使用冰鲜杂鱼虾饲料进行水产养殖的，由农业农村主管部门责令改正。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_7cddae4f5473_33 := inBand 5000000 10000000
theorem rule_7cddae4f5473_33 (fen : Nat) :
    check_7cddae4f5473_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7cddae4f5473_33 4999999, check_7cddae4f5473_33 5000000, check_7cddae4f5473_33 10000000, check_7cddae4f5473_33 10000001) =
    (false, true, true, false) := by decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文
第三十四条　违反本条例第十九条、第二十一条第十一项规定，在饮用水源准保护区和分散式饮用水源地保护范围内采用炼山、全垦方式更新造林的，由林业主管部门责令改正，并对单位处一万元以上五万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7cddae4f5473_34 := inBand 1000000 5000000
theorem rule_7cddae4f5473_34 (fen : Nat) :
    check_7cddae4f5473_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7cddae4f5473_34 999999, check_7cddae4f5473_34 1000000, check_7cddae4f5473_34 5000000, check_7cddae4f5473_34 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
