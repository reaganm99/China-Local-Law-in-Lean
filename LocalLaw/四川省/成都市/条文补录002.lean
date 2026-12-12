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

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第四十九条　运输企业违反本条例规定，未办理《建筑垃圾处置（运输）证》擅自运输建筑垃圾的，由公安机关交通管理部门责令限期改正，并处以一万元以上三万元以下罚款。
运输企业违反本条例规定，雇用不符合要求的驾驶员从事建筑垃圾运输活动的，由城市管理行政主管部门责令改正，并处以三千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_56daf865b7ca_49 := inBand 1000000 3000000
theorem rule_56daf865b7ca_49 (fen : Nat) :
    check_56daf865b7ca_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_56daf865b7ca_49 999999, check_56daf865b7ca_49 1000000, check_56daf865b7ca_49 3000000, check_56daf865b7ca_49 3000001) =
    (false, true, true, false) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第五十条　违反本条例第二十六条第一项或者第二项规定的，由公安机关交通管理部门按照道路交通安全管理法律、法规、规章的规定处理。
违反本条例第二十六条第三项规定的，由公安机关交通管理部门责令改正，并处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_56daf865b7ca_50 := inBand 100000 300000
theorem rule_56daf865b7ca_50 (fen : Nat) :
    check_56daf865b7ca_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_56daf865b7ca_50 99999, check_56daf865b7ca_50 100000, check_56daf865b7ca_50 300000, check_56daf865b7ca_50 300001) =
    (false, true, true, false) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第五十一条　违反本条例第三十六条第一款规定，擅自关闭建筑垃圾固定消纳场或者拒绝受纳建筑垃圾的，由城市管理行政主管部门责令改正，并处以五千元以上二万元以下罚款。
违反本条例第三十八条第二款规定的，由城市管理行政主管部门责令改正，并处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_56daf865b7ca_51 := inBand 500000 2000000
theorem rule_56daf865b7ca_51 (fen : Nat) :
    check_56daf865b7ca_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_56daf865b7ca_51 499999, check_56daf865b7ca_51 500000, check_56daf865b7ca_51 2000000, check_56daf865b7ca_51 2000001) =
    (false, true, true, false) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第五十二条　单位违反本条例第三十七条第二款规定，未经许可擅自受纳建筑垃圾的，由城市管理行政主管部门责令改正，并处以五千元以上二万元以下罚款。
个人从事前款规定行为的，由城市管理行政主管部门责令改正，并处以一千元以上三千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_56daf865b7ca_52 := inBand 500000 2000000
theorem rule_56daf865b7ca_52 (fen : Nat) :
    check_56daf865b7ca_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_56daf865b7ca_52 499999, check_56daf865b7ca_52 500000, check_56daf865b7ca_52 2000000, check_56daf865b7ca_52 2000001) =
    (false, true, true, false) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文
第三十一条　未经批准，禁止在夜间从事产生环境噪声污染的建设施工活动。
符合下列条件之一，确需在夜间进行产生环境噪声污染施工活动的，建设单位、施工单位应当在施工作业前，向市或者区（市）县住建主管部门申请办理《夜间施工许可证》：
（一）因生产工艺要求需要连续施工的；
（二）新建、改建、扩建城市道路、轨道交通、供水、排水等市政基础设施，需要占用或者挖掘城市道路的；
（三）在三环路范围内实施基坑开挖以及相应的清运渣土、砂石装载作业的。
住建主管部门应当在收到申请之日起三个工作日内作出决定，并书面通知申请人；不予批准的，应当说明理由。
经批准在夜间施工作业的，施工单位应当在批准的时间内施工，并在施工现场进出口的显著位置公示《夜间施工许可证》，公告附近居民。施工单位在施工时应当采取降噪措施，防治噪声污染，不得采取捶打、敲击、金属切割等易产生高噪音的作业方式。
工作日数余量 · 「三个工作日内」
-/
def check_d299359a93b4_31 := remaining .workday 3
theorem rule_d299359a93b4_31 (used : Nat) :
    (∃ r : Int, check_d299359a93b4_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d299359a93b4_31 .workday 2, check_d299359a93b4_31 .workday 3, check_d299359a93b4_31 .workday 4, check_d299359a93b4_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文
第三十四条　禁止在施工现场内从事下列行为：
（一）临空抛撒建筑垃圾等废弃物；
（二）在规定的限制区域内现场搅拌混凝土或者砂浆；
（三）使用袋装水泥；
（四）无符合规定装置熔融沥青；
（五）焚烧油毡、油漆、建筑垃圾、生活垃圾等物质；
（六）违反规定使用燃煤等非清洁能源；
（七）法律、法规、规章禁止的其他污染大气环境的行为。
禁止行为 · 「禁止在施工现场内从事下列行为：」
-/
def check_d299359a93b4_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d299359a93b4_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d299359a93b4_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d299359a93b4_34, and_assoc]
example : (check_d299359a93b4_34 false false false false false false false, check_d299359a93b4_34 false false false false false false true, check_d299359a93b4_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文
第四十四条　违反本条例第三十条第一款规定的，责令停止施工作业活动，并处二万元以上五万元以下的罚款；拒不改正的，责令停止施工，并处十万元以上二十万元以下的罚款。
违反本条例第三十一条第一款规定，擅自在夜间施工的，责令改正，并处一万元以上三万元以下的罚款；拒不改正的，责令停止施工，并处五万元以上十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d299359a93b4_44 := inBand 2000000 5000000
theorem rule_d299359a93b4_44 (fen : Nat) :
    check_d299359a93b4_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d299359a93b4_44 1999999, check_d299359a93b4_44 2000000, check_d299359a93b4_44 5000000, check_d299359a93b4_44 5000001) =
    (false, true, true, false) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文
第四十五条　违反本条例第二十条、第二十二条第二款或者第三十三条规定的，责令改正，并处二万元以上十万元以下的罚款；拒不改正的，责令停工整治。
违反本条例规定，从事第三十四条第一至六项规定行为之一的，责令改正，并处二万元以上五万元以下的罚款；拒不改正的，责令停止施工。
违反本条例第三十五条规定的，责令停止施工，并处五万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d299359a93b4_45 := inBand 2000000 10000000
theorem rule_d299359a93b4_45 (fen : Nat) :
    check_d299359a93b4_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d299359a93b4_45 1999999, check_d299359a93b4_45 2000000, check_d299359a93b4_45 10000000, check_d299359a93b4_45 10000001) =
    (false, true, true, false) := by decide

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文
第三十一条　本条例自2005年6月6日起施行。
施行日 · 「本条例自2005年6月6日起施行。」
-/
def check_f8cb3d6c8e7b_31 := reached 20050606
theorem rule_f8cb3d6c8e7b_31 (d : Nat) (h : check_f8cb3d6c8e7b_31 d) (later : Nat) (le : d ≤ later) :
    check_f8cb3d6c8e7b_31 later := reached_later h le
example : ¬ check_f8cb3d6c8e7b_31 20050605 ∧ check_f8cb3d6c8e7b_31 20050606 := by
  unfold check_f8cb3d6c8e7b_31 reached
  decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第十一条　有下列情形之一的，不得设置户外广告：
（一）危及建（构）筑物使用安全的；
（二）利用交通安全设施、交通标志、地名标志物的；
（三）妨碍交通安全设施、交通标志正常使用的；
（四）影响市政设施正常使用的；
（五）影响消防救援的；
（六）利用临街建筑物玻璃的；
（七）利用建筑物屋顶的；
（八）利用树木或者损毁绿地的；
（九）利用横跨城市道路的过街天桥等交通设施的；
（十）法律、法规以及规划禁止设置户外广告的其他情形。
在市辖区和市人民政府确定的特定区域范围内，除公共汽车候车亭和停靠站点牌（桩）外，禁止利用信息亭、电话亭、客运出租汽车停靠站点牌等其他地面市政设施新设置户外广告。原已设置的户外广告期满后，设置人应当在期满之日起二十日内自行拆除,并将市政设施恢复原状。
日数余量 · 「二十日内」
-/
def check_1d3a7abe210d_11 := remaining .day 20
theorem rule_1d3a7abe210d_11 (used : Nat) :
    (∃ r : Int, check_1d3a7abe210d_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1d3a7abe210d_11 .day 19, check_1d3a7abe210d_11 .day 20, check_1d3a7abe210d_11 .day 21, check_1d3a7abe210d_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第十九条　户外广告设置许可期限不得超过三年。期满需继续设置的，设置人应当在期满前三十日内向原审批部门提出延期设置申请。期满后不再设置或者未取得延期设置许可的，设置人应当在期满之日起二十日内自行拆除户外广告及其设施,并将载体恢复原状。
日数余量 · 「二十日内」
-/
def check_1d3a7abe210d_19 := remaining .day 20
theorem rule_1d3a7abe210d_19 (used : Nat) :
    (∃ r : Int, check_1d3a7abe210d_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1d3a7abe210d_19 .day 19, check_1d3a7abe210d_19 .day 20, check_1d3a7abe210d_19 .day 21, check_1d3a7abe210d_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第二十三条　申请设置临时户外广告的，交通运输行政主管部门或者区（市）县城市管理行政主管部门应当在收到临时户外广告设置申请之日起五日内作出许可或者不予许可的决定。
临时户外广告设置期限应当与批准的活动期限一致，设置人应当在设置期满后三日内将其拆除，并将载体恢复原状。
日数余量 · 「五日内」
-/
def check_1d3a7abe210d_23 := remaining .day 5
theorem rule_1d3a7abe210d_23 (used : Nat) :
    (∃ r : Int, check_1d3a7abe210d_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1d3a7abe210d_23 .day 4, check_1d3a7abe210d_23 .day 5, check_1d3a7abe210d_23 .day 6, check_1d3a7abe210d_23 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第三十五条　违反本条例第十五条第一款或者第二十条规定的，责令限期拆除，并处以三万元以上五万元以下罚款。
户外广告设施设置期满应当拆除而未在规定期限内拆除的，由城市管理行政主管部门按照前款规定处理；位于公路及其两侧建筑控制区范围内的，由交通运输行政主管部门按照本条例第三十四条第一款的规定处理。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_1d3a7abe210d_35 := inBand 3000000 5000000
theorem rule_1d3a7abe210d_35 (fen : Nat) :
    check_1d3a7abe210d_35 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_1d3a7abe210d_35 2999999, check_1d3a7abe210d_35 3000000, check_1d3a7abe210d_35 5000000, check_1d3a7abe210d_35 5000001) =
    (false, true, true, false) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第三十六条　违反本条例第二十一条规定的，由工商行政管理部门责令改正，并处以五千元以上一万元以下罚款。
违反本条例第二十二条或者第二十三条第二款规定的，责令限期拆除，并处以一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_1d3a7abe210d_36 := inBand 500000 1000000
theorem rule_1d3a7abe210d_36 (fen : Nat) :
    check_1d3a7abe210d_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_1d3a7abe210d_36 499999, check_1d3a7abe210d_36 500000, check_1d3a7abe210d_36 1000000, check_1d3a7abe210d_36 1000001) =
    (false, true, true, false) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第三十八条　违反本条例第二十六条规定的，责令限期改正，并处以五千元以上一万元以下罚款。
违反本条例第二十七条规定的，责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_1d3a7abe210d_38 := inBand 500000 1000000
theorem rule_1d3a7abe210d_38 (fen : Nat) :
    check_1d3a7abe210d_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_1d3a7abe210d_38 499999, check_1d3a7abe210d_38 500000, check_1d3a7abe210d_38 1000000, check_1d3a7abe210d_38 1000001) =
    (false, true, true, false) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第三十九条　违反本条例第二十八条第一款、第三十一条或者第三十二条规定的，由城市管理行政主管部门责令限期拆除或者改正；拒不拆除或者改正的，处以一千元以上三千元以下罚款。
违反本条例第三十三条规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_1d3a7abe210d_39 := inBand 100000 300000
theorem rule_1d3a7abe210d_39 (fen : Nat) :
    check_1d3a7abe210d_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_1d3a7abe210d_39 99999, check_1d3a7abe210d_39 100000, check_1d3a7abe210d_39 300000, check_1d3a7abe210d_39 300001) =
    (false, true, true, false) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第九条　保修期满后，业主为房屋使用安全责任人。房屋属国有或者集体所有的，其所有权行使人为房屋使用安全责任人。
业主的确认以不动产登记簿记载为准。尚未办理房屋所有权登记，但有下列情形之一的，视为业主：
（一）因合法建造、继承、人民政府的征收决定或者人民法院、仲裁机构的法律文书等，依法取得房屋所有权的人；
（二）基于与开发建设单位之间的商品房买卖民事法律行为，已经合法占有房屋的人。
任一情形 · 「尚未办理房屋所有权登记，但有下列情形之一的，视为业主：」
-/
def check_fdf4e9e1e583_9 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fdf4e9e1e583_9 (x1 x2 : Bool) :
    check_fdf4e9e1e583_9 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fdf4e9e1e583_9]
example : (check_fdf4e9e1e583_9 false false, check_fdf4e9e1e583_9 false true, check_fdf4e9e1e583_9 true false) =
    (false, true, true) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第十条　有下列情形之一的，居住权人、房屋承租人、借用人等房屋占有、使用人为房屋使用安全责任人：
（一）业主下落不明；
（二）房屋权属不清；
（三）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一的，居住权人、房屋承租人、借用人等房屋占有、使用人为房屋使用安全责任人：」
-/
def check_fdf4e9e1e583_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fdf4e9e1e583_10 (x1 x2 x3 : Bool) :
    check_fdf4e9e1e583_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fdf4e9e1e583_10, and_assoc]
example : (check_fdf4e9e1e583_10 false false false, check_fdf4e9e1e583_10 false false true, check_fdf4e9e1e583_10 true false false) =
    (false, true, true) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第二十七条　实施房屋装修、改造和维修加固有下列情形之一的，应当向房屋所在地的区（市）县房屋使用安全管理部门提出书面申请，经批准取得《房屋结构安全批准书》后方可实施：
（一）拆改房屋结构；
（二）增加夹层；
（三）其他可能影响房屋整体性、抗震性和结构安全的行为。
任一情形 · 「实施房屋装修、改造和维修加固有下列情形之一的，应当向房屋所在地的区（市）县房屋使用安全管理部门提出书面申请，经批准取得《房屋结构安全批准书》后方可实施：」
-/
def check_fdf4e9e1e583_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fdf4e9e1e583_27 (x1 x2 x3 : Bool) :
    check_fdf4e9e1e583_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fdf4e9e1e583_27, and_assoc]
example : (check_fdf4e9e1e583_27 false false false, check_fdf4e9e1e583_27 false false true, check_fdf4e9e1e583_27 true false false) =
    (false, true, true) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第三十条　申请人应当按照《房屋结构安全批准书》批准的项目和设计方案进行施工。
