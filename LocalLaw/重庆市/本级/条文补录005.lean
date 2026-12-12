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

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文
第三十四条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_a6e075c21a58_34 := reached 20260601
theorem rule_a6e075c21a58_34 (d : Nat) (h : check_a6e075c21a58_34 d) (later : Nat) (le : d ≤ later) :
    check_a6e075c21a58_34 later := reached_later h le
example : ¬ check_a6e075c21a58_34 20260531 ∧ check_a6e075c21a58_34 20260601 := by
  unfold check_a6e075c21a58_34 reached
  decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文
第六十八条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_423c1931157d_68 := reached 20261101
theorem rule_423c1931157d_68 (d : Nat) (h : check_423c1931157d_68 d) (later : Nat) (le : d ≤ later) :
    check_423c1931157d_68 later := reached_later h le
example : ¬ check_423c1931157d_68 20261031 ∧ check_423c1931157d_68 20261101 := by
  unfold check_423c1931157d_68 reached
  decide

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文
第五十五条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_a2c7177e9fd0_55 := reached 20250301
theorem rule_a2c7177e9fd0_55 (d : Nat) (h : check_a2c7177e9fd0_55 d) (later : Nat) (le : d ≤ later) :
    check_a2c7177e9fd0_55 later := reached_later h le
example : ¬ check_a2c7177e9fd0_55 20250228 ∧ check_a2c7177e9fd0_55 20250301 := by
  unfold check_a2c7177e9fd0_55 reached
  decide

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文
第二十三条　违反本规定，擅自设置、移动、涂污、篡改、损毁保护标识或者涂污、破坏、损毁、侵占红色资源，情节轻微的，由相关红色资源工作部门给予警告；情节严重的，由相关红色资源工作部门对个人处二百元以上一千元以下罚款，对单位处五百元以上五千元以下罚款；造成损害的，依法承担民事责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本规定，歪曲、丑化、亵渎红色资源，情节轻微的，由相关红色资源工作部门给予批评教育；造成损害的，依法承担民事责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_460a103c8bc2_23 := inBand 20000 100000
theorem rule_460a103c8bc2_23 (fen : Nat) :
    check_460a103c8bc2_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_460a103c8bc2_23 19999, check_460a103c8bc2_23 20000, check_460a103c8bc2_23 100000, check_460a103c8bc2_23 100001) =
    (false, true, true, false) := by decide

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文
第二十条　各级人民政府、政府统计机构和有关部门以及各单位的负责人，不得有下列行为：
（一）自行修改统计机构和统计人员依法搜集、整理的统计资料；
（二）以任何方式要求统计机构、统计人员及其他机构、人员伪造、篡改统计资料；
（三）对依法履行职责或者拒绝、抵制、检举统计违法行为的统计人员或者其他人员进行打击报复。
禁止行为 · 「各级人民政府、政府统计机构和有关部门以及各单位的负责人，不得有下列行为：」
-/
def check_842985b7e795_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_842985b7e795_20 (x1 x2 x3 : Bool) :
    check_842985b7e795_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_842985b7e795_20, and_assoc]
example : (check_842985b7e795_20 false false false, check_842985b7e795_20 false false true, check_842985b7e795_20 true false false) =
    (false, true, true) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第九条　  用人单位应当为职工建立劳动档案，如实记载与职工劳动关系相关的资料，并在用工之日起三十日内到所在地区县（自治县）公共就业服务机构办理用工备案。
日数余量 · 「三十日内」
-/
def check_a8a6f7291199_9 := remaining .day 30
theorem rule_a8a6f7291199_9 (used : Nat) :
    (∃ r : Int, check_a8a6f7291199_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a8a6f7291199_9 .day 29, check_a8a6f7291199_9 .day 30, check_a8a6f7291199_9 .day 31, check_a8a6f7291199_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第十一条　  有下列情形之一，用人单位应当告知职工有订立无固定期限劳动合同的权利，职工要求订立无固定期限劳动合同的，用人单位应当与其签订无固定期限劳动合同：
（一）符合《中华人民共和国劳动合同法》第十四条第二款规定情形的；
（二）省（部）级以上劳动模范、先进工作者或者全国“五一”劳动奖章获得者。
任一情形 · 「有下列情形之一，用人单位应当告知职工有订立无固定期限劳动合同的权利，职工要求订立无固定期限劳动合同的，用人单位应当与其签订无固定期限劳动合同：」
-/
def check_a8a6f7291199_11 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a8a6f7291199_11 (x1 x2 : Bool) :
    check_a8a6f7291199_11 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a8a6f7291199_11]
example : (check_a8a6f7291199_11 false false, check_a8a6f7291199_11 false true, check_a8a6f7291199_11 true false) =
    (false, true, true) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第十四条　  用人单位应当在解除或者终止劳动合同时出具解除或者终止劳动合同的证明,并在十五日内为职工办理档案和社会保险关系转移手续。
