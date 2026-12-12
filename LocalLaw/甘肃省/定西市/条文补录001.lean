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

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文
第五十九条　经省人民代表大会常务委员会批准的地方性法规，由市人民代表大会常务委员会在公布之日起十五日内，将公告、法规文本、法规说明等有关备案材料报送省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_fe4c05c628f2_59 := remaining .day 15
theorem rule_fe4c05c628f2_59 (used : Nat) :
    (∃ r : Int, check_fe4c05c628f2_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fe4c05c628f2_59 .day 14, check_fe4c05c628f2_59 .day 15, check_fe4c05c628f2_59 .day 16, check_fe4c05c628f2_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文
第二十三条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_cc4364dfccc8_23 := reached 20211101
theorem rule_cc4364dfccc8_23 (d : Nat) (h : check_cc4364dfccc8_23 d) (later : Nat) (le : d ≤ later) :
    check_cc4364dfccc8_23 later := reached_later h le
example : ¬ check_cc4364dfccc8_23 20211031 ∧ check_cc4364dfccc8_23 20211101 := by
  unfold check_cc4364dfccc8_23 reached
  decide

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文
第二十六条　违反本条例规定，热用户有下列行为之一的，由住房城乡建设主管部门警告并责令限期改正；逾期不改正的，对居民用户处五百元以上五千元以下罚款，对单位处一万元以上五万元以下罚款。
（一）擅自排放或者取用供热管道中的热水、蒸汽的；
（二）擅自改动供热管道，安装家用换热器、管道泵等设施的；
（三）擅自改动、破坏用热计量装置、温度调控装置或者开启锁闭阀的；
（四）擅自改变用热性质的；
（五）其他损坏供热设施或者影响供热与用热的行为。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_f61ebcd47d51_26 := inBand 50000 500000
theorem rule_f61ebcd47d51_26 (fen : Nat) :
    check_f61ebcd47d51_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f61ebcd47d51_26 49999, check_f61ebcd47d51_26 50000, check_f61ebcd47d51_26 500000, check_f61ebcd47d51_26 500001) =
    (false, true, true, false) := by decide

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文
第二十七条　违反本条例规定，单位和个人有下列行为之一的，由住房城乡建设主管部门或者相关执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款，造成损失的，依法承担赔偿责任。
（一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表的，关闭供热设施的；
（二）破坏或者擅自安装、拆卸、改装、干扰用热计量设施的；
（三）擅自将自有用热设施与供热管道连接的；
（四）利用供热管道或者支架悬挂物体的；
（五）在规定的供热设施安全间距范围内，建设建筑物、构筑物、敷设管线或者种植深根植物的，爆破、挖坑、掘土或者打桩的，堆放垃圾、杂物、易燃易爆等危险物品的，排放污水、腐蚀性液体的；
（六）其他危害供热设施安全的行为。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f61ebcd47d51_27 := inBand 100000 500000
theorem rule_f61ebcd47d51_27 (fen : Nat) :
    check_f61ebcd47d51_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f61ebcd47d51_27 99999, check_f61ebcd47d51_27 100000, check_f61ebcd47d51_27 500000, check_f61ebcd47d51_27 500001) =
    (false, true, true, false) := by decide

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文
第三十条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_f61ebcd47d51_30 := reached 20221001
theorem rule_f61ebcd47d51_30 (d : Nat) (h : check_f61ebcd47d51_30 d) (later : Nat) (le : d ≤ later) :
    check_f61ebcd47d51_30 later := reached_later h le
example : ¬ check_f61ebcd47d51_30 20220930 ∧ check_f61ebcd47d51_30 20221001 := by
  unfold check_f61ebcd47d51_30 reached
  decide

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文
第二十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_4ea9200a929a_24 := reached 20250901
theorem rule_4ea9200a929a_24 (d : Nat) (h : check_4ea9200a929a_24 d) (later : Nat) (le : d ≤ later) :
    check_4ea9200a929a_24 later := reached_later h le
example : ¬ check_4ea9200a929a_24 20250831 ∧ check_4ea9200a929a_24 20250901 := by
  unfold check_4ea9200a929a_24 reached
  decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第十七条　业主有下列情形之一的，不得担任业主委员会委员，已担任业主委员会委员的，应当按照业主大会议事规则，由业主委员会终止其职务：