申请人要求变更批准项目的，应当及时提出变更申请，并提交变更后的设计方案、施工图等有关资料。房屋使用安全管理部门应当自收到变更申请之日起五日内依法办理变更批准手续。
日数余量 · 「自收到变更申请之日起五日内」
-/
def check_fdf4e9e1e583_30 := remaining .day 5
theorem rule_fdf4e9e1e583_30 (used : Nat) :
    (∃ r : Int, check_fdf4e9e1e583_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_fdf4e9e1e583_30 .day 4, check_fdf4e9e1e583_30 .day 5, check_fdf4e9e1e583_30 .day 6, check_fdf4e9e1e583_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第三十二条　房屋使用安全责任人应当在《房屋结构安全批准书》批准的项目施工完毕后五日内，组织设计、施工、监理单位进行验收，验收合格后方可投入使用。
房屋使用安全责任人应当自验收合格之日起十五日内，向作出批准决定的房屋使用安全管理部门备案。
日数余量 · 「自验收合格之日起十五日内」
-/
def check_fdf4e9e1e583_32 := remaining .day 15
theorem rule_fdf4e9e1e583_32 (used : Nat) :
    (∃ r : Int, check_fdf4e9e1e583_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fdf4e9e1e583_32 .day 14, check_fdf4e9e1e583_32 .day 15, check_fdf4e9e1e583_32 .day 16, check_fdf4e9e1e583_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第五十条　违反本条例第二十六条第一项、第二项、第三项或者第四项规定的，由房屋使用安全管理部门责令其停止违法行为、恢复原状，拒不改正，属住宅的，处以一万元以上五万元以下罚款；属非住宅的，处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fdf4e9e1e583_50 := inBand 1000000 5000000
theorem rule_fdf4e9e1e583_50 (fen : Nat) :
    check_fdf4e9e1e583_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fdf4e9e1e583_50 999999, check_fdf4e9e1e583_50 1000000, check_fdf4e9e1e583_50 5000000, check_fdf4e9e1e583_50 5000001) =
    (false, true, true, false) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第五十一条　违反本条例第二十七条、第三十条第一款规定，擅自进行装修、改造、维修加固或者未按《房屋结构安全批准书》批准的设计方案施工的，由房屋使用安全管理部门责令其停止施工、限期改正。拒不改正，属住宅的，处以一千元以上五千元以下罚款；属非住宅的，处以一万元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fdf4e9e1e583_51 := inBand 100000 500000
theorem rule_fdf4e9e1e583_51 (fen : Nat) :
    check_fdf4e9e1e583_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fdf4e9e1e583_51 99999, check_fdf4e9e1e583_51 100000, check_fdf4e9e1e583_51 500000, check_fdf4e9e1e583_51 500001) =
    (false, true, true, false) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第五十二条　违反本条例第三十一条第一款规定，未将《房屋结构安全批准书》张贴或者悬挂在施工现场的，由房屋使用安全管理部门责令其改正。
物业服务企业或者其他管理人违反本条例第三十一条第三款规定，未履行告知或者报告义务的，由房屋使用安全管理部门处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_fdf4e9e1e583_52 := inBand 300000 1000000
theorem rule_fdf4e9e1e583_52 (fen : Nat) :
    check_fdf4e9e1e583_52 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_fdf4e9e1e583_52 299999, check_fdf4e9e1e583_52 300000, check_fdf4e9e1e583_52 1000000, check_fdf4e9e1e583_52 1000001) =
    (false, true, true, false) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第五十三条　违反本条例第三十二条第一款规定，未组织房屋结构安全竣工验收或者房屋结构安全竣工验收不合格投入使用的，由房屋使用安全管理部门责令其限期改正，拒不改正，属住宅的，处以三千元以上一万元以下罚款；属非住宅的，处以一万元以上五万元以下的罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_fdf4e9e1e583_53 := inBand 300000 1000000
theorem rule_fdf4e9e1e583_53 (fen : Nat) :
    check_fdf4e9e1e583_53 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_fdf4e9e1e583_53 299999, check_fdf4e9e1e583_53 300000, check_fdf4e9e1e583_53 1000000, check_fdf4e9e1e583_53 1000001) =
    (false, true, true, false) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第五十五条　房屋安全鉴定机构有下列行为之一的，由房屋使用安全管理部门责令其限期改正，处以一万元以上三万元以下罚款；情节恶劣或者造成严重后果的，取消或者提请有关机关取消其鉴定资格，并处以五万元以上十万元以下罚款：
（一）不具备资质条件而从事房屋安全鉴定活动的；
（二）故意将安全房屋鉴定为存在安全隐患房屋的；
（三）因过失将存在安全隐患房屋鉴定为安全房屋，并在鉴定报告有效时限内发生事故的；
（四）违反本条例第三十九条第一款规定，未按时向房屋使用安全管理部门报送鉴定报告的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fdf4e9e1e583_55 := inBand 1000000 3000000
theorem rule_fdf4e9e1e583_55 (fen : Nat) :
    check_fdf4e9e1e583_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fdf4e9e1e583_55 999999, check_fdf4e9e1e583_55 1000000, check_fdf4e9e1e583_55 3000000, check_fdf4e9e1e583_55 3000001) =
    (false, true, true, false) := by decide

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文
第十七条　政务部门和公共服务组织应当建立健全本行业、本领域公共数据质量管理体系，加强数据质量管理，确保数据真实、准确、完整。
公共数据管理部门应当组织开展公共数据的质量监督，对数据质量进行实时监测和定期评估，并建立异议与更正管理机制。
政务部门和公共服务组织对共享获取的公共数据有疑义或者发现错误的，应当在发现问题之日起五个工作日内反馈数据提供单位予以校核，提供单位应当及时予以处理和回复。
工作日数余量 · 「五个工作日内」
-/
def check_d102e837a934_17 := remaining .workday 5
theorem rule_d102e837a934_17 (used : Nat) :
    (∃ r : Int, check_d102e837a934_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d102e837a934_17 .workday 4, check_d102e837a934_17 .workday 5, check_d102e837a934_17 .workday 6, check_d102e837a934_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文
第四十六条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_d102e837a934_46 := reached 20240901
theorem rule_d102e837a934_46 (d : Nat) (h : check_d102e837a934_46 d) (later : Nat) (le : d ≤ later) :
    check_d102e837a934_46 later := reached_later h le
example : ¬ check_d102e837a934_46 20240831 ∧ check_d102e837a934_46 20240901 := by
  unfold check_d102e837a934_46 reached
  decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第三十八条　有下列行为之一的，由监察机关或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）未依法实施监督管理，以及在文明城市、文明单位、文明校园等创建活动中不履行或者不正确履行职责的；
（二）对相关设施疏于管理和维护，致使设施损坏或者丧失功能的；
（三）未依法及时受理投诉或者未及时对投诉事项进行处理的；
（四）其他未正确履行文明行为促进工作相关职责的。
任一情形 · 「有下列行为之一的，由监察机关或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_fb6b8ec3676f_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fb6b8ec3676f_38 (x1 x2 x3 x4 : Bool) :
    check_fb6b8ec3676f_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fb6b8ec3676f_38, and_assoc]
example : (check_fb6b8ec3676f_38 false false false false, check_fb6b8ec3676f_38 false false false true, check_fb6b8ec3676f_38 true false false false) =
    (false, true, true) := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第四十三条　本条例自2022年12月 1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_fb6b8ec3676f_43 := reached 20221201
theorem rule_fb6b8ec3676f_43 (d : Nat) (h : check_fb6b8ec3676f_43 d) (later : Nat) (le : d ≤ later) :
    check_fb6b8ec3676f_43 later := reached_later h le
example : ¬ check_fb6b8ec3676f_43 20221130 ∧ check_fb6b8ec3676f_43 20221201 := by
  unfold check_fb6b8ec3676f_43 reached
  decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第十一条　在地下文物埋藏区、地下文物重点监测区内进行建设的新供地项目，土地储备机构应当在土地入库前向市文物主管部门申请办理地下文物调查勘探发掘手续；其他用地项目，建设单位应当在申请项目生成前向市文物主管部门申请办理地下文物调查勘探发掘手续，并持文物调查勘探发掘完毕证明申请办理建设工程规划许可。
在前款规定区域外实施建设时，建设单位应当事先会同市文物主管部门在工程范围内有可能埋藏文物的区域进行文物调查或者勘探工作。调查、勘探中发现文物的，由市文物主管部门在调查勘探结束后十个工作日内提出处理办法。
工作日数余量 · 「十个工作日内」
-/
def check_188a14e6b874_11 := remaining .workday 10
theorem rule_188a14e6b874_11 (used : Nat) :
    (∃ r : Int, check_188a14e6b874_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_188a14e6b874_11 .workday 9, check_188a14e6b874_11 .workday 10, check_188a14e6b874_11 .workday 11, check_188a14e6b874_11 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第十三条　在建设工程或者农业生产中，任何单位或者个人发现文物，应当立即停止施工、生产，保护好现场，并报告所在地文物主管部门。文物主管部门在接到报告后，如无特殊情况，应当在二十四小时内赶赴现场，并在七日内提出处理意见，发现重要文物的应当及时依法上报国务院文物主管部门、四川省文物主管部门。有关单位和个人应当积极配合考古发掘单位，及时进行文物清理发掘。
依照前款规定发现的文物，任何单位或者个人不得哄抢、私分、藏匿。
日数余量 · 「七日内」
-/
def check_188a14e6b874_13 := remaining .day 7
theorem rule_188a14e6b874_13 (used : Nat) :
    (∃ r : Int, check_188a14e6b874_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_188a14e6b874_13 .day 6, check_188a14e6b874_13 .day 7, check_188a14e6b874_13 .day 8, check_188a14e6b874_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第二十四条　为制作出版物、音像制品等拍摄文物保护单位、馆藏文物的，或者在文物保护单位内举办临时性大型活动的，应当经文物保护单位、文物收藏单位同意，签署相关协议，明确文物保护措施和责任，保证文物安全。文物保护单位和文物收藏单位应当于拍摄工作完成或者活动结束后十个工作日内，将相关情况向相应文物主管部门报告。
工作日数余量 · 「十个工作日内」
-/
def check_188a14e6b874_24 := remaining .workday 10
theorem rule_188a14e6b874_24 (used : Nat) :
    (∃ r : Int, check_188a14e6b874_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_188a14e6b874_24 .workday 9, check_188a14e6b874_24 .workday 10, check_188a14e6b874_24 .workday 11, check_188a14e6b874_24 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第三十条　市和区（市）县司法机关、行政执法部门依法没收的文物，应当妥善保管，并在结案后三十日内无偿移交国务院文物主管部门、四川省文物主管部门指定的国有文物收藏单位收藏保管。
日数余量 · 「三十日内」
-/
def check_188a14e6b874_30 := remaining .day 30
theorem rule_188a14e6b874_30 (used : Nat) :
    (∃ r : Int, check_188a14e6b874_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_188a14e6b874_30 .day 29, check_188a14e6b874_30 .day 30, check_188a14e6b874_30 .day 31, check_188a14e6b874_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第三十四条　违反本条例第十一条规定，建设单位在建设开工前不进行文物调查勘探的，由市、区（市）县文物主管部门责令停工，并处五万元以上二十万元以下的罚款。
违反本条例第十三条第一款规定，任何单位或者个人在建设工程或者农业生产中发现文物后不停工、不保护现场，造成文物损毁的，由市、区（市）县文物主管部门处二十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_188a14e6b874_34 := inBand 5000000 20000000
theorem rule_188a14e6b874_34 (fen : Nat) :
    check_188a14e6b874_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_188a14e6b874_34 4999999, check_188a14e6b874_34 5000000, check_188a14e6b874_34 20000000, check_188a14e6b874_34 20000001) =
    (false, true, true, false) := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第三十六条　违反本条例第二十一条规定，擅自修缮、迁移、拆除、原址重建不可移动文物的，由市、区（市）县文物主管部门责令改正；造成严重后果的，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_188a14e6b874_36 := inBand 20000000 50000000
theorem rule_188a14e6b874_36 (fen : Nat) :
    check_188a14e6b874_36 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_188a14e6b874_36 19999999, check_188a14e6b874_36 20000000, check_188a14e6b874_36 50000000, check_188a14e6b874_36 50000001) =
    (false, true, true, false) := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第四十条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_188a14e6b874_40 := reached 20200801
theorem rule_188a14e6b874_40 (d : Nat) (h : check_188a14e6b874_40 d) (later : Nat) (le : d ≤ later) :
    check_188a14e6b874_40 later := reached_later h le
example : ¬ check_188a14e6b874_40 20200731 ∧ check_188a14e6b874_40 20200801 := by
  unfold check_188a14e6b874_40 reached
  decide

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文
第二十五条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_ebf144c54044_25 := reached 20251201
theorem rule_ebf144c54044_25 (d : Nat) (h : check_ebf144c54044_25 d) (later : Nat) (le : d ≤ later) :
    check_ebf144c54044_25 later := reached_later h le
example : ¬ check_ebf144c54044_25 20251130 ∧ check_ebf144c54044_25 20251201 := by
  unfold check_ebf144c54044_25 reached
  decide

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文
第九条　父母或者其他监护人不得有下列行为：
（一）提供机动车辆给未成年人驾驶；
（二）将未满6周岁的未成年人留在无人看护的场所或委托给无看管能力者看管；
（三）剥夺、限制未成年人的人身自由。
禁止行为 · 「父母或者其他监护人不得有下列行为：」
-/
def check_999769ae7558_9 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_999769ae7558_9 (x1 x2 x3 : Bool) :
    check_999769ae7558_9 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_999769ae7558_9, and_assoc]
example : (check_999769ae7558_9 false false false, check_999769ae7558_9 false false true, check_999769ae7558_9 true false false) =
    (false, true, true) := by decide

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文
第六十一条　本条例自2007年12月1日起施行。
施行日 · 「本条例自2007年12月1日起施行。」
-/
def check_999769ae7558_61 := reached 20071201
theorem rule_999769ae7558_61 (d : Nat) (h : check_999769ae7558_61 d) (later : Nat) (le : d ≤ later) :
    check_999769ae7558_61 later := reached_later h le
example : ¬ check_999769ae7558_61 20071130 ∧ check_999769ae7558_61 20071201 := by
  unfold check_999769ae7558_61 reached
  decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第二十一条　有下列情形之一的，不得收取机动车停放服务费：
（一）军用车辆和执行公务的警用车辆、消防车辆；
（二）正在执行任务的救护车、救灾车、工程救险车等特种车辆；
（三）残疾人出示本人残疾人证并驾驶符合本人机动车驾驶证准驾车型的车辆，在各类非住宅小区停车场停放时免收停车费；
（四）停放时间不足十五分钟的；
（五）在夜间不影响交通通行安全前提下，施划和调整的部分道路临时停车泊位；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，不得收取机动车停放服务费：」
-/
def check_7ec8d810156a_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7ec8d810156a_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7ec8d810156a_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7ec8d810156a_21, and_assoc]
example : (check_7ec8d810156a_21 false false false false false false, check_7ec8d810156a_21 false false false false false true, check_7ec8d810156a_21 true false false false false false) =
    (false, true, true) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第三十七条　禁止在道路临时停车泊位内实施下列行为：
（一）擅自设置、拆除、损坏停车泊位和停车标志标线等停车设施与设备；
（二）擅自在停车泊位内设置地桩、地锁等障碍物；
（三）不按停车泊位标示的方向停放，跨越或者超出停车泊位停放；
（四）其他非法占用、损坏或者改造道路临时停车泊位，影响停车泊位正常使用的行为。
禁止行为 · 「禁止在道路临时停车泊位内实施下列行为：」
-/
def check_7ec8d810156a_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7ec8d810156a_37 (x1 x2 x3 x4 : Bool) :
    check_7ec8d810156a_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7ec8d810156a_37, and_assoc]
example : (check_7ec8d810156a_37 false false false false, check_7ec8d810156a_37 false false false true, check_7ec8d810156a_37 true false false false) =
    (false, true, true) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第四十二条　有下列情形之一的，公安机关应当对道路临时停车泊位调整或者撤销：
（一）城市道路车辆通行状况发生变化，道路临时停车泊位设置已影响车辆、行人正常通行的；
（二）周边其他停车场的泊位数量已能满足该区域的停车需求，无需额外设置泊位的；
（三）道路临时停车泊位利用率过低的；
（四）设置道路临时停车泊位的道路条件发生改变的；
（五）法律、法规禁止机动车临时停放的。
任一情形 · 「有下列情形之一的，公安机关应当对道路临时停车泊位调整或者撤销：」
-/
def check_7ec8d810156a_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7ec8d810156a_42 (x1 x2 x3 x4 x5 : Bool) :
    check_7ec8d810156a_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7ec8d810156a_42, and_assoc]