职工应当按照双方约定，办理工作交接。用人单位依照本条例有关规定应当向职工支付经济补偿的，在办结工作交接时支付。
劳动合同履行中，用人单位不得因职工不入股、不集资和不缴纳抵押性钱物解除合同。
日数余量 · 「十五日内」
-/
def check_a8a6f7291199_14 := remaining .day 15
theorem rule_a8a6f7291199_14 (used : Nat) :
    (∃ r : Int, check_a8a6f7291199_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a8a6f7291199_14 .day 14, check_a8a6f7291199_14 .day 15, check_a8a6f7291199_14 .day 16, check_a8a6f7291199_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第二十一条　  工伤认定由生产经营地或参保地的人力资源和社会保障行政部门作出。
人力资源和社会保障行政部门应当在受理认定工伤申请后的六十日内作出是否认定为工伤的决定，并以书面形式送达用人单位和职工或者其亲属。
日数余量 · 「六十日内」
-/
def check_a8a6f7291199_21 := remaining .day 60
theorem rule_a8a6f7291199_21 (used : Nat) :
    (∃ r : Int, check_a8a6f7291199_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a8a6f7291199_21 .day 59, check_a8a6f7291199_21 .day 60, check_a8a6f7291199_21 .day 61, check_a8a6f7291199_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第二十五条　  用人单位应当与职工一方建立集体协商制度。工会代表职工一方就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利待遇等事项与单位进行协商，或者专门就工资等事项与单位进行协商，未组建工会的单位由上级工会指导职工推举代表与单位进行协商。
职工一方向用人单位提出进行集体协商要求的，用人单位不得拒绝，并应当在职工一方提出要求之日起十五个工作日内开始协商。用人单位应当向职工一方提供协商所需的有关情况和资料。
用人单位不得因职工协商代表履行协商职责，解除其劳动合同、或者变更其工作岗位、或者降低其工资待遇。
工作日数余量 · 「十五个工作日内」
-/
def check_a8a6f7291199_25 := remaining .workday 15
theorem rule_a8a6f7291199_25 (used : Nat) :
    (∃ r : Int, check_a8a6f7291199_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a8a6f7291199_25 .workday 14, check_a8a6f7291199_25 .workday 15, check_a8a6f7291199_25 .workday 16, check_a8a6f7291199_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第四十三条　  基层工会对所在用人单位违反劳动保障法律、法规的行为提出改进意见，用人单位拒不接受的，基层工会应当向上级工会和当地人力资源和社会保障行政部门及时报告。
县级以上地方工会或者市级产业工会接到投诉、举报、报告，或者通过其他途径发现用人单位有违反劳动保障法律、法规的行为，应当及时责成用人单位工会进行调查或者自行调查。对有违法行为的，应当向用人单位发出《工会劳动法律监督意见书》，用人单位应当在十五日内作出书面答复；用人单位对工会提出的监督意见拒不答复又不改正的，县级以上地方工会或者市级产业工会应当向有管辖权的人力资源和社会保障行政部门提交《工会劳动法律监督建议书》，提请人力资源和社会保障行政部门依法进行处理。
日数余量 · 「十五日内」
-/
def check_a8a6f7291199_43 := remaining .day 15
theorem rule_a8a6f7291199_43 (used : Nat) :
    (∃ r : Int, check_a8a6f7291199_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a8a6f7291199_43 .day 14, check_a8a6f7291199_43 .day 15, check_a8a6f7291199_43 .day 16, check_a8a6f7291199_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第四十四条　  人力资源和社会保障行政部门对工会或者其他组织和个人控告、举报的用人单位违反劳动保障法律、法规的行为，及其在履行职责过程中发现的违反劳动保障法律、法规的行为，经审查符合相关规定的，应当在五个工作日内立案处理，并在立案之日起六十个工作日内结案。遇有特殊情况，经人力资源和社会保障行政部门负责人批准，可以延长三十个工作日。
人力资源和社会保障行政部门对《工会劳动法律监督建议书》提请处理的违法行为，应当在四十五个工作日内进行处理，并将处理结果告知工会。
工作日数余量 · 「六十个工作日内」
-/
def check_a8a6f7291199_44 := remaining .workday 60
theorem rule_a8a6f7291199_44 (used : Nat) :
    (∃ r : Int, check_a8a6f7291199_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_a8a6f7291199_44 .workday 59, check_a8a6f7291199_44 .workday 60, check_a8a6f7291199_44 .workday 61, check_a8a6f7291199_44 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第四十九条　  用人单位以缴纳抵押金、抵押物、保证金、股金、集资款或者其他名义的费用作为录用、接收职工的条件的，由人力社保行政部门责令退还，并对用人单位处以每人五百元以上二千元以下的罚款。
在劳动合同履行过程中，用人单位因职工不入股、不集资和不缴纳抵押性钱物而解除劳动合同的，解除决定无效，并由人力资源和社会保障行政部门按照违法解除合同的人数，以每人五百元以上二千元以下的标准计算，对用人单位处以罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_a8a6f7291199_49 := inBand 50000 200000
theorem rule_a8a6f7291199_49 (fen : Nat) :
    check_a8a6f7291199_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a8a6f7291199_49 49999, check_a8a6f7291199_49 50000, check_a8a6f7291199_49 200000, check_a8a6f7291199_49 200001) =
    (false, true, true, false) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第五十四条　  用人单位安排女职工、未成年工从事超过国家规定的劳动强度和禁忌劳动范围作业的，或者违反有关法律、法规关于女职工孕期、产期、哺乳期和经期保护规定的，由人力资源和社会保障行政部门责令改正；造成女职工、未成年工人身伤害的，应当由用人单位予以赔偿，并按照被侵害女职工或者未成年工的人数，对用人单位处以每人一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a8a6f7291199_54 := inBand 100000 500000
theorem rule_a8a6f7291199_54 (fen : Nat) :
    check_a8a6f7291199_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a8a6f7291199_54 99999, check_a8a6f7291199_54 100000, check_a8a6f7291199_54 500000, check_a8a6f7291199_54 500001) =
    (false, true, true, false) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第五十六条　  用人单位不按照规定提取、使用职工培训经费，不对职工进行职业教育和技能培训的、对职工收取培训费用的，由人力资源和社会保障行政部门责令改正；拒不改正的，由人力资源和社会保障行政部门处以五千元以上一万元以下罚款。
用人单位对职工不进行职业教育和技能培训而以职工不胜任工作为由解除劳动关系的，解除决定无效，并由人力资源和社会保障行政部门按照解除合同的人数，以每人五百元计算，对用人单位处以罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a8a6f7291199_56 := inBand 500000 1000000
theorem rule_a8a6f7291199_56 (fen : Nat) :
    check_a8a6f7291199_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a8a6f7291199_56 499999, check_a8a6f7291199_56 500000, check_a8a6f7291199_56 1000000, check_a8a6f7291199_56 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文
第三十条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_7204e72cd1df_30 := reached 20260801
theorem rule_7204e72cd1df_30 (d : Nat) (h : check_7204e72cd1df_30 d) (later : Nat) (le : d ≤ later) :
    check_7204e72cd1df_30 later := reached_later h le
example : ¬ check_7204e72cd1df_30 20260731 ∧ check_7204e72cd1df_30 20260801 := by
  unfold check_7204e72cd1df_30 reached
  decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文
第二十二条　水行政主管部门编制涉及航道、航道保护范围的河道采砂出让方案，应当征求交通主管部门意见，并在作出采砂许可决定之日起十个工作日内告知交通主管部门。
采砂单位或者个人应当及时对涉及航道、航道保护范围的采砂现场采取平整等措施进行修复。水行政主管部门、交通主管部门应当进行查验。
工作日数余量 · 「十个工作日内」
-/
def check_01b1d183b832_22 := remaining .workday 10
theorem rule_01b1d183b832_22 (used : Nat) :
    (∃ r : Int, check_01b1d183b832_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_01b1d183b832_22 .workday 9, check_01b1d183b832_22 .workday 10, check_01b1d183b832_22 .workday 11, check_01b1d183b832_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文
第四十二条　违反本条例第十五条第三款规定，建设单位或者施工单位未按照审核通过的航道通航条件影响评价意见建设的，由交通主管部门责令停止建设，限期改正，处三千元以上三万元以下罚款；逾期未改正的，责令恢复原状，处二十万元以上五十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_01b1d183b832_42 := inBand 300000 3000000
theorem rule_01b1d183b832_42 (fen : Nat) :
    check_01b1d183b832_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_01b1d183b832_42 299999, check_01b1d183b832_42 300000, check_01b1d183b832_42 3000000, check_01b1d183b832_42 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文
第四十四条　违反本条例第三十一条第二款规定，通航建筑物运行单位未按照规定放行船舶的，由交通主管部门责令改正，处三千元以上一万元以下罚款；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_01b1d183b832_44 := inBand 300000 1000000
theorem rule_01b1d183b832_44 (fen : Nat) :
    check_01b1d183b832_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_01b1d183b832_44 299999, check_01b1d183b832_44 300000, check_01b1d183b832_44 1000000, check_01b1d183b832_44 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文
第四十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_01b1d183b832_46 := reached 20240101
theorem rule_01b1d183b832_46 (d : Nat) (h : check_01b1d183b832_46 d) (later : Nat) (le : d ≤ later) :
    check_01b1d183b832_46 later := reached_later h le
example : ¬ check_01b1d183b832_46 20231231 ∧ check_01b1d183b832_46 20240101 := by
  unfold check_01b1d183b832_46 reached
  decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文
第三十二条　违反本条例规定，船舶通往舷外的污水排放管路未拆除、盲断或者阀门未铅封的，由海事管理机构、交通运输主管部门按照职责分工，责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_f2ca92bce3e8_32 := inBand 100000 1000000
theorem rule_f2ca92bce3e8_32 (fen : Nat) :
    check_f2ca92bce3e8_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f2ca92bce3e8_32 99999, check_f2ca92bce3e8_32 100000, check_f2ca92bce3e8_32 1000000, check_f2ca92bce3e8_32 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文
第三十四条　违反本条例规定，具备岸电供应条件的港口、码头、装卸站、水上服务区未按照规定提供岸电的，由交通运输主管部门责令改正；拒不改正的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_f2ca92bce3e8_34 := inBand 2000000 10000000
theorem rule_f2ca92bce3e8_34 (fen : Nat) :
    check_f2ca92bce3e8_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f2ca92bce3e8_34 1999999, check_f2ca92bce3e8_34 2000000, check_f2ca92bce3e8_34 10000000, check_f2ca92bce3e8_34 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文
第三十五条　违反本条例规定，载运散装液体危险货物的船舶卸货完毕后未按照规定对货物处所进行清洗的，由海事管理机构、交通运输主管部门按照职责分工，责令改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_f2ca92bce3e8_35 := inBand 5000000 10000000
theorem rule_f2ca92bce3e8_35 (fen : Nat) :
    check_f2ca92bce3e8_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f2ca92bce3e8_35 4999999, check_f2ca92bce3e8_35 5000000, check_f2ca92bce3e8_35 10000000, check_f2ca92bce3e8_35 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文
第三十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_f2ca92bce3e8_38 := reached 20250101
theorem rule_f2ca92bce3e8_38 (d : Nat) (h : check_f2ca92bce3e8_38 d) (later : Nat) (le : d ≤ later) :
    check_f2ca92bce3e8_38 later := reached_later h le
example : ¬ check_f2ca92bce3e8_38 20241231 ∧ check_f2ca92bce3e8_38 20250101 := by
  unfold check_f2ca92bce3e8_38 reached
  decide

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文
第四十七条　感染者和病人、艾滋病病毒抗体筛查待确定人员违反本条例规定，有下列行为之一的，依照有关法律、行政法规的规定予以处理：
（一）拒不接受和配合流行病学调查、医学随访和指导，或者不如实提供与流行病学调查相关的必要信息的；
（二）拒不配合确证检测的；
（三）故意传播艾滋病的。
任一情形 · 「感染者和病人、艾滋病病毒抗体筛查待确定人员违反本条例规定，有下列行为之一的，依照有关法律、行政法规的规定予以处理：」
-/
def check_bf2be12d91e4_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf2be12d91e4_47 (x1 x2 x3 : Bool) :
    check_bf2be12d91e4_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf2be12d91e4_47, and_assoc]
example : (check_bf2be12d91e4_47 false false false, check_bf2be12d91e4_47 false false true, check_bf2be12d91e4_47 true false false) =
    (false, true, true) := by decide

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文
第三十七条　违反本条例规定，有下列行为之一的，没收蚕种及违法所得，并处以一万元以上，五万元以下罚款：
（一）生产、供应未经审定或审定不合格蚕品种的；
（二）不依照生产许可证或冷藏许可证核定的地点和超过核定的数量生产或冷藏蚕种的；
（三）供应未经检验、检疫或检验、检疫不合格蚕种的；
（四）冷藏无生产许可证、质量合格证蚕种或无调运许可证入市蚕种的，以及对无供应许可证的单位发放蚕种的。
任一情形 · 「违反本条例规定，有下列行为之一的，没收蚕种及违法所得，并处以一万元以上，五万元以下罚款：」
-/
def check_bc4b0a915e8e_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bc4b0a915e8e_37 (x1 x2 x3 x4 : Bool) :
    check_bc4b0a915e8e_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bc4b0a915e8e_37, and_assoc]
example : (check_bc4b0a915e8e_37 false false false false, check_bc4b0a915e8e_37 false false false true, check_bc4b0a915e8e_37 true false false false) =
    (false, true, true) := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文
第十二条　市财政部门在收到设立行政事业性收费申请后，应当会同市价格主管部门对收费项目进行审核，并在收到申请之日起三十日内将收费项目审核报告连同设立收费的申请一并报市人民政府批准；需举行专家论证会或听证会的可延长到六十日。
市财政部门和市价格主管部门向市人民政府报送的收费项目审核报告，应对设立收费项目的必要性，设立收费项目对社会、经济可能产生的影响等予以说明。
日数余量 · 「三十日内」
-/
def check_c7cd60342733_12 := remaining .day 30
theorem rule_c7cd60342733_12 (used : Nat) :
    (∃ r : Int, check_c7cd60342733_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c7cd60342733_12 .day 29, check_c7cd60342733_12 .day 30, check_c7cd60342733_12 .day 31, check_c7cd60342733_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文
第十三条　市人民政府批准设立收费项目后，由市价格主管部门会同市财政部门制定具体收费标准，并在三十日内报市人民政府审批，特殊情况不得超过四十日。
对一些涉及面不宽或者标准比较复杂、标准稳定性不强的行政事业性收费，市人民政府可以授权市价格主管部门会同市财政部门制定收费标准。但涉及增加企业和农民负担的除外。
日数余量 · 「三十日内」
-/
def check_c7cd60342733_13 := remaining .day 30
theorem rule_c7cd60342733_13 (used : Nat) :
    (∃ r : Int, check_c7cd60342733_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c7cd60342733_13 .day 29, check_c7cd60342733_13 .day 30, check_c7cd60342733_13 .day 31, check_c7cd60342733_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文
第二十三条　有下列情形之一的，收费单位可直接收费：
（一）本条例第八条第一项规定的收费，经财政部门同意的；
（二）单项收费在二百元以下，经财政部门同意的；
（三）不当场收缴事后难以执行的；
（四）边远、水上、交通不便地区，缴费人向指定的代收机构缴款确有困难，要求直接缴费的。
任一情形 · 「有下列情形之一的，收费单位可直接收费：」
-/
def check_c7cd60342733_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c7cd60342733_23 (x1 x2 x3 x4 : Bool) :
    check_c7cd60342733_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c7cd60342733_23, and_assoc]
example : (check_c7cd60342733_23 false false false false, check_c7cd60342733_23 false false false true, check_c7cd60342733_23 true false false false) =
    (false, true, true) := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文
第三十三条　价格主管部门和财政部门应当建立违法行为举报制度，对举报属实者可给予适当奖励，并负责为举报人保密。
任何单位和个人都有权对行政事业性收费的违法行为以及执法人员在公务活动中的违法行为进行检举、揭发；对打击报复检举、揭发人的，由有权机关从严处理。
价格主管部门和财政部门在接到对收费违法行为和执法违法行为的举报后，应当在三十日内完成查处工作，并将处理结果回复举报人。
日数余量 · 「三十日内」
-/
def check_c7cd60342733_33 := remaining .day 30
theorem rule_c7cd60342733_33 (used : Nat) :
    (∃ r : Int, check_c7cd60342733_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c7cd60342733_33 .day 29, check_c7cd60342733_33 .day 30, check_c7cd60342733_33 .day 31, check_c7cd60342733_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文
第十一条　公安机关应当及时进行调查核实，自受理申请、推荐以及启动主动认定之日起三十个工作日内完成认定；情况复杂的，经分管负责人批准，可以延长十个工作日；需要以其他部门的处理结论作为认定依据的，所需时间不计入认定期限。
公安机关可以组织宣传、民政、司法行政、财政、人力社保、卫生健康、应急管理等部门以及专家、群众代表组成评审委员会进行评审。
有关乡（镇）人民政府、街道办事处以及其他相关单位、组织应当配合调查核实工作；见义勇为的受益人、见证人应当如实提供证明。
工作日数余量 · 「自受理申请、推荐以及启动主动认定之日起三十个工作日内」
-/
def check_96d0ed89e8f3_11 := remaining .workday 30
theorem rule_96d0ed89e8f3_11 (used : Nat) :
    (∃ r : Int, check_96d0ed89e8f3_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_96d0ed89e8f3_11 .workday 29, check_96d0ed89e8f3_11 .workday 30, check_96d0ed89e8f3_11 .workday 31, check_96d0ed89e8f3_11 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第七条　本市实行规范性文件制定主体规范化、清单化管理，依照本条例第六条的规定建立和细化规范性文件制定主体清单，并结合实际情况依法进行动态调整。规范性文件制定主体清单以外的国家机关、有关组织不得制定规范性文件。
市人民代表大会常务委员会、市监察委员会、市高级人民法院和市人民检察院分别依法确定本系统的规范性文件制定主体清单；市、区县（自治县）人民政府分别依法确定本辖区行政规范性文件的制定主体清单。
规范性文件制定主体清单应当公开，并自形成之日或者调整之日起三十日内报送本级人民代表大会常务委员会。市人民代表大会常务委员会备案审查工作机构负责归集各类规范性文件制定主体清单，集中在规范性文件数据库或者规范性文件全生命周期管理监督数字化应用中展示。
日数余量 · 「自形成之日或者调整之日起三十日内」
-/
def check_4b078fa4f571_7 := remaining .day 30
theorem rule_4b078fa4f571_7 (used : Nat) :
    (∃ r : Int, check_4b078fa4f571_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4b078fa4f571_7 .day 29, check_4b078fa4f571_7 .day 30, check_4b078fa4f571_7 .day 31, check_4b078fa4f571_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第三十一条　有下列情形之一，制定机关应当及时对规范性文件进行清理：
（一）制定规范性文件依据的法律、法规等发生重大变化的；
（二）有关国家机关作出规范性文件清理工作部署或者提出清理工作要求的；
（三）规范性文件调整的事项涉及经济社会情况发生较大变化的；
（四）应当进行清理的其他情形。
任一情形 · 「有下列情形之一，制定机关应当及时对规范性文件进行清理：」
-/
def check_4b078fa4f571_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4b078fa4f571_31 (x1 x2 x3 x4 : Bool) :
    check_4b078fa4f571_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4b078fa4f571_31, and_assoc]
example : (check_4b078fa4f571_31 false false false false, check_4b078fa4f571_31 false false false true, check_4b078fa4f571_31 true false false false) =
    (false, true, true) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第四十一条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_4b078fa4f571_41 := reached 20260601
theorem rule_4b078fa4f571_41 (d : Nat) (h : check_4b078fa4f571_41 d) (later : Nat) (le : d ≤ later) :
    check_4b078fa4f571_41 later := reached_later h le
example : ¬ check_4b078fa4f571_41 20260531 ∧ check_4b078fa4f571_41 20260601 := by
  unfold check_4b078fa4f571_41 reached
  decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文
第十四条　进行国际联网的计算机信息系统，互联单位、接入单位和网络信息服务单位应在网络正式联通后三十日内向市公安局备案。
进行国际联网，必须使用国家规定的国际出入信道，不得自行建立或者使用其他通道。
日数余量 · 「三十日内」
-/
def check_8424cf1e4166_14 := remaining .day 30
theorem rule_8424cf1e4166_14 (used : Nat) :
    (∃ r : Int, check_8424cf1e4166_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8424cf1e4166_14 .day 29, check_8424cf1e4166_14 .day 30, check_8424cf1e4166_14 .day 31, check_8424cf1e4166_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文
第十九条　有下列行为之一的，由县级以上公安机关给予警告或对个人处一千元以上五千元以下罚款，对单位处三千元以上一万五千元以下的罚款，并没收其违法所得和违法工具：
（一）违法收集和保存计算机病毒的；
（二）违法制作、传播、销售有关计算机病毒机理及病毒源程序的书刊资料和计算机信息媒体的；
（三）进行国际联网，不使用国家规定的国际出入信道，自行建立或者使用其他信道的。
任一情形 · 「有下列行为之一的，由县级以上公安机关给予警告或对个人处一千元以上五千元以下罚款，对单位处三千元以上一万五千元以下的罚款，并没收其违法所得和违法工具：」
-/
def check_8424cf1e4166_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8424cf1e4166_19 (x1 x2 x3 : Bool) :
    check_8424cf1e4166_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8424cf1e4166_19, and_assoc]
example : (check_8424cf1e4166_19 false false false, check_8424cf1e4166_19 false false true, check_8424cf1e4166_19 true false false) =
    (false, true, true) := by decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文
第二十条　有重大计算机安全隐患，公安机关要求限期整改，仍不改正的，对单位处五千元以上一万元以下罚款，可并处停机整顿；对单位负责人处一千元以上三千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8424cf1e4166_20 := inBand 500000 1000000
theorem rule_8424cf1e4166_20 (fen : Nat) :
    check_8424cf1e4166_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8424cf1e4166_20 499999, check_8424cf1e4166_20 500000, check_8424cf1e4166_20 1000000, check_8424cf1e4166_20 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文
第十一条　制造、修理计量器具不得有下列行为：
（一）制造国家明令淘汰的计量器具；
（二）用残次计量器具零配件组装、修理计量器具；
（三）出厂无检定合格印、证，无制造企业名称、地址的计量器具产品；
（四）利用他人的样机申请定型鉴定、型式批准、样机试验；
（五）伪造产地，伪造、冒用计量器具产品生产企业名称、地址。
禁止行为 · 「制造、修理计量器具不得有下列行为：」
-/
def check_450c84cac489_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_450c84cac489_11 (x1 x2 x3 x4 x5 : Bool) :
    check_450c84cac489_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_450c84cac489_11, and_assoc]
example : (check_450c84cac489_11 false false false false false, check_450c84cac489_11 false false false false true, check_450c84cac489_11 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文
第十四条　使用计量器具不得有下列行为：
（一）破坏计量器具的防作弊装置，破坏计量器具的检定封缄、印、证；
（二）伪造检定封缄、印、证；
（三）利用计量器具作弊的其他行为。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_450c84cac489_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_450c84cac489_14 (x1 x2 x3 : Bool) :
    check_450c84cac489_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_450c84cac489_14, and_assoc]
example : (check_450c84cac489_14 false false false, check_450c84cac489_14 false false true, check_450c84cac489_14 true false false) =
    (false, true, true) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文
第十八条　计量检定机构收到送检的计量器具后，应在二十日内（现场检定在收到申请三十日内）完成检定、校准工作；因不可抗力需要延长检定、校准时间的，应经市质量技术监督行政管理部门批准。
日数余量 · 「二十日内」
-/
def check_450c84cac489_18 := remaining .day 20
theorem rule_450c84cac489_18 (used : Nat) :
    (∃ r : Int, check_450c84cac489_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_450c84cac489_18 .day 19, check_450c84cac489_18 .day 20, check_450c84cac489_18 .day 21, check_450c84cac489_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文
第三十八条　违反本条例规定制造、修理、进口、销售、使用计量器具，分别按以下规定处罚：
（一）违反本条例第十一条规定的，责令停止出厂、修理、销售，没收违法制造、销售的计量器具，没收残次计量器具零配件和违法所得，并处违法所得一倍以上五倍以下的罚款；
（二）违反本条例第十二条、第十四条规定的，责令改正，没收计量器具和违法所得，并处违法所得一倍以上五倍以下的罚款；
（三）违反本条例第十三条规定的，责令补办型式批准手续，可并处其相当于进口或者销售额百分之三十以下的罚款；
（四）未按规定制作、使用计量检定印、证的，责令改正，没收不符合规定的计量检定印、证，可并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_450c84cac489_38 := inBand 50000 200000
theorem rule_450c84cac489_38 (fen : Nat) :
    check_450c84cac489_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_450c84cac489_38 49999, check_450c84cac489_38 50000, check_450c84cac489_38 200000, check_450c84cac489_38 200001) =
    (false, true, true, false) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文
第四十二条　进行贸易计量结算违反本条例规定的，分别按以下规定处罚：
（一）违反本条例第二十四条第一款、第二十九条规定的，责令改正，责令赔偿消费者损失，没收违法所得，并处违法所得一倍以上三倍以下的罚款；
（二）违反本条例第二十四条第二款规定，实施计量欺诈行为的，责令改正，没收计量器具和违法所得，可并处二千元以下的罚款；
（三）违反本条例第二十五条规定的，责令改正，并处以二百元以上一千元以下的罚款；
（四）房产交易中，用于结算的销售面积与实际面积之差超过国家规定限差的，责令改正，处以其超过限差部分销售面积销售金额一倍以上五倍以下的罚款，给消费者造成损失的，责令赔偿损失。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_450c84cac489_42 := inBand 20000 100000
theorem rule_450c84cac489_42 (fen : Nat) :
    check_450c84cac489_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_450c84cac489_42 19999, check_450c84cac489_42 20000, check_450c84cac489_42 100000, check_450c84cac489_42 100001) =
    (false, true, true, false) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第四十八条　禁止下列危害轨道交通设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、管线、护栏、护网等设施；
（二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等系统；
（三）擅自在高架桥梁以及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（四）损坏、移动、遮盖安全标志、监测设施、消防设施以及安全防护设备；
（五）其他危害轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列危害轨道交通设施设备安全的行为：」
-/
def check_ffbbccced29c_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ffbbccced29c_48 (x1 x2 x3 x4 x5 : Bool) :
    check_ffbbccced29c_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ffbbccced29c_48, and_assoc]
example : (check_ffbbccced29c_48 false false false false false, check_ffbbccced29c_48 false false false false true, check_ffbbccced29c_48 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第四十九条　禁止下列危害或者可能危害轨道交通运营安全的行为：
（一）拦截、强行上下或者扒乘列车；
（二）擅自进入轨道、隧道、桥梁或者其他有警示标志的轨道交通禁入区域；
（三）擅自操作有警示标志的按钮或者开关装置，非紧急状态下动用紧急或者安全装置；
（四）在轨道上放置、丢弃障碍物，向列车、维修工程车以及其他设施投掷物品；
（五）攀爬或者跨越围栏、护栏、护网、站台门等；
（六）在轨道交通车站出入口五米范围内或者通道内停放车辆、摆摊设点等，妨碍乘客通行和救援疏散；
（七）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（八）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（九）在地面或者高架线路两侧各一百米范围内升放风筝、气球等低空漂浮物体和无人机等低空飞行器；
（十）违反国家和本市有关规定，携带电动车、电动车蓄电池进站乘车；
（十一）其他危害或者可能危害轨道交通运营安全的行为。
禁止行为 · 「禁止下列危害或者可能危害轨道交通运营安全的行为：」
-/
def check_ffbbccced29c_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_ffbbccced29c_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_ffbbccced29c_49 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_ffbbccced29c_49, and_assoc]
example : (check_ffbbccced29c_49 false false false false false false false false false false false, check_ffbbccced29c_49 false false false false false false false false false false true, check_ffbbccced29c_49 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第五十八条　在安全保护区范围内新建、改建、扩建工程或者进行以下施工作业的单位或者个人，应当制定轨道交通保护方案，征得轨道交通建设或者运营单位书面同意并签订管理协议，征得同意后的轨道交通保护方案应当报市住房城乡建设主管部门备案：
（一）拆除建（构）筑物；
（二）爆破、地基加固、挖掘、灌浆、喷锚、钻探、打井、基坑开挖、桩基础施工、顶进作业；
（三）敷设或者搭架管线、吊装等架空作业；
（四）采石、挖砂、疏浚河道；
（五）堆载、取土等大量增加或者减少轨道交通建（构）筑物载荷的活动。
建设以及施工作业的单位、个人按照前款规定征求书面意见的，轨道交通建设或者运营单位应当在十五个工作日内予以答复。
市住房城乡建设主管部门应当将备案的轨道交通保护方案，及时抄送市交通运输主管部门。
工作日数余量 · 「十五个工作日内」
-/
def check_ffbbccced29c_58 := remaining .workday 15
theorem rule_ffbbccced29c_58 (used : Nat) :
    (∃ r : Int, check_ffbbccced29c_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ffbbccced29c_58 .workday 14, check_ffbbccced29c_58 .workday 15, check_ffbbccced29c_58 .workday 16, check_ffbbccced29c_58 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第六十三条　违反本条例第三十二条、第三十三条、第五十条规定，有下列行为之一，由市交通运输主管部门责令改正，可以处五万元以下的罚款，有违法所得的，没收违法所得；拒不改正的，处五万元以上二十万元以下的罚款：
（一）利用车辆或者设施设备设置广告，影响轨道交通运营安全的；
（二）重点岗位人员不符合规定条件或者未按照规定对重点人员进行培训和考核，或者安排考核不合格的重点岗位人员上岗作业的。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_ffbbccced29c_63 := inBand 5000000 20000000
theorem rule_ffbbccced29c_63 (fen : Nat) :
    check_ffbbccced29c_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ffbbccced29c_63 4999999, check_ffbbccced29c_63 5000000, check_ffbbccced29c_63 20000000, check_ffbbccced29c_63 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第六十六条　在安全保护区范围内建设以及施工作业的单位、个人，违反本条例第五十八条第一款、第五十九条、第六十一条规定，有下列行为之一，由市住房城乡建设主管部门责令改正，暂时停止作业，可以处五万元以下的罚款；拒不改正的，责令停止作业，处五万元以上二十万元以下的罚款；造成轨道交通设施损坏或者影响运营安全的，处二十万元以上一百万元以下的罚款：
（一）未征得轨道交通建设和运营单位同意进行作业的；
（二）未制定和落实安全防护方案的；
（三）未在作业过程中对作业影响区域进行动态监测或者未及时消除发现的安全隐患的。
在安全保护区范围内建设以及施工作业的单位、个人，违反本条例第五十八条第一款规定，未将轨道交通保护方案报送备案的，由市住房城乡建设主管部门责令改正，可以对个人处一千元以上一万元以下的罚款，对单位处二千元以上二万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_ffbbccced29c_66 := inBand 5000000 20000000
theorem rule_ffbbccced29c_66 (fen : Nat) :
    check_ffbbccced29c_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ffbbccced29c_66 4999999, check_ffbbccced29c_66 5000000, check_ffbbccced29c_66 20000000, check_ffbbccced29c_66 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第十九条　已登记领取牌证的非机动车有下列情形之一的，应当办理相应的变更登记、转移登记或者注销登记，并提交车辆所有人的身份证明：
（一）所有权发生转移的；
（二）登记内容变更的；
（三）非机动车灭失的。
任一情形 · 「已登记领取牌证的非机动车有下列情形之一的，应当办理相应的变更登记、转移登记或者注销登记，并提交车辆所有人的身份证明：」
-/
def check_01e10a361e8c_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_01e10a361e8c_19 (x1 x2 x3 : Bool) :
    check_01e10a361e8c_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_01e10a361e8c_19, and_assoc]
example : (check_01e10a361e8c_19 false false false, check_01e10a361e8c_19 false false true, check_01e10a361e8c_19 true false false) =
    (false, true, true) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第二十四条　驾驶营运机动车的驾驶人应当参加交通安全教育培训，每年不少于二十四学时。
机动车驾驶人违反道路交通安全法律、法规，在一个记分周期内累积记分达到十二分的，应当在十五日内到机动车驾驶证核发地或者违法行为地公安机关交通管理部门接受为期七天的道路交通安全法律、法规和相关知识的教育培训。教育培训费用由当事人承担。
日数余量 · 「十五日内」
-/
def check_01e10a361e8c_24 := remaining .day 15
theorem rule_01e10a361e8c_24 (used : Nat) :
    (∃ r : Int, check_01e10a361e8c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_01e10a361e8c_24 .day 14, check_01e10a361e8c_24 .day 15, check_01e10a361e8c_24 .day 16, check_01e10a361e8c_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第三十三条　在城市道路上占用、挖掘道路或者跨越、穿越道路架设、增设管线设施以及在道路上设置机动车出入口等影响道路交通安全、畅通的行为，施工单位或者建设单位应当将施工的具体时间、地点、交通组织方式等报道路主管部门批准，于施工前五日登报公示。
道路主管部门在审批时，应当征求公安机关交通管理部门的意见，并在受理申请后七日内作出审批决定。工期长、施工量大、社会影响较大的工程，其施工期间交通组织方式应当征得公安机关交通管理部门的同意，并在二十日内作出审批决定。
日数余量 · 「七日内」
-/
def check_01e10a361e8c_33 := remaining .day 7
theorem rule_01e10a361e8c_33 (used : Nat) :
    (∃ r : Int, check_01e10a361e8c_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_01e10a361e8c_33 .day 6, check_01e10a361e8c_33 .day 7, check_01e10a361e8c_33 .day 8, check_01e10a361e8c_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第六十五条　当事人对交通事故认定有异议的，可以自道路交通事故认定书送达之日起十五日内向市公安机关交通管理部门书面申请复核一次。复核机关应当在作出受理复核决定之日起三十日内作出复核结论。具体程序按公安部《道路交通事故处理程序规定》执行。
承办单位拒不执行责令重新认定的复核决定的，市公安机关交通管理部门可直接作出交通事故认定。
日数余量 · 「自道路交通事故认定书送达之日起十五日内」
-/
def check_01e10a361e8c_65 := remaining .day 15
theorem rule_01e10a361e8c_65 (used : Nat) :
    (∃ r : Int, check_01e10a361e8c_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_01e10a361e8c_65 .day 14, check_01e10a361e8c_65 .day 15, check_01e10a361e8c_65 .day 16, check_01e10a361e8c_65 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第七十七条　行人、乘车人、非机动车驾驶人违反本条例关于道路通行规定的，根据情节的轻重，处警告或者十元以上五十元以下罚款。本条例另有规定的，依照规定处罚。
滑轮车、手推车等机具在禁止其通行的道路上行驶的，由交通警察责令其立即改正，并处警告或者五十元罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_01e10a361e8c_77 := inBand 1000 5000
theorem rule_01e10a361e8c_77 (fen : Nat) :
    check_01e10a361e8c_77 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_01e10a361e8c_77 999, check_01e10a361e8c_77 1000, check_01e10a361e8c_77 5000, check_01e10a361e8c_77 5001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第七十八条　机动车驾驶人违反本条例关于道路通行规定的，根据情节的轻重，处警告或者一百元以上二百元以下罚款。法律、行政法规和本条例另有规定的，依照规定处罚。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_01e10a361e8c_78 := inBand 10000 20000
theorem rule_01e10a361e8c_78 (fen : Nat) :
    check_01e10a361e8c_78 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_01e10a361e8c_78 9999, check_01e10a361e8c_78 10000, check_01e10a361e8c_78 20000, check_01e10a361e8c_78 20001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第七十九条　驾驶非机动车有下列行为之一的，处警告或者五十元罚款：
（一）醉酒后在道路上驾驶的；
（二）依照本条例规定应当登记而未登记的非机动车上道路行驶的；
（三）上道路行驶，不按规定悬挂号牌或者未保持号牌清晰、完整的；
（四）不符合下肢残疾条件的人驾驶残疾人机动轮椅车上道路行驶的。
任一情形 · 「驾驶非机动车有下列行为之一的，处警告或者五十元罚款：」
-/
def check_01e10a361e8c_79 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_01e10a361e8c_79 (x1 x2 x3 x4 : Bool) :
    check_01e10a361e8c_79 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_01e10a361e8c_79, and_assoc]
example : (check_01e10a361e8c_79 false false false false, check_01e10a361e8c_79 false false false true, check_01e10a361e8c_79 true false false false) =
    (false, true, true) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十条　使用伪造、变造的非机动车牌证的，由公安机关交通管理部门对伪造、变造的牌证予以收缴，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_01e10a361e8c_80 := inBand 10000 50000
theorem rule_01e10a361e8c_80 (fen : Nat) :
    check_01e10a361e8c_80 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_01e10a361e8c_80 9999, check_01e10a361e8c_80 10000, check_01e10a361e8c_80 50000, check_01e10a361e8c_80 50001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十一条　驾驶机动车有下列行为之一的，处警告或者一百元以上二百元以下罚款：
（一）未配备有效灭火器具、急救包、故障车警告标志的；
（二）在实习期内违反法律、法规的规定驾驶机动车的；
（三）载货汽车与大、中型载客汽车和出租汽车车身未按规定喷涂车辆所有人名称、所在地区、核定载质量、核定载客人数、放大的本车牌号或者字样不清晰的；
（四）违反交通信号行驶的；
（五）驾驶货运机动车载物遗洒、飘散的；
（六）机动车污染物排放超标或者排放黑烟的；
（七）未携带交通信息卡的；
（八）未登记的机动车上道路行驶无临时通行牌证或者临时通行牌证失效的；
（九）危险品运输车辆车身前后及两侧未按规定喷涂或者悬挂危险品警告标志的；
（十）未保持号牌清晰、完整的；
（十一）在禁止鸣喇叭的区域或者路段鸣喇叭的。
机动车驾驶人有前款第一项、第三项、第六项、第九项、第十项情形之一的，由公安机关交通管理部门扣留机动车行驶证，责令其改正，改正后立即发还；有第五项情形的，责令机动车所有人、管理人或者驾驶人清扫遗洒、飘散物；有第七项情形的，由公安机关交通管理部门扣留机动车驾驶证或者行驶证，当事人提供交通信息卡的，应当立即发还；有第四项情形的，可以并处暂扣一个月机动车驾驶证。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_01e10a361e8c_81 := inBand 10000 20000
theorem rule_01e10a361e8c_81 (fen : Nat) :
    check_01e10a361e8c_81 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_01e10a361e8c_81 9999, check_01e10a361e8c_81 10000, check_01e10a361e8c_81 20000, check_01e10a361e8c_81 20001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十二条　在道路上教学机动车驾驶技能，未使用教练车或者未按照公安机关交通管理部门指定的路线、时间教学的，对教练员处警告或者一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_01e10a361e8c_82 := inBand 10000 20000
theorem rule_01e10a361e8c_82 (fen : Nat) :
    check_01e10a361e8c_82 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_01e10a361e8c_82 9999, check_01e10a361e8c_82 10000, check_01e10a361e8c_82 20000, check_01e10a361e8c_82 20001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十三条　驾驶机动车上道路行驶，有下列情形之一的，处二百元以上三百元以下罚款：
（一）使用国家管制的精神药品、麻醉药品或者患有妨碍安全驾驶机动车的疾病的；
（二）未按规定参加机动车驾驶证审验或者机动车驾驶证审验不合格的；
（三）在一个记分周期内累积记分达到十二分的；
（四）使用扩音装置揽客的。
机动车驾驶人有第一项情形的，可以并处吊销机动车驾驶证；有第四项情形的，对扩音装置予以收缴。
罚款区间 · 「二百元以上三百元以下罚款」
-/
def check_01e10a361e8c_83 := inBand 20000 30000
theorem rule_01e10a361e8c_83 (fen : Nat) :
    check_01e10a361e8c_83 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 10000 :=
  offset_iff 20000 30000 fen (by decide)
example : (check_01e10a361e8c_83 19999, check_01e10a361e8c_83 20000, check_01e10a361e8c_83 30000, check_01e10a361e8c_83 30001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十四条　有下列行为之一的，处三百元以上五百元以下罚款：
（一）机动车驾驶人在机动车驾驶证被公告停止使用期间或者被依法扣留期间驾驶机动车上道路行驶的；
（二）驾驶未取得检验合格标志的机动车上道路行驶的；
（三）驾驶安全设施不全或者机件不符合技术标准等具有安全隐患的机动车上道路行驶的；
（四）转借、冒用、骗领机动车驾驶证的；
（五）未按规定喷涂明显反光标志图案的道路移动作业车辆、机械上道路作业的；
（六）驾驶叉车、履带式专用机械上道路行驶的；
（七）驾驶与准驾车型不符的机动车上道路行驶的。
任一情形 · 「有下列行为之一的，处三百元以上五百元以下罚款：」
-/
def check_01e10a361e8c_84 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_01e10a361e8c_84 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_01e10a361e8c_84 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_01e10a361e8c_84, and_assoc]
example : (check_01e10a361e8c_84 false false false false false false false, check_01e10a361e8c_84 false false false false false false true, check_01e10a361e8c_84 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十五条　有下列行为之一的，责令立即改正或者限期恢复原状，可处一千元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款：
（一）道路作业未按规定设置施工标志和变更车道指示标志、注意危险警告标志或者不按批准的路段、时间进行施工的；
（二）未经批准在道路上设置机动车出入口的；
（三）未经批准在道路上擅自设置临时停车泊位的；
（四）改变机动车型号、发动机号、车架号或者车辆识别代号的；
（五）擅自改变机动车车身颜色，更换发动机、车身或者车架等已登记的结构、构造或者特征的。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_01e10a361e8c_85 := inBand 100000 200000
theorem rule_01e10a361e8c_85 (fen : Nat) :
    check_01e10a361e8c_85 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_01e10a361e8c_85 99999, check_01e10a361e8c_85 100000, check_01e10a361e8c_85 200000, check_01e10a361e8c_85 200001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十七条　机动车驾驶人因过错导致交通事故，造成人身伤亡或者财产损失尚不够刑事处罚的，可以处暂扣一个月以上六个月以下机动车驾驶证。
发生交通事故，当事人未按本条例第六十条第一、二款规定撤离现场或者阻止他方当事人撤离现场的，处一百元以上二百元以下罚款。造成交通堵塞的，可以并处暂扣一个月机动车驾驶证。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_01e10a361e8c_87 := inBand 10000 20000
theorem rule_01e10a361e8c_87 (fen : Nat) :
    check_01e10a361e8c_87 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_01e10a361e8c_87 9999, check_01e10a361e8c_87 10000, check_01e10a361e8c_87 20000, check_01e10a361e8c_87 20001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十八条　公安机关交通管理部门现场查获道路交通安全违法行为，并出具道路交通安全违法行为处理通知书的，违法行为人应当在接到通知书之日起十五日内到公安机关交通管理部门接受调查、处理。无正当理由逾期不接受调查、处理的，公安机关交通管理部门可以吊销其机动车驾驶证。
日数余量 · 「十五日内」
-/
def check_01e10a361e8c_88 := remaining .day 15
theorem rule_01e10a361e8c_88 (used : Nat) :
    (∃ r : Int, check_01e10a361e8c_88 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_01e10a361e8c_88 .day 14, check_01e10a361e8c_88 .day 15, check_01e10a361e8c_88 .day 16, check_01e10a361e8c_88 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第八十九条　对利用交通技术监控手段查获的道路交通安全违法行为，公安机关交通管理部门应当通过邮件和重庆公安交通管理信息网等有效方式告知车辆所有人或者管理人。
车辆所有人或者管理人应当自告知发出之日起三十日内到公安机关交通管理部门接受调查、处理。
日数余量 · 「自告知发出之日起三十日内」
-/
def check_01e10a361e8c_89 := remaining .day 30
theorem rule_01e10a361e8c_89 (used : Nat) :
    (∃ r : Int, check_01e10a361e8c_89 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_01e10a361e8c_89 .day 29, check_01e10a361e8c_89 .day 30, check_01e10a361e8c_89 .day 31, check_01e10a361e8c_89 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第十三条　申请从事巡游出租汽车客运经营的，应当具备下列条件：
（一）在中心城区经营的，依法取得一百个以上中心城区巡游出租汽车车辆经营权；在中心城区以外经营的，依法取得十个以上所在区域巡游出租汽车车辆经营权；
（二）有符合技术管理、环保等标准的车辆或者拟投入车辆承诺书；
（三）有取得巡游出租汽车从业资格的驾驶员；
（四）有与经营规模相适应的经营场所和停车场地；
（五）有健全的管理制度；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「申请从事巡游出租汽车客运经营的，应当具备下列条件：」
-/
def check_054a00526d21_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_054a00526d21_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_054a00526d21_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_054a00526d21_13, and_assoc]
example : (check_054a00526d21_13 true true true true true true, check_054a00526d21_13 true true true true true false, check_054a00526d21_13 false true true true true true) =
    (true, false, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第十九条　巡游出租汽车客运经营者应当到道路运输机构为驾驶员办理从业服务注册，注册的服务单位应当与其所驾驶车辆的道路运输证上的单位一致。巡游出租汽车驾驶员终止劳动合同或者经营合同的，巡游出租汽车客运经营者应当在二十日内到原注册机构申请注销注册。
日数余量 · 「二十日内」
-/
def check_054a00526d21_19 := remaining .day 20
theorem rule_054a00526d21_19 (used : Nat) :
    (∃ r : Int, check_054a00526d21_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_054a00526d21_19 .day 19, check_054a00526d21_19 .day 20, check_054a00526d21_19 .day 21, check_054a00526d21_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第四十条　机动车维修经营者不得有下列行为：
（一）承修无号牌的机动车；
（二）进行假冒巡游出租汽车喷涂、改装、维修作业；
（三）超备案经营范围维修机动车；
（四）擅自更换托修机动车上完好部件；
（五）擅自扩大托修机动车维修范围；
（六）法律、法规、规章规定的其他禁止行为。
禁止行为 · 「机动车维修经营者不得有下列行为：」
-/
def check_054a00526d21_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_054a00526d21_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_054a00526d21_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_054a00526d21_40, and_assoc]
example : (check_054a00526d21_40 false false false false false false, check_054a00526d21_40 false false false false false true, check_054a00526d21_40 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第四十三条　机动车驾驶员培训机构不得有下列行为：
（一）在未经核定的场所开展培训；
（二）使用非教练车辆开展培训；
（三）对学员培训学时或者里程弄虚作假；
（四）其他违反法律、法规、规章规定的行为。
禁止行为 · 「机动车驾驶员培训机构不得有下列行为：」
-/
def check_054a00526d21_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_054a00526d21_43 (x1 x2 x3 x4 : Bool) :
    check_054a00526d21_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_054a00526d21_43, and_assoc]
example : (check_054a00526d21_43 false false false false, check_054a00526d21_43 false false false true, check_054a00526d21_43 true false false false) =
    (false, true, true) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第四十四条　机动车驾驶培训教练员不得有下列行为：
（一）酒后教学；
（二）对学员培训学时、里程弄虚作假；
（三）在教学期间擅自离岗；
（四）其他违反法律、法规、规章规定的行为。
禁止行为 · 「机动车驾驶培训教练员不得有下列行为：」
-/
def check_054a00526d21_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_054a00526d21_44 (x1 x2 x3 x4 : Bool) :
    check_054a00526d21_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_054a00526d21_44, and_assoc]
example : (check_054a00526d21_44 false false false false, check_054a00526d21_44 false false false true, check_054a00526d21_44 true false false false) =
    (false, true, true) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第五十一条　客运经营者更换客运车辆，应当向道路运输机构提出申请。交通主管部门应当在五个工作日内作出决定，对符合客运管理规定的车辆，换发道路运输证、客运标志牌。
任何单位和个人不得违法强制客运经营者更换指定的车辆。
工作日数余量 · 「五个工作日内」
-/
def check_054a00526d21_51 := remaining .workday 5
theorem rule_054a00526d21_51 (used : Nat) :
    (∃ r : Int, check_054a00526d21_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_054a00526d21_51 .workday 4, check_054a00526d21_51 .workday 5, check_054a00526d21_51 .workday 6, check_054a00526d21_51 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十条　交通主管部门、道路运输机构和交通运输综合行政执法机构应当建立投诉、举报制度，公开举报电话、通信地址或者电子邮箱，受理投诉、举报。
交通主管部门、道路运输机构或者交通运输综合行政执法机构对受理的举报或者投诉应当在十五日内作出处理，并回复投诉、举报人。情况复杂的，应当在三十日内作出处理并回复。
日数余量 · 「十五日内」
-/
def check_054a00526d21_70 := remaining .day 15
theorem rule_054a00526d21_70 (used : Nat) :
    (∃ r : Int, check_054a00526d21_70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_054a00526d21_70 .day 14, check_054a00526d21_70 .day 15, check_054a00526d21_70 .day 16, check_054a00526d21_70 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十一条　违反本条例规定，客运班车有下列行为之一的，责令改正，对客运班车经营者，处一千元以上三千元以下罚款，并处违规车辆停运五日以上三十日以下；情节严重的，吊销客运标志牌：
（一）在高速公路封闭路段内上下乘客的；
（二）在途中滞留、甩客的；
（三）因特殊原因确需乘客换乘车辆，另收费用或者降低客车档次的。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_054a00526d21_71 := inBand 100000 300000
theorem rule_054a00526d21_71 (fen : Nat) :
    check_054a00526d21_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_054a00526d21_71 99999, check_054a00526d21_71 100000, check_054a00526d21_71 300000, check_054a00526d21_71 300001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十二条　违反本条例规定，投入营运的巡游出租汽车有下列情形之一的，责令改正，对巡游出租汽车客运经营者按照以下规定处罚：
（一）车身颜色、标志顶灯、计程计价设备、空车标志、车载智能终端不符合规定，未在规定位置喷印行业投诉电话、行业编号、明示租价标志的，处五十元以上二百元以下罚款；
（二）巡游出租汽车驾驶员注册的服务单位与其所驾驶车辆的道路运输证上的单位不一致的，处二百元以上一千元以下罚款。
任一情形 · 「违反本条例规定，投入营运的巡游出租汽车有下列情形之一的，责令改正，对巡游出租汽车客运经营者按照以下规定处罚：」
-/
def check_054a00526d21_72 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_054a00526d21_72 (x1 x2 : Bool) :
    check_054a00526d21_72 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_054a00526d21_72]
example : (check_054a00526d21_72 false false, check_054a00526d21_72 false true, check_054a00526d21_72 true false) =
    (false, true, true) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十三条　违反本条例规定，有下列行为之一的，按照以下规定处罚：
（一）假冒巡游出租汽车的，责令改正，没收车辆、营运标识和设施设备，有违法所得的，没收违法所得；没有违法所得或者违法所得不足二万元的，处三万元以上十万元以下罚款；违法所得二万元以上的，处违法所得二倍以上十倍以下罚款。
（二）未取得网络预约出租汽车客运经营许可，从事平台服务的，责令改正，予以警告，处一万元以上三万元以下罚款；未取得网络预约出租汽车运输证提供车辆服务的，予以警告，处三千元以上一万元以下罚款；未取得网络预约出租汽车驾驶员证提供驾驶服务的，予以警告，处二百元以上二千元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_054a00526d21_73 := inBand 3000000 10000000
theorem rule_054a00526d21_73 (fen : Nat) :
    check_054a00526d21_73 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_054a00526d21_73 2999999, check_054a00526d21_73 3000000, check_054a00526d21_73 10000000, check_054a00526d21_73 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十五条　违反本条例规定，出租汽车经营者有下列行为之一的，责令改正，处三千元以上一万元以下罚款：
（一）未执行国家和本市出租汽车客运经营服务规定；
（二）未保持车容车貌整洁，未保障车辆符合运营服务规定，车内设施设备完整、有效；
（三）利用在车内安装的摄像装置侵犯乘客隐私权；
（四）违反规定在车身内外设置、张贴广告和宣传品。
任一情形 · 「违反本条例规定，出租汽车经营者有下列行为之一的，责令改正，处三千元以上一万元以下罚款：」
-/
def check_054a00526d21_75 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_054a00526d21_75 (x1 x2 x3 x4 : Bool) :
    check_054a00526d21_75 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_054a00526d21_75, and_assoc]
example : (check_054a00526d21_75 false false false false, check_054a00526d21_75 false false false true, check_054a00526d21_75 true false false false) =
    (false, true, true) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十六条　违反本条例规定，网络预约出租汽车平台公司有下列行为之一的，责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款：
（一）允许网络预约出租汽车巡游揽客；
（二）未公示驾驶员从业服务注册信息；
（三）在机场、车站、码头等地点，向未进入电子围栏区域的车辆派送订单；
（四）以预设目的地的方式从事定线运输；
（五）向未取得合法资质的车辆、驾驶员提供信息对接开展网络预约出租汽车经营服务。
违反前款规定的，可以对网络预约出租汽车平台公司并处停止新接入车辆一百八十日以上三百六十日以下。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_054a00526d21_76 := inBand 500000 1000000
theorem rule_054a00526d21_76 (fen : Nat) :
    check_054a00526d21_76 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_054a00526d21_76 499999, check_054a00526d21_76 500000, check_054a00526d21_76 1000000, check_054a00526d21_76 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十七条　违反本条例规定，从事出租汽车客运经营服务的驾驶员有下列行为之一的，对出租汽车驾驶员处二百元以上五百元以下罚款：
（一）未执行国家和本市出租汽车客运经营服务规范；
（二）遮挡、损毁车载智能终端或者车载智能终端具备在线支付功能拒绝乘客使用终端支付运费；
（三）有言行骚扰、侮辱乘客等违背社会公序良俗的行为；
（四）未明示从业服务注册信息；
（五）在未开启空车标志的情况下揽客，或者开启空车标志时拒载；
（六）以预设目的地的方式从事定线运输；
（七）未经乘客同意擅自变更乘客指定的行驶路线；
（八）未经乘客同意，搭载其他乘客；
（九）网络预约出租汽车驾驶员未通过取得经营许可的网络预约出租汽车平台公司获取订单，从事运输服务。
任一情形 · 「违反本条例规定，从事出租汽车客运经营服务的驾驶员有下列行为之一的，对出租汽车驾驶员处二百元以上五百元以下罚款：」
-/
def check_054a00526d21_77 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_054a00526d21_77 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_054a00526d21_77 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_054a00526d21_77, and_assoc]
example : (check_054a00526d21_77 false false false false false false false false false, check_054a00526d21_77 false false false false false false false false true, check_054a00526d21_77 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十八条　违反本条例规定，道路旅客运输站经营者有下列行为之一的，按照以下规定处罚：
（一）允许未经核定进站的车辆进站从事经营活动的，责令改正，处一千元以上五千元以下罚款；
（二）未在经营场所公示服务收费项目、收费标准及批准文件的，责令改正；拒不改正的，处三千元的罚款；有违法所得的，没收违法所得。
任一情形 · 「违反本条例规定，道路旅客运输站经营者有下列行为之一的，按照以下规定处罚：」
-/
def check_054a00526d21_78 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_054a00526d21_78 (x1 x2 : Bool) :
    check_054a00526d21_78 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_054a00526d21_78]
example : (check_054a00526d21_78 false false, check_054a00526d21_78 false true, check_054a00526d21_78 true false) =
    (false, true, true) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第七十九条　违反本条例规定，机动车维修经营者承修无号牌机动车、擅自更换托修机动车上完好部件、擅自扩大托修机动车维修范围、超备案经营范围维修机动车或者进行假冒巡游出租汽车喷涂、改装、维修作业的，处五千元以上二万元以下罚款；情节严重的，责令停业整顿三十日以上九十日以下。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_054a00526d21_79 := inBand 500000 2000000
theorem rule_054a00526d21_79 (fen : Nat) :
    check_054a00526d21_79 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_054a00526d21_79 499999, check_054a00526d21_79 500000, check_054a00526d21_79 2000000, check_054a00526d21_79 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十条　违反本条例规定，机动车驾驶员培训机构有下列行为之一的，责令改正，按照以下规定处罚：
（一）未使用符合要求的计算机计时培训管理系统或者未做好培训记录，未接入行业监管平台的，处五百元以上一千元以下罚款，可并处责令停止招生三十日；
（二）在未经核定的场所开展培训，使用非教练车辆开展培训，或者对学员培训学时、里程弄虚作假的，处一千元以上二千元以下罚款，可并处责令停止招生三十日以上六十日以下。
任一情形 · 「违反本条例规定，机动车驾驶员培训机构有下列行为之一的，责令改正，按照以下规定处罚：」
-/
def check_054a00526d21_80 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_054a00526d21_80 (x1 x2 : Bool) :
    check_054a00526d21_80 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_054a00526d21_80]
example : (check_054a00526d21_80 false false, check_054a00526d21_80 false true, check_054a00526d21_80 true false) =
    (false, true, true) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十一条　违反本条例规定，机动车驾驶培训教练员酒后教学、对学员培训学时、里程弄虚作假，或者在教学期间擅自离岗的，责令改正，处五百元以上二千元以下罚款；情节严重的，列入教练员失信记录，五年内不得从事驾驶培训教学活动。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_054a00526d21_81 := inBand 50000 200000
theorem rule_054a00526d21_81 (fen : Nat) :
    check_054a00526d21_81 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_054a00526d21_81 49999, check_054a00526d21_81 50000, check_054a00526d21_81 200000, check_054a00526d21_81 200001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十二条　违反本条例规定，汽车租赁经营者有下列行为之一的，责令限期改正，处五千元以上三万元以下罚款；逾期未改正的，责令停业整顿：
（一）未按照规定办理租赁经营者备案登记手续的；
（二）未在经营场所和服务平台以显著方式明示服务项目、租赁流程、租赁车辆类型、收费标准、押金收取与退还、客服与监督电话等事项的；
（三）未建立租赁经营管理档案或者未按照规定报送相关数据信息的；
（四）在道路上巡游揽客的；
（五）在承租人租用车辆期间，获知承租人利用租赁车辆擅自从事道路运输经营，仍向承租人提供租赁车辆的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_054a00526d21_82 := inBand 500000 3000000
theorem rule_054a00526d21_82 (fen : Nat) :
    check_054a00526d21_82 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_054a00526d21_82 499999, check_054a00526d21_82 500000, check_054a00526d21_82 3000000, check_054a00526d21_82 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十三条　违反本条例规定，道路运输或者道路运输相关业务的经营者停业、歇业、分立、合并、迁移或者转让客、货运经营车辆，未依法向道路运输机构办理相关手续的，责令限期改正，处一千元以上二千元以下罚款；逾期未改正的，责令违规车辆停运五日以上三十日以下；情节严重的，吊销经营许可证。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_054a00526d21_83 := inBand 100000 200000
theorem rule_054a00526d21_83 (fen : Nat) :
    check_054a00526d21_83 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_054a00526d21_83 99999, check_054a00526d21_83 100000, check_054a00526d21_83 200000, check_054a00526d21_83 200001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十四条　违反本条例的规定，道路运输经营者有下列行为之一的，责令改正，按照以下规定处罚：
（一）道路运输证上载明的单位名称与车辆行驶证和道路运输经营许可证上载明的名称不一致，使用未经年度审验或者年度审验不合格车辆从事经营的，不按规定填报营运或者经营统计报表的，处五百元以上二千元以下罚款。
（二）使用已达到报废标准的车辆从事货运经营的，处一千元以上五千元以下罚款，可以并处责令停业整顿；情节严重的，吊销经营许可证。
（三）使用已达到报废标准的车辆从事客运经营的，责令停业整顿，没收车辆，将报废车辆交有关部门统一销毁，并处一万元以上十万元以下罚款；情节严重的，吊销经营许可证。
（四）道路运输经营者在经营活动过程中，因情况变化丧失或者部分丧失规定的经营条件，仍从事经营活动的，责令限期改正；逾期不改正或者改正不合格的，吊销经营许可证。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_054a00526d21_84 := inBand 50000 200000
theorem rule_054a00526d21_84 (fen : Nat) :
    check_054a00526d21_84 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_054a00526d21_84 49999, check_054a00526d21_84 50000, check_054a00526d21_84 200000, check_054a00526d21_84 200001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十五条　违反本条例规定，营运驾驶员未随车携带包车客运标志牌或者包车合同，或者未在规定位置放置班车客运标志牌的，承运国家规定限运、凭证运输的货物未随车携带准运证明或者批准手续的，责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_054a00526d21_85 := inBand 5000 20000
theorem rule_054a00526d21_85 (fen : Nat) :
    check_054a00526d21_85 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_054a00526d21_85 4999, check_054a00526d21_85 5000, check_054a00526d21_85 20000, check_054a00526d21_85 20001) =
    (false, true, true, false) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十六条　违反本条例规定，任何单位和个人有下列行为之一的，责令改正，按照以下规定处罚：
（一）非巡游出租汽车的其他车辆设置、安装、使用专用或者相类似的巡游出租汽车营运标识、设施设备的，或者喷涂成专用或者相类似的巡游出租汽车车体颜色、图案的，暂扣车辆，没收营运标识和设施设备，处三千元以上二万元以下罚款；
（二）伪造、涂改、倒卖、出借道路运输经营和道路运输相关业务证牌的，处二千元以上五千元以下罚款。
任一情形 · 「违反本条例规定，任何单位和个人有下列行为之一的，责令改正，按照以下规定处罚：」
-/
def check_054a00526d21_86 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_054a00526d21_86 (x1 x2 : Bool) :
    check_054a00526d21_86 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_054a00526d21_86]
example : (check_054a00526d21_86 false false, check_054a00526d21_86 false true, check_054a00526d21_86 true false) =
    (false, true, true) := by decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文
第十五条　登记机构在进行遗体捐献登记时，应当告知有下列情形之一的，不宜捐献：
（一）捐献人患有相关法律规定必须特殊处理的传染性疾病的；
（二）遗体毁损不能使用的；
（三）法律、法规规定的其他不宜捐献的情形。
任一情形 · 「登记机构在进行遗体捐献登记时，应当告知有下列情形之一的，不宜捐献：」
-/
def check_68808a260b78_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_68808a260b78_15 (x1 x2 x3 : Bool) :
    check_68808a260b78_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_68808a260b78_15, and_assoc]
example : (check_68808a260b78_15 false false false, check_68808a260b78_15 false false true, check_68808a260b78_15 true false false) =
    (false, true, true) := by decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文
第二十条　遗体接受单位应当在接受遗体后十个工作日内，将接受情况书面告知市卫生健康部门和市红十字会。
工作日数余量 · 「十个工作日内」
-/
def check_68808a260b78_20 := remaining .workday 10
theorem rule_68808a260b78_20 (used : Nat) :
    (∃ r : Int, check_68808a260b78_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_68808a260b78_20 .workday 9, check_68808a260b78_20 .workday 10, check_68808a260b78_20 .workday 11, check_68808a260b78_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文
第二十八条　人体器官获取组织在人体器官获取或者进行无害化处理后，应当在十个工作日内向市卫生健康部门备案，并告知捐献执行人和市红十字会。
工作日数余量 · 「十个工作日内」
-/
def check_68808a260b78_28 := remaining .workday 10
theorem rule_68808a260b78_28 (used : Nat) :
    (∃ r : Int, check_68808a260b78_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_68808a260b78_28 .workday 9, check_68808a260b78_28 .workday 10, check_68808a260b78_28 .workday 11, check_68808a260b78_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第十四条　邮政企业设置、撤销、变更邮政营业场所，应当提前书面告知邮政管理部门。
邮政企业撤销提供邮政普遍服务的邮政营业场所，应当事前向邮政管理部门提出书面申请，邮政管理部门应当在收到申请之日起二十日内作出批准或者不予批准的决定，经邮政管理部门负责人批准，可以延长十日作出决定；作出撤销决定的，邮政企业应当在收到批准决定之日起十日内向社会公告。
日数余量 · 「二十日内」
-/
def check_579a902cfc87_14 := remaining .day 20
theorem rule_579a902cfc87_14 (used : Nat) :
    (∃ r : Int, check_579a902cfc87_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_579a902cfc87_14 .day 19, check_579a902cfc87_14 .day 20, check_579a902cfc87_14 .day 21, check_579a902cfc87_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第二十五条　邮政企业停止办理或者限制办理邮政普遍服务和特殊服务业务的，应当事先向邮政管理部门提出书面申请。邮政管理部门应当在收到申请之日起二十日内作出批准或者不予批准的决定。经邮政管理部门负责人审批同意，可以延长十日作出决定。作出批准决定的，应当自作出批准决定之日起十日内向社会公告。
因不可抗力或者其他特殊原因暂时停止办理或者限制办理的，邮政企业应当及时公告，采取相应的补救措施，并向邮政管理部门报告。不可抗力或者其他特殊原因消除后，应当立即恢复办理。
日数余量 · 「二十日内」
-/
def check_579a902cfc87_25 := remaining .day 20
theorem rule_579a902cfc87_25 (used : Nat) :
    (∃ r : Int, check_579a902cfc87_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_579a902cfc87_25 .day 19, check_579a902cfc87_25 .day 20, check_579a902cfc87_25 .day 21, check_579a902cfc87_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第二十六条　机关、企业事业单位和城镇居民楼物业服务单位，应当到当地邮政企业或者分支机构办理邮件按址投递登记手续。地址或门牌变更的，应当及时通知邮政企业。
符合按址投递条件的，邮政企业应当自办理邮件投递登记手续之日起七日内安排投递；不符合按址投递条件的，可以与邮政企业协商，投递到双方商定的接收邮件的场所。
日数余量 · 「自办理邮件投递登记手续之日起七日内」
-/
def check_579a902cfc87_26 := remaining .day 7
theorem rule_579a902cfc87_26 (used : Nat) :
    (∃ r : Int, check_579a902cfc87_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_579a902cfc87_26 .day 6, check_579a902cfc87_26 .day 7, check_579a902cfc87_26 .day 8, check_579a902cfc87_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第四十七条　经营快递业务的企业应当建立服务投诉制度，及时、妥善处理用户对服务质量提出的异议。用户对快递服务质量不满意的，可以向经营快递业务的企业投诉，经营快递业务的企业应当自接到投诉之日起七日内予以处理并告知用户。用户对于逾期不处理的投诉或者处理结果不满的投诉可以向邮政管理部门申诉。
日数余量 · 「自接到投诉之日起七日内」
-/
def check_579a902cfc87_47 := remaining .day 7
theorem rule_579a902cfc87_47 (used : Nat) :
    (∃ r : Int, check_579a902cfc87_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_579a902cfc87_47 .day 6, check_579a902cfc87_47 .day 7, check_579a902cfc87_47 .day 8, check_579a902cfc87_47 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第五十六条　违反本条例第三十一条的规定，邮政企业、快递企业未采取有效措施，造成邮件、快件丢失、损毁或者内件短少的，除依法承担赔偿责任外，由邮政管理部门给予警告；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_579a902cfc87_56 := inBand 500000 3000000
theorem rule_579a902cfc87_56 (fen : Nat) :
    check_579a902cfc87_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_579a902cfc87_56 499999, check_579a902cfc87_56 500000, check_579a902cfc87_56 3000000, check_579a902cfc87_56 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第五十七条　违反本条例第三十二条的规定，邮政企业、快递企业未及时组织和调配运力，造成邮件、快件积压的，由邮政管理部门给予警告；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_579a902cfc87_57 := inBand 500000 3000000
theorem rule_579a902cfc87_57 (fen : Nat) :
    check_579a902cfc87_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_579a902cfc87_57 499999, check_579a902cfc87_57 500000, check_579a902cfc87_57 3000000, check_579a902cfc87_57 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第五十八条　违反本条例第四十二条的规定，经营快递业务的企业有下列行为之一的，由邮政管理部门给予警告；情节严重的，处一千元以上五千元以下罚款：
（一）未履行提示义务的；
（二）收寄快递运单填写内容不完整的快件的；
（三）未按照规定期限留存快递运单及电子数据的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_579a902cfc87_58 := inBand 100000 500000
theorem rule_579a902cfc87_58 (fen : Nat) :
    check_579a902cfc87_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_579a902cfc87_58 99999, check_579a902cfc87_58 100000, check_579a902cfc87_58 500000, check_579a902cfc87_58 500001) =
    (false, true, true, false) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第五十九条　违反本条例第四十四条规定，经营快递业务的企业有下列行为之一的，由邮政管理部门责令改正；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款：
（一）未征得收件人同意而擅自改变快件投递服务约定的；
（二）违反国家有关服务规定以增加资费为条件投递快件的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_579a902cfc87_59 := inBand 100000 500000
theorem rule_579a902cfc87_59 (fen : Nat) :
    check_579a902cfc87_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_579a902cfc87_59 99999, check_579a902cfc87_59 100000, check_579a902cfc87_59 500000, check_579a902cfc87_59 500001) =
    (false, true, true, false) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第六十条　违反本条例第五十四条的规定，邮政企业、快递企业不配合邮政管理部门处理用户申诉的，由邮政管理部门给予警告；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_579a902cfc87_60 := inBand 100000 500000
theorem rule_579a902cfc87_60 (fen : Nat) :
    check_579a902cfc87_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_579a902cfc87_60 99999, check_579a902cfc87_60 100000, check_579a902cfc87_60 500000, check_579a902cfc87_60 500001) =
    (false, true, true, false) := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第十八条　在野生动物人工繁育、展示展演等相关活动中，禁止下列行为：
（一）未按照备案事项开展人工繁育活动；
（二）组织公众与具有危险性的人工繁育野生动物零距离接触，或者诱导、放任公众在无安全防护措施的状态下近距离接触具有危险性的人工繁育野生动物；
（三）随意放生或者丢弃人工繁育野生动物；
（四）以暴力、饥饿等方式虐待野生动物。
禁止行为 · 「在野生动物人工繁育、展示展演等相关活动中，禁止下列行为：」
-/
def check_697194218e5e_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_697194218e5e_18 (x1 x2 x3 x4 : Bool) :
    check_697194218e5e_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_697194218e5e_18, and_assoc]
example : (check_697194218e5e_18 false false false false, check_697194218e5e_18 false false false true, check_697194218e5e_18 true false false false) =
    (false, true, true) := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第二十五条　违反本规定，使用禁用的工具、方法猎捕野生动物的，由野生动物保护主管部门和有关自然保护地管理机构按照职责分工没收猎获物、猎捕工具和违法所得，并分别按照下列规定予以处罚：
（一）猎捕国家重点保护野生动物的，吊销特许猎捕证，并处猎获物价值二倍以上二十倍以下罚款；没有猎获物或者猎获物价值不足五千元的，并处一万元以上十万元以下罚款。
（二）猎捕有重要生态、科学、社会价值的陆生野生动物或者市重点保护野生动物的，吊销狩猎证，并处猎获物价值一倍以上十倍以下罚款；没有猎获物或者猎获物价值不足二千元的，并处二千元以上二万元以下罚款。
有前款规定行为，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_697194218e5e_25 := inBand 1000000 10000000
theorem rule_697194218e5e_25 (fen : Nat) :
    check_697194218e5e_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_697194218e5e_25 999999, check_697194218e5e_25 1000000, check_697194218e5e_25 10000000, check_697194218e5e_25 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第二十七条　违反本规定，购买无合法来源证明或者专用标识的有重要生态、科学、社会价值的陆生野生动物和市重点保护野生动物及其制品的，由区县（自治县）野生动物保护主管部门没收野生动物及其制品，并处野生动物及其制品价值一倍以上十倍以下罚款。
违反本规定，未按照备案事项开展人工繁育活动的，由区县（自治县）野生动物保护主管部门责令限期改正；逾期不改正的，处五百元以上两千元以下罚款。
违反本规定，组织公众与具有危险性的人工繁育野生动物零距离接触，或者诱导、放任公众在无安全防护措施的状态下近距离接触具有危险性的人工繁育野生动物的，由区县（自治县）野生动物保护主管部门给予警告，责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
违反本规定，随意放生或者丢弃人工繁育野生动物的，由区县（自治县）野生动物保护主管部门处一千元以上一万元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_697194218e5e_27 := inBand 50000 200000
theorem rule_697194218e5e_27 (fen : Nat) :
    check_697194218e5e_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_697194218e5e_27 49999, check_697194218e5e_27 50000, check_697194218e5e_27 200000, check_697194218e5e_27 200001) =
    (false, true, true, false) := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第三十条　本规定自2026年11月1日起施行。
施行日 · 「本规定自2026年11月1日起施行。」
-/
def check_697194218e5e_30 := reached 20261101
theorem rule_697194218e5e_30 (d : Nat) (h : check_697194218e5e_30 d) (later : Nat) (le : d ≤ later) :
    check_697194218e5e_30 later := reached_later h le
example : ¬ check_697194218e5e_30 20261031 ∧ check_697194218e5e_30 20261101 := by
  unfold check_697194218e5e_30 reached
  decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文
第五十一条　违反本条例第二十三条第一款规定，向铁路线路安全保护区排水，危害铁路安全的，由铁路安全监管部门责令改正，对单位可以处五万元以下的罚款，对个人可以处二千元以下的罚款。
违反本条例第二十三条第二款规定，在铁路电力线路导线两侧各五百米的范围内放飞鸟类，升放孔明灯等低空飘浮物体，擅自升放民用无人驾驶航空器、动力伞等低空飞行物体的，由公安机关责令改正，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a86ce9b2de09_51 := inBand 1000000 5000000
theorem rule_a86ce9b2de09_51 (fen : Nat) :
    check_a86ce9b2de09_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a86ce9b2de09_51 999999, check_a86ce9b2de09_51 1000000, check_a86ce9b2de09_51 5000000, check_a86ce9b2de09_51 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文
第五十八条　本条例自2022年5月 1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_a86ce9b2de09_58 := reached 20220501
theorem rule_a86ce9b2de09_58 (d : Nat) (h : check_a86ce9b2de09_58 d) (later : Nat) (le : d ≤ later) :
    check_a86ce9b2de09_58 later := reached_later h le
example : ¬ check_a86ce9b2de09_58 20220430 ∧ check_a86ce9b2de09_58 20220501 := by
  unfold check_a86ce9b2de09_58 reached
  decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文
第五十一条　有下列情形之一的，由水行政主管部门或者建设、交通、人防部门按照各自职责责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款：
（一）水库、水电站、电灌站、堤防、水闸、堰坝和其他易出险工程的管理单位对存在安全隐患的工程没有及时进行处理，消除隐患的；
（二）隧道、涵洞、地下通道、地下商场、地下停车场和处于地势低洼地带的建筑、设施等工程建设单位，未按照防洪标准要求，建设排水设施，配备排涝设备的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_fc6ab9ce9327_51 := inBand 500000 5000000
theorem rule_fc6ab9ce9327_51 (fen : Nat) :
    check_fc6ab9ce9327_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fc6ab9ce9327_51 499999, check_fc6ab9ce9327_51 500000, check_fc6ab9ce9327_51 5000000, check_fc6ab9ce9327_51 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文
第五十三条　在防汛紧急状态下，学校、影剧院、会堂、体育场(馆)等公共建筑物的管理单位拒绝执行有关人民政府的指令，不提供应急避灾安置场所的，由有管辖权的人民政府或其授权的部门对该单位处五千元以上五万元以下的罚款。
属于国家工作人员的，还应当对直接负责的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_fc6ab9ce9327_53 := inBand 500000 5000000
theorem rule_fc6ab9ce9327_53 (fen : Nat) :
    check_fc6ab9ce9327_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fc6ab9ce9327_53 499999, check_fc6ab9ce9327_53 500000, check_fc6ab9ce9327_53 5000000, check_fc6ab9ce9327_53 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文
第三十三条　违反本条例第十六条第二款规定的，由地震工作主管部门责令停止违法行为，限期恢复原状；造成损失的，依法承担赔偿责任；情节严重的，除承担赔偿责任外，对单位处二万元以上十万元以下的罚款，个人处五百元以上二千元以下的罚款。违反治安管理行为的，由公安机关依法给予处罚。构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_552d0ab6a9d8_33 := inBand 2000000 10000000
theorem rule_552d0ab6a9d8_33 (fen : Nat) :
    check_552d0ab6a9d8_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_552d0ab6a9d8_33 1999999, check_552d0ab6a9d8_33 2000000, check_552d0ab6a9d8_33 10000000, check_552d0ab6a9d8_33 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文
第三十四条　违反本条例规定，重大工程和可能引发严重次生灾害的建设工程未依法进行地震安全性评价，或者未按照地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由地震工作主管部门责令限期改正；逾期不改正的，处三万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def check_552d0ab6a9d8_34 := inBand 3000000 30000000
theorem rule_552d0ab6a9d8_34 (fen : Nat) :
    check_552d0ab6a9d8_34 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_552d0ab6a9d8_34 2999999, check_552d0ab6a9d8_34 3000000, check_552d0ab6a9d8_34 30000000, check_552d0ab6a9d8_34 30000001) =
    (false, true, true, false) := by decide

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文
第三十七条　本条例自2011年1月1日起施行。
施行日 · 「本条例自2011年1月1日起施行。」
-/
def check_552d0ab6a9d8_37 := reached 20110101
theorem rule_552d0ab6a9d8_37 (d : Nat) (h : check_552d0ab6a9d8_37 d) (later : Nat) (le : d ≤ later) :
    check_552d0ab6a9d8_37 later := reached_later h le
example : ¬ check_552d0ab6a9d8_37 20101231 ∧ check_552d0ab6a9d8_37 20110101 := by
  unfold check_552d0ab6a9d8_37 reached
  decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第十九条　用人单位和职工方均有权提出集体协商的要求。集体协商的要求应当以书面形式提出。
一方提出协商要求，另一方应当自收到协商要求之日起二十日内以书面形式予以答复，不得拒绝或者拖延。
日数余量 · 「自收到协商要求之日起二十日内」
-/
def check_eb6d09f35f2d_19 := remaining .day 20
theorem rule_eb6d09f35f2d_19 (used : Nat) :
    (∃ r : Int, check_eb6d09f35f2d_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_eb6d09f35f2d_19 .day 19, check_eb6d09f35f2d_19 .day 20, check_eb6d09f35f2d_19 .day 21, check_eb6d09f35f2d_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第二十八条　集体合同签订后，用人单位应当自双方首席代表签字之日起十日内将集体合同文本以及有关资料一式三份报送人力资源和社会保障行政部门。
中央在渝企业、市属国有及国有控股企业、在市工商行政管理部门登记的外商、港澳台商投资企业的集体合同报送市人力资源和社会保障行政部门或者市人力资源和社会保障行政部门指定的区县（自治县）人力资源和社会保障行政部门，其他用人单位的集体合同报送用人单位所在区县（自治县）人力资源和社会保障行政部门。国家另有规定的，从其规定。
人力资源和社会保障行政部门收到集体合同文本，应当办理登记手续，并出具收件通知书，明确收件内容和收件时间。
人力资源和社会保障行政部门自收到集体合同文本之日起十五日内，未对集体合同的合法性提出书面异议的，集体合同即行生效；提出异议的，用人单位和职工方对异议部分进行协商修改后，重新报送。
日数余量 · 「自双方首席代表签字之日起十日内」
-/
def check_eb6d09f35f2d_28 := remaining .day 10
theorem rule_eb6d09f35f2d_28 (used : Nat) :
    (∃ r : Int, check_eb6d09f35f2d_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_eb6d09f35f2d_28 .day 9, check_eb6d09f35f2d_28 .day 10, check_eb6d09f35f2d_28 .day 11, check_eb6d09f35f2d_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第三十三条　集体合同期满前三个月内，用人单位或者职工方可以向对方提出重新签订或者续订集体合同的要求。
有下列情形之一的，集体合同终止：
（一）集体合同期满后一方不同意续订集体合同的；
（二）双方约定的终止条件出现的；
（三）用人单位依法破产、解散、关闭、停产的；
（四）法律、法规、规章规定的其他终止的情形。
任一情形 · 「有下列情形之一的，集体合同终止：」
-/
def check_eb6d09f35f2d_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb6d09f35f2d_33 (x1 x2 x3 x4 : Bool) :
    check_eb6d09f35f2d_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb6d09f35f2d_33, and_assoc]
example : (check_eb6d09f35f2d_33 false false false false, check_eb6d09f35f2d_33 false false false true, check_eb6d09f35f2d_33 true false false false) =
    (false, true, true) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第四十八条　集体协商或者订立集体合同发生争议，双方应当协商解决。协商不成的，任何一方都可以提请人力资源和社会保障行政部门协调处理。
人力资源和社会保障行政部门协调处理集体协商和订立集体合同中发生的争议，应当组织同级工会和企业代表组织共同进行。
人力资源和社会保障行政部门处理集体协商和订立集体合同中发生的争议，应当自受理之日起六十日内处理结束。有特殊情况需要延长的，经人力资源和社会保障行政部门负责人批准，可以延长三十日。协调处理达成一致意见的，人力资源和社会保障行政部门可以制作《协调处理协议书》，由争议双方首席代表签字后生效。双方均应当遵守生效的《协调处理协议书》。
日数余量 · 「自受理之日起六十日内」
-/
def check_eb6d09f35f2d_48 := remaining .day 60
theorem rule_eb6d09f35f2d_48 (used : Nat) :
    (∃ r : Int, check_eb6d09f35f2d_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_eb6d09f35f2d_48 .day 59, check_eb6d09f35f2d_48 .day 60, check_eb6d09f35f2d_48 .day 61, check_eb6d09f35f2d_48 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第四十九条　因履行集体合同发生争议，双方可以协商解决。协商不成的，任何一方都可以向劳动争议仲裁委员会申请仲裁。对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
日数余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def check_eb6d09f35f2d_49 := remaining .day 15
theorem rule_eb6d09f35f2d_49 (used : Nat) :
    (∃ r : Int, check_eb6d09f35f2d_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eb6d09f35f2d_49 .day 14, check_eb6d09f35f2d_49 .day 15, check_eb6d09f35f2d_49 .day 16, check_eb6d09f35f2d_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第五十条　违反本条例规定，用人单位有下列行为之一的，由人力资源和社会保障行政部门责令其在十五日内改正；逾期不改的，由人力资源和社会保障行政部门处以两千元以上两万元以下罚款，并对法定代表人或者主要负责人处以一千元以上一万元以下罚款：
（一）拒绝或者拖延答复职工方集体协商要求的；
（二）拒绝提供或者不按时、不如实提供有关集体协商所需情况和资料的；
（三）协商形成一致意见，职工方要求签订集体合同而拒绝签订的；
（四）阻挠上级工会指导下级工会和组织职工集体协商、订立集体合同的；
（五）不按照规定报送集体合同的。
罚款区间 · 「两千元以上两万元以下罚款」
-/
def check_eb6d09f35f2d_50 := inBand 200000 2000000
theorem rule_eb6d09f35f2d_50 (fen : Nat) :
    check_eb6d09f35f2d_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_eb6d09f35f2d_50 199999, check_eb6d09f35f2d_50 200000, check_eb6d09f35f2d_50 2000000, check_eb6d09f35f2d_50 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第五十二条　协商代表因履行集体协商职责被扣发、降低工资和福利的，由人力资源和社会保障行政部门责令用人单位限期支付其工资、福利；逾期不支付的，加付应付金额百分之五十以上一倍以下的赔偿金。
协商代表因履行集体协商职责被无故调动工作岗位、免除职务、降低职级的，由人力资源和社会保障行政部门责令用人单位限期改正，恢复其工作和职务、职级；造成经济损失的，给予赔偿。
协商代表因履行集体协商职责被解除劳动合同的，由人力资源和社会保障行政部门责令用人单位恢复其工作，按照解除劳动合同前工作期间的标准补发工资和福利，并根据有关规定支付赔偿金。
协商代表因前款原因被解除劳动合同后不愿恢复工作的，由人力资源和社会保障行政部门责令用人单位按照其上年度收入的两倍给予赔偿，并按照有关规定支付经济补偿金。
用人单位拒不履行人力资源和社会保障行政部门处理决定的，人力资源和社会保障行政部门可以对用人单位处以两千元以上两万元以下的罚款。
罚款区间 · 「两千元以上两万元以下的罚款」
-/
def check_eb6d09f35f2d_52 := inBand 200000 2000000
theorem rule_eb6d09f35f2d_52 (fen : Nat) :
    check_eb6d09f35f2d_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_eb6d09f35f2d_52 199999, check_eb6d09f35f2d_52 200000, check_eb6d09f35f2d_52 2000000, check_eb6d09f35f2d_52 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文
第二十八条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_ea51b41c1ea1_28 := reached 20260701
theorem rule_ea51b41c1ea1_28 (d : Nat) (h : check_ea51b41c1ea1_28 d) (later : Nat) (le : d ≤ later) :
    check_ea51b41c1ea1_28 later := reached_later h le
example : ¬ check_ea51b41c1ea1_28 20260630 ∧ check_ea51b41c1ea1_28 20260701 := by
  unfold check_ea51b41c1ea1_28 reached
  decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文
第十六条　市、区县（自治县）人大财经委应当在收到预算草案初步方案之日起十五日内进行初步审查，提出初步审查意见，交本级政府财政部门处理。市、区县（自治县）政府财政部门应当在七日内，将初步审查意见的处理情况反馈本级人大财经委。
初步审查意见以及政府财政部门反馈的处理情况报告，应当在本级人民代表大会会议期间印发全体人大代表。
初步审查时，市、区县（自治县）人大财经委应当邀请部分本级人大代表、人大有关专门委员会组成人员、常委会有关工作机构负责人以及有关专家参加。市、区县（自治县）政府财税部门主要负责人及其他有关部门负责人应当到会说明情况，回答询问。
初步审查前，市、区县（自治县）人大财经委可以对本级部门预算进行审查，提出审查意见，交被审查部门以及本级政府财政部门研究处理，被审查部门以及本级政府财政部门应当及时将研究处理情况反馈本级人大财经委。
日数余量 · 「自治县）人大财经委应当在收到预算草案初步方案之日起十五日内」
-/
def check_cba3fcc5f6a4_16 := remaining .day 15
theorem rule_cba3fcc5f6a4_16 (used : Nat) :
    (∃ r : Int, check_cba3fcc5f6a4_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cba3fcc5f6a4_16 .day 14, check_cba3fcc5f6a4_16 .day 15, check_cba3fcc5f6a4_16 .day 16, check_cba3fcc5f6a4_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文
第二十条　预算草案未获本级人民代表大会通过的，政府应当对预算草案进行修改，并在二十日内将修改后的预算草案文本送达本级人大常委会。人大常委会应当在收到修改后的预算草案三十日内组织召开人民代表大会会议对其进行审查批准。
日数余量 · 「二十日内」
-/
def check_cba3fcc5f6a4_20 := remaining .day 20
theorem rule_cba3fcc5f6a4_20 (used : Nat) :
    (∃ r : Int, check_cba3fcc5f6a4_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_cba3fcc5f6a4_20 .day 19, check_cba3fcc5f6a4_20 .day 20, check_cba3fcc5f6a4_20 .day 21, check_cba3fcc5f6a4_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文
第三十三条　市、区县（自治县）政府财政部门应当在本级人大常委会举行会议审查和批准本级决算草案的三十日前，将本级决算草案提交本级人大财经委。市、区县（自治县）人大财经委应当在收到本级决算草案之日起十五日内进行初步审查，提出初步审查意见，并交本级政府财政部门处理。市、区县（自治县）政府财政部门应当在七日内，将初步审查意见的处理情况反馈本级人大财经委。市、区县（自治县）人大财经委应当向本级人大常委会提出关于本级决算草案的审查结果报告。
初步审查前，市、区县（自治县）人大财经委可以对本级部门决算进行审查，提出审查意见，交被审查部门以及本级政府财政部门研究处理，被审查部门以及本级政府财政部门应当及时将研究处理情况反馈本级人大财经委。
市、区县（自治县）政府应当在本级人大常委会举行会议审查和批准本级决算草案的七日前，将本级决算草案的正式文本提交本级人大常委会。
日数余量 · 「自治县）人大财经委应当在收到本级决算草案之日起十五日内」
-/
def check_cba3fcc5f6a4_33 := remaining .day 15
theorem rule_cba3fcc5f6a4_33 (used : Nat) :
    (∃ r : Int, check_cba3fcc5f6a4_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cba3fcc5f6a4_33 .day 14, check_cba3fcc5f6a4_33 .day 15, check_cba3fcc5f6a4_33 .day 16, check_cba3fcc5f6a4_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文
第三十五条　未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：
（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；
（二）多次实施严重危害社会的行为；
（三）拒不接受或者配合本条例第三十三条规定的矫治教育措施；
（四）法律、行政法规规定的其他情形。
任一情形 · 「未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：」
-/
def check_da9d7d22325c_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_da9d7d22325c_35 (x1 x2 x3 x4 : Bool) :
    check_da9d7d22325c_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_da9d7d22325c_35, and_assoc]
example : (check_da9d7d22325c_35 false false false false, check_da9d7d22325c_35 false false false true, check_da9d7d22325c_35 true false false false) =
    (false, true, true) := by decide

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文
第五十八条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_da9d7d22325c_58 := reached 20260901
theorem rule_da9d7d22325c_58 (d : Nat) (h : check_da9d7d22325c_58 d) (later : Nat) (le : d ≤ later) :
    check_da9d7d22325c_58 later := reached_later h le
example : ¬ check_da9d7d22325c_58 20260831 ∧ check_da9d7d22325c_58 20260901 := by
  unfold check_da9d7d22325c_58 reached
  decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文
第二十六条　在风景名胜区内禁止下列行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）毁损溶洞等地质景观；
（四）在景物或者设施上刻划、涂污；
（五）在禁火区域内吸烟、生火；
（六）乱扔垃圾；
（七）其他损坏风景名胜资源的行为。
禁止行为 · 「在风景名胜区内禁止下列行为：」
-/
def check_582f013a7e63_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_582f013a7e63_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_582f013a7e63_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_582f013a7e63_26, and_assoc]
example : (check_582f013a7e63_26 false false false false false false false, check_582f013a7e63_26 false false false false false false true, check_582f013a7e63_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第八条　食品小作坊实行登记管理。食品小作坊从事食品生产经营活动，应当依法取得营业执照，并向所在地区县（自治县）食品药品监督管理部门申请取得《食品生产加工小作坊登记证》（以下称登记证）。
申请登记证应当符合下列条件：
（一）具有与生产经营的食品品种、规模相适应的固定生产加工场所，并与有毒、有害场所以及其他污染源保持安全距离；
（二）具有相应的生产设备、设施以及卫生防护设施；
（三）有食品安全管理人员和保证食品安全的规章制度；
（四）具有合理的设备布局和工艺流程，防止待加工食品与直接入口食品交叉污染、原料与成品交叉污染，避免食品接触有毒物、不洁物。
全部条件 · 「申请登记证应当符合下列条件：」
-/
def check_979be1d2888f_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_979be1d2888f_8 (x1 x2 x3 x4 : Bool) :
    check_979be1d2888f_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_979be1d2888f_8, and_assoc]
example : (check_979be1d2888f_8 true true true true, check_979be1d2888f_8 true true true false, check_979be1d2888f_8 false true true true) =
    (true, false, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第十条　登记证应当载明食品小作坊名称、社会信用代码（个体生产者为身份证号码）、法定代表人（负责人）、生产经营地址、生产经营品种、登记证编号、有效期、日常监督管理机构、日常监督管理人员、投诉举报电话、发证机关、签发人、发证日期。
登记证有效期三年。有效期满需要延续的，应当在届满三十日前，向原发证部门提出申请，原发证部门应当在十个工作日内作出是否准予延续的决定；逾期提出申请的，按照新申请登记证办理。
登记证上载明的食品小作坊名称、法定代表人（负责人）、生产经营品种等登记事项发生变化的，应当在变化后十日内向原发证部门申请变更登记。符合条件的，原发证部门应当在十个工作日内办理变更手续。
生产经营地址发生变化的，应当重新申请登记证，原登记证自动失效。
日数余量 · 「十日内」
-/
def check_979be1d2888f_10 := remaining .day 10
theorem rule_979be1d2888f_10 (used : Nat) :
    (∃ r : Int, check_979be1d2888f_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_979be1d2888f_10 .day 9, check_979be1d2888f_10 .day 10, check_979be1d2888f_10 .day 11, check_979be1d2888f_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第二十六条　食品摊贩实行备案管理。食品摊贩从事经营活动，应当自开展经营活动之日起十日内向所在地区县（自治县）食品药品监督管理部门备案，如实提供经营者的姓名、身份证号码、住址、经营地址、经营时段、经营品种、联系方式等信息。
食品药品监督管理部门应当在收到备案信息后五个工作日内制作并发放食品摊贩备案信息公示卡（以下称备案卡）。
备案卡应当载明经营者的姓名、经营地址、经营时段、经营品种、联系方式、日常监督管理机构、投诉举报电话、发证机关等信息。
备案卡不得转让、出租或者出借。
销售食用农产品的摊贩不需要办理备案卡。
日数余量 · 「自开展经营活动之日起十日内」
-/
def check_979be1d2888f_26 := remaining .day 10
theorem rule_979be1d2888f_26 (used : Nat) :
    (∃ r : Int, check_979be1d2888f_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_979be1d2888f_26 .day 9, check_979be1d2888f_26 .day 10, check_979be1d2888f_26 .day 11, check_979be1d2888f_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第四十六条　违反本条例规定，伪造、涂改、倒卖、出租、出借或者以其他形式转让登记证的，由所在地区县（自治县）食品药品监督管理部门责令改正，给予警告，并处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_979be1d2888f_46 := inBand 100000 500000
theorem rule_979be1d2888f_46 (fen : Nat) :
    check_979be1d2888f_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_979be1d2888f_46 99999, check_979be1d2888f_46 100000, check_979be1d2888f_46 500000, check_979be1d2888f_46 500001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第四十七条　违反本条例规定，隐瞒真实情况或者提供虚假材料申请登记证的，由所在地区县（自治县）食品药品监督管理部门给予警告；一年内不得再次申请登记证。
以欺骗、贿赂等不正当手段取得登记证的，由所在地区县（自治县）食品药品监督管理部门撤销登记，处五千元以上一万元以下罚款；三年内不得再次申请登记证。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_979be1d2888f_47 := inBand 500000 1000000
theorem rule_979be1d2888f_47 (fen : Nat) :
    check_979be1d2888f_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_979be1d2888f_47 499999, check_979be1d2888f_47 500000, check_979be1d2888f_47 1000000, check_979be1d2888f_47 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第四十八条　违反本条例规定，食品小作坊未按照规定办理变更登记手续，由所在地区县（自治县）食品药品监督管理部门责令改正，给予警告；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_979be1d2888f_48 := inBand 100000 500000
theorem rule_979be1d2888f_48 (fen : Nat) :
    check_979be1d2888f_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_979be1d2888f_48 99999, check_979be1d2888f_48 100000, check_979be1d2888f_48 500000, check_979be1d2888f_48 500001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第四十九条　违反本条例规定，食品小作坊生产加工食品添加剂或者本条例第十三条第二款规定的食品，由所在地区县（自治县）食品药品监督管理部门没收违法所得和违法生产加工的食品、食品添加剂，并可以没收用于违法生产加工的工具、设备、原料等物品；违法生产加工的食品货值金额不足一万元的，并处五千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款；情节严重的，责令停产停业，直至吊销登记证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_979be1d2888f_49 := inBand 500000 3000000
theorem rule_979be1d2888f_49 (fen : Nat) :
    check_979be1d2888f_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_979be1d2888f_49 499999, check_979be1d2888f_49 500000, check_979be1d2888f_49 3000000, check_979be1d2888f_49 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第五十条　违反本条例规定，食品摊贩未按照规定办理备案手续的，由所在地区县（自治县）食品药品监督管理部门责令限期改正；逾期未改正的，处五十元以上二百元以下罚款。
备案时提供虚假信息的，由所在地区县（自治县）食品药品监督管理部门责令改正，处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_979be1d2888f_50 := inBand 5000 20000
theorem rule_979be1d2888f_50 (fen : Nat) :
    check_979be1d2888f_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_979be1d2888f_50 4999, check_979be1d2888f_50 5000, check_979be1d2888f_50 20000, check_979be1d2888f_50 20001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第五十一条　违反本条例规定，食品摊贩经营特殊医学用途配方食品、婴幼儿配方食品、生食水产品、裱花蛋糕、散装食用油、散装酒等国家和本市禁止经营的食品，由所在地区县（自治县）食品药品监督管理部门没收违法所得和违法经营的食品，可以没收用于违法经营的工具、设备、原料等物品；并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_979be1d2888f_51 := inBand 100000 500000
theorem rule_979be1d2888f_51 (fen : Nat) :
    check_979be1d2888f_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_979be1d2888f_51 99999, check_979be1d2888f_51 100000, check_979be1d2888f_51 500000, check_979be1d2888f_51 500001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第五十二条　违反本条例规定，食品小作坊、食品摊贩未在生产经营场所显著位置公示登记证、备案卡的，由所在地区县（自治县）食品药品监督管理部门责令改正，给予警告；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_979be1d2888f_52 := inBand 5000 20000
theorem rule_979be1d2888f_52 (fen : Nat) :
    check_979be1d2888f_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_979be1d2888f_52 4999, check_979be1d2888f_52 5000, check_979be1d2888f_52 20000, check_979be1d2888f_52 20001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第五十三条　违反本条例规定，食品小作坊、食品摊贩有下列情形之一，尚未构成犯罪的，由所在地区县（自治县）食品药品监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处二万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销食品小作坊登记证，责令食品摊贩停止经营：
（一）用非食品原料生产食品、在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，或者用回收食品作为原料生产食品，或者经营上述食品；
（二）生产经营营养成分不符合食品安全标准的专供婴幼儿和其他特定人群的主辅食品；
（三）经营病死、毒死或者死因不明的禽、畜、兽、水产动物肉类，或者生产经营其制品；
（四）经营未按照规定进行检疫或者检疫不合格的肉类，或者生产经营未经检验或者检验不合格的肉类制品；
（五）生产经营国家为防病等特殊需要明令禁止生产经营的食品；
（六）生产经营添加药品的食品。
明知从事前款规定的违法行为，仍为其提供生产经营场所或者其他条件的，由所在地区县（自治县）食品药品监督管理部门责令停止违法行为，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_979be1d2888f_53 := inBand 2000000 10000000
theorem rule_979be1d2888f_53 (fen : Nat) :
    check_979be1d2888f_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_979be1d2888f_53 1999999, check_979be1d2888f_53 2000000, check_979be1d2888f_53 10000000, check_979be1d2888f_53 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第五十四条　违反本条例规定，食品小作坊、食品摊贩有下列情形之一，尚未构成犯罪的，由所在地区县（自治县）食品药品监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；对食品小作坊并处一万元以上三万元以下罚款，对食品摊贩并处一千元以上五千元以下罚款；情节严重的，吊销食品小作坊登记证，责令食品摊贩停止经营：
（一）生产经营致病性微生物，农药残留、兽药残留、生物毒素、重金属等污染物质以及其他危害人体健康的物质含量超过食品安全标准限量的食品、食品添加剂；
（二）用超过保质期的食品原料、食品添加剂生产食品、食品添加剂，或者经营上述食品、食品添加剂；
（三）生产经营超范围、超限量使用食品添加剂的食品；
（四）生产经营腐败变质、油脂酸败、霉变生虫、污秽不洁、混有异物、掺假掺杂或者感官性状异常的食品、食品添加剂；
（五）生产经营标注虚假生产日期、保质期或者超过保质期的食品、食品添加剂；
（六）经营未按规定注册的保健食品、特殊医学用途配方食品、婴幼儿配方乳粉；
（七）利用新的食品原料生产食品，或者生产食品添加剂新品种，未通过安全性评估；
（八）食品小作坊在食品药品监督管理部门责令其召回或者停止经营后，仍拒不召回或者停止经营；
（九）分装食品。
除前款和本条例第五十三条、第五十五条规定的情形外，生产经营不符合法律、法规或者食品安全标准的食品、食品添加剂的，依照前款规定给予处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_979be1d2888f_54 := inBand 1000000 3000000
theorem rule_979be1d2888f_54 (fen : Nat) :
    check_979be1d2888f_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_979be1d2888f_54 999999, check_979be1d2888f_54 1000000, check_979be1d2888f_54 3000000, check_979be1d2888f_54 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第五十五条　违反本条例规定，食品小作坊、食品摊贩有下列情形之一的，由所在地区县（自治县）食品药品监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；对食品小作坊并处一千元以上五千元以下罚款，对食品摊贩并处二百元以上一千元以下罚款；情节严重的，吊销食品小作坊登记证，责令食品摊贩停止经营：
（一）生产经营被包装材料、容器、运输工具等污染的食品、食品添加剂；
（二）生产经营无标识的食品或者标识不符合本条例规定的食品；
（三）经营无标签的预包装食品、食品添加剂或者标签、说明书不符合法律、法规规定的食品、食品添加剂；
（四）生产经营转基因食品未按规定进行标示；
（五）采购或者使用不符合食品安全标准的食品原料、食品添加剂、食品相关产品。
生产经营的食品、食品添加剂的标签、标识、说明书存在瑕疵但不影响食品安全且不会对消费者造成误导的，由所在地区县（自治县）食品药品监督管理部门责令改正；拒不改正的，处一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_979be1d2888f_55 := inBand 100000 500000
theorem rule_979be1d2888f_55 (fen : Nat) :
    check_979be1d2888f_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_979be1d2888f_55 99999, check_979be1d2888f_55 100000, check_979be1d2888f_55 500000, check_979be1d2888f_55 500001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第五十六条　违反本条例规定，有下列情形之一的，由所在地区县（自治县）食品药品监督管理部门责令改正，给予警告；拒不改正的，处二百元以上一千元以下罚款；情节严重的，吊销食品小作坊登记证，责令食品摊贩停止经营：
（一）食品小作坊销售前未按照规定查验生产加工食品的安全状况；
（二）食品小作坊未定期对食品安全状况进行检查评价；
（三）食品小作坊新投产、连续停产超过六个月恢复生产，以及改变生产工艺后生产加工首批食品未按照规定报告；
（四）食品摊贩未按照规定配备防蝇、防尘、防虫、防腐等设施设备；
（五）食品摊贩使用的餐饮具和盛放直接入口食品的容器，使用前未经洗净、消毒或者清洗消毒不合格，加工生、熟食品的用具、容器未分开使用；
（六）食品小作坊、食品摊贩进货时未查验许可证和相关证明文件，或者食品小作坊未按照规定建立并遵守进货查验记录和销售记录制度；
（七）食品小作坊、食品摊贩安排未取得健康证明或者患有国务院卫生行政部门规定的有碍食品安全疾病的人员从事接触直接入口食品的工作；
（八）家庭集体宴席服务经营者承接一百人以上家庭集体宴席服务未按照规定报告。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_979be1d2888f_56 := inBand 20000 100000
theorem rule_979be1d2888f_56 (fen : Nat) :
    check_979be1d2888f_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_979be1d2888f_56 19999, check_979be1d2888f_56 20000, check_979be1d2888f_56 100000, check_979be1d2888f_56 100001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第五十七条　违反本条例规定，食品小作坊、食品摊贩发生食品安全事故后未进行处置、报告的，由所在地区县（自治县）食品药品监督管理部门给予警告；存在故意隐匿、伪造、毁灭证据的，并处五万元以上二十万元以下的罚款；情节严重的，吊销食品小作坊登记证，责令食品摊贩停止经营。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_979be1d2888f_57 := inBand 5000000 20000000
theorem rule_979be1d2888f_57 (fen : Nat) :
    check_979be1d2888f_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_979be1d2888f_57 4999999, check_979be1d2888f_57 5000000, check_979be1d2888f_57 20000000, check_979be1d2888f_57 20000001) =
    (false, true, true, false) := by decide

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文
第二十八条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_e17ec1af8ed5_28 := reached 20260501
theorem rule_e17ec1af8ed5_28 (d : Nat) (h : check_e17ec1af8ed5_28 d) (later : Nat) (le : d ≤ later) :
    check_e17ec1af8ed5_28 later := reached_later h le
example : ¬ check_e17ec1af8ed5_28 20260430 ∧ check_e17ec1af8ed5_28 20260501 := by
  unfold check_e17ec1af8ed5_28 reached
  decide

end LocalLaw.Supplement