（一）不具有完全民事行为能力的；
（二）本人及其配偶、直系亲属与同一物业管理区域内提供物业服务的企业有利害关系的；
（三）牟取妨碍公正履行职务的其他利益且未改正的；
（四）其他不宜担任业主委员会委员的情形。
任一情形 · 「业主有下列情形之一的，不得担任业主委员会委员，已担任业主委员会委员的，应当按照业主大会议事规则，由业主委员会终止其职务：」
-/
def check_a5538cdc7801_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a5538cdc7801_17 (x1 x2 x3 x4 : Bool) :
    check_a5538cdc7801_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a5538cdc7801_17, and_assoc]
example : (check_a5538cdc7801_17 false false false false, check_a5538cdc7801_17 false false false true, check_a5538cdc7801_17 true false false false) =
    (false, true, true) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第十八条　业主委员会不得有下列行为：
（一）阻挠、抗拒业主大会行使职权；
（二）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（三）违反业主大会议事规则或者未经业主大会授权，擅自使用业主大会或者业主委员会印章；
（四）打击、报复、诽谤、陷害有关投诉、举报人；
（五）未经业主大会同意，与物业服务人签订物业服务合同；
（六）擅自动用住宅专项维修资金，侵占业主共有财产；
（七）违反法律、法规规定或者超越业主大会赋予的职权，侵害业主合法权益的其他行为。
禁止行为 · 「业主委员会不得有下列行为：」
-/
def check_a5538cdc7801_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a5538cdc7801_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a5538cdc7801_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a5538cdc7801_18, and_assoc]
example : (check_a5538cdc7801_18 false false false false false false false, check_a5538cdc7801_18 false false false false false false true, check_a5538cdc7801_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第二十一条　物业管理委员会由街道办事处、乡镇人民政府组织成立，由业主以及街道办事处、乡镇人民政府、公安派出所、社区居民委员会、建设单位等派员组成。物业管理委员会代行业主大会、业主委员会职责。
物业管理委员会人数应当为七至十一人的单数，其中业主成员不得少于总人数的百分之五十。业主成员由社区居民委员会在本物业管理区域内符合相关规定条件的业主中推荐。
街道办事处、乡镇人民政府确认物业管理委员会成员后应当在三个工作日内将成员名单在物业管理区域内显著位置公示。业主对物业管理委员会成员有异议的，由街道办事处、乡镇人民政府协调解决。
工作日数余量 · 「三个工作日内」
-/
def check_a5538cdc7801_21 := remaining .workday 3
theorem rule_a5538cdc7801_21 (used : Nat) :
    (∃ r : Int, check_a5538cdc7801_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a5538cdc7801_21 .workday 2, check_a5538cdc7801_21 .workday 3, check_a5538cdc7801_21 .workday 4, check_a5538cdc7801_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第二十二条　物业管理委员会依法代替业主大会、业主委员会履行职能，就物业管理区域内共同管理事项征求全体业主意见并形成决定。
物业管理委员会自业主大会成立之日起停止履行职责，并在七日内与业主大会办理移交手续后解散。
日数余量 · 「七日内」
-/
def check_a5538cdc7801_22 := remaining .day 7
theorem rule_a5538cdc7801_22 (used : Nat) :
    (∃ r : Int, check_a5538cdc7801_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a5538cdc7801_22 .day 6, check_a5538cdc7801_22 .day 7, check_a5538cdc7801_22 .day 8, check_a5538cdc7801_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第三十七条　在国家规定的保修期限内，物业由建设单位负责保修。保修期届满后，物业的维修、更新、改造责任和费用，业主专有部分由业主承担；业主共有部位、共用设施设备，从住宅专项维修资金中支付，不足部分，由相关业主按照专有部分建筑面积分摊。属于人为损坏的费用由责任人承担。物业服务人建立物业维护档案，发生维修、更新设备等事项后的七日内，将费用支出情况书面报送业主委员会，并在物业管理区域内显著位置公示。
日数余量 · 「七日内」
-/
def check_a5538cdc7801_37 := remaining .day 7
theorem rule_a5538cdc7801_37 (used : Nat) :
    (∃ r : Int, check_a5538cdc7801_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a5538cdc7801_37 .day 6, check_a5538cdc7801_37 .day 7, check_a5538cdc7801_37 .day 8, check_a5538cdc7801_37 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第四十一条　物业服务合同终止后五个工作日内，原物业服务人与新物业服务人或未选定新物业服务人时与业主委员会履行交接义务，并制作交接清单，交接包括以下事项：
（一）建筑物竣工资料、配套设施、室外管网竣工资料等验收文件；
（二）共用设施、设备的安装、使用和维护保养等日常技术资料；
（三）物业质量保修、物业使用等说明文件；
（四）物业管理必需的其他资料；
（五）物业服务用房及其他专项设施、设备、器械、工具等。
工作日数余量 · 「五个工作日内」
-/
def check_a5538cdc7801_41 := remaining .workday 5
theorem rule_a5538cdc7801_41 (used : Nat) :
    (∃ r : Int, check_a5538cdc7801_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a5538cdc7801_41 .workday 4, check_a5538cdc7801_41 .workday 5, check_a5538cdc7801_41 .workday 6, check_a5538cdc7801_41 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第四十五条　违反本条例第六条第三款规定，建设单位未按照要求向专业经营单位移交物业管理区域内专业经营设施设备和相关技术资料的，由房地产行政主管部门责令限期改正，逾期未改正的，对建设单位、物业服务人予以通报，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a5538cdc7801_45 := inBand 1000000 10000000
theorem rule_a5538cdc7801_45 (fen : Nat) :
    check_a5538cdc7801_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a5538cdc7801_45 999999, check_a5538cdc7801_45 1000000, check_a5538cdc7801_45 10000000, check_a5538cdc7801_45 10000001) =
    (false, true, true, false) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第四十六条　建设单位违反本条例第十五条规定，对隐蔽工程质量问题未进行修复的，由房地产行政主管部门责令改正，处以十万元以上二十万元以下的罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_a5538cdc7801_46 := inBand 10000000 20000000
theorem rule_a5538cdc7801_46 (fen : Nat) :
    check_a5538cdc7801_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a5538cdc7801_46 9999999, check_a5538cdc7801_46 10000000, check_a5538cdc7801_46 20000000, check_a5538cdc7801_46 20000001) =
    (false, true, true, false) := by decide

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文
第四十七条　物业服务人违反本条例第三十四条第一款规定，擅自提高收费标准，扩大收费范围的，由房地产主管部门或者市场监管部门责令改正，没收违法所得，并处违法所得五倍以下罚款；没有违法所得的，处五万元以上五十万元以下的罚款，情节较重的处五十万元以上二百万元以下的罚款；情节严重的，责令停业整顿。
业主委员会或物业管理委员会违反第三十四条第三款规定的，由房地产行政主管部门责令限期改正。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a5538cdc7801_47 := inBand 5000000 50000000
theorem rule_a5538cdc7801_47 (fen : Nat) :
    check_a5538cdc7801_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a5538cdc7801_47 4999999, check_a5538cdc7801_47 5000000, check_a5538cdc7801_47 50000000, check_a5538cdc7801_47 50000001) =
    (false, true, true, false) := by decide

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文
第三十四条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_36b7e20ad8e0_34 := reached 20211001
theorem rule_36b7e20ad8e0_34 (d : Nat) (h : check_36b7e20ad8e0_34 d) (later : Nat) (le : d ≤ later) :
    check_36b7e20ad8e0_34 later := reached_later h le
example : ¬ check_36b7e20ad8e0_34 20210930 ∧ check_36b7e20ad8e0_34 20211001 := by
  unfold check_36b7e20ad8e0_34 reached
  decide

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文
第二十八条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_d193f1f3c781_28 := reached 20230901
theorem rule_d193f1f3c781_28 (d : Nat) (h : check_d193f1f3c781_28 d) (later : Nat) (le : d ≤ later) :
    check_d193f1f3c781_28 later := reached_later h le
example : ¬ check_d193f1f3c781_28 20230831 ∧ check_d193f1f3c781_28 20230901 := by
  unfold check_d193f1f3c781_28 reached
  decide

end LocalLaw.Supplement