example : (check_7ec8d810156a_42 false false false false false, check_7ec8d810156a_42 false false false false true, check_7ec8d810156a_42 true false false false false) =
    (false, true, true) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第四十五条　违反本条例第十一条第一款第三项规定，未按照规定设置、标明残疾人专用停车泊位的，由市或者区（市）县住建主管部门责令限期改正；逾期未改正的，由市或者区（市）县城市综合执法主管部门处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_7ec8d810156a_45 := inBand 500000 1000000
theorem rule_7ec8d810156a_45 (fen : Nat) :
    check_7ec8d810156a_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7ec8d810156a_45 499999, check_7ec8d810156a_45 500000, check_7ec8d810156a_45 1000000, check_7ec8d810156a_45 1000001) =
    (false, true, true, false) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第四十六条　停车场经营者违反本条例第二十六条、第二十七条或者第三十四条规定，未按照规定办理备案或者变更备案的，由市或者区（市）县交通运输主管部门责令限期改正；逾期未改正的，处五千元以上两万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_7ec8d810156a_46 := inBand 500000 2000000
theorem rule_7ec8d810156a_46 (fen : Nat) :
    check_7ec8d810156a_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7ec8d810156a_46 499999, check_7ec8d810156a_46 500000, check_7ec8d810156a_46 2000000, check_7ec8d810156a_46 2000001) =
    (false, true, true, false) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第四十七条　停车场经营者有下列情形之一的，由市或者区（市）县交通运输主管部门按照下列规定处罚：
（一）违反本条例第二十八条第一项规定，未公示监督电话、备案证明的，责令限期改正；逾期未改正的，处五百元以上两千元以下罚款；
（二）违反本条例第二十八条第三项或者第四项规定的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款；
（三）违反本条例第二十八条第七项规定的，责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
停车场经营者违反本条例第二十八条第一项或者第二项规定，未公示收费标准（含免费情形）、未按照公示的收费标准收费的，由市或者区（市）县市场监管部门依据价格管理领域法律、法规和相关规定处理。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_7ec8d810156a_47 := inBand 50000 200000
theorem rule_7ec8d810156a_47 (fen : Nat) :
    check_7ec8d810156a_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7ec8d810156a_47 49999, check_7ec8d810156a_47 50000, check_7ec8d810156a_47 200000, check_7ec8d810156a_47 200001) =
    (false, true, true, false) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第五十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_7ec8d810156a_52 := reached 20240301
theorem rule_7ec8d810156a_52 (d : Nat) (h : check_7ec8d810156a_52 d) (later : Nat) (le : d ≤ later) :
    check_7ec8d810156a_52 later := reached_later h le
example : ¬ check_7ec8d810156a_52 20240229 ∧ check_7ec8d810156a_52 20240301 := by
  unfold check_7ec8d810156a_52 reached
  decide

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文
第五十二条　违反本条例第四十条第三款规定，水电站未按照规定设置下泄生态流量在线监控、监测装置的，或者未按照规定与水行政主管部门的监管平台联网的，由水行政主管部门责令限期改正，处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_709a0cf85ff7_52 := inBand 2000000 20000000
theorem rule_709a0cf85ff7_52 (fen : Nat) :
    check_709a0cf85ff7_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_709a0cf85ff7_52 1999999, check_709a0cf85ff7_52 2000000, check_709a0cf85ff7_52 20000000, check_709a0cf85ff7_52 20000001) =
    (false, true, true, false) := by decide

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文
第二十九条　实施施工降水的，应当在实施施工前，向有管辖权的水行政主管部门提交取水申请书、建设项目施工许可证复印件以及论证通过的专项降水设计，获得批准之后实施施工降水。
水行政主管部门应当在受理施工降水申请手续后的十五个工作日内作出是否批准的决定；取水工程应当经水行政主管部门验收合格并核发取水许可证后，建设单位或者施工单位方可取水。
鼓励建设单位有效利用施工降水。
工作日数余量 · 「十五个工作日内」
-/
def check_a0564e1806c3_29 := remaining .workday 15
theorem rule_a0564e1806c3_29 (used : Nat) :
    (∃ r : Int, check_a0564e1806c3_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a0564e1806c3_29 .workday 14, check_a0564e1806c3_29 .workday 15, check_a0564e1806c3_29 .workday 16, check_a0564e1806c3_29 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文
第二十五条　本条例自2009年12月4日起施行。
施行日 · 「本条例自2009年12月4日起施行。」
-/
def check_f7b7ac4345d5_25 := reached 20091204
theorem rule_f7b7ac4345d5_25 (d : Nat) (h : check_f7b7ac4345d5_25 d) (later : Nat) (le : d ≤ later) :
    check_f7b7ac4345d5_25 later := reached_later h le
example : ¬ check_f7b7ac4345d5_25 20091203 ∧ check_f7b7ac4345d5_25 20091204 := by
  unfold check_f7b7ac4345d5_25 reached
  decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第十五条　申请人有下列情形之一的，免于经济困难审查：
（一）重点优抚对象（享受抚恤和生活补助的人员）；
（二）纳入享受最低生活保障待遇范围的城乡低保对象、城乡特困人员、孤儿；
（三）在社会福利机构由政府供养的或者在救助管理机构接受救助的；
（四）无固定生活来源的残疾人、老年人、患有严重疾病的人；
（五）在本市行政区域内务工的农民因请求支付劳动报酬、经济补偿或者工伤赔偿的；
（六）因遭受自然灾害或者其他不可抗力正在接受社会救济的；
（七）申请的法律援助事项已经获得公安机关、人民检察院、人民法院司法救助的；
（八）因见义勇为行为、实施志愿服务行为或者为保护社会公共利益致使其合法权益受到损害请求赔偿或者补偿的；
（九）义务兵、供给制学员以及军属，执行作战、重大非战争军事行动任务的军人以及军属，烈士、因公牺牲或者病故的军人、人民警察、消防救援人员的遗属；军队中的文职人员、非现役公勤人员、在编职工，由军队管理的离退休人员，以及执行军事任务的预备役人员和其他人员，参照军人条件执行；
（十）法律法规以及国家政策规定的其他情形。
任一情形 · 「申请人有下列情形之一的，免于经济困难审查：」
-/
def check_05f22fa19209_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_05f22fa19209_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_05f22fa19209_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_05f22fa19209_15, and_assoc]
example : (check_05f22fa19209_15 false false false false false false false false false false, check_05f22fa19209_15 false false false false false false false false false true, check_05f22fa19209_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第二十条　申请人申请法律援助需要提交的经济困难证明，由其户籍所在地或者经常居住地的街道办事处、镇人民政府出具，或者由申请人采取书面形式作出承诺。
街道办事处、镇人民政府应当在收到申请人要求出具经济困难证明的申请，或者法律援助机构发出的申请人书面承诺协助核查函之日起三个工作日内，对符合经济困难标准的，出具证明或者回函；对不符合标准的，书面告知申请人或者法律援助机构，并说明理由。
经济困难证明应当如实载明申请人家庭成员、就业状况、家庭人均收入、家庭财产等情况。
工作日数余量 · 「三个工作日内」
-/
def check_05f22fa19209_20 := remaining .workday 3
theorem rule_05f22fa19209_20 (used : Nat) :
    (∃ r : Int, check_05f22fa19209_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_05f22fa19209_20 .workday 2, check_05f22fa19209_20 .workday 3, check_05f22fa19209_20 .workday 4, check_05f22fa19209_20 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第二十三条　被羁押的犯罪嫌疑人、被告人提出法律援助申请的，公安机关、人民检察院、人民法院应当在收到申请二十四小时内将其申请转交法律援助机构，并于三日内通知申请人的法定代理人、近亲属或者其委托的其他人员协助向法律援助机构提供有关证件、证明等相关材料。犯罪嫌疑人、被告人的法定代理人或者近亲属无法通知的，应当书面告知法律援助机构。
日数余量 · 「三日内」
-/
def check_05f22fa19209_23 := remaining .day 3
theorem rule_05f22fa19209_23 (used : Nat) :
    (∃ r : Int, check_05f22fa19209_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_05f22fa19209_23 .day 2, check_05f22fa19209_23 .day 3, check_05f22fa19209_23 .day 4, check_05f22fa19209_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第二十五条　法律援助机构收到法律援助申请后，应当按照规定进行审查，并在受理申请之日起三个工作日内作出是否提供法律援助的决定，决定书应当发送申请人。属于办案机关转交的犯罪嫌疑人、被告人的法律援助申请，应当同时函告办案机关。
决定不予提供法律援助的，应当书面说明情况，并告知申请人有权向同级司法行政部门提出异议。司法行政部门应当在收到异议申请之日起五个工作日内进行审查并出具答复意见书，申请人对答复意见书不服的，可以提起行政复议或者行政诉讼。
申请人提供的申请材料不齐全的，法律援助机构应当一次性书面告知申请人作出补充或者说明。申请人补充材料、作出说明的时间不计入审查决定期限内。申请人未按要求作出补充或者说明的，视为撤销申请。
工作日数余量 · 「三个工作日内」
-/
def check_05f22fa19209_25 := remaining .workday 3
theorem rule_05f22fa19209_25 (used : Nat) :
    (∃ r : Int, check_05f22fa19209_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_05f22fa19209_25 .workday 2, check_05f22fa19209_25 .workday 3, check_05f22fa19209_25 .workday 4, check_05f22fa19209_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第三十四条　公安机关、人民检察院、人民法院应当自发现符合通知辩护情形案件之日起三日内，通知所在地的同级法律援助机构指派律师为其提供辩护，并将通知辩护公函和采取强制措施决定书、起诉意见书、起诉书、判决书、抗诉书、申诉立案通知书副本或者复印件送交所在地的同级法律援助机构。
通知辩护公函应当载明犯罪嫌疑人或者被告人的姓名、涉嫌的罪名、羁押场所或者住所、通知辩护的理由、办案机关联系人姓名和联系方式等内容。
日数余量 · 「自发现符合通知辩护情形案件之日起三日内」
-/
def check_05f22fa19209_34 := remaining .day 3
theorem rule_05f22fa19209_34 (used : Nat) :
    (∃ r : Int, check_05f22fa19209_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_05f22fa19209_34 .day 2, check_05f22fa19209_34 .day 3, check_05f22fa19209_34 .day 4, check_05f22fa19209_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第三十五条　人民法院自受理强制医疗申请或者发现被告人符合强制医疗条件之日起三日内，对于被申请人或者被告人没有委托诉讼代理人的，应当向所在地的同级法律援助机构送交通知代理公函，通知其指派律师担任被申请人或者被告人的诉讼代理人，为其提供法律援助。
人民检察院申请强制医疗的，人民法院还应当将强制医疗申请书副本或者复印件一并送交法律援助机构。
通知代理公函应当载明被申请人或者被告人的姓名、法定代理人的姓名和联系方式、办案机关联系人姓名和联系方式等内容。
日数余量 · 「自受理强制医疗申请或者发现被告人符合强制医疗条件之日起三日内」
-/
def check_05f22fa19209_35 := remaining .day 3
theorem rule_05f22fa19209_35 (used : Nat) :
    (∃ r : Int, check_05f22fa19209_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_05f22fa19209_35 .day 2, check_05f22fa19209_35 .day 3, check_05f22fa19209_35 .day 4, check_05f22fa19209_35 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第三十七条　在刑事法律援助事项办理过程中，公安机关在撤销案件或者移送审查起诉后，人民检察院在作出提起公诉、不起诉或者撤销案件决定后，人民法院在终止审理或者作出裁决后，以及公安机关、人民检察院、人民法院将案件移送其他机关办理后，应当在五日内将相关法律文书副本或者复印件送达法律援助人员，或者书面告知法律援助人员。
日数余量 · 「五日内」
-/
def check_05f22fa19209_37 := remaining .day 5
theorem rule_05f22fa19209_37 (used : Nat) :
    (∃ r : Int, check_05f22fa19209_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_05f22fa19209_37 .day 4, check_05f22fa19209_37 .day 5, check_05f22fa19209_37 .day 6, check_05f22fa19209_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第四十一条　有下列情形之一的，视为法律援助案件办结：
（一）刑事案件侦查阶段法律援助人员收到移送审查起诉告知书或者撤销案件的相关法律文书；
（二）刑事案件审查起诉阶段法律援助人员收到起诉书或者不起诉决定书；
（三）刑事案件审判阶段或者民事、行政诉讼案件法律援助人员收到判决书、裁定书、调解书等具有结案性质的法律文书；
（四）非诉讼法律事务案件，形成裁决书、赔偿决定书、行政复议决定书、调解书、和解协议等法律文书；
（五）无相关文书的，义务人开始履行义务；
（六）法律援助服务机构或者法律援助人员收到终止法律援助决定函。
任一情形 · 「有下列情形之一的，视为法律援助案件办结：」
-/
def check_05f22fa19209_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_05f22fa19209_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_05f22fa19209_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_05f22fa19209_41, and_assoc]
example : (check_05f22fa19209_41 false false false false false false, check_05f22fa19209_41 false false false false false true, check_05f22fa19209_41 true false false false false false) =
    (false, true, true) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第四十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_05f22fa19209_48 := reached 20200901
theorem rule_05f22fa19209_48 (d : Nat) (h : check_05f22fa19209_48 d) (later : Nat) (le : d ≤ later) :
    check_05f22fa19209_48 later := reached_later h le
example : ¬ check_05f22fa19209_48 20200831 ∧ check_05f22fa19209_48 20200901 := by
  unfold check_05f22fa19209_48 reached
  decide

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文
第三十七条　违反本条例第十二条第一款规定，出具虚假意见或者报告的，由市、县（市、区）人民政府住建主管部门责令改正，处五万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1fe73089caaf_37 := inBand 5000000 10000000
theorem rule_1fe73089caaf_37 (fen : Nat) :
    check_1fe73089caaf_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1fe73089caaf_37 4999999, check_1fe73089caaf_37 5000000, check_1fe73089caaf_37 10000000, check_1fe73089caaf_37 10000001) =
    (false, true, true, false) := by decide

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文
第三十九条　违反本条例第十九条规定，占用避难层的，由市、县（市、区）人民政府消防救援部门责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1fe73089caaf_39 := inBand 500000 5000000
theorem rule_1fe73089caaf_39 (fen : Nat) :
    check_1fe73089caaf_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1fe73089caaf_39 499999, check_1fe73089caaf_39 500000, check_1fe73089caaf_39 5000000, check_1fe73089caaf_39 5000001) =
    (false, true, true, false) := by decide

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文
第四十三条　本条例自2026年11月9日起施行。
施行日 · 「本条例自2026年11月9日起施行。」
-/
def check_1fe73089caaf_43 := reached 20261109
theorem rule_1fe73089caaf_43 (d : Nat) (h : check_1fe73089caaf_43 d) (later : Nat) (le : d ≤ later) :
    check_1fe73089caaf_43 later := reached_later h le
example : ¬ check_1fe73089caaf_43 20261108 ∧ check_1fe73089caaf_43 20261109 := by
  unfold check_1fe73089caaf_43 reached
  decide

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文
第八条　区（市）县民族事务行政主管部门应当在收到经营者齐备的申请材料之日起十个工作日内，对符合规定条件的发给清真食品登记证；对不符合条件的应当书面说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_9deddc531d50_8 := remaining .workday 10
theorem rule_9deddc531d50_8 (used : Nat) :
    (∃ r : Int, check_9deddc531d50_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9deddc531d50_8 .workday 9, check_9deddc531d50_8 .workday 10, check_9deddc531d50_8 .workday 11, check_9deddc531d50_8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文
第十二条　经营者改变名称、生产经营场所、法定代表人或者负责人的，应当在依法办理工商变更登记后三十日内，到原清真食品登记发证机关办理变更登记手续。
区（市）县民族事务行政主管部门应当在收到变更申请之日起五个工作日内，对符合规定条件的办理变更登记；对不符合条件的应当书面说明理由。
经营者被依法注销、吊销营业执照的，由原清真食品登记发证机关注销清真食品登记证。
领取清真食品登记证的生产经营者应当在每年的第一季度内向登记机关书面报送年度生产经营情况。领取清真食品登记证后，连续一年未从事生产经营活动或者未在规定时间内向登记机关书面报送年度生产经营情况的，原登记机关应当注销登记证，并予以公告。
日数余量 · 「三十日内」
-/
def check_9deddc531d50_12 := remaining .day 30
theorem rule_9deddc531d50_12 (used : Nat) :
    (∃ r : Int, check_9deddc531d50_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9deddc531d50_12 .day 29, check_9deddc531d50_12 .day 30, check_9deddc531d50_12 .day 31, check_9deddc531d50_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文
第十四条　未取得食品生产经营许可，从事本规定第九条规定行为的，由食药、工商、质监等行政主管部门按照食品安全管理法律、法规的规定处理。
未取得清真食品登记证的食品生产经营者违反本规定第九条规定的，由区（市）县民族事务行政主管部门责令停止生产、经营，没收违法所得，并处以违法所得一倍以上三倍以下罚款；没有违法所得的，对企业处以三千元以上一万元以下的罚款，对个体工商户处以五百元以上二千元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_9deddc531d50_14 := inBand 300000 1000000
theorem rule_9deddc531d50_14 (fen : Nat) :
    check_9deddc531d50_14 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9deddc531d50_14 299999, check_9deddc531d50_14 300000, check_9deddc531d50_14 1000000, check_9deddc531d50_14 1000001) =
    (false, true, true, false) := by decide

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文
第十五条　清真食品生产经营者违反本规定第十条规定，转让或者出租清真食品登记证的，由区（市）县民族事务行政主管部门责令吊销清真食品登记证，没收违法所得，并处以违法所得一倍以上三倍以下罚款；没有违法所得的，对企业处以三千元以上一万元以下的罚款，对个体工商户处以五百元以上二千元以下的罚款。
清真食品生产经营者违反本规定第十一条规定的，责令改正，并处以一百元以上五百元以下的罚款；拒不改正的，吊销清真食品登记证。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_9deddc531d50_15 := inBand 300000 1000000
theorem rule_9deddc531d50_15 (fen : Nat) :
    check_9deddc531d50_15 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9deddc531d50_15 299999, check_9deddc531d50_15 300000, check_9deddc531d50_15 1000000, check_9deddc531d50_15 1000001) =
    (false, true, true, false) := by decide

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文
第十七条　本规定自2005年5月1日起施行。
施行日 · 「本规定自2005年5月1日起施行。」
-/
def check_9deddc531d50_17 := reached 20050501
theorem rule_9deddc531d50_17 (d : Nat) (h : check_9deddc531d50_17 d) (later : Nat) (le : d ≤ later) :
    check_9deddc531d50_17 later := reached_later h le
example : ¬ check_9deddc531d50_17 20050430 ∧ check_9deddc531d50_17 20050501 := by
  unfold check_9deddc531d50_17 reached
  decide

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文
第五条　任何单位和个人燃放烟花爆竹，不得有下列行为：
（一）在城镇居民集中居住区住宅的阳台、窗口、楼道、屋顶燃放或者抛掷烟花爆竹；
（二）向行人、车辆、航空器、建筑物、构筑物、公共绿化地、地下管网、轨道交通设施及其他公用设施抛掷烟花爆竹；
（三）妨碍行人、车辆、航空器安全通行；
（四）其他危害公共安全、人身安全和破坏生活环境、生态环境的行为。
禁止行为 · 「任何单位和个人燃放烟花爆竹，不得有下列行为：」
-/
def check_700df2560ef4_5 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_700df2560ef4_5 (x1 x2 x3 x4 : Bool) :
    check_700df2560ef4_5 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_700df2560ef4_5, and_assoc]
example : (check_700df2560ef4_5 false false false false, check_700df2560ef4_5 false false false true, check_700df2560ef4_5 true false false false) =
    (false, true, true) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第十四条　禁止下列促销行为：
（一）以促销名义销售烟草制品；
（二）将未成年人作为烟草制品促销对象；
（三）以不正当的竞争手段开展烟草制品促销活动；
（四）法律、法规、规章禁止的其他行为。
禁止行为 · 「禁止下列促销行为：」
-/
def check_ccabcc784b16_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ccabcc784b16_14 (x1 x2 x3 x4 : Bool) :
    check_ccabcc784b16_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ccabcc784b16_14, and_assoc]
example : (check_ccabcc784b16_14 false false false false, check_ccabcc784b16_14 false false false true, check_ccabcc784b16_14 true false false false) =
    (false, true, true) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第二十条　申领烟草专卖零售许可证的企业、个人，应当向区（市）县烟草专卖行政主管部门提交书面申请和材料。
区（市）县烟草专卖行政主管部门应当在受理之日起二十日内对申请者提交的申请材料依法审查并作出决定，对符合条件的发放烟草专卖零售许可证；不予许可的，以书面形式向申请人说明理由。
日数余量 · 「二十日内」
-/
def check_ccabcc784b16_20 := remaining .day 20
theorem rule_ccabcc784b16_20 (used : Nat) :
    (∃ r : Int, check_ccabcc784b16_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ccabcc784b16_20 .day 19, check_ccabcc784b16_20 .day 20, check_ccabcc784b16_20 .day 21, check_ccabcc784b16_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十二条　违反本条例第十条第二款的规定，由烟草专卖行政主管部门按下列规定给予处罚：
（一）非法存储烟草专卖品的，处以所存储烟草专卖品价值百分之五十以上一倍以下的罚款，并可以对违法的烟草制品按其市场批发价格的百分之七十予以收购；
（二）为非法经营烟草专卖品提供存储条件的，没收违法所得，可并处以二千元以上五万元以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_ccabcc784b16_32 := inBand 200000 5000000
theorem rule_ccabcc784b16_32 (fen : Nat) :
    check_ccabcc784b16_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_ccabcc784b16_32 199999, check_ccabcc784b16_32 200000, check_ccabcc784b16_32 5000000, check_ccabcc784b16_32 5000001) =
    (false, true, true, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十三条　违反本条例第十二条的规定，由烟草专卖行政主管部门按下列规定给予处罚：
（一）无烟草专卖零售许可证的企业和个人经营烟草制品零售业务的，处以违法经营烟草制品价值百分之二十以上百分之五十以下的罚款，并可以对违法的烟草制品按其市场批发价格的百分之七十予以收购；
（二）擅自改变经营范围和经营地址的，责令其整改，拒不整改的，可处二百元以上一千元以下的罚款，情节严重的，可吊销其烟草专卖零售许可证；
（三）取得烟草专卖零售许可证的企业和个人未在当地烟草专卖批发企业进货的，处以进货总额百分之五以上百分之十以下的罚款，并可以对违法的烟草制品按其市场批发价格的百分之七十予以收购；
（四）未在经营场所的显著位置设置"吸烟有害健康"和"禁止向未成年人售烟"标识的，责令其整改；拒不整改的，处以五十元以上二百元以下罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_ccabcc784b16_33 := inBand 20000 100000
theorem rule_ccabcc784b16_33 (fen : Nat) :
    check_ccabcc784b16_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ccabcc784b16_33 19999, check_ccabcc784b16_33 20000, check_ccabcc784b16_33 100000, check_ccabcc784b16_33 100001) =
    (false, true, true, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十四条　违反本条例第十三条第一款规定的，由烟草专卖行政主管部门责令其停止促销活动，可并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ccabcc784b16_34 := inBand 1000000 5000000
theorem rule_ccabcc784b16_34 (fen : Nat) :
    check_ccabcc784b16_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ccabcc784b16_34 999999, check_ccabcc784b16_34 1000000, check_ccabcc784b16_34 5000000, check_ccabcc784b16_34 5000001) =
    (false, true, true, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十五条　违反本条例第十四条规定的，由烟草专卖行政主管部门按下列规定给予处罚：
（一）以促销名义销售烟草制品的，责令其停止促销活动，可并处以违法经营烟草制品价值百分之二十以上百分之五十以下的罚款；
（二）将未成年人作为烟草制品促销对象的，责令其停止促销活动，可并处以五千元以上三万元以下罚款；
（三）以不正当的竞争手段开展烟草制品促销活动的，责令其停止促销活动，可并处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_ccabcc784b16_35 := inBand 500000 3000000
theorem rule_ccabcc784b16_35 (fen : Nat) :
    check_ccabcc784b16_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_ccabcc784b16_35 499999, check_ccabcc784b16_35 500000, check_ccabcc784b16_35 3000000, check_ccabcc784b16_35 3000001) =
    (false, true, true, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十七条　违反本条例第十五条第二款规定的，由烟草专卖行政主管部门没收违法所得，可并处以二千元以上五万元以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_ccabcc784b16_37 := inBand 200000 5000000
theorem rule_ccabcc784b16_37 (fen : Nat) :
    check_ccabcc784b16_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_ccabcc784b16_37 199999, check_ccabcc784b16_37 200000, check_ccabcc784b16_37 5000000, check_ccabcc784b16_37 5000001) =
    (false, true, true, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第四十条　本条例自2007年1月1日起施行。
施行日 · 「本条例自2007年1月1日起施行。」
-/
def check_ccabcc784b16_40 := reached 20070101
theorem rule_ccabcc784b16_40 (d : Nat) (h : check_ccabcc784b16_40 d) (later : Nat) (le : d ≤ later) :
    check_ccabcc784b16_40 later := reached_later h le
example : ¬ check_ccabcc784b16_40 20061231 ∧ check_ccabcc784b16_40 20070101 := by
  unfold check_ccabcc784b16_40 reached
  decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第十五条　燃气设施建设项目应当以城乡规划、燃气发展规划以及其他相关规划为依据，按照基本建设程序实施。
燃气工程建设、勘察、设计、施工、监理单位依法对燃气建设工程质量负责。
燃气工程竣工后，建设单位应当按法定程序组织验收，验收合格后，方可交付使用；未经验收或者验收不合格的，不得交付使用。
建设单位应当自市政燃气工程竣工验收合格之日起十五日内，将竣工验收情况报燃气管理部门备案。
日数余量 · 「自市政燃气工程竣工验收合格之日起十五日内」
-/
def check_4188d2d5268c_15 := remaining .day 15
theorem rule_4188d2d5268c_15 (used : Nat) :
    (∃ r : Int, check_4188d2d5268c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4188d2d5268c_15 .day 14, check_4188d2d5268c_15 .day 15, check_4188d2d5268c_15 .day 16, check_4188d2d5268c_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第二十一条　燃气经营者不得有下列行为：
（一）燃气经营者拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）使用未取得危险化学品运输资质的车辆运输瓶装燃气；
（十）冒用其他企业名称或者标识从事燃气经营、服务活动。
禁止行为 · 「燃气经营者不得有下列行为：」
-/
def check_4188d2d5268c_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4188d2d5268c_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4188d2d5268c_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4188d2d5268c_21, and_assoc]
example : (check_4188d2d5268c_21 false false false false false false false false false false, check_4188d2d5268c_21 false false false false false false false false false true, check_4188d2d5268c_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第二十八条　新建、改建、扩建建设工程，不得影响燃气设施安全。建设单位在开工前，应当查明建设工程施工范围内地下燃气管线的相关情况；燃气管理部门、燃气经营者以及其他有关部门和单位应当自受理申请之日起两个工作日内提供相关资料。
建设工程施工范围内有地下燃气管线等燃气设施的，建设单位应当会同施工单位与管道燃气经营者共同制定燃气设施保护方案。建设单位、施工单位应当采取相应的安全保护措施，确保燃气设施运行安全；管道燃气经营者应当派专业人员进行现场指导。
因施工造成燃气设施损坏的，建设单位或者施工单位应当立即采取紧急保护措施，及时告知并协助燃气经营者进行抢修；造成损失的，依法承担相应责任。
工作日数余量 · 「自受理申请之日起两个工作日内」
-/
def check_4188d2d5268c_28 := remaining .workday 2
theorem rule_4188d2d5268c_28 (used : Nat) :
    (∃ r : Int, check_4188d2d5268c_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_4188d2d5268c_28 .workday 1, check_4188d2d5268c_28 .workday 2, check_4188d2d5268c_28 .workday 3, check_4188d2d5268c_28 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第三十六条　燃气用户以及有关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气；
（七）改变燃气用途或者转供燃气。
禁止行为 · 「燃气用户以及有关单位和个人不得有下列行为：」
-/
def check_4188d2d5268c_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4188d2d5268c_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4188d2d5268c_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4188d2d5268c_36, and_assoc]
example : (check_4188d2d5268c_36 false false false false false false false, check_4188d2d5268c_36 false false false false false false true, check_4188d2d5268c_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第四十八条　违反本条例规定，已经取得燃气经营许可证的燃气经营者在经营过程中不再符合国家规定的经营许可条件的，由燃气管理部门责令限期改正；逾期不改正的，可以处二万元以上十万元以下罚款；情节严重的，依法吊销燃气经营许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_4188d2d5268c_48 := inBand 2000000 10000000
theorem rule_4188d2d5268c_48 (fen : Nat) :
    check_4188d2d5268c_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4188d2d5268c_48 1999999, check_4188d2d5268c_48 2000000, check_4188d2d5268c_48 10000000, check_4188d2d5268c_48 10000001) =
    (false, true, true, false) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第五十一条　本条例自2017年8月1日起施行。
施行日 · 「本条例自2017年8月1日起施行。」
-/
def check_4188d2d5268c_51 := reached 20170801
theorem rule_4188d2d5268c_51 (d : Nat) (h : check_4188d2d5268c_51 d) (later : Nat) (le : d ≤ later) :
    check_4188d2d5268c_51 later := reached_later h le
example : ¬ check_4188d2d5268c_51 20170731 ∧ check_4188d2d5268c_51 20170801 := by
  unfold check_4188d2d5268c_51 reached
  decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第十二条　建设单位应当在办理商品房预售许可或者现房销售前，持建设用地规划许可证、建设工程规划许可证、项目规划设计方案等资料，向区（市）县住建主管部门提出划分物业管理区域的方案。
区（市）县住建主管部门应当自受理之日起十个工作日内，在征求镇人民政府、街道办事处和居（村）民委员会的意见后，向建设单位出具物业管理区域划分意见书。对不符合物业管理区域划分规定的，应当告知建设单位重新提出划分方案。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_82d30cd49249_12 := remaining .workday 10
theorem rule_82d30cd49249_12 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_82d30cd49249_12 .workday 9, check_82d30cd49249_12 .workday 10, check_82d30cd49249_12 .workday 11, check_82d30cd49249_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第二十七条　筹备组成员一般由业主代表和镇人民政府、街道办事处、社区（村）党组织、居（村）民委员会、辖区公安派出所、建设单位代表组成，筹备组组长由镇人民政府、街道办事处、居（村）民委员会代表担任，业主代表由镇人民政府、街道办事处组织业主推荐产生。
筹备组应当自公告成立之日起六个月内组织召开首次业主大会会议并选举业主委员会。
业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则、业主委员会工作规则并选举产生业主委员会之日起成立。
筹备组应当将筹备经费的使用情况在物业管理区域显著位置公示，并在业主委员会选举产生之日起十日内将筹备相关资料和剩余筹备经费向业主委员会进行移交，移交完成后筹备组自行解散。
日数余量 · 「十日内」
-/
def check_82d30cd49249_27 := remaining .day 10
theorem rule_82d30cd49249_27 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_82d30cd49249_27 .day 9, check_82d30cd49249_27 .day 10, check_82d30cd49249_27 .day 11, check_82d30cd49249_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第二十八条　业主大会成立后三十日内，业主委员会应当将下列事项告知建设单位、物业服务人：
（一）管理规约；
（二）业主大会议事规则；
（三）业主委员会工作规则；
（四）业主大会、业主委员会的其他决定。
日数余量 · 「三十日内」
-/
def check_82d30cd49249_28 := remaining .day 30
theorem rule_82d30cd49249_28 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82d30cd49249_28 .day 29, check_82d30cd49249_28 .day 30, check_82d30cd49249_28 .day 31, check_82d30cd49249_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第三十二条　业主大会会议可以采用书面方式或者电子投票的形式。业主参与表决可以自行投票，也可以委托他人投票。受托人应当出具业主的书面委托证明，依法按照受托事项、时间、权限，代表业主行使权利。
现场计票、统票、监票应当邀请镇人民政府、街道办事处代表、居（村）民委员会代表和业主代表参加。鼓励委托公证机构进行公证。
采用电子投票表决可以使用全市统一的电子投票表决系统。不动产登记机构与住建主管部门应当建立业主清册等相关信息的共享机制，及时将相关信息共享。
业主大会会议表决结果产生之日起三日内，应当在物业管理区域显著位置向全体业主公示，公示时间不得少于三十日。业主表决和查询议事表决结果时，应当主动提供业主身份证明材料。
日数余量 · 「三日内」
-/
def check_82d30cd49249_32 := remaining .day 3
theorem rule_82d30cd49249_32 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_82d30cd49249_32 .day 2, check_82d30cd49249_32 .day 3, check_82d30cd49249_32 .day 4, check_82d30cd49249_32 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第四十条　业主委员会任期届满前，应当依照法律、法规规定召开业主大会会议，选举产生新一届业主委员会。
业主委员会任期届满之日起十日内，应当依照法律、法规规定将档案资料、印章、资金等移交给新一届业主委员会，腾退业主委员会用房。新一届业主委员会未产生的，移交给镇人民政府、街道办事处指定的单位保管。移交清单应当保存至下一次换届选举完成。
日数余量 · 「十日内」
-/
def check_82d30cd49249_40 := remaining .day 10
theorem rule_82d30cd49249_40 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_82d30cd49249_40 .day 9, check_82d30cd49249_40 .day 10, check_82d30cd49249_40 .day 11, check_82d30cd49249_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第四十四条　物业管理委员会作为临时机构，在物业管理区域选举产生业主委员会后停止履行职责，办理移交手续后自行解散。物业管理委员会任期一般不超过两年，期满仍未能选举产生业主委员会的，由镇人民政府、街道办事处重新组建物业管理委员会。
物业管理委员会应当于任期届满或者选举产生业主委员会之日起十五日内，办理移交档案资料、印章、资金等手续，腾退业主委员会用房。
日数余量 · 「十五日内」
-/
def check_82d30cd49249_44 := remaining .day 15
theorem rule_82d30cd49249_44 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_82d30cd49249_44 .day 14, check_82d30cd49249_44 .day 15, check_82d30cd49249_44 .day 16, check_82d30cd49249_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第四十七条　业主实行自行管理的，应当制定自行管理方案，经业主共同决定通过后，长期在物业管理区域显著位置公示。自行管理方案应当包含下列内容：
（一）管理方式、管理期限；
（二）管理费的筹集方式、交费标准和方式；
（三）共有收益的管理；
（四）业主应当履行的义务和承担的责任。
业主委员会应当自业主共同决定自行管理之日起三十日内向镇人民政府、街道办事处备案，提交业主大会表决结果和自行管理方案。
日数余量 · 「自业主共同决定自行管理之日起三十日内」
-/
def check_82d30cd49249_47 := remaining .day 30
theorem rule_82d30cd49249_47 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82d30cd49249_47 .day 29, check_82d30cd49249_47 .day 30, check_82d30cd49249_47 .day 31, check_82d30cd49249_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第五十八条　物业服务人应当自物业服务合同签订之日起三十日内，将物业服务合同、营业执照、拟派驻物业服务项目负责人名册向区（市）县住建主管部门备案，并将备案信息抄送镇人民政府、街道办事处。
物业服务合同、营业执照、派驻物业服务项目负责人发生变更的，物业服务人应当在变更之日起三十日内报送备案。
日数余量 · 「自物业服务合同签订之日起三十日内」
-/
def check_82d30cd49249_58 := remaining .day 30
theorem rule_82d30cd49249_58 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82d30cd49249_58 .day 29, check_82d30cd49249_58 .day 30, check_82d30cd49249_58 .day 31, check_82d30cd49249_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第六十二条　前期物业服务人应当自物业承接查验完成后三十日内，按规定持下列资料，向区（市）县住建主管部门办理物业承接查验备案：
（一）物业承接查验协议；
（二）建设单位移交资料清单；
（三）查验、交接记录；
（四）与承接查验有关的其他资料。
报送资料齐全的，区（市）县住建主管部门应当予以备案并将备案意见抄送镇人民政府、街道办事处。报送资料不齐全的，区（市）县住建主管部门应当责令前期物业服务人限期补正。
日数余量 · 「三十日内」
-/
def check_82d30cd49249_62 := remaining .day 30
theorem rule_82d30cd49249_62 (used : Nat) :
    (∃ r : Int, check_82d30cd49249_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_82d30cd49249_62 .day 29, check_82d30cd49249_62 .day 30, check_82d30cd49249_62 .day 31, check_82d30cd49249_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第七十条　禁止任何单位和个人在物业管理区域内共有部分实施下列行为：
（一）占用楼梯、物业服务用房、业主委员会用房等物业共有部分或者擅自将其改作他用；
（二）毁坏电梯及其安全保护装置、警示标志等相关设施设备；
（三）占用、堵塞、封闭避难层、疏散通道，消防车通道、安全出口；
（四）擅自挖掘道路、场地；
（五）占用共有的屋顶堆放杂物、饲养动物，擅自种植植物等；
（六）违反规定倾倒垃圾、排放污水；
（七）本条例第六十九条各项规定的行为；
（八）法律、法规、规章和管理规约禁止的其他行为。
禁止行为 · 「禁止任何单位和个人在物业管理区域内共有部分实施下列行为：」
-/
def check_82d30cd49249_70 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_82d30cd49249_70 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_82d30cd49249_70 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_82d30cd49249_70, and_assoc]
example : (check_82d30cd49249_70 false false false false false false false false, check_82d30cd49249_70 false false false false false false false true, check_82d30cd49249_70 true false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第八十九条　建设单位违反本条例规定，有下列情形之一的，按照下列规定予以处罚：
（一）违反本条例第十六条规定，附属设施设备未达到交付条件擅自交付住宅的，由住建主管部门责令停止交付使用；拒不停止的，处十万元以上五十万元以下罚款；
（二）违反本条例第十七条规定，未按规定程序办理新建住宅物业附属设施设备交付使用备案的，由住建主管部门责令限期改正；逾期未改正的，处三万元以上十万元以下罚款；
（三）违反本条例第五十七条第一款规定，未按时报送前期物业服务方案的，由住建主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；
（四）违反本条例第七十五条第二款规定，未公示车位（库）的配置情况的，由住建主管部门责令限期改正；逾期未改正的，处二万元以上十万元以下罚款；
（五）违反本条例第七十五条第三款规定，对业主要求承租的车位（库）只售不租的，或者将未出售的车位（库）不优先出租给本物业管理区域内业主，或者出租给业主以外的单位或者个人期限超过六个月的，由住建主管部门责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
任一情形 · 「建设单位违反本条例规定，有下列情形之一的，按照下列规定予以处罚：」
-/
def check_82d30cd49249_89 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_82d30cd49249_89 (x1 x2 x3 x4 x5 : Bool) :
    check_82d30cd49249_89 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_82d30cd49249_89, and_assoc]
example : (check_82d30cd49249_89 false false false false false, check_82d30cd49249_89 false false false false true, check_82d30cd49249_89 true false false false false) =
    (false, true, true) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第九十条　物业服务人、业主委员会违反本条例第二十条规定，未开设业主共有资金账户、未将业主共有资金全部存入账户或者未将业主共有资金账户接入市智慧物业信息管理系统的，由住建主管部门责令限期改正；逾期未改正的，对物业服务人处二万元以上五万元以下罚款，对业主委员会直接责任人员处三千元以上一万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_82d30cd49249_90 := inBand 2000000 5000000
theorem rule_82d30cd49249_90 (fen : Nat) :
    check_82d30cd49249_90 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_82d30cd49249_90 1999999, check_82d30cd49249_90 2000000, check_82d30cd49249_90 5000000, check_82d30cd49249_90 5000001) =
    (false, true, true, false) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第九十一条　物业服务人违反本条例规定，有下列情形之一的，按照下列规定予以处罚：
（一）违反本条例第三十四条第一款规定，不配合审计的，由住建主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；
（二）违反本条例第五十条第一款规定，未在物业管理区域显著位置和通过互联网方式公示相关信息的，由住建主管部门给予警告，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；
（三）违反本条例第五十二条第一款规定，未制定物业管理区域安全防范制度或者应急预案的，由应急管理部门给予警告，责令限期改正；逾期未改正的，处二万元以上五万元以下罚款；
（四）违反本条例第五十二条第二款规定，对物业管理区域内的电梯、消防设施等未按照规范、标准进行日常巡查和定期养护的，分别由市场监管部门、消防救援机构给予警告，责令限期改正；逾期未改正的，处二万元以上五万元以下罚款；
（五）违反本条例第五十二条第三款规定，未及时报告突发应急事件的，由住建主管部门给予警告，责令限期改正；逾期未改正的，处二万元以上五万元以下罚款；物业服务人失职造成人员伤害、财产损失等重大责任事故或者对突发应急事件的发生负有管理责任的，依照相关法律、法规处理；
（六）违反本条例第五十八条规定，未按规定办理备案或者未按规定抄送备案信息的，由住建主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；
（七）违反本条例第六十条第一款规定，物业服务人未完成承接查验就擅自承接物业的，由住建主管部门责令限期改正；逾期未改正的，处三万元以上十万元以下罚款；
（八）违反本条例第六十三条第一款或者第二款规定，经住建主管部门责令限期移交、退出，逾期仍未移交或者退出的，对拒不移交有关资料或者财物的，对物业服务人予以通报，处三万元以上十万元以下罚款，对物业服务人的项目负责人给予警告，处五千元以上二万元以下罚款；对拒不退出物业管理区域的，自责令规定时间届满次日起，对物业服务人处每日一万元罚款，且两年内不得承接新的物业项目，对物业服务人的项目负责人给予警告，处一万元以上三万元以下罚款；
（九）违反本条例第七十一条第一款规定，物业服务人未及时采取合理措施制止违法行为，或者未及时向相关部门、镇人民政府、街道办事处报告的，由相关部门处五千元以上二万元以下罚款；
（十）违反本条例第八十七条第二款规定，物业服务人拒绝接受现场检查、提供有关资料的，由相关部门处一万元以上三万元以下罚款，对物业服务人的项目负责人处五百元以上二千元以下罚款。
任一情形 · 「物业服务人违反本条例规定，有下列情形之一的，按照下列规定予以处罚：」
-/
def check_82d30cd49249_91 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_82d30cd49249_91 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_82d30cd49249_91 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_82d30cd49249_91, and_assoc]
example : (check_82d30cd49249_91 false false false false false false false false false false, check_82d30cd49249_91 false false false false false false false false false true, check_82d30cd49249_91 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第九十二条　业主委员会成员有下列情形之一的，由镇人民政府、街道办事处责令限期改正；逾期未改正的，由城市管理综合行政执法部门对业主委员会的直接责任人员处一万元以上二万元以下罚款：
（一）违反本条例第三十四条第一款规定，拒绝委托审计或者不配合审计的；
（二）违反本条例第四十条第二款规定，拒不移交相关资料、财物的。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_82d30cd49249_92 := inBand 1000000 2000000
theorem rule_82d30cd49249_92 (fen : Nat) :
    check_82d30cd49249_92 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_82d30cd49249_92 999999, check_82d30cd49249_92 1000000, check_82d30cd49249_92 2000000, check_82d30cd49249_92 2000001) =
    (false, true, true, false) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第九十三条　违反本条例第三十条第二款规定，违法召开业主大会会议的，由镇人民政府、街道办事处责令限期改正；逾期未改正的，由城市管理综合行政执法部门按照下列规定予以处罚：
（一）物业服务人或者其他单位违法召开业主大会会议的，处二万元以上十万元以下罚款；
（二）业主个人、物业使用人违法召开业主大会会议的，处三千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_82d30cd49249_93 := inBand 2000000 10000000
theorem rule_82d30cd49249_93 (fen : Nat) :
    check_82d30cd49249_93 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_82d30cd49249_93 1999999, check_82d30cd49249_93 2000000, check_82d30cd49249_93 10000000, check_82d30cd49249_93 10000001) =
    (false, true, true, false) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第九十四条　物业管理区域有下列行为之一的，按照下列规定予以处罚：
（一）违反本条例第七十条第一项规定，侵占楼梯、物业服务用房、业主委员会用房等物业共有部分的，由住建主管部门责令限期改正，恢复原状，给予警告；逾期未改正的，对个人处一千元以上五千元以下罚款，对单位处五万元以上二十万元以下罚款；
（二）违反本条例第七十条第二项规定，毁坏电梯及其安全保护装置、警示标志等相关设施设备的，由市场监管部门责令限期改正，对相关责任人处二万元以上五万元以下罚款；
（三）违反本条例第七十条第四项规定，擅自挖掘物业管理区域内道路、场地，损害业主共同利益的，由住建主管部门责令限期改正，给予警告，对个人处三千元以上一万元以下的罚款，对单位处五万元以上二十万元以下罚款；
（四）违反本条例第七十二条规定，擅自将住宅改变为经营性用房的，由规划和自然资源部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
任一情形 · 「物业管理区域有下列行为之一的，按照下列规定予以处罚：」
-/
def check_82d30cd49249_94 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_82d30cd49249_94 (x1 x2 x3 x4 : Bool) :
    check_82d30cd49249_94 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_82d30cd49249_94, and_assoc]
example : (check_82d30cd49249_94 false false false false, check_82d30cd49249_94 false false false true, check_82d30cd49249_94 true false false false) =
    (false, true, true) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第一百零一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_82d30cd49249_101 := reached 20241001
theorem rule_82d30cd49249_101 (d : Nat) (h : check_82d30cd49249_101 d) (later : Nat) (le : d ≤ later) :
    check_82d30cd49249_101 later := reached_later h le
example : ¬ check_82d30cd49249_101 20240930 ∧ check_82d30cd49249_101 20241001 := by
  unfold check_82d30cd49249_101 reached
  decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第六十五条　违反本条例第二十二条第一款或者第二款规定，生产、销售、使用不可降解塑料袋等一次性塑料制品的，由商务主管部门责令改正，处以二万元以上十万元以下罚款。
快递企业违反本条例关于塑料制品减量规定的，由邮政管理部门按照前款规定处理。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_2a90d6335968_65 := inBand 2000000 10000000
theorem rule_2a90d6335968_65 (fen : Nat) :
    check_2a90d6335968_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2a90d6335968_65 1999999, check_2a90d6335968_65 2000000, check_2a90d6335968_65 10000000, check_2a90d6335968_65 10000001) =
    (false, true, true, false) := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第六十六条　违反本条例第二十三条第一款规定的，由市场监管部门责令改正；拒不改正的，处以五千元以上二万元以下罚款；情节严重的，处以二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_2a90d6335968_66 := inBand 500000 2000000
theorem rule_2a90d6335968_66 (fen : Nat) :
    check_2a90d6335968_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2a90d6335968_66 499999, check_2a90d6335968_66 500000, check_2a90d6335968_66 2000000, check_2a90d6335968_66 2000001) =
    (false, true, true, false) := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第六十八条　个人违反本条例第二十九条、第三十二条第一款或者第三十三条规定，未在指定地点分类投放生活垃圾的，由管理责任人进行劝阻；对拒不听从劝阻的，管理责任人应当向城市管理部门报告，由城市管理部门给予书面警告；再次违反规定的，处以一百元以上五百元以下罚款。
依据前款规定应当受到处罚的个人，自愿参加并完成相应的生活垃圾分类社会服务活动，经城市管理部门核准，可以依法从轻、减轻或者不予处罚。
单位违反本条例第二十九条、第三十二条第一款或者第三十三条规定的，由城市管理部门责令改正；拒不改正的，按照有关法律、法规处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2a90d6335968_68 := inBand 10000 50000
theorem rule_2a90d6335968_68 (fen : Nat) :
    check_2a90d6335968_68 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2a90d6335968_68 9999, check_2a90d6335968_68 10000, check_2a90d6335968_68 50000, check_2a90d6335968_68 50001) =
    (false, true, true, false) := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第六十九条　违反本条例第四十条第五项或者第六项规定，在收集、运输过程中对生活垃圾进行敞开式压缩、分拣、转运或者混装混运的，由城市管理部门责令改正，没收违法所得，处以五万元以上二十万元以下罚款；情节严重的，处以二十万元以上五十万元以下罚款。擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的按照有关法律、法规处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_2a90d6335968_69 := inBand 5000000 20000000
theorem rule_2a90d6335968_69 (fen : Nat) :
    check_2a90d6335968_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_2a90d6335968_69 4999999, check_2a90d6335968_69 5000000, check_2a90d6335968_69 20000000, check_2a90d6335968_69 20000001) =
    (false, true, true, false) := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第七十一条　从事生活垃圾经营性清扫、收集、运输、处置的单位，违反本条例第五十九条第二款规定的，由城市管理部门责令限期改正；逾期不改正的，对其不良经营行为予以记录和公示，处以一千元以上五千元以下罚款；情节严重的，依法吊销服务许可证。
生活垃圾经营性收集、运输、处置单位违反服务合同约定的，城市管理部门或者有关单位应当依法追究其违约责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2a90d6335968_71 := inBand 100000 500000
theorem rule_2a90d6335968_71 (fen : Nat) :
    check_2a90d6335968_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2a90d6335968_71 99999, check_2a90d6335968_71 100000, check_2a90d6335968_71 500000, check_2a90d6335968_71 500001) =
    (false, true, true, false) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第二十四条　患者及其近亲属、监护人在急救过程中要求送往自行选择的医疗机构的，社会急救医疗人员应当告知其可能存在的风险，在患方签字确认后可以将其送往所选择的医疗机构，但应当立即向社会急救医疗指挥机构报告。
有下列情形之一的，急救医生可以拒绝患方自行选择医疗机构的要求，但应当向其说明理由并如实记录：
（一）患者病情危急，自行选择的医疗机构可能不满足救治需要的；
（二）自行选择的医疗机构距离救治现场较远，可能延误救治的；
（三）应对突发事件需要对患者统一组织救治的；
（四）依法应当对患者进行隔离治疗的。
任一情形 · 「有下列情形之一的，急救医生可以拒绝患方自行选择医疗机构的要求，但应当向其说明理由并如实记录：」
-/
def check_584a32c36a02_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_584a32c36a02_24 (x1 x2 x3 x4 : Bool) :
    check_584a32c36a02_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_584a32c36a02_24, and_assoc]
example : (check_584a32c36a02_24 false false false false, check_584a32c36a02_24 false false false true, check_584a32c36a02_24 true false false false) =
    (false, true, true) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第四十二条　医疗机构违反本条例第十三条或者第十六条规定，将120救护车出卖、转让、出借、出租给其他机构或者个人使用的，由市或者区（市）县卫生健康主管部门没收非法所得，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_584a32c36a02_42 := inBand 1000000 5000000
theorem rule_584a32c36a02_42 (fen : Nat) :
    check_584a32c36a02_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_584a32c36a02_42 999999, check_584a32c36a02_42 1000000, check_584a32c36a02_42 5000000, check_584a32c36a02_42 5000001) =
    (false, true, true, false) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第四十三条　社会急救医疗机构使用资质不符合法律法规标准规范等要求的人员从事院前急救服务的，由市和区（市）县卫生健康主管部门责令其限期改正，并处一千元以上五千元以下罚款，情节严重的，吊销其《医疗机构执业许可证》。
未定期组织急救人员接受卫生健康主管部门组织的与急救相关培训的，由市或者区（市）县卫生健康主管部门责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_584a32c36a02_43 := inBand 100000 500000
theorem rule_584a32c36a02_43 (fen : Nat) :
    check_584a32c36a02_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_584a32c36a02_43 99999, check_584a32c36a02_43 100000, check_584a32c36a02_43 500000, check_584a32c36a02_43 500001) =
    (false, true, true, false) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第四十四条　社会急救医疗机构违反本条例，有下列情形之一的，由市或者区（市）县卫生健康主管部门责令改正、通报批评，并处五千元以上二万元以下罚款：
（一）使用120救护车执行非社会急救医疗任务的；
（二）在非紧急情况下将非社会急救医疗救护车用于社会急救医疗服务的；
（三）派出急救车辆超过规定时间的。
任一情形 · 「社会急救医疗机构违反本条例，有下列情形之一的，由市或者区（市）县卫生健康主管部门责令改正、通报批评，并处五千元以上二万元以下罚款：」
-/
def check_584a32c36a02_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_584a32c36a02_44 (x1 x2 x3 : Bool) :
    check_584a32c36a02_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_584a32c36a02_44, and_assoc]
example : (check_584a32c36a02_44 false false false, check_584a32c36a02_44 false false true, check_584a32c36a02_44 true false false) =
    (false, true, true) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第四十五条　有下列情形之一的，由市或者区（市）县卫生健康主管部门责令改正、通报批评，并处二万元以上五万元以下罚款：
（一）医疗机构未经批准擅自使用120呼叫号码或者其他带有院前医疗急救呼叫性质号码的；
（二）医疗机构未经批准擅自使用非社会急救医疗救护车开展社会急救医疗服务的；
（三）社会急救医疗机构不服从指挥调度或者拒绝、推诿、延误社会急救医疗服务的；
（四）社会急救医疗机构未按照规定配置、保养、维修和更换院前医疗急救药械、设备的。
任一情形 · 「有下列情形之一的，由市或者区（市）县卫生健康主管部门责令改正、通报批评，并处二万元以上五万元以下罚款：」
-/
def check_584a32c36a02_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_584a32c36a02_45 (x1 x2 x3 x4 : Bool) :
    check_584a32c36a02_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_584a32c36a02_45, and_assoc]
example : (check_584a32c36a02_45 false false false false, check_584a32c36a02_45 false false false true, check_584a32c36a02_45 true false false false) =
    (false, true, true) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第四十八条　违反本条例规定，有下列行为之一的，由公安机关按照《中华人民共和国治安管理处罚法》的规定处理：
（一）侮辱、殴打社会急救医疗工作人员；
（二）损毁医疗设备或者伪造急救信息、恶意呼救，占用急救资源等扰乱社会急救医疗工作秩序；
（三）干扰社会急救医疗机构执行急救任务等。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关按照《中华人民共和国治安管理处罚法》的规定处理：」
-/
def check_584a32c36a02_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_584a32c36a02_48 (x1 x2 x3 : Bool) :
    check_584a32c36a02_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_584a32c36a02_48, and_assoc]
example : (check_584a32c36a02_48 false false false, check_584a32c36a02_48 false false true, check_584a32c36a02_48 true false false) =
    (false, true, true) := by decide

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文
第五十二条　本条例自2020年12 月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_67152250d4cb_52 := reached 20201201
theorem rule_67152250d4cb_52 (d : Nat) (h : check_67152250d4cb_52 d) (later : Nat) (le : d ≤ later) :
    check_67152250d4cb_52 later := reached_later h le
example : ¬ check_67152250d4cb_52 20201130 ∧ check_67152250d4cb_52 20201201 := by
  unfold check_67152250d4cb_52 reached
  decide

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文
第三十八条　本条例自2017年2月1日起施行。
施行日 · 「本条例自2017年2月1日起施行。」
-/
def check_946588ca726c_38 := reached 20170201
theorem rule_946588ca726c_38 (d : Nat) (h : check_946588ca726c_38 d) (later : Nat) (le : d ≤ later) :
    check_946588ca726c_38 later := reached_later h le
example : ¬ check_946588ca726c_38 20170131 ∧ check_946588ca726c_38 20170201 := by
  unfold check_946588ca726c_38 reached
  decide

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文
第五十四条　市和区（市）县人民政府及其工作部门在科学技术进步工作中有下列行为之一的，责令改正，并视其情节对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）挪用、截留、骗取用于科学技术进步的财政性资金的；
（二）在科学技术行政管理活动中有虚报、瞒报、谎报等弄虚作假行为的；
（三）其他违反科学技术进步相关法律、法规的行为。
任一情形 · 「市和区（市）县人民政府及其工作部门在科学技术进步工作中有下列行为之一的，责令改正，并视其情节对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_dc9e860d555c_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dc9e860d555c_54 (x1 x2 x3 : Bool) :
    check_dc9e860d555c_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dc9e860d555c_54, and_assoc]
example : (check_dc9e860d555c_54 false false false, check_dc9e860d555c_54 false false true, check_dc9e860d555c_54 true false false) =
    (false, true, true) := by decide

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文
第五十八条　本条例自2017年10月1日起施行。
施行日 · 「本条例自2017年10月1日起施行。」
-/
def check_dc9e860d555c_58 := reached 20171001
theorem rule_dc9e860d555c_58 (d : Nat) (h : check_dc9e860d555c_58 d) (later : Nat) (le : d ≤ later) :
    check_dc9e860d555c_58 later := reached_later h le
example : ¬ check_dc9e860d555c_58 20170930 ∧ check_dc9e860d555c_58 20171001 := by
  unfold check_dc9e860d555c_58 reached
  decide

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文
第四十九条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_74e310a9e7a9_49 := reached 20211001
theorem rule_74e310a9e7a9_49 (d : Nat) (h : check_74e310a9e7a9_49 d) (later : Nat) (le : d ≤ later) :
    check_74e310a9e7a9_49 later := reached_later h le
example : ¬ check_74e310a9e7a9_49 20210930 ∧ check_74e310a9e7a9_49 20211001 := by
  unfold check_74e310a9e7a9_49 reached
  decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第四十七条　违反本条例第十六条或者第二十二条规定，建设单位有下列情形之一的，由住建主管部门责令限期改正；逾期不改正的，按照下列规定处罚：
（一）未在咨询、设计、施工、监理等委托文件中载明绿色建筑执行要求的，处三万元以上五万元以下罚款；
（二）明示或者暗示受托单位降低绿色建筑执行要求、使用不符合施工图设计文件要求的建筑材料、建筑构配件和设施设备的，处二十万元以上五十万元以下罚款；
（三）对不符合绿色建筑执行要求的项目通过竣工验收的，处工程合同价款百分之二以上百分之四以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_f0914e60044f_47 := inBand 3000000 5000000
theorem rule_f0914e60044f_47 (fen : Nat) :
    check_f0914e60044f_47 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_f0914e60044f_47 2999999, check_f0914e60044f_47 3000000, check_f0914e60044f_47 5000000, check_f0914e60044f_47 5000001) =
    (false, true, true, false) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第四十八条　违反本条例第十七条规定，设计单位未按照绿色建筑执行要求进行施工图设计的，由住建主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_f0914e60044f_48 := inBand 10000000 30000000
theorem rule_f0914e60044f_48 (fen : Nat) :
    check_f0914e60044f_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_f0914e60044f_48 9999999, check_f0914e60044f_48 10000000, check_f0914e60044f_48 30000000, check_f0914e60044f_48 30000001) =
    (false, true, true, false) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第五十一条　违反本条例第二十条规定，监理单位未按照绿色建筑执行要求、根据合格的施工图设计文件及施工方案编制监理方案或者未按方案实施监理的，由住建主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_f0914e60044f_51 := inBand 10000000 30000000
theorem rule_f0914e60044f_51 (fen : Nat) :
    check_f0914e60044f_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_f0914e60044f_51 9999999, check_f0914e60044f_51 10000000, check_f0914e60044f_51 30000000, check_f0914e60044f_51 30000001) =
    (false, true, true, false) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第五十三条　违反本条例第二十三条规定，建设单位未在商品房销售现场公示绿色建筑执行要求及主要绿色性能指标、节能措施和保护要求、保温工程保修期等信息，或者未在商品房买卖合同、住宅质量保证书和住宅使用说明书中载明上述信息的，由住建主管部门责令限期改正；逾期不改正的，处三万元以上五万元以下罚款。
对前款所述信息作虚假宣传的，由住建主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_f0914e60044f_53 := inBand 3000000 5000000
theorem rule_f0914e60044f_53 (fen : Nat) :
    check_f0914e60044f_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_f0914e60044f_53 2999999, check_f0914e60044f_53 3000000, check_f0914e60044f_53 5000000, check_f0914e60044f_53 5000001) =
    (false, true, true, false) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第五十四条　违反本条例第二十七条第四款规定，破坏建筑原有围护结构、能耗监测设备及系统、可再生能源利用系统等设施的，由住建主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f0914e60044f_54 := inBand 5000000 10000000
theorem rule_f0914e60044f_54 (fen : Nat) :
    check_f0914e60044f_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f0914e60044f_54 4999999, check_f0914e60044f_54 5000000, check_f0914e60044f_54 10000000, check_f0914e60044f_54 10000001) =
    (false, true, true, false) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第五十五条　违反本条例第二十九条第一款规定，建设单位未按要求同步设计、安装能耗监测设备及系统，或者未接入市建筑智能化系统进行在线监测的，由住建主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f0914e60044f_55 := inBand 1000000 5000000
theorem rule_f0914e60044f_55 (fen : Nat) :
    check_f0914e60044f_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f0914e60044f_55 999999, check_f0914e60044f_55 1000000, check_f0914e60044f_55 5000000, check_f0914e60044f_55 5000001) =
    (false, true, true, false) := by decide

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文
第七十三条　本市国家机关及其工作人员在公园城市建设管理工作中，有下列行为之一的，由有权机关责令改正，通报批评，对直接负责的主管人员和其他责任人员依法给予处理：
（一）未按照本条例规定制定公园城市规划，或者违反本条例规定，编制、审批、更改公园城市规划的；
（二）未按照本条例规定开展建设管理工作的；
（三）未依法及时受理检举、投诉和控告或者未及时处理的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「本市国家机关及其工作人员在公园城市建设管理工作中，有下列行为之一的，由有权机关责令改正，通报批评，对直接负责的主管人员和其他责任人员依法给予处理：」
-/
def check_959632bbfd68_73 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_959632bbfd68_73 (x1 x2 x3 x4 : Bool) :
    check_959632bbfd68_73 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_959632bbfd68_73, and_assoc]
example : (check_959632bbfd68_73 false false false false, check_959632bbfd68_73 false false false true, check_959632bbfd68_73 true false false false) =
    (false, true, true) := by decide

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文
第五十条　本条例自2013年1月1日起施行。
施行日 · 「本条例自2013年1月1日起施行。」
-/
def check_76cf1a8fa0d1_50 := reached 20130101
theorem rule_76cf1a8fa0d1_50 (d : Nat) (h : check_76cf1a8fa0d1_50 d) (later : Nat) (le : d ≤ later) :
    check_76cf1a8fa0d1_50 later := reached_later h le
example : ¬ check_76cf1a8fa0d1_50 20121231 ∧ check_76cf1a8fa0d1_50 20130101 := by
  unfold check_76cf1a8fa0d1_50 reached
  decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第二十八条　对于有农业用水功能的水利工程，在农业蓄水、用水期间，禁止自行进行下列行为：
（一）影响农业用水的降水挖藕、捕鱼等作业；
（二）影响农业正常用水的发电、游乐等作业。
禁止行为 · 「对于有农业用水功能的水利工程，在农业蓄水、用水期间，禁止自行进行下列行为：」
-/
def check_62f076ed3d17_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_62f076ed3d17_28 (x1 x2 : Bool) :
    check_62f076ed3d17_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_62f076ed3d17_28]
example : (check_62f076ed3d17_28 false false, check_62f076ed3d17_28 false true, check_62f076ed3d17_28 true false) =
    (false, true, true) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第二十九条　建设项目的节水设施没有建成或者建成后没有达到国家规定擅自投入使用的，由水行政主管部门责令停止使用，限期改正，并处以5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_62f076ed3d17_29 := inBand 5000000 10000000
theorem rule_62f076ed3d17_29 (fen : Nat) :
    check_62f076ed3d17_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_62f076ed3d17_29 4999999, check_62f076ed3d17_29 5000000, check_62f076ed3d17_29 10000000, check_62f076ed3d17_29 10000001) =
    (false, true, true, false) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第三十一条　违反本条例第九条第三款规定的，由水行政主管部门责令限期改正，可以并处100元以上1000元以下的罚款。
罚款区间 · 「100元以上1000元以下的罚款」
-/
def check_62f076ed3d17_31 := inBand 10000 100000
theorem rule_62f076ed3d17_31 (fen : Nat) :
    check_62f076ed3d17_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_62f076ed3d17_31 9999, check_62f076ed3d17_31 10000, check_62f076ed3d17_31 100000, check_62f076ed3d17_31 100001) =
    (false, true, true, false) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第三十三条　违反本条例第十六条第一款规定，违法生产、销售国家明令淘汰的用水设施、设备和器具的，由有关部门依照相关法律法规的规定予以处罚。
违反本条例第十六条第二款规定，在新建、扩建、改建项目中使用国家明令淘汰的用水设施、设备和器具的，由水行政主管部门责令停止使用，限期改正，并按每件（套）处以200元以上500元以下的罚款。
罚款区间 · 「200元以上500元以下的罚款」
-/
def check_62f076ed3d17_33 := inBand 20000 50000
theorem rule_62f076ed3d17_33 (fen : Nat) :
    check_62f076ed3d17_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_62f076ed3d17_33 19999, check_62f076ed3d17_33 20000, check_62f076ed3d17_33 50000, check_62f076ed3d17_33 50001) =
    (false, true, true, false) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第三十四条　违反本条例规定，有下列行为之一的，由水行政主管部门责令限期改正，并处以5000元以上2万元以下的罚款，情节严重的经县级以上人民政府批准后，可限制其用水量：
（一）非居民用户未按照用水计划执行责任书履行节水义务的；
（二）非居民用户未按规定进行供用水管网测漏的；
（三）非居民用户擅自停用节水设施、设备和器具的；
（四）工业企业直接排放间接冷却水的；
（五）非居民用户供水、用水管道和设施有漏损情况，未及时进行维修造成水量浪费的；
（六）从事洗车业务，未按规定采用节水洗车技术、安装使用循环用水洗车设备或者使用节水器具的；
（七）洗浴场所、高尔夫球场、游泳场馆、水上娱乐场所和大型景观用水等未按规定安装使用节水设施、设备和器具的。
任一情形 · 「违反本条例规定，有下列行为之一的，由水行政主管部门责令限期改正，并处以5000元以上2万元以下的罚款，情节严重的经县级以上人民政府批准后，可限制其用水量：」
-/
def check_62f076ed3d17_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_62f076ed3d17_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_62f076ed3d17_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_62f076ed3d17_34, and_assoc]
example : (check_62f076ed3d17_34 false false false false false false false, check_62f076ed3d17_34 false false false false false false true, check_62f076ed3d17_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第三十六条　供水企业未定期向水行政主管部门提供非居民用户的准确抄表水量的，由水行政主管部门责令限期改正，可以并处1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_62f076ed3d17_36 := inBand 100000 500000
theorem rule_62f076ed3d17_36 (fen : Nat) :
    check_62f076ed3d17_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_62f076ed3d17_36 99999, check_62f076ed3d17_36 100000, check_62f076ed3d17_36 500000, check_62f076ed3d17_36 500001) =
    (false, true, true, false) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第三十七条　违反本条例第二十八条规定的单位和个人，由水行政主管部门责令限期改正，可以对单位并处5000元以上2万元以下的罚款；可以对个人并处100元以上500元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_62f076ed3d17_37 := inBand 500000 2000000
theorem rule_62f076ed3d17_37 (fen : Nat) :
    check_62f076ed3d17_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_62f076ed3d17_37 499999, check_62f076ed3d17_37 500000, check_62f076ed3d17_37 2000000, check_62f076ed3d17_37 2000001) =
    (false, true, true, false) := by decide

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文
第二十条　行政执法机关、行政执法人员在行政执法中，不得有下列行为：
（一）执行已废止的法律、法规、规章和规范性文件；
（二）继续执行已取消的行政审批事项或者颁发已取消的证照；
（三）对符合法定条件，申请行政机关颁发许可证、执照、资质证、资格证等证书，或者申请行政机关审批、登记有关事项，拖延不办；
（四）无法律、法规依据，将行政审批及资格、资质认证、培训、指定服务等作为企业注册登记前置条件；
（五）扩大行政事业性收费范围，提高收费标准或者对已取消、降低标准的收费项目，仍按原项目、标准执行；
（六）无法定依据实施行政处罚或者擅自改变行政处罚的种类、幅度；
（七）违法实施行政强制；
（八）使用、损毁扣押的财物，或者逾期不作出处理；
（九）以罚款代替其他行政处罚或者对依法应当移送司法机关追究刑事责任的不移交，以行政处罚代替刑事处罚；
（十）在实施行政许可、处罚、检查等行为时，谋取不正当利益；
（十一）行政执法机关对行政管理相对人的投诉、举报无正当理由拒绝受理，对复议申请不依法受理或者受理后拖延不办；
（十二）法律、法规、规章禁止的其他行为。
禁止行为 · 「行政执法机关、行政执法人员在行政执法中，不得有下列行为：」
-/
def check_007131cf00a5_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_007131cf00a5_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_007131cf00a5_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_007131cf00a5_20, and_assoc]
example : (check_007131cf00a5_20 false false false false false false false false false false false false, check_007131cf00a5_20 false false false false false false false false false false false true, check_007131cf00a5_20 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文
第二十九条　有下列情形之一的，由行政执法机关主要负责人承担责任：
（一）未按本条例的规定建立行政执法责任制的；
（二）行政执法机关违法执法问题突出或者发生重大违法执法行为的；
（三）对违法行政执法人员查处不力的；
（四）行政执法机关违反本条例规定的其他行为。
任一情形 · 「有下列情形之一的，由行政执法机关主要负责人承担责任：」
-/
def check_007131cf00a5_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_007131cf00a5_29 (x1 x2 x3 x4 : Bool) :
    check_007131cf00a5_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_007131cf00a5_29, and_assoc]
example : (check_007131cf00a5_29 false false false false, check_007131cf00a5_29 false false false true, check_007131cf00a5_29 true false false false) =
    (false, true, true) := by decide

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文
第二十六条　违反本条例第十条第二款规定的，责令停止制造或者修理计量器具，没收非法财物和违法所得，并处以违法所得百分之二十以上百分之五十以下的罚款。
违反本条例第十条第三款规定的，责令改正，没收违法所得，并处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_0cf9e7f12707_26 := inBand 500000 1000000
theorem rule_0cf9e7f12707_26 (fen : Nat) :
    check_0cf9e7f12707_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0cf9e7f12707_26 499999, check_0cf9e7f12707_26 500000, check_0cf9e7f12707_26 1000000, check_0cf9e7f12707_26 1000001) =
    (false, true, true, false) := by decide

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文
第二十七条　违反本条例第十一条第二款或者第十二条规定的，责令停止使用计量器具，责令改正，可并处三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_0cf9e7f12707_27 := inBand 300000 500000
theorem rule_0cf9e7f12707_27 (fen : Nat) :
    check_0cf9e7f12707_27 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_0cf9e7f12707_27 299999, check_0cf9e7f12707_27 300000, check_0cf9e7f12707_27 500000, check_0cf9e7f12707_27 500001) =
    (false, true, true, false) := by decide

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文
第二十八条　违反本条例第十三条、第十四条规定的，由有关行政主管部门责令改正，赔偿消费者损失，没收违法所得，视其情节，可并处200元以上5000元以下罚款。
罚款区间 · 「200元以上5000元以下罚款」
-/
def check_0cf9e7f12707_28 := inBand 20000 500000
theorem rule_0cf9e7f12707_28 (fen : Nat) :
    check_0cf9e7f12707_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 480000 :=
  offset_iff 20000 500000 fen (by decide)
example : (check_0cf9e7f12707_28 19999, check_0cf9e7f12707_28 20000, check_0cf9e7f12707_28 500000, check_0cf9e7f12707_28 500001) =
    (false, true, true, false) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文
第十六条　对城镇规划区内已经建成的违法建设，尚可采取改正措施消除对规划实施影响的，责令限期改正、完善相关手续。
有下列情形之一的，属于前款规定的尚可采取改正措施消除对规划实施影响的违法建设：
（一）取得建设工程规划许可手续，但未按照建设工程规划许可手续的规定进行建设，采取局部拆除等整改措施，能够使建设工程符合建设工程规划许可手续要求的；
（二）未取得建设工程规划许可手续即开工建设，但已取得规划和自然资源主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的；
（三）其他尚可采取改正措施消除对规划实施影响的。
任一情形 · 「有下列情形之一的，属于前款规定的尚可采取改正措施消除对规划实施影响的违法建设：」
-/
def check_f71d83d87f9e_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f71d83d87f9e_16 (x1 x2 x3 : Bool) :
    check_f71d83d87f9e_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f71d83d87f9e_16, and_assoc]
example : (check_f71d83d87f9e_16 false false false, check_f71d83d87f9e_16 false false true, check_f71d83d87f9e_16 true false false) =
    (false, true, true) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文
第十七条　对城镇规划区内已经建成的违法建设，无法采取改正措施消除对规划实施影响的，查处机关应当责令限期拆除，当事人逾期不拆除的，由市、区（市）县人民政府责成有关部门依法实施强制拆除。
有下列情形之一的，属于前款规定的无法采取改正措施消除对规划实施影响的违法建设：
（一）未取得建设工程规划许可手续，且违反控制性详细规划的强制内容、规划条件进行建筑物、构筑物、城市道路、管线和其他工程建设的；
（二）未经批准进行临时建设，或者经批准进行临时建设但不按照经审定的建设工程设计方案施工的，或者临时建筑物、构筑物超过批准期限不拆除的；
（三）侵占城镇道路、消防通道、广场、公园绿地等公共设施、公共场所用地的；
（四）擅自在供排水、供电、供气、输油管道、管线等法定保护范围内进行建设的；
（五）擅自在建筑物楼顶、平台、露台、架空层、地下空间、附属绿地等位置进行建设的；
（六）规划核实后擅自在建设项目用地范围内进行新建、扩建、改建的；
（七）其他无法采取改正措施消除对规划实施影响的。
任一情形 · 「有下列情形之一的，属于前款规定的无法采取改正措施消除对规划实施影响的违法建设：」
-/
def check_f71d83d87f9e_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f71d83d87f9e_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f71d83d87f9e_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f71d83d87f9e_17, and_assoc]
example : (check_f71d83d87f9e_17 false false false false false false false, check_f71d83d87f9e_17 false false false false false false true, check_f71d83d87f9e_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文
第三十三条　违反本条例第九条规定的，由查处机关责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f71d83d87f9e_33 := inBand 1000000 5000000
theorem rule_f71d83d87f9e_33 (fen : Nat) :
    check_f71d83d87f9e_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f71d83d87f9e_33 999999, check_f71d83d87f9e_33 1000000, check_f71d83d87f9e_33 5000000, check_f71d83d87f9e_33 5000001) =
    (false, true, true, false) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文
第三十九条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_f71d83d87f9e_39 := reached 20210101
theorem rule_f71d83d87f9e_39 (d : Nat) (h : check_f71d83d87f9e_39 d) (later : Nat) (le : d ≤ later) :
    check_f71d83d87f9e_39 later := reached_later h le
example : ¬ check_f71d83d87f9e_39 20201231 ∧ check_f71d83d87f9e_39 20210101 := by
  unfold check_f71d83d87f9e_39 reached
  decide

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文
第二十四条　邮政企业、快递企业应当向社会公布举报和投诉渠道，接受社会和用户对其服务工作和服务质量的监督和投诉，并在收到用户投诉之日起七日内予以答复。
用户对邮政企业、快递企业的投诉处理结果不满意的，或者未在七日内收到邮政企业、快递企业答复的，可以向市邮政管理部门申诉。
市邮政管理部门应当自收到申诉之日起三十日内向提出申诉的用户作出申诉答复。
日数余量 · 「自收到申诉之日起三十日内」
-/
def check_a05e978f9e4b_24 := remaining .day 30
theorem rule_a05e978f9e4b_24 (used : Nat) :
    (∃ r : Int, check_a05e978f9e4b_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a05e978f9e4b_24 .day 29, check_a05e978f9e4b_24 .day 30, check_a05e978f9e4b_24 .day 31, check_a05e978f9e4b_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文
第三十条　违反本条例第十九条的规定，快递企业违反快递服务国家标准的，由市邮政管理部门责令改正，并处一千元以上五千元以下罚款；严重损害用户利益的，并处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a05e978f9e4b_30 := inBand 100000 500000
theorem rule_a05e978f9e4b_30 (fen : Nat) :
    check_a05e978f9e4b_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a05e978f9e4b_30 99999, check_a05e978f9e4b_30 100000, check_a05e978f9e4b_30 500000, check_a05e978f9e4b_30 500001) =
    (false, true, true, false) := by decide

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文
第三十一条　违反本条例第二十三条的规定，邮政企业、快递企业出售、泄露或者非法提供快递服务过程中知悉的用户信息的，由市邮政管理部门责令改正，没收违法所得，并处二万元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款，并可以依法责令停业整顿直至吊销其快递业务经营许可证。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_a05e978f9e4b_31 := inBand 2000000 5000000
theorem rule_a05e978f9e4b_31 (fen : Nat) :
    check_a05e978f9e4b_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a05e978f9e4b_31 1999999, check_a05e978f9e4b_31 2000000, check_a05e978f9e4b_31 5000000, check_a05e978f9e4b_31 5000001) =
    (false, true, true, false) := by decide

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文
第三十三条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_a05e978f9e4b_33 := reached 20210801
theorem rule_a05e978f9e4b_33 (d : Nat) (h : check_a05e978f9e4b_33 d) (later : Nat) (le : d ≤ later) :
    check_a05e978f9e4b_33 later := reached_later h le
example : ¬ check_a05e978f9e4b_33 20210731 ∧ check_a05e978f9e4b_33 20210801 := by
  unfold check_a05e978f9e4b_33 reached
  decide

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文
第七条　任何单位和个人发现违反本条例的行为，有权进行劝阻和举报。
水行政、环境保护、城市管理综合行政执法等主管部门应当向社会公布受理投诉、举报的电话、电子邮箱等联系方式，接到投诉、举报后应当依照有关规定及时处理，并在接到举报之日起十个工作日内将案件受理情况答复投诉、举报人。
工作日数余量 · 「十个工作日内」
-/
def check_54ccddac04ca_7 := remaining .workday 10
theorem rule_54ccddac04ca_7 (used : Nat) :
    (∃ r : Int, check_54ccddac04ca_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_54ccddac04ca_7 .workday 9, check_54ccddac04ca_7 .workday 10, check_54ccddac04ca_7 .workday 11, check_54ccddac04ca_7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文
第四十五条　违反本条例第三十三条第一款规定，未在排污口安装标识牌和计量设备，或者计量设备不能正常运行的，由环境保护主管部门责令限期改正，并处二千元以上一万元以下罚款。
违反本条例第三十三条第二款规定，未向社会公开或者不如实公开主要水污染物的名称、排放方式、排放浓度和总量情况，按照有关法律、法规处罚；未向社会公开或者不如实公开防治水污染设施的建设和运行情况的，由环境保护主管部门责令限期改正，并处五千元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_54ccddac04ca_45 := inBand 200000 1000000
theorem rule_54ccddac04ca_45 (fen : Nat) :
    check_54ccddac04ca_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_54ccddac04ca_45 199999, check_54ccddac04ca_45 200000, check_54ccddac04ca_45 1000000, check_54ccddac04ca_45 1000001) =
    (false, true, true, false) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第十三条　下列非机动车，应当经公安机关登记，取得非机动车号牌和行驶证后，方可上道路行驶：
（一）电动自行车；
（二）残疾人机动轮椅车；
（三）人力三轮车；
（四）省人民政府规定应当登记上牌的其他非机动车。
应当登记上牌的新购非机动车，驾驶人可以持购车凭证在购车后十五日内临时通行。
日数余量 · 「十五日内」
-/
def check_096caa27ca8f_13 := remaining .day 15
theorem rule_096caa27ca8f_13 (used : Nat) :
    (∃ r : Int, check_096caa27ca8f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_096caa27ca8f_13 .day 14, check_096caa27ca8f_13 .day 15, check_096caa27ca8f_13 .day 16, check_096caa27ca8f_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第三十条　电动自行车停放与充电，应当符合用电安全要求，确保消防安全，不得有下列行为：
（一）在建筑物的公共门厅、共用走道、楼梯间以及疏散通道、安全出口等区域，或者在人员密集场所的室内区域停放或者充电；
（二）利用电梯轿厢运载电动自行车及其蓄电池；
（三）圈占、遮挡消火栓或者占用防火间距；
（四）违反安全用电要求私拉乱接电线和插座充电；
（五）其他违反消防安全规定的行为。
禁止行为 · 「电动自行车停放与充电，应当符合用电安全要求，确保消防安全，不得有下列行为：」
-/
def check_096caa27ca8f_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_096caa27ca8f_30 (x1 x2 x3 x4 x5 : Bool) :
    check_096caa27ca8f_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_096caa27ca8f_30, and_assoc]
example : (check_096caa27ca8f_30 false false false false false, check_096caa27ca8f_30 false false false false true, check_096caa27ca8f_30 true false false false false) =
    (false, true, true) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第三十五条　违反本条例第二十一条第五项至第十二项以及第二十二条第二项、第三项、第四项规定，驾驶非机动车上道路行驶的，由公安机关责令改正，处警告或者五元以上三十元以下罚款。
违反本条例第二十一条第四项规定，非机动车驾驶人醉酒驾驶的，由公安机关处五十元罚款。
罚款区间 · 「五元以上三十元以下罚款」
-/
def check_096caa27ca8f_35 := inBand 500 3000
theorem rule_096caa27ca8f_35 (fen : Nat) :
    check_096caa27ca8f_35 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2500 :=
  offset_iff 500 3000 fen (by decide)
example : (check_096caa27ca8f_35 499, check_096caa27ca8f_35 500, check_096caa27ca8f_35 3000, check_096caa27ca8f_35 3001) =
    (false, true, true, false) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第三十七条　单位或者个人有下列行为的，公安机关可以先予扣留非机动车，并通知驾驶人及时接受处理：
（一）违反本条例第十三条规定，驾驶未经依法登记的非机动车上道路行驶的，由公安机关责令改正，处五十元罚款；
（二）违反本条例第二十条第二款规定，使用伪造、变造非机动车号牌或者使用其他非机动车号牌的，由公安机关予以收缴，处五十元以上二百元以下罚款；
（三）违反本条例第二十一条第三项规定，驾驶加装、改装的非机动车上道路行驶的，由公安机关责令恢复原状，处三十元以上一百元以下罚款。
公安机关扣留车辆后应当及时核查相关信息，当场处理并出具凭证，并告知当事人在规定期限内到公安机关接受处理。需要提供购车发票等合法来源凭证的，驾驶人应当配合。
逾期不接受处理，经通知并且公告三个月仍不接受处理的，公安机关有权对扣留车辆依法处理。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_096caa27ca8f_37 := inBand 5000 20000
theorem rule_096caa27ca8f_37 (fen : Nat) :
    check_096caa27ca8f_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_096caa27ca8f_37 4999, check_096caa27ca8f_37 5000, check_096caa27ca8f_37 20000, check_096caa27ca8f_37 20001) =
    (false, true, true, false) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第三十九条　违反本条例第三十条第一项、第二项、第三项规定，在建筑物的公共门厅、共用走道、楼梯间以及疏散通道、安全出口等区域，或者在人员密集场所的室内区域停放或者充电，利用电梯轿厢运载电动自行车及其蓄电池，圈占、遮挡消火栓或者占用防火间距的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_096caa27ca8f_39 := inBand 500000 5000000
theorem rule_096caa27ca8f_39 (fen : Nat) :
    check_096caa27ca8f_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_096caa27ca8f_39 499999, check_096caa27ca8f_39 500000, check_096caa27ca8f_39 5000000, check_096caa27ca8f_39 5000001) =
    (false, true, true, false) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第四十一条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_096caa27ca8f_41 := reached 20240601
theorem rule_096caa27ca8f_41 (d : Nat) (h : check_096caa27ca8f_41 d) (later : Nat) (le : d ≤ later) :
    check_096caa27ca8f_41 later := reached_later h le
example : ¬ check_096caa27ca8f_41 20240531 ∧ check_096caa27ca8f_41 20240601 := by
  unfold check_096caa27ca8f_41 reached
  decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第十八条　禁止销售有下列情形之一的食用农产品：
（一）农药、兽药或重金属残留超标，致病性寄生虫或微生物、生物毒素超标，以及其他有毒有害物质超标的食用农产品；
（二）依法应当检疫检验而未经检疫检验以及经检疫检验不合格的食用动植物及其产品；
（三）病害、病死动物及其产品；
（四）使用法律、法规或规章明令禁用的农药、肥料、兽药、饲料及饲料添加剂或其他添加物生产的食用农产品。
任一情形 · 「禁止销售有下列情形之一的食用农产品：」
-/
def check_1c42001855f0_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c42001855f0_18 (x1 x2 x3 x4 : Bool) :
    check_1c42001855f0_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c42001855f0_18, and_assoc]
example : (check_1c42001855f0_18 false false false false, check_1c42001855f0_18 false false false true, check_1c42001855f0_18 true false false false) =
    (false, true, true) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第二十八条　违反本条例第十条第二款规定，生产者在食用农产品生产过程中使用违禁农药、肥料等投入品的，由农业行政主管部门责令改正，对其食用农产品作无害化处理，对个体生产者可并处200元以上1000元以下罚款，对企业、农民专业合作经济组织并处5000元以上2万元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_1c42001855f0_28 := inBand 20000 100000
theorem rule_1c42001855f0_28 (fen : Nat) :
    check_1c42001855f0_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1c42001855f0_28 19999, check_1c42001855f0_28 20000, check_1c42001855f0_28 100000, check_1c42001855f0_28 100001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第二十九条　违反本条例第十一条规定，食用农产品生产企业、农民专业合作经济组织未依法建立和保存食用农产品生产记录档案的，或伪造生产记录档案的，由农业行政主管部门责令限
期改正，对拒不改正的，处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_1c42001855f0_29 := inBand 50000 200000
theorem rule_1c42001855f0_29 (fen : Nat) :
    check_1c42001855f0_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1c42001855f0_29 49999, check_1c42001855f0_29 50000, check_1c42001855f0_29 200000, check_1c42001855f0_29 200001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第三十条　违反本条例第十二条规定，食用农产品生产者未执行农药安全间隔期规定的，由农业行政主管部门对其食用农产品作无害化处理，对个体生产者可并处100元以上500元以下罚款，对企业、农民专业合作经济组织处6000元以上3万元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_1c42001855f0_30 := inBand 10000 50000
theorem rule_1c42001855f0_30 (fen : Nat) :
    check_1c42001855f0_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1c42001855f0_30 9999, check_1c42001855f0_30 10000, check_1c42001855f0_30 50000, check_1c42001855f0_30 50001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第三十一条　违反本条例第十四条规定，食用农产品生产企业、农民专业合作经济组织使用保鲜、防腐或添加剂等材料不符合国家有关规定的，由农业行政主管部门责令停止使用，监督封
存、销毁，没收违法所得，并处5000元以上2万元以下罚款。进行包装、标识销售的食用农产品，其标签标识未按规定明示内容的，责令限期改正，逾期不改的，处500元以上2000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_1c42001855f0_31 := inBand 500000 2000000
theorem rule_1c42001855f0_31 (fen : Nat) :
    check_1c42001855f0_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1c42001855f0_31 499999, check_1c42001855f0_31 500000, check_1c42001855f0_31 2000000, check_1c42001855f0_31 2000001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第三十二条　违反本条例第十五条的规定，食用农产品生产企业、农民专业合作经济组织未经认定或期满后未经重新认定，擅自使用无公害农产品产地、绿色食品、有机农产品基地标牌或者擅自变更产地名称、面积、范围的，由农业行政主管部门责令限期改正，并处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_1c42001855f0_32 := inBand 200000 1000000
theorem rule_1c42001855f0_32 (fen : Nat) :
    check_1c42001855f0_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1c42001855f0_32 199999, check_1c42001855f0_32 200000, check_1c42001855f0_32 1000000, check_1c42001855f0_32 1000001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第三十三条　违反本条例第十六条规定，假冒、伪造、租赁、买卖食用农产品质量安全认证证书、标志或超范围使用认证证书、标志或者未经认证以"无公害农产品"、"绿色食品"或"有机农产品"名义进行宣传或销售食用农产品的，由农业行政主管部门责令改正，没收违法所得，并处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_1c42001855f0_33 := inBand 500000 2000000
theorem rule_1c42001855f0_33 (fen : Nat) :
    check_1c42001855f0_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1c42001855f0_33 499999, check_1c42001855f0_33 500000, check_1c42001855f0_33 2000000, check_1c42001855f0_33 2000001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第三十四条　违反本条例第十七条、第十八条规定，食用农产品生产者销售禁止销售的食用农产品或者经检测不合格的食用农产品的，由农业行政主管部门没收其产品并作无害化处理，没收违法所得，对食用农产品生产企业、农民专业合作经济组织并处5000元以上2万元以下罚款，对个体生产者可处500元以上1000元以下罚款。
食用农产品销售者有前款所列情形的，由工商行政主管部门依照前款规定处理、处罚。
销售病害、病死动物及其产品或者未经检疫检验或经检疫检验不合格的食用动植物及其产品的，由法定机构依照国家相关法律、法规的规定处罚。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_1c42001855f0_34 := inBand 500000 2000000
theorem rule_1c42001855f0_34 (fen : Nat) :
    check_1c42001855f0_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1c42001855f0_34 499999, check_1c42001855f0_34 500000, check_1c42001855f0_34 2000000, check_1c42001855f0_34 2000001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第三十五条　违反本条例第十九条规定，食用农产品批发市场的开办者未按规定履行农产品质量安全管理职责的，由农业行政主管部门责令限期改正，对拒不改正的，处2000元以上1万元以下罚款，并向社会公告。
食用农产品超市或集贸市场的开办者有前款所列情形的，由工商行政主管部门依照前款规定处罚。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_1c42001855f0_35 := inBand 200000 1000000
theorem rule_1c42001855f0_35 (fen : Nat) :
    check_1c42001855f0_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1c42001855f0_35 199999, check_1c42001855f0_35 200000, check_1c42001855f0_35 1000000, check_1c42001855f0_35 1000001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第三十九条　本条例自2007年1月1日起施行。
施行日 · 「本条例自2007年1月1日起施行。」
-/
def check_1c42001855f0_39 := reached 20070101
theorem rule_1c42001855f0_39 (d : Nat) (h : check_1c42001855f0_39 d) (later : Nat) (le : d ≤ later) :
    check_1c42001855f0_39 later := reached_later h le
example : ¬ check_1c42001855f0_39 20061231 ∧ check_1c42001855f0_39 20070101 := by
  unfold check_1c42001855f0_39 reached
  decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文
第三十八条　违反本条例第十七条第一项、第七项规定的，由市或者区（市）县生态环境行政主管部门责令限期改正，并按照下列规定给予处罚：
（一）违反第一项规定的，处以五万元以上二十万元以下的罚款；情节严重的，处以二十万元以上五十万元以下的罚款；
（二）违反第七项规定的，没收违法所得，并处以三万元以上十万元以下的罚款。
违反本条例第十七条第二项至第六项规定的，按照有关法律、法规处罚。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_316db6803b46_38 := inBand 5000000 20000000
theorem rule_316db6803b46_38 (fen : Nat) :
    check_316db6803b46_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_316db6803b46_38 4999999, check_316db6803b46_38 5000000, check_316db6803b46_38 20000000, check_316db6803b46_38 20000001) =
    (false, true, true, false) := by decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文
第四十一条　违反本条例第二十五条第一款规定的，由市或者区（市）县交通运输行政主管部门按照相关法律、法规的规定处理。
违反本条例第二十五条第三款规定的，由公安机关交通管理部门责令改正，并处以五万元以上十万元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_316db6803b46_41 := inBand 5000000 10000000
theorem rule_316db6803b46_41 (fen : Nat) :
    check_316db6803b46_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_316db6803b46_41 4999999, check_316db6803b46_41 5000000, check_316db6803b46_41 10000000, check_316db6803b46_41 10000001) =
    (false, true, true, false) := by decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文
第四十二条　有下列行为之一的，对市和区（市）县人民政府及相关部门负有责任的主管人员和直接责任人给予行政处分：
（一）未依法划定或者调整饮用水水源保护区的；
（二）未按要求制定和实施饮用水水源保护规划，拟定饮用水水源污染事故处理应急预案的；
（三）对饮用水水源保护区内的不能确定责任人的污染源，不采取措施及时处理的；
（四）未按规定设置警示标志及隔离设施的；
（五）对饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即启动应急预案，造成供水短缺的；
（六）对发生事故或者突发事件造成或者可能造成饮用水水源水质污染，未及时按照国家、省、市有关规定采取应急措施的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有下列行为之一的，对市和区（市）县人民政府及相关部门负有责任的主管人员和直接责任人给予行政处分：」
-/
def check_316db6803b46_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_316db6803b46_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_316db6803b46_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_316db6803b46_42, and_assoc]
example : (check_316db6803b46_42 false false false false false false false, check_316db6803b46_42 false false false false false false true, check_316db6803b46_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文
第三十二条　禁止在城市森林公园内从事下列行为：
（一）在树木、岩石、建（构）筑物以及其他载体上涂写、刻划等影响景观风貌的行为；
（二）随地吐痰、便溺、乱扔瓜果皮核、纸屑等破坏环境卫生的行为；
（三）擅自在城市森林公园内放生外来入侵物种等破坏生态平衡的行为；
（四）法律法规禁止的其他行为。
禁止行为 · 「禁止在城市森林公园内从事下列行为：」
-/
def check_e581c3678186_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e581c3678186_32 (x1 x2 x3 x4 : Bool) :
    check_e581c3678186_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e581c3678186_32, and_assoc]
example : (check_e581c3678186_32 false false false false, check_e581c3678186_32 false false false true, check_e581c3678186_32 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
