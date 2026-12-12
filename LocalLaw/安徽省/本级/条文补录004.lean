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

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文
第五十二条　各级人民政府、县级以上人民政府节能主管部门和其他有关部门的工作人员，违反本条例规定，有下列行为之一的，依法给予处分：
（一）违反专项资金使用和管理规定的；
（二）违反规定收费的；
（三）对能源利用违法行为的举报、投诉不依法处理的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「各级人民政府、县级以上人民政府节能主管部门和其他有关部门的工作人员，违反本条例规定，有下列行为之一的，依法给予处分：」
-/
def check_2b082d3eb167_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b082d3eb167_52 (x1 x2 x3 x4 : Bool) :
    check_2b082d3eb167_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b082d3eb167_52, and_assoc]
example : (check_2b082d3eb167_52 false false false false, check_2b082d3eb167_52 false false false true, check_2b082d3eb167_52 true false false false) =
    (false, true, true) := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文
第三十八条　有下列行为之一的，由动物防疫监督机构依法处理：
（一）经营、运输未经检疫或者检疫不合格的家畜的；
（二）对血吸虫病畜，不按规定圈养治疗或者屠宰的。
任一情形 · 「有下列行为之一的，由动物防疫监督机构依法处理：」
-/
def check_8719fa7cbd7e_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8719fa7cbd7e_38 (x1 x2 : Bool) :
    check_8719fa7cbd7e_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8719fa7cbd7e_38]
example : (check_8719fa7cbd7e_38 false false, check_8719fa7cbd7e_38 false true, check_8719fa7cbd7e_38 true false) =
    (false, true, true) := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文
第四十二条　本条例自2003年1月1日起施行。
施行日 · 「本条例自2003年1月1日起施行。」
-/
def check_8719fa7cbd7e_42 := reached 20030101
theorem rule_8719fa7cbd7e_42 (d : Nat) (h : check_8719fa7cbd7e_42 d) (later : Nat) (le : d ≤ later) :
    check_8719fa7cbd7e_42 later := reached_later h le
example : ¬ check_8719fa7cbd7e_42 20021231 ∧ check_8719fa7cbd7e_42 20030101 := by
  unfold check_8719fa7cbd7e_42 reached
  decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文
第九条　有下列行为之一，且表现突出的，应当确认为见义勇为人员：
（一）制止正在发生的违法犯罪行为的；
（二）扭送或者协助有关机关抓捕犯罪嫌疑人、逃犯的；
（三）抢救和保护国家、集体财产或者他人生命财产的；
（四）其他应当确认为见义勇为的。
任一情形 · 「有下列行为之一，且表现突出的，应当确认为见义勇为人员：」
-/
def check_24a5bc6495e9_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_24a5bc6495e9_9 (x1 x2 x3 x4 : Bool) :
    check_24a5bc6495e9_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_24a5bc6495e9_9, and_assoc]
example : (check_24a5bc6495e9_9 false false false false, check_24a5bc6495e9_9 false false false true, check_24a5bc6495e9_9 true false false false) =
    (false, true, true) := by decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文
第十五条　县（市、区）平安建设工作机构对拟确认为见义勇为的，应当自拟确认之日起十日内将见义勇为人员名单和主要事迹向社会公示，公示期为五个工作日，公示时间不计入确认期限。因保护见义勇为人员及其亲属安全或者其他原因需要保密的，可以不公示。
公示期间无异议的，县（市、区）平安建设工作机构应当作出确认决定，并书面告知申报人、举荐人以及见义勇为行为发生地、见义勇为人员户籍所在地的乡镇（街道）平安建设工作机构和有关单位；公示期间有异议的，县（市、区）平安建设工作机构应当在调查后决定，必要时可以组织评审委员会再次评审。
日数余量 · 「自拟确认之日起十日内」
-/
def check_24a5bc6495e9_15 := remaining .day 10
theorem rule_24a5bc6495e9_15 (used : Nat) :
    (∃ r : Int, check_24a5bc6495e9_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_24a5bc6495e9_15 .day 9, check_24a5bc6495e9_15 .day 10, check_24a5bc6495e9_15 .day 11, check_24a5bc6495e9_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文
第十七条　申报人、举荐人对见义勇为的确认结论有异议的，可以自收到书面决定之日起三十日内向上一级平安建设工作机构申请复核，上一级平安建设工作机构应当自收到复核申请之日起三十日内作出复核决定，并书面告知复核申请人和原确认机构。
日数余量 · 「自收到书面决定之日起三十日内」
-/
def check_24a5bc6495e9_17 := remaining .day 30
theorem rule_24a5bc6495e9_17 (used : Nat) :
    (∃ r : Int, check_24a5bc6495e9_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_24a5bc6495e9_17 .day 29, check_24a5bc6495e9_17 .day 30, check_24a5bc6495e9_17 .day 31, check_24a5bc6495e9_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第八条　任何单位和个人不得拒绝计量行政部门的计量执法人员进行计量监督、检查，不得纵容、包庇计量违法行为；发现计量违法行为时，有权向计量行政部门举报或者投诉。计量行政部门对举报、投诉的计量违法案件应当及时处理，并在十五日内将举报、投诉案件的处理情况答复举报人或者投诉人。
日数余量 · 「十五日内」
-/
def check_e8ba5ef856ed_8 := remaining .day 15
theorem rule_e8ba5ef856ed_8 (used : Nat) :
    (∃ r : Int, check_e8ba5ef856ed_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e8ba5ef856ed_8 .day 14, check_e8ba5ef856ed_8 .day 15, check_e8ba5ef856ed_8 .day 16, check_e8ba5ef856ed_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第十三条　开展计量检定应当具备下列条件：
（一）计量标准器具经考核合格；
（二）在限定的检定范围内；
（三）执行相应的计量检定规程；
（四）计量检定人员经考核合格。
全部条件 · 「开展计量检定应当具备下列条件：」
-/
def check_e8ba5ef856ed_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_e8ba5ef856ed_13 (x1 x2 x3 x4 : Bool) :
    check_e8ba5ef856ed_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_e8ba5ef856ed_13, and_assoc]
example : (check_e8ba5ef856ed_13 true true true true, check_e8ba5ef856ed_13 true true true false, check_e8ba5ef856ed_13 false true true true) =
    (true, false, false) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第二十三条　申请办理《制造计量器具许可证》或者《修理计量器具许可证》，应当具备下列条件：
（一）具备与所制造、修理的计量器具相适应的设备和工作环境；
（二）具有保证产品质量的检定条件，包括经考核合格的计量标准器具、工作计量器具和检测设备；
（三）工作人员的技术水平符合制造、修理业务的需要；
（四）具有完备的制造或者修理计量器具的质量保证制度。
全部条件 · 「申请办理《制造计量器具许可证》或者《修理计量器具许可证》，应当具备下列条件：」
-/
def check_e8ba5ef856ed_23 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_e8ba5ef856ed_23 (x1 x2 x3 x4 : Bool) :
    check_e8ba5ef856ed_23 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_e8ba5ef856ed_23, and_assoc]
example : (check_e8ba5ef856ed_23 true true true true, check_e8ba5ef856ed_23 true true true false, check_e8ba5ef856ed_23 false true true true) =
    (true, false, false) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第三十三条　使用计量器具不得有下列行为：
（一）破坏计量器具准确度；
（二）弄虚作假、伪造数据；
（三）伪造或者破坏计量检定印、证标记；
（四）使用超过检定周期或者经检定不合格的计量器具；
（五）使用国家明令淘汰或者失去应有准确度的计量器具；
（六）使用以欺骗消费者为目的的计量器具。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_e8ba5ef856ed_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e8ba5ef856ed_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e8ba5ef856ed_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e8ba5ef856ed_33, and_assoc]
example : (check_e8ba5ef856ed_33 false false false false false false, check_e8ba5ef856ed_33 false false false false false true, check_e8ba5ef856ed_33 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第四十二条　负责计量器具新产品定型鉴定、型式批准或者样机试验的单位，对申请单位提供的样机、资料失密，给申请单位造成损失的，责令赔偿损失；情节严重的，由原发证机关吊销其资格证书，并处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_e8ba5ef856ed_42 := inBand 50000 300000
theorem rule_e8ba5ef856ed_42 (fen : Nat) :
    check_e8ba5ef856ed_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e8ba5ef856ed_42 49999, check_e8ba5ef856ed_42 50000, check_e8ba5ef856ed_42 300000, check_e8ba5ef856ed_42 300001) =
    (false, true, true, false) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第四十四条　违反本条例第三十三条规定的，没收计量器具和全部违法所得，可并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_e8ba5ef856ed_44 := inBand 50000 200000
theorem rule_e8ba5ef856ed_44 (fen : Nat) :
    check_e8ba5ef856ed_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e8ba5ef856ed_44 49999, check_e8ba5ef856ed_44 50000, check_e8ba5ef856ed_44 200000, check_e8ba5ef856ed_44 200001) =
    (false, true, true, false) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第四十五条　违反本条例第三十四条规定的，责令停止营业，限期改正；逾期不改的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_e8ba5ef856ed_45 := inBand 20000 100000
theorem rule_e8ba5ef856ed_45 (fen : Nat) :
    check_e8ba5ef856ed_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e8ba5ef856ed_45 19999, check_e8ba5ef856ed_45 20000, check_e8ba5ef856ed_45 100000, check_e8ba5ef856ed_45 100001) =
    (false, true, true, false) := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文
第十六条　监督检查人员实施财政监督，不得有下列行为：
（一）超越或者滥用监督职权；
（二）对知悉的财政、财务和会计违法行为未及时处置；
（三）违反规定程序实施监督检查；
（四）泄露监督检查中知悉的国家秘密、商业秘密和个人隐私；
（五）索贿、受贿、利用监督检查工作之便谋取私利；
（六）法律、法规禁止的其他行为。
禁止行为 · 「监督检查人员实施财政监督，不得有下列行为：」
-/
def check_76ddd516d4d6_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_76ddd516d4d6_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_76ddd516d4d6_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_76ddd516d4d6_16, and_assoc]
example : (check_76ddd516d4d6_16 false false false false false false, check_76ddd516d4d6_16 false false false false false true, check_76ddd516d4d6_16 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文
第二十一条　检查组应当在检查工作结束后十个工作日内，向财政部门提交书面监督检查报告。
财政部门收到监督检查报告后，应当依法进行审查，并在收到监督检查报告之日起三十日内依照法定权限作出处理决定或者检查意见，并将处理决定或者检查意见送达监督对象。
工作日数余量 · 「十个工作日内」
-/
def check_76ddd516d4d6_21 := remaining .workday 10
theorem rule_76ddd516d4d6_21 (used : Nat) :
    (∃ r : Int, check_76ddd516d4d6_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_76ddd516d4d6_21 .workday 9, check_76ddd516d4d6_21 .workday 10, check_76ddd516d4d6_21 .workday 11, check_76ddd516d4d6_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文
第三十二条　本条例自2014年3月1日起施行。
施行日 · 「本条例自2014年3月1日起施行。」
-/
def check_76ddd516d4d6_32 := reached 20140301
theorem rule_76ddd516d4d6_32 (d : Nat) (h : check_76ddd516d4d6_32 d) (later : Nat) (le : d ≤ later) :
    check_76ddd516d4d6_32 later := reached_later h le
example : ¬ check_76ddd516d4d6_32 20140228 ∧ check_76ddd516d4d6_32 20140301 := by
  unfold check_76ddd516d4d6_32 reached
  decide

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文
第四十五条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_9caecd392556_45 := reached 20230301
theorem rule_9caecd392556_45 (d : Nat) (h : check_9caecd392556_45 d) (later : Nat) (le : d ≤ later) :
    check_9caecd392556_45 later := reached_later h le
example : ¬ check_9caecd392556_45 20230228 ∧ check_9caecd392556_45 20230301 := by
  unfold check_9caecd392556_45 reached
  decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第二十条　申请从事出租汽车客运经营的，应当具备下列条件：
（一）有符合规定的车辆及配套设施、设备；
（二）有符合规定的固定的经营场所和停车场地；
（三）有符合本条例第二十二条规定条件的驾驶人员；
（四）有相应的责任承担能力；
（五）有健全的经营管理制度、安全生产管理制度和服务质量保障制度；
（六）法律、法规规定的其他条件。
全部条件 · 「申请从事出租汽车客运经营的，应当具备下列条件：」
-/
def check_36842c2a0965_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_36842c2a0965_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_36842c2a0965_20 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_36842c2a0965_20, and_assoc]
example : (check_36842c2a0965_20 true true true true true true, check_36842c2a0965_20 true true true true true false, check_36842c2a0965_20 false true true true true true) =
    (true, false, false) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第二十七条　申请从事道路货运经营的，依法向市场监督管理部门办理有关登记手续后，应当向交通运输主管部门申请取得道路运输经营许可证、车辆营运证。
货运经营者需要终止货运经营的，应当在终止之日起三十日前告知原许可机关，并在终止经营后十日内将道路运输经营许可证、车辆营运证交回原许可机关，办理有关注销手续。
使用总质量四千五百千克及以下普通货运车辆从事普通货运经营的，无需按照本条第一款规定取得道路运输经营许可证、车辆营运证。
日数余量 · 「十日内」
-/
def check_36842c2a0965_27 := remaining .day 10
theorem rule_36842c2a0965_27 (used : Nat) :
    (∃ r : Int, check_36842c2a0965_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_36842c2a0965_27 .day 9, check_36842c2a0965_27 .day 10, check_36842c2a0965_27 .day 11, check_36842c2a0965_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第三十九条　申请从事道路旅客运输站（场）经营的，依法向市场监督管理部门办理有关登记手续后，应当向交通运输主管部门申请取得道路运输经营许可证；从事道路货物运输站（场）经营的，依法向市场监督管理部门办理有关登记手续后，应当向交通运输主管部门进行备案。
道路旅客运输站（场）经营者需要终止经营的，应当在终止之日起三十日前告知原许可机关和进站经营者。道路旅客运输站（场）经营者应当在终止经营后十日内将道路运输经营许可证交回原许可机关，办理有关注销手续。
道路旅客运输站（场）经营者终止经营，可能对社会公众利益造成重大影响的，交通运输主管部门应当采取措施，并向社会公布。
日数余量 · 「十日内」
-/
def check_36842c2a0965_39 := remaining .day 10
theorem rule_36842c2a0965_39 (used : Nat) :
    (∃ r : Int, check_36842c2a0965_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_36842c2a0965_39 .day 9, check_36842c2a0965_39 .day 10, check_36842c2a0965_39 .day 11, check_36842c2a0965_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第五十条　从事机动车综合性能检测的，应当按照国家有关标准进行检测，如实出具检测报告，并对检测结果承担法律责任。
机动车综合性能检测机构，有下列行为之一的，县级以上交通运输主管部门不予采信其综合性能检测报告，并抄报同级市场监督管理部门处理：
（一）未按照有关标准进行机动车综合性能检测的；
（二）未经综合性能检测出具综合性能检测报告的；
（三）不如实出具综合性能检测报告的。
任一情形 · 「机动车综合性能检测机构，有下列行为之一的，县级以上交通运输主管部门不予采信其综合性能检测报告，并抄报同级市场监督管理部门处理：」
-/
def check_36842c2a0965_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_36842c2a0965_50 (x1 x2 x3 : Bool) :
    check_36842c2a0965_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_36842c2a0965_50, and_assoc]
example : (check_36842c2a0965_50 false false false, check_36842c2a0965_50 false false true, check_36842c2a0965_50 true false false) =
    (false, true, true) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第五十九条　交通运输主管部门应当建立举报投诉制度，并将有关事项向社会公布。交通运输主管部门及其他有关部门收到举报投诉后，应当在二十日内依法处理，并予以答复。
日数余量 · 「二十日内」
-/
def check_36842c2a0965_59 := remaining .day 20
theorem rule_36842c2a0965_59 (used : Nat) :
    (∃ r : Int, check_36842c2a0965_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_36842c2a0965_59 .day 19, check_36842c2a0965_59 .day 20, check_36842c2a0965_59 .day 21, check_36842c2a0965_59 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第六十一条　客运经营者有下列行为之一的，由县级以上交通运输主管部门责令改正，处一千元以上二千元以下的罚款；情节严重的，由原许可机关吊销道路运输经营许可证：
（一）违反本条例第十二条第一款规定，无正当理由不按规定的发车时间运营的；
（二）违反本条例第十六条第一款第一项规定，采取欺骗手段招揽旅客的。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_36842c2a0965_61 := inBand 100000 200000
theorem rule_36842c2a0965_61 (fen : Nat) :
    check_36842c2a0965_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_36842c2a0965_61 99999, check_36842c2a0965_61 100000, check_36842c2a0965_61 200000, check_36842c2a0965_61 200001) =
    (false, true, true, false) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第六十二条　违反本条例第十九条规定，有下列行为之一的，由市、县人民政府交通运输主管部门按照下列规定处罚：
（一）未取得出租汽车经营资格证，擅自从事出租汽车客运经营的，责令停止经营，没收违法所得，并处五千元以上二万元以下罚款；
（二）出租汽车客运经营者使用未取得出租汽车车辆营运证的车辆从事出租汽车客运经营的，责令改正，没收违法所得，并处三千元以上一万元以下的罚款；逾期未改正的，由原许可机关吊销出租汽车经营资格证；
（三）出租汽车客运经营者聘用未取得出租汽车驾驶员客运资格证的人员驾驶出租汽车的，责令改正，没收违法所得，并处二千元罚款；逾期未改正的，由原许可机关吊销车辆营运证。
任一情形 · 「违反本条例第十九条规定，有下列行为之一的，由市、县人民政府交通运输主管部门按照下列规定处罚：」
-/
def check_36842c2a0965_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_36842c2a0965_62 (x1 x2 x3 : Bool) :
    check_36842c2a0965_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_36842c2a0965_62, and_assoc]
example : (check_36842c2a0965_62 false false false, check_36842c2a0965_62 false false true, check_36842c2a0965_62 true false false) =
    (false, true, true) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第六十三条　违反本条例第二十五条第一款规定，出租汽车客运经营者有下列行为之一的，由市、县人民政府交通运输主管部门按照下列规定处罚：
（一）未报告原许可机关，擅自终止出租汽车客运经营的，责令改正；逾期未改正的，由原许可机关吊销出租汽车经营资格证和车辆营运证；
（二）擅自转让出租汽车经营资格证、车辆营运证的，责令停止违法行为，吊销出租汽车经营资格证和车辆营运证，没收违法所得，并处二千元以上一万元以下的罚款。
任一情形 · 「违反本条例第二十五条第一款规定，出租汽车客运经营者有下列行为之一的，由市、县人民政府交通运输主管部门按照下列规定处罚：」
-/
def check_36842c2a0965_63 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_36842c2a0965_63 (x1 x2 : Bool) :
    check_36842c2a0965_63 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_36842c2a0965_63]
example : (check_36842c2a0965_63 false false, check_36842c2a0965_63 false true, check_36842c2a0965_63 true false) =
    (false, true, true) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第六十四条　违反本条例第二十六条规定，出租汽车驾驶员有下列行为之一的，由市、县人民政府交通运输主管部门责令改正，并按照下列规定处罚：
（一）未持出租汽车驾驶员客运资格证上岗的，处警告或者二十元以上二百元以下的罚款；
（二）未按照出租汽车里程计价表显示的金额收取运费的，处一百元以上五百元以下的罚款；
（三）超出许可的营运区域营运的，没收违法所得，并处一千元以上三千元以下的罚款；情节严重的，由原许可机关吊销出租汽车驾驶员客运资格证；
（四）故意绕行或者营运中未经乘客同意搭乘其他乘客的，没收违法所得，并处一百元以上五百元以下的罚款；
（五）无故拒载乘客的，处一百元以上五百元以下的罚款；情节严重的，由原许可机关吊销出租汽车驾驶员客运资格证。
任一情形 · 「违反本条例第二十六条规定，出租汽车驾驶员有下列行为之一的，由市、县人民政府交通运输主管部门责令改正，并按照下列规定处罚：」
-/
def check_36842c2a0965_64 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_36842c2a0965_64 (x1 x2 x3 x4 x5 : Bool) :
    check_36842c2a0965_64 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_36842c2a0965_64, and_assoc]
example : (check_36842c2a0965_64 false false false false false, check_36842c2a0965_64 false false false false true, check_36842c2a0965_64 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第六十五条　客运经营者、货运经营者有下列行为之一的，由县级以上交通运输主管部门按照下列规定处罚：
（一）违反本条例第三十三条第一款规定，未建立道路运输车辆技术档案的，责令限期改正；
（二）违反本条例第三十四条第一款规定，未在道路运输车辆上安装、使用具有监控功能的设施的，责令限期改正，给予警告；
（三）违反本条例第三十五条第一款规定，未随车携带班车客运标志牌的，给予警告或者处二十元以上二百元以下的罚款。
任一情形 · 「客运经营者、货运经营者有下列行为之一的，由县级以上交通运输主管部门按照下列规定处罚：」
-/
def check_36842c2a0965_65 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_36842c2a0965_65 (x1 x2 x3 : Bool) :
    check_36842c2a0965_65 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_36842c2a0965_65, and_assoc]
example : (check_36842c2a0965_65 false false false, check_36842c2a0965_65 false false true, check_36842c2a0965_65 true false false) =
    (false, true, true) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第六十六条　违反本条例第四十二条第一款规定，二级以上道路旅客运输站（场）未配置、使用行李安全检查设备的，由县级以上交通运输主管部门责令限期改正，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_36842c2a0965_66 := inBand 200000 500000
theorem rule_36842c2a0965_66 (fen : Nat) :
    check_36842c2a0965_66 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_36842c2a0965_66 199999, check_36842c2a0965_66 200000, check_36842c2a0965_66 500000, check_36842c2a0965_66 500001) =
    (false, true, true, false) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第六十七条　违反本条例第四十三条规定，道路货物运输站（场）因配载造成道路运输车辆超限、超载的，由县级以上交通运输主管部门责令改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_36842c2a0965_67 := inBand 1000000 3000000
theorem rule_36842c2a0965_67 (fen : Nat) :
    check_36842c2a0965_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_36842c2a0965_67 999999, check_36842c2a0965_67 1000000, check_36842c2a0965_67 3000000, check_36842c2a0965_67 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第十条　邮政企业设置、撤销邮政营业场所，应当事先书面告知所在地邮政管理部门。
邮政企业撤销提供邮政普遍服务的邮政营业场所，应当向所在地邮政管理部门提出书面申请。邮政管理部门应当在受理申请之日起十个工作日内作出决定。经批准撤销的，邮政企业应当于停业前二十个工作日向社会公告。
工作日数余量 · 「十个工作日内」
-/
def check_38ca8aab94c8_10 := remaining .workday 10
theorem rule_38ca8aab94c8_10 (used : Nat) :
    (∃ r : Int, check_38ca8aab94c8_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_38ca8aab94c8_10 .workday 9, check_38ca8aab94c8_10 .workday 10, check_38ca8aab94c8_10 .workday 11, check_38ca8aab94c8_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第十七条　邮政企业停止办理或者限制办理邮政普遍服务业务和特殊服务业务，应当向邮政管理部门提出书面申请。邮政管理部门应当在受理申请之日起十个工作日内作出决定。经批准停止办理或者限制办理邮政普遍服务业务和特殊服务业务的，邮政企业应当于停办前二十个工作日向社会公告。
因不可抗力或者其他特殊原因，邮政企业暂时停止办理或者限制办理邮政普遍服务业务和特殊服务业务的，应当及时向社会公告，采取相应的补救措施，并向所在地邮政管理部门报告；暂时停止办理或者限制办理的期限不得超过六个月。
工作日数余量 · 「十个工作日内」
-/
def check_38ca8aab94c8_17 := remaining .workday 10
theorem rule_38ca8aab94c8_17 (used : Nat) :
    (∃ r : Int, check_38ca8aab94c8_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_38ca8aab94c8_17 .workday 9, check_38ca8aab94c8_17 .workday 10, check_38ca8aab94c8_17 .workday 11, check_38ca8aab94c8_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第二十一条　邮政企业及其从业人员不得有下列行为：
（一）私自开拆、隐匿、毁弃、倒卖邮件，撕揭邮票，冒领、扣押用户款物；
（二）无故拒绝、中止邮政普遍服务或者特殊服务；
（三）无故延误或者未按址投递邮件；
（四）擅自变更邮政普遍服务和特殊服务收费标准、增加收费项目；
（五）强迫、误导或者限定用户使用指定的业务，向用户搭售商品、服务或者附加其他不合理条件；
（六）转让、出借、出租邮政专用品或者带有邮政专用标志的车船；
（七）法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_38ca8aab94c8_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_38ca8aab94c8_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_38ca8aab94c8_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_38ca8aab94c8_21, and_assoc]
example : (check_38ca8aab94c8_21 false false false false false false false, check_38ca8aab94c8_21 false false false false false false true, check_38ca8aab94c8_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第二十二条　任何单位和个人不得有下列行为：
（一）盗窃或者损毁邮政报刊亭、邮筒（箱）、信报箱等邮政设施；
（二）未经邮政企业同意擅自迁移、开启、封闭邮政报刊亭、邮筒（箱）、信报箱等邮政设施；
（三）向邮政报刊亭、邮筒（箱）、信报箱内投放易燃、易爆、腐蚀性物品或者其他杂物；
（四）非法拦截邮政运输工具、非法阻碍邮件运递或者强行登乘邮政运输工具；
（五）伪造、冒用邮政专用名称、邮政专用标志、邮政标志服及邮政用品用具。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_38ca8aab94c8_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_38ca8aab94c8_22 (x1 x2 x3 x4 x5 : Bool) :
    check_38ca8aab94c8_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_38ca8aab94c8_22, and_assoc]
example : (check_38ca8aab94c8_22 false false false false false, check_38ca8aab94c8_22 false false false false true, check_38ca8aab94c8_22 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第三十二条　快递企业及其从业人员不得有下列行为：
（一）扣留、倒卖、隐匿、毁弃和私自开拆快件；
（二）相互串通操纵市场价格，损害其他经营者或者用户的合法权益；
（三）冒用他人名称、商标标识和企业标识，扰乱市场经营秩序；
（四）法律、法规禁止的其他行为。
禁止行为 · 「快递企业及其从业人员不得有下列行为：」
-/
def check_38ca8aab94c8_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_38ca8aab94c8_32 (x1 x2 x3 x4 : Bool) :
    check_38ca8aab94c8_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_38ca8aab94c8_32, and_assoc]
example : (check_38ca8aab94c8_32 false false false false, check_38ca8aab94c8_32 false false false true, check_38ca8aab94c8_32 true false false false) =
    (false, true, true) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第四十四条　邮政企业、快递企业应当建立和完善服务质量管理制度，向社会公布监督投诉电话、信箱，接受用户监督。对用户的举报和投诉，应当及时受理，并自受理之日起七个工作日内答复用户。
用户对邮政企业、快递企业处理结果不满意的，可以向邮政管理部门进行申诉。邮政管理部门应当及时依法处理，自接到申诉之日起二十个工作日内作出答复。
被申诉企业对邮政管理部门转办的申诉应当及时、妥善处理，自收到转办申诉之日起十个工作日内向邮政管理部门答复处理结果。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_38ca8aab94c8_44 := remaining .workday 7
theorem rule_38ca8aab94c8_44 (used : Nat) :
    (∃ r : Int, check_38ca8aab94c8_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_38ca8aab94c8_44 .workday 6, check_38ca8aab94c8_44 .workday 7, check_38ca8aab94c8_44 .workday 8, check_38ca8aab94c8_44 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第四十六条　违反本条例第十六条第一款规定，邮政企业提供邮政普遍服务不符合邮政普遍服务标准的，由邮政管理部门责令改正，可以处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_38ca8aab94c8_46 := inBand 300000 1000000
theorem rule_38ca8aab94c8_46 (fen : Nat) :
    check_38ca8aab94c8_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_38ca8aab94c8_46 299999, check_38ca8aab94c8_46 300000, check_38ca8aab94c8_46 1000000, check_38ca8aab94c8_46 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第四十七条　违反本条例第二十六条第一款规定，快递企业提供快递服务不符合国家标准，由邮政管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_38ca8aab94c8_47 := inBand 1000000 3000000
theorem rule_38ca8aab94c8_47 (fen : Nat) :
    check_38ca8aab94c8_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_38ca8aab94c8_47 999999, check_38ca8aab94c8_47 1000000, check_38ca8aab94c8_47 3000000, check_38ca8aab94c8_47 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第四十九条　违反本条例第三十五条第一款规定，未执行验视制度，未在包装物内侧加盖收寄验视戳记或者粘贴验视标识，或者对批量快件未采取抽检方式验视快件内件的，由邮政管理部门责令改正；拒不改正的，对邮政企业直接负责的主管人员和其他直接责任人员给予处分，对快递企业可以责令停业整顿直至吊销其快递业务经营许可证。
违反本条例第三十五条第二款规定，对用户未能出具安全证明的物品予以收寄，或者未按规定保存安全证明和收寄记录的，由邮政管理部门责令改正，对邮政企业、快递企业处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_38ca8aab94c8_49 := inBand 500000 3000000
theorem rule_38ca8aab94c8_49 (fen : Nat) :
    check_38ca8aab94c8_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_38ca8aab94c8_49 499999, check_38ca8aab94c8_49 500000, check_38ca8aab94c8_49 3000000, check_38ca8aab94c8_49 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第五十条　违反本条例第三十六条规定，以抛扔、踩踏或者其他危害邮件、快件安全的方式分拣邮件、快件的，由邮政管理部门责令改正，对邮政企业、快递企业处三千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_38ca8aab94c8_50 := inBand 300000 1000000
theorem rule_38ca8aab94c8_50 (fen : Nat) :
    check_38ca8aab94c8_50 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_38ca8aab94c8_50 299999, check_38ca8aab94c8_50 300000, check_38ca8aab94c8_50 1000000, check_38ca8aab94c8_50 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第五十一条　违反本条例第三十七条第二款规定，未按照规定保管运单、电子档案，以及保管期满后未按照规定销毁或者删除的，由邮政管理部门责令改正，对邮政企业、快递企业处二千元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_38ca8aab94c8_51 := inBand 200000 1000000
theorem rule_38ca8aab94c8_51 (fen : Nat) :
    check_38ca8aab94c8_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_38ca8aab94c8_51 199999, check_38ca8aab94c8_51 200000, check_38ca8aab94c8_51 1000000, check_38ca8aab94c8_51 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文
第三十七条　除法律、行政法规禁止实施的危害铁路安全行为外，还禁止实施下列行为：
（一）擅自进入铁路线路封闭区域以及其他禁止、限制进入的区域；
（二）攀爬或者翻越围墙、栅栏、站台、闸机等；
（三）在铁路列车禁烟区域使用诱发列车烟雾报警的物品；
（四）采取阻碍列车车门关闭等方式影响列车运行。
禁止行为 · 「除法律、行政法规禁止实施的危害铁路安全行为外，还禁止实施下列行为：」
-/
def check_312269b9ddcc_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_312269b9ddcc_37 (x1 x2 x3 x4 : Bool) :
    check_312269b9ddcc_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_312269b9ddcc_37, and_assoc]
example : (check_312269b9ddcc_37 false false false false, check_312269b9ddcc_37 false false false true, check_312269b9ddcc_37 true false false false) =
    (false, true, true) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文
第三十八条　铁路运输企业应当对承运的货物进行安全检查，并不得有下列行为：
（一）在非危险货物办理站办理危险货物承运手续；
（二）承运未接受安全检查的货物；
（三）承运不符合安全规定、可能危害铁路运输安全的货物。
禁止行为 · 「铁路运输企业应当对承运的货物进行安全检查，并不得有下列行为：」
-/
def check_312269b9ddcc_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_312269b9ddcc_38 (x1 x2 x3 : Bool) :
    check_312269b9ddcc_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_312269b9ddcc_38, and_assoc]
example : (check_312269b9ddcc_38 false false false, check_312269b9ddcc_38 false false true, check_312269b9ddcc_38 true false false) =
    (false, true, true) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文
第五十四条　违反本条例第三十七条第一项至第四项规定，实施危害铁路安全行为的，由公安机关责令改正，对单位处以一万元以上五万元以下罚款，对个人处以五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_312269b9ddcc_54 := inBand 1000000 5000000
theorem rule_312269b9ddcc_54 (fen : Nat) :
    check_312269b9ddcc_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_312269b9ddcc_54 999999, check_312269b9ddcc_54 1000000, check_312269b9ddcc_54 5000000, check_312269b9ddcc_54 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文
第五十七条　铁路沿线各级人民政府、有关部门及其工作人员有下列行为之一的，由其上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）发现危及铁路安全的重大隐患不立即采取措施，或者不及时报告、查处的；
（二）对铁路安全违法行为不及时处理、推诿处理；
（三）泄露举报人相关信息的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「铁路沿线各级人民政府、有关部门及其工作人员有下列行为之一的，由其上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_312269b9ddcc_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_312269b9ddcc_57 (x1 x2 x3 x4 : Bool) :
    check_312269b9ddcc_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_312269b9ddcc_57, and_assoc]
example : (check_312269b9ddcc_57 false false false false, check_312269b9ddcc_57 false false false true, check_312269b9ddcc_57 true false false false) =
    (false, true, true) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第五十条　违反本条例第二十条第二款规定，内河船舶擅自恢复已铅封、盲断的管路、阀门的，由海事管理机构责令改正，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_a0207cd7bf41_50 := inBand 100000 1000000
theorem rule_a0207cd7bf41_50 (fen : Nat) :
    check_a0207cd7bf41_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a0207cd7bf41_50 99999, check_a0207cd7bf41_50 100000, check_a0207cd7bf41_50 1000000, check_a0207cd7bf41_50 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第五十一条　违反本条例第二十三条规定，码头、装卸站对未按照规定送交船舶污染物的船舶安排装卸作业，或者拒绝接收船舶污染物的，由交通运输部门责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_a0207cd7bf41_51 := inBand 2000000 10000000
theorem rule_a0207cd7bf41_51 (fen : Nat) :
    check_a0207cd7bf41_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a0207cd7bf41_51 1999999, check_a0207cd7bf41_51 2000000, check_a0207cd7bf41_51 10000000, check_a0207cd7bf41_51 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第五十二条　违反本条例第二十四条第二款规定，船舶污染物接收单位在水上以过驳方式贮存船舶洗舱水、含油污水的，由海事管理机构责令改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_a0207cd7bf41_52 := inBand 200000 1000000
theorem rule_a0207cd7bf41_52 (fen : Nat) :
    check_a0207cd7bf41_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a0207cd7bf41_52 199999, check_a0207cd7bf41_52 200000, check_a0207cd7bf41_52 1000000, check_a0207cd7bf41_52 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第五十三条　违反本条例第三十一条第一款规定，具备岸电供应条件的码头、装卸站、水上服务区拒绝向具备岸电使用条件的船舶提供岸电的，由交通运输部门责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_a0207cd7bf41_53 := inBand 2000000 10000000
theorem rule_a0207cd7bf41_53 (fen : Nat) :
    check_a0207cd7bf41_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a0207cd7bf41_53 1999999, check_a0207cd7bf41_53 2000000, check_a0207cd7bf41_53 10000000, check_a0207cd7bf41_53 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第五十四条　违反本条例第三十二条规定，有下列行为之一的，由海事管理机构责令改正，处一万元以上三万元以下的罚款：
（一）船舶载运易散发有毒有害气体、粉尘物质等货物，未按照规定采取封闭或者其他防护措施；
（二）从事易散发有毒有害气体、粉尘物质等货物装卸或者过驳作业，作业双方未在作业过程中按照国家规定采取措施回收有毒有害气体、抑制扬尘；
（三）载运易散发有毒有害气体的货物的船舶使用开舱通风的方式替代船舶洗舱。
任一情形 · 「违反本条例第三十二条规定，有下列行为之一的，由海事管理机构责令改正，处一万元以上三万元以下的罚款：」
-/
def check_a0207cd7bf41_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a0207cd7bf41_54 (x1 x2 x3 : Bool) :
    check_a0207cd7bf41_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a0207cd7bf41_54, and_assoc]
example : (check_a0207cd7bf41_54 false false false, check_a0207cd7bf41_54 false false true, check_a0207cd7bf41_54 true false false) =
    (false, true, true) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第五十六条　违反本条例第三十六条规定，油料供应单位未向船舶提供燃油供受单证、燃油样品，或者油料供应单位、船舶未按照规定保存燃油供受单证的，由海事管理机构责令改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_a0207cd7bf41_56 := inBand 200000 1000000
theorem rule_a0207cd7bf41_56 (fen : Nat) :
    check_a0207cd7bf41_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a0207cd7bf41_56 199999, check_a0207cd7bf41_56 200000, check_a0207cd7bf41_56 1000000, check_a0207cd7bf41_56 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第五十七条　违反本条例第三十七条第一款规定，载运散装液体危险货物的内河船舶卸货完毕后，未在具备洗舱能力的洗舱站对货物处所进行清洗的，由海事管理机构责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a0207cd7bf41_57 := inBand 1000000 5000000
theorem rule_a0207cd7bf41_57 (fen : Nat) :
    check_a0207cd7bf41_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a0207cd7bf41_57 999999, check_a0207cd7bf41_57 1000000, check_a0207cd7bf41_57 5000000, check_a0207cd7bf41_57 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第六十一条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_a0207cd7bf41_61 := reached 20231001
theorem rule_a0207cd7bf41_61 (d : Nat) (h : check_a0207cd7bf41_61 d) (later : Nat) (le : d ≤ later) :
    check_a0207cd7bf41_61 later := reached_later h le
example : ¬ check_a0207cd7bf41_61 20230930 ∧ check_a0207cd7bf41_61 20231001 := by
  unfold check_a0207cd7bf41_61 reached
  decide

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文
第三十七条　违反本条例规定，县级以上人民政府地震工作主管部门以及其他有关部门，在防震减灾工作中有下列行为之一，尚未构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未按照法律、法规和国家有关标准进行地震监测台网建设的；
（二）接到与地震有关的异常自然现象的报告，未立即登记、组织调查核实的；
（三）擅自发布地震预报信息的；
（四）未依法作出行政许可或者办理批准文件的；
（五）未在当地人民政府规定的时间内对本条例第十八条第一款规定的建设工程采取必要的抗震加固措施的；
（六）未按照规定制定地震应急预案的；
（七）迟报、谎报、瞒报地震震情和灾情的；
（八）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「违反本条例规定，县级以上人民政府地震工作主管部门以及其他有关部门，在防震减灾工作中有下列行为之一，尚未构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_ef08af2fbc0a_37 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ef08af2fbc0a_37 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ef08af2fbc0a_37 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ef08af2fbc0a_37, and_assoc]
example : (check_ef08af2fbc0a_37 false false false false false false false false, check_ef08af2fbc0a_37 false false false false false false false true, check_ef08af2fbc0a_37 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文
第三十八条　违反本条例第九条第三款规定，侵占、损毁、拆除、擅自移动地震监测设施，或者危害地震观测环境的，由县级以上人民政府地震工作主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法承担赔偿责任。
单位有前款所列违法行为，情节严重的，处五万元以上二十万元以下的罚款；个人有前款所列违法行为，情节严重的，处一千元以上二千元以下的罚款。构成违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_ef08af2fbc0a_38 := inBand 5000000 20000000
theorem rule_ef08af2fbc0a_38 (fen : Nat) :
    check_ef08af2fbc0a_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ef08af2fbc0a_38 4999999, check_ef08af2fbc0a_38 5000000, check_ef08af2fbc0a_38 20000000, check_ef08af2fbc0a_38 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文
第四十条　违反本条例第十四条第二款规定，未依法进行地震安全性评价或者未按照地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款。
违反本条例第十四条第四款规定，未按照地震动参数区划图或者地震小区划图所确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。学校、幼儿园、医院、养老院、大型商场、公共娱乐场所、体育场馆等人员密集场所的建设工程，未在当地房屋建筑抗震设防要求的基础上提高一档进行抗震设防的，由县级以上人民政府地震工作部门责令限期改正；拒不改正的，对直接负责的主管人员和其他直接责任人员，依法予以处分。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_ef08af2fbc0a_40 := inBand 10000000 30000000
theorem rule_ef08af2fbc0a_40 (fen : Nat) :
    check_ef08af2fbc0a_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_ef08af2fbc0a_40 9999999, check_ef08af2fbc0a_40 10000000, check_ef08af2fbc0a_40 30000000, check_ef08af2fbc0a_40 30000001) =
    (false, true, true, false) := by decide

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文
第四十二条　本条例自2012年10月1日起施行。
施行日 · 「本条例自2012年10月1日起施行。」
-/
def check_ef08af2fbc0a_42 := reached 20121001
theorem rule_ef08af2fbc0a_42 (d : Nat) (h : check_ef08af2fbc0a_42 d) (later : Nat) (le : d ≤ later) :
    check_ef08af2fbc0a_42 later := reached_later h le
example : ¬ check_ef08af2fbc0a_42 20120930 ∧ check_ef08af2fbc0a_42 20121001 := by
  unfold check_ef08af2fbc0a_42 reached
  decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第九条　订立集体合同应当进行集体协商。
用人单位与职工一方均有权提出集体协商的要求。集体协商的要求应当以书面形式提出。
用人单位或者职工一方提出集体协商要求，另一方应当在收到要求之日起二十日内以书面形式予以答复，不得拒绝或者拖延。
日数余量 · 「二十日内」
-/
def check_cd8f31594cfb_9 := remaining .day 20
theorem rule_cd8f31594cfb_9 (used : Nat) :
    (∃ r : Int, check_cd8f31594cfb_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_cd8f31594cfb_9 .day 19, check_cd8f31594cfb_9 .day 20, check_cd8f31594cfb_9 .day 21, check_cd8f31594cfb_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第十条　协商双方应当自同意进行集体协商之日起十五日内产生协商代表，并书面告知对方。
协商代表依照本条例规定的程序产生，代表本方利益进行集体协商。
集体协商双方代表人数应当对等，每方不少于三人，并各确定一名首席协商代表。双方协商代表不得兼任，专职或者兼职工会工作人员不得担任用人单位的协商代表。
女职工人数占用人单位职工总人数百分之十以上的，职工一方协商代表中应当有女代表。
日数余量 · 「自同意进行集体协商之日起十五日内」
-/
def check_cd8f31594cfb_10 := remaining .day 15
theorem rule_cd8f31594cfb_10 (used : Nat) :
    (∃ r : Int, check_cd8f31594cfb_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cd8f31594cfb_10 .day 14, check_cd8f31594cfb_10 .day 15, check_cd8f31594cfb_10 .day 16, check_cd8f31594cfb_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第二十八条　集体合同订立后，用人单位应当在十日内将集体合同文本报送所在地县级以上人民政府劳动行政部门审查，并提交下列材料：
（一）由协商双方首席协商代表签署的集体合同文本；
（二）协商双方及其代表的基本情况；
（三）集体协商过程的情况说明；
（四）职工代表大会或者全体职工讨论通过集体合同草案情况的报告；
（五）用人单位注册登记证明和工会法人资格登记证书；
（六）劳动行政部门认为需要提供的其他材料。
劳动行政部门应当对集体协商的主体资格、集体协商程序和集体合同的内容进行合法性审查，并自收到文本之日起十五日内将《审查意见书》送达用人单位。未提出异议的，集体合同即行生效；提出异议的，用人单位和职工一方对异议部分按订立集体合同的程序进行协商修改后，重新报送审查。
用人单位应当及时将生效后的集体合同报地方工会备案，同时告知企业方面代表。
日数余量 · 「十日内」
-/
def check_cd8f31594cfb_28 := remaining .day 10
theorem rule_cd8f31594cfb_28 (used : Nat) :
    (∃ r : Int, check_cd8f31594cfb_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cd8f31594cfb_28 .day 9, check_cd8f31594cfb_28 .day 10, check_cd8f31594cfb_28 .day 11, check_cd8f31594cfb_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第三十三条　有下列情形之一的，可以变更或者解除集体合同：
（一）因不可抗力等原因致使集体合同部分或者全部无法履行的；
（二）约定的变更或者解除条件出现的；
（三）法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的，可以变更或者解除集体合同：」
-/
def check_cd8f31594cfb_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cd8f31594cfb_33 (x1 x2 x3 : Bool) :
    check_cd8f31594cfb_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cd8f31594cfb_33, and_assoc]
example : (check_cd8f31594cfb_33 false false false, check_cd8f31594cfb_33 false false true, check_cd8f31594cfb_33 true false false) =
    (false, true, true) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第三十五条　有下列情形之一的，集体合同无效或者部分无效：
（一）集体协商主体资格不符合法律、法规规定的；
（二）未经集体协商的；
（三）未经职工代表大会或者职工大会讨论通过的；
（四）未报送劳动行政部门审查的；
（五）违反法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的，集体合同无效或者部分无效：」
-/
def check_cd8f31594cfb_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cd8f31594cfb_35 (x1 x2 x3 x4 x5 : Bool) :
    check_cd8f31594cfb_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cd8f31594cfb_35, and_assoc]
example : (check_cd8f31594cfb_35 false false false false false, check_cd8f31594cfb_35 false false false false true, check_cd8f31594cfb_35 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第四十五条　订立、履行、变更、解除和终止集体合同过程中发生争议，双方可以协商解决。协商不成的，当事人一方或者双方可以书面形式向县级以上人民政府劳动行政部门提出协调处理申请；未提出申请的，劳动行政部门认为有必要的，也可以主动协调处理。
劳动行政部门协调处理争议，应当自受理之日起三十日内处理结束。有特殊情况需要延长的，延长时间不得超过十五日。
协调处理达成一致意见的，劳动行政部门应当制作《协调处理协议书》，由争议协调处理人员和争议双方首席协商代表签字盖章后生效。
日数余量 · 「自受理之日起三十日内」
-/
def check_cd8f31594cfb_45 := remaining .day 30
theorem rule_cd8f31594cfb_45 (used : Nat) :
    (∃ r : Int, check_cd8f31594cfb_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cd8f31594cfb_45 .day 29, check_cd8f31594cfb_45 .day 30, check_cd8f31594cfb_45 .day 31, check_cd8f31594cfb_45 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第五十三条　本条例自2011年1月1日起施行。
施行日 · 「本条例自2011年1月1日起施行。」
-/
def check_cd8f31594cfb_53 := reached 20110101
theorem rule_cd8f31594cfb_53 (d : Nat) (h : check_cd8f31594cfb_53 d) (later : Nat) (le : d ≤ later) :
    check_cd8f31594cfb_53 later := reached_later h le
example : ¬ check_cd8f31594cfb_53 20101231 ∧ check_cd8f31594cfb_53 20110101 := by
  unfold check_cd8f31594cfb_53 reached
  decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第八条　有下列情形之一的，不得建设非煤矿山项目：
（一）违反矿产资源规划，将中型以上规模的独立矿体分散零星开采的；
（二）在城市规划区、水土流失重点预防区和重点治理区范围内，新建可能造成植被破坏、地貌损坏等严重水土流失露天采矿项目的；
（三）法律、法规、国家产业政策禁止建设的其他项目。
任一情形 · 「有下列情形之一的，不得建设非煤矿山项目：」
-/
def check_9a6a6185dab3_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9a6a6185dab3_8 (x1 x2 x3 : Bool) :
    check_9a6a6185dab3_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9a6a6185dab3_8, and_assoc]
example : (check_9a6a6185dab3_8 false false false, check_9a6a6185dab3_8 false false true, check_9a6a6185dab3_8 true false false) =
    (false, true, true) := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第十九条　非煤矿山生产不得有下列行为：
（一）超层越界开采的；
（二）擅自开采保安矿柱、岩柱的；
（三）采用可能危及相邻矿山生产安全的决水、爆破、贯通巷道等危险作业方法的；
（四）采掘生产图纸造假、图实不符的；
（五）存在重大安全生产隐患未整改到位仍进行生产的；
（六）法律、法规禁止的其他行为。
禁止行为 · 「非煤矿山生产不得有下列行为：」
-/
def check_9a6a6185dab3_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9a6a6185dab3_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9a6a6185dab3_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9a6a6185dab3_19, and_assoc]
example : (check_9a6a6185dab3_19 false false false false false false, check_9a6a6185dab3_19 false false false false false true, check_9a6a6185dab3_19 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第三十九条　违反本条例第六条、第十三条、第十四条规定，有下列行为之一的，项目核准或者备案机关、有关部门应当将其纳入不良信用记录，责令其停止建设或者限期整改，拒不停止建设或者限期整改不到位的，由县级以上人民政府责令关闭、治理恢复：
（一）新建、改建、扩建非煤矿山项目未经核准或者备案开工建设的；
（二）非煤矿山建设工程设计文件未审查，或者变更设计文件未经重新审查进行施工的；
（三）非煤矿山建设工程未经竣工验收，或者竣工验收不合格投入生产的。
任一情形 · 「违反本条例第六条、第十三条、第十四条规定，有下列行为之一的，项目核准或者备案机关、有关部门应当将其纳入不良信用记录，责令其停止建设或者限期整改，拒不停止建设或者限期整改不到位的，由县级以上人民政府责令关闭、治理恢复：」
-/
def check_9a6a6185dab3_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9a6a6185dab3_39 (x1 x2 x3 : Bool) :
    check_9a6a6185dab3_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9a6a6185dab3_39, and_assoc]
example : (check_9a6a6185dab3_39 false false false, check_9a6a6185dab3_39 false false true, check_9a6a6185dab3_39 true false false) =
    (false, true, true) := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第四十二条　违反本条例第二十八条规定，非煤矿山企业未采取收尘、防尘措施的，由县级以上人民政府非煤矿山行业主管部门责令限期改正，处以二万元以上十万元以下罚款；逾期未改正或者经改正仍达不到要求的，责令停产整顿。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_9a6a6185dab3_42 := inBand 2000000 10000000
theorem rule_9a6a6185dab3_42 (fen : Nat) :
    check_9a6a6185dab3_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9a6a6185dab3_42 1999999, check_9a6a6185dab3_42 2000000, check_9a6a6185dab3_42 10000000, check_9a6a6185dab3_42 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第四十五条　本条例自2015年5月1日起施行。
施行日 · 「本条例自2015年5月1日起施行。」
-/
def check_9a6a6185dab3_45 := reached 20150501
theorem rule_9a6a6185dab3_45 (d : Nat) (h : check_9a6a6185dab3_45 d) (later : Nat) (le : d ≤ later) :
    check_9a6a6185dab3_45 later := reached_later h le
example : ¬ check_9a6a6185dab3_45 20150430 ∧ check_9a6a6185dab3_45 20150501 := by
  unfold check_9a6a6185dab3_45 reached
  decide

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文
第四十四条　违反本条例第三十三条第一项规定，侵占、破坏与非物质文化遗产直接关联的建筑物、场所、遗迹及其附属物的，由县级以上人民政府文化主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
违反本条例第三十三条第二项规定，乱采、滥挖、盗猎或者盗卖与代表性项目密切相关的珍稀矿产、植物、动物等原材料的，由有关机关依法予以处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_68013b865e6c_44 := inBand 1000000 5000000
theorem rule_68013b865e6c_44 (fen : Nat) :
    check_68013b865e6c_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_68013b865e6c_44 999999, check_68013b865e6c_44 1000000, check_68013b865e6c_44 5000000, check_68013b865e6c_44 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文
第十九条　未经本级人民政府财政部门批准，执收单位不得当场收取非税收入现款。经批准收取的现款应在五日内缴入非税收入汇缴结算账户。法律、法规、规章另有规定的除外。
执收单位不得隐匿、转移、截留、坐支、挪用、私分非税收入款项，不得将非税收入款项存入非税收入汇缴结算账户以外的其他账户。
执收单位征收的非税收入按规定应当直接缴入国库的，直接缴库。
日数余量 · 「五日内」
-/
def check_375558b297a5_19 := remaining .day 5
theorem rule_375558b297a5_19 (used : Nat) :
    (∃ r : Int, check_375558b297a5_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_375558b297a5_19 .day 4, check_375558b297a5_19 .day 5, check_375558b297a5_19 .day 6, check_375558b297a5_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文
第二十一条　执收非税收入有下列情形之一的，经本级人民政府财政部门确认后，应当在二十日内退还：
（一）违法执收的；
（二）确认为误缴、误收、多收需要退付的；
（三）待结算收入符合有关规定需要退付的；
（四）因执收依据调整需要退付的；
（五）经财政部门核准的其他退付事项。
执收非税收入已缴入国库或者划转财政专户的，按国库和财政专户管理有关规定办理。
日数余量 · 「二十日内」
-/
def check_375558b297a5_21 := remaining .day 20
theorem rule_375558b297a5_21 (used : Nat) :
    (∃ r : Int, check_375558b297a5_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_375558b297a5_21 .day 19, check_375558b297a5_21 .day 20, check_375558b297a5_21 .day 21, check_375558b297a5_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文
第四十一条　县级以上人民政府、有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）截留、占用、挪用或者拖欠非税收入的；
（二）未将所有非税收入列入预算，隐瞒、少列的；
（三）向执收单位下达非税收入指标或者通过违规调库、乱收费、乱罚款等手段虚增财政收入的；
（四）未经相应程序批准，对非税收入实行分成或者集中下级非税收入的；
（五）未按照政府采购有关规定，选择票据承印企业的；
（六）未按照职责依法受理、调查、处理举报、投诉事项的；
（七）未按照本条例规定履行其他职责的。
任一情形 · 「县级以上人民政府、有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_375558b297a5_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_375558b297a5_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_375558b297a5_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_375558b297a5_41, and_assoc]
example : (check_375558b297a5_41 false false false false false false false, check_375558b297a5_41 false false false false false false true, check_375558b297a5_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文
第十一条　县级以上人民政府应当加强对财政政策的管理，重大财政政策出台前，应当向本级人民代表大会常务委员会报告；重大财政政策出台后，应当及时报送本级人民代表大会常务委员会备案。
各级财政部门制定的财政收支政策文件应当在出台后十五日内抄送本级人民代表大会常务委员会预算工作机构。
日数余量 · 「十五日内」
-/
def check_b59635758246_11 := remaining .day 15
theorem rule_b59635758246_11 (used : Nat) :
    (∃ r : Int, check_b59635758246_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b59635758246_11 .day 14, check_b59635758246_11 .day 15, check_b59635758246_11 .day 16, check_b59635758246_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文
第十六条　县级以上人民代表大会财政经济委员会或者预算委员会应当在收到预算草案初步方案之日起十五日内进行初步审查，提出初步审查意见，并征求财政部门意见。财政部门应当在七日内将相关意见反馈财政经济委员会或者预算委员会，以及常务委员会预算工作机构。
在预算初步审查过程中，初步审查机构可以就本级预算草案及部门预算编制情况提出询问或者进行调查，有关部门应当予以配合。
日数余量 · 「十五日内」
-/
def check_b59635758246_16 := remaining .day 15
theorem rule_b59635758246_16 (used : Nat) :
    (∃ r : Int, check_b59635758246_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b59635758246_16 .day 14, check_b59635758246_16 .day 15, check_b59635758246_16 .day 16, check_b59635758246_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文
第二十二条　县级以上人民政府的预算草案经本级人民代表大会批准后，财政部门应当在二十日内，批复本级各部门预算，并将预算的批复文件同时抄送本级人民代表大会财政经济委员会或者预算委员会，以及常务委员会预算工作机构。
日数余量 · 「二十日内」
-/
def check_b59635758246_22 := remaining .day 20
theorem rule_b59635758246_22 (used : Nat) :
    (∃ r : Int, check_b59635758246_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b59635758246_22 .day 19, check_b59635758246_22 .day 20, check_b59635758246_22 .day 21, check_b59635758246_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文
第三十五条　县级以上人民政府的预算调整方案应当在本级人民代表大会常务委员会举行会议的三十日前，由本级人民政府财政部门将预算调整的初步方案送交本级人民代表大会财政经济委员会或者预算委员会，以及常务委员会预算工作机构。
财政经济委员会或者预算委员会应当在收到预算调整初步方案十五日内，提出初步审查意见，并反馈本级人民政府财政部门。财政部门应当在七日内，将采纳意见的情况向本级人民代表大会财政经济委员会或者预算委员会，以及常务委员会预算工作机构通报。
县级以上人民政府应当在本级人民代表大会常务委员会会议举行的七日前，将预算调整方案的正式文本送达本级人民代表大会常务委员会；乡镇人民政府应当在本级人民代表大会会议举行的七日前，将预算调整方案的正式文本送达本级人民代表大会主席团。
日数余量 · 「七日内」
-/
def check_b59635758246_35 := remaining .day 7
theorem rule_b59635758246_35 (used : Nat) :
    (∃ r : Int, check_b59635758246_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b59635758246_35 .day 6, check_b59635758246_35 .day 7, check_b59635758246_35 .day 8, check_b59635758246_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文
第四十四条　县级以上人民政府应当自常务委员会批准本级决算之日起三十日内，将本级决算及下一级人民政府上报备案的决算汇总，报上一级人民政府备案。上级人民政府对报送备案的决算认为同法律、法规相抵触或者不适当，需要撤销批准该项决算的决议的，应当提请本级人民代表大会常务委员会审议决定；经审议决定撤销的，该下级人民代表大会常务委员会应当责成本级人民政府依法重新编制决算草案，提请本级人民代表大会常务委员会审查和批准。
乡镇人民政府应当及时将经人民代表大会批准的本级决算报上一级人民政府备案。
日数余量 · 「自常务委员会批准本级决算之日起三十日内」
-/
def check_b59635758246_44 := remaining .day 30
theorem rule_b59635758246_44 (used : Nat) :
    (∃ r : Int, check_b59635758246_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b59635758246_44 .day 29, check_b59635758246_44 .day 30, check_b59635758246_44 .day 31, check_b59635758246_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文
第五十三条　本条例自2016年1月1日起施行。
施行日 · 「本条例自2016年1月1日起施行。」
-/
def check_b59635758246_53 := reached 20160101
theorem rule_b59635758246_53 (d : Nat) (h : check_b59635758246_53 d) (later : Nat) (le : d ≤ later) :
    check_b59635758246_53 later := reached_later h le
example : ¬ check_b59635758246_53 20151231 ∧ check_b59635758246_53 20160101 := by
  unfold check_b59635758246_53 reached
  decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第三十九条　食品安全监督管理部门应当对食品小作坊登记证申请人提交的材料进行审核，对生产加工场所进行核查。符合条件的，应当自受理申请之日起十个工作日内颁发食品小作坊登记证；不符合条件的，不予登记并书面说明理由。
食品小作坊登记证有效期为五年。有效期满需要延续的，应当在期限届满三十日前向原发证机关提出申请。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_fc44524b33ec_39 := remaining .workday 10
theorem rule_fc44524b33ec_39 (used : Nat) :
    (∃ r : Int, check_fc44524b33ec_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_fc44524b33ec_39 .workday 9, check_fc44524b33ec_39 .workday 10, check_fc44524b33ec_39 .workday 11, check_fc44524b33ec_39 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第四十四条　从事小餐饮、食品摊贩经营应当符合下列条件：
（一）经营场所与有毒、有害场所和其他污染源保持规定的安全距离；
（二）具有相应的防尘、防蝇、防鼠、防虫等卫生防护设施和废弃物收集设施；
（三）用水符合国家规定的生活饮用水卫生标准；
（四）从事接触直接入口食品工作的从业人员取得食品从业人员健康证明，进行食品生产经营活动时采取必要的卫生安全防护措施；
（五）使用的食品容器、工具无毒、无害，符合卫生和使用要求；
（六）使用的洗涤剂、消毒剂等清洗消毒产品对人体安全、无害。
全部条件 · 「从事小餐饮、食品摊贩经营应当符合下列条件：」
-/
def check_fc44524b33ec_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_fc44524b33ec_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fc44524b33ec_44 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_fc44524b33ec_44, and_assoc]
example : (check_fc44524b33ec_44 true true true true true true, check_fc44524b33ec_44 true true true true true false, check_fc44524b33ec_44 false true true true true true) =
    (true, false, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第七十八条　有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处一千元以上五千元以下罚款：
（一）违反本条例第十五条规定，食品添加剂使用记录、记录保存，或者食品添加剂的贮存、标示不符合要求的；
（二）违反本条例第十七条规定，停产超过六个月恢复生产，未向食品安全监督管理部门或者其派出机构报告的；
（三）违反本条例第二十三条第一款规定，通过自动售货设备销售食品，未公示相关信息的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fc44524b33ec_78 := inBand 100000 500000
theorem rule_fc44524b33ec_78 (fen : Nat) :
    check_fc44524b33ec_78 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fc44524b33ec_78 99999, check_fc44524b33ec_78 100000, check_fc44524b33ec_78 500000, check_fc44524b33ec_78 500001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第七十九条　违反本条例第二十一条第一款规定，未按照要求进行信息公示和更新的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_fc44524b33ec_79 := inBand 500000 3000000
theorem rule_fc44524b33ec_79 (fen : Nat) :
    check_fc44524b33ec_79 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fc44524b33ec_79 499999, check_fc44524b33ec_79 500000, check_fc44524b33ec_79 3000000, check_fc44524b33ec_79 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十条　违反本条例第二十二条规定，入网食品生产经营者在网上刊载的食品信息与食品标签或者标识不一致，或者网络餐饮服务提供者未按照规定标注产品信息的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_fc44524b33ec_80 := inBand 500000 3000000
theorem rule_fc44524b33ec_80 (fen : Nat) :
    check_fc44524b33ec_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fc44524b33ec_80 499999, check_fc44524b33ec_80 500000, check_fc44524b33ec_80 3000000, check_fc44524b33ec_80 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十一条　违反本条例第二十五条规定，贮存、运输食品的容器、工具、设备和对食品的温度、湿度控制不符合要求，或者将食品与有毒、有害物品一同贮存、运输的，由县级以上人民政府食品安全监督管理等部门按照职责分工，责令改正，予以警告；拒不改正的，责令停产停业，并处一万元以上五万元以下罚款；情节严重的，吊销许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fc44524b33ec_81 := inBand 1000000 5000000
theorem rule_fc44524b33ec_81 (fen : Nat) :
    check_fc44524b33ec_81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc44524b33ec_81 999999, check_fc44524b33ec_81 1000000, check_fc44524b33ec_81 5000000, check_fc44524b33ec_81 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十二条　违反本条例第二十六条规定，在许可的经营场所以外进行现场销售的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法经营的保健食品；违法经营的保健食品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_fc44524b33ec_82 := inBand 5000000 10000000
theorem rule_fc44524b33ec_82 (fen : Nat) :
    check_fc44524b33ec_82 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fc44524b33ec_82 4999999, check_fc44524b33ec_82 5000000, check_fc44524b33ec_82 10000000, check_fc44524b33ec_82 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十四条　食品小作坊、小餐饮、食品摊贩违反本条例第三十五条所列行为之一的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品。食品小作坊违法生产经营的食品货值金额不足一万元的，并处一万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销登记证。小餐饮违法经营的食品货值金额不足二千元的，并处二千元以上二万元以下罚款；货值金额二千元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停业。食品摊贩违法经营的食品货值金额不足一千元的，并处一千元以上一万元以下罚款；货值金额一千元以上的，并处货值金额三倍以上五倍以下罚款；情节严重的，责令停业。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fc44524b33ec_84 := inBand 1000000 5000000
theorem rule_fc44524b33ec_84 (fen : Nat) :
    check_fc44524b33ec_84 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc44524b33ec_84 999999, check_fc44524b33ec_84 1000000, check_fc44524b33ec_84 5000000, check_fc44524b33ec_84 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十五条　食品小作坊违反本条例规定，未取得登记证从事食品生产加工的，由县级以上人民政府食品安全监督管理部门责令停止违法行为，没收违法所得，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_fc44524b33ec_85 := inBand 100000 1000000
theorem rule_fc44524b33ec_85 (fen : Nat) :
    check_fc44524b33ec_85 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_fc44524b33ec_85 99999, check_fc44524b33ec_85 100000, check_fc44524b33ec_85 1000000, check_fc44524b33ec_85 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十六条　食品小作坊不符合本条例第三十七条规定条件的，由县级以上人民政府食品安全监督管理部门责令限期改正，予以警告；逾期未改正的，处三千元以上三万元以下罚款；生产加工的食品不符合卫生、无毒、无害要求的，没收违法所得和违法生产加工的食品；情节严重的，责令停产停业，直至吊销登记证。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_fc44524b33ec_86 := inBand 300000 3000000
theorem rule_fc44524b33ec_86 (fen : Nat) :
    check_fc44524b33ec_86 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_fc44524b33ec_86 299999, check_fc44524b33ec_86 300000, check_fc44524b33ec_86 3000000, check_fc44524b33ec_86 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十七条　食品小作坊生产加工本条例第四十二条所列食品的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产加工的食品；违法生产加工的食品货值金额不足一万元的，并处一万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销登记证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fc44524b33ec_87 := inBand 1000000 5000000
theorem rule_fc44524b33ec_87 (fen : Nat) :
    check_fc44524b33ec_87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc44524b33ec_87 999999, check_fc44524b33ec_87 1000000, check_fc44524b33ec_87 5000000, check_fc44524b33ec_87 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十八条　有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令限期改正，予以警告；逾期未改正的，处二百元以上一千元以下罚款；有违法所得的，没收违法所得；情节严重的，责令停业：
（一）小餐饮、食品摊贩不符合本条例第四十四条规定条件的；
（二）小餐饮经营本条例第四十八条所列食品的；
（三）专门为中小学生、老年人提供集体托餐服务违反本条例第四十九规定的；
（四）食品摊贩经营本条例第五十一条所列食品的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_fc44524b33ec_88 := inBand 20000 100000
theorem rule_fc44524b33ec_88 (fen : Nat) :
    check_fc44524b33ec_88 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_fc44524b33ec_88 19999, check_fc44524b33ec_88 20000, check_fc44524b33ec_88 100000, check_fc44524b33ec_88 100001) =
    (false, true, true, false) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第八十九条　有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令限期改正；逾期未改正的，处一百元以上五百元以下罚款：
（一）食品小作坊违反本条例第四十条规定，未在生产加工场所的显著位置悬挂或者摆放食品小作坊登记证、食品从业人员健康证明和食品安全承诺书的；
（二）小餐饮、食品摊贩违反本条例第四十七条规定，未在经营场所、摊位的显著位置悬挂或者摆放信息公示卡、从业人员健康证明的。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_fc44524b33ec_89 := inBand 10000 50000
theorem rule_fc44524b33ec_89 (fen : Nat) :
    check_fc44524b33ec_89 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_fc44524b33ec_89 9999, check_fc44524b33ec_89 10000, check_fc44524b33ec_89 50000, check_fc44524b33ec_89 50001) =
    (false, true, true, false) := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第三十七条　违反本条例第十四条第一款第三项规定，在饮用水水源保护区和准保护区内设置易溶性、有毒有害废弃物暂存和转运站的，由县级以上人民政府环境保护主管部门责令停止违法行为，处以十万元以上五十万元以下的罚款。
违反本条例第十四条第一款第四项规定，在饮用水水源保护区和准保护区内施用高毒、高残留农药的，由县级以上人民政府农业部门责令停止违法行为，处以二千元以上一万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_18b619e11c8a_37 := inBand 10000000 50000000
theorem rule_18b619e11c8a_37 (fen : Nat) :
    check_18b619e11c8a_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_18b619e11c8a_37 9999999, check_18b619e11c8a_37 10000000, check_18b619e11c8a_37 50000000, check_18b619e11c8a_37 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第三十八条　违反本条例第十五条第一款第三项规定，在饮用水水源保护区内堆放化工原料、危险化学品、矿物油类以及有毒有害矿产品的，由县级以上人民政府环境保护主管部门责令停止违法行为，处以十万元以上五十万元以下的罚款。
违反本条例第十五条第一款第四项规定，在饮用水水源保护区内从事规模化畜禽养殖的，由县级以上人民政府环境保护主管部门责令停止违法行为，处以十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十五条第一款第五项规定，在饮用水水源保护区内从事经营性取土和采石（砂）等活动的，由县级以上人民政府水行政或者国土资源部门责令停止违法行为，依法没收违法所得，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_18b619e11c8a_38 := inBand 1000000 5000000
theorem rule_18b619e11c8a_38 (fen : Nat) :
    check_18b619e11c8a_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_18b619e11c8a_38 999999, check_18b619e11c8a_38 1000000, check_18b619e11c8a_38 5000000, check_18b619e11c8a_38 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第三十九条　违反本条例第十六条第一款第三项规定，在饮用水水源一级保护区内停靠与保护水源无关的机动船舶的，由县级以上人民政府交通运输部门或者海事管理机构责令驶离，并给予警告；仍不驶离或者多次停靠的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_18b619e11c8a_39 := inBand 200000 1000000
theorem rule_18b619e11c8a_39 (fen : Nat) :
    check_18b619e11c8a_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_18b619e11c8a_39 199999, check_18b619e11c8a_39 200000, check_18b619e11c8a_39 1000000, check_18b619e11c8a_39 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第四十条　县级以上人民政府、环境保护主管部门和其他有关部门、机构及其工作人员，在饮用水水源环境保护管理工作中违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人依法给予处分：
（一）未依法划定或者调整饮用水水源保护区的；
（二）未按照规定开展饮用水水源巡查、水质监测和评估的；
（三）未按照规定处置饮用水水源污染事故，造成严重后果的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「县级以上人民政府、环境保护主管部门和其他有关部门、机构及其工作人员，在饮用水水源环境保护管理工作中违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人依法给予处分：」
-/
def check_18b619e11c8a_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_18b619e11c8a_40 (x1 x2 x3 x4 : Bool) :
    check_18b619e11c8a_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_18b619e11c8a_40, and_assoc]
example : (check_18b619e11c8a_40 false false false false, check_18b619e11c8a_40 false false false true, check_18b619e11c8a_40 true false false false) =
    (false, true, true) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第二十四条　水环境一、二级保护区内除执行本条例第二十三条第一款规定外，还禁止下列行为：
（一）新建、扩建制革、化工、印染、电镀、酿造、水泥、石棉、玻璃等水污染严重的项目；
（二）新建、扩建除污水集中处理设施排污口以外的排污口。
禁止行为 · 「水环境一、二级保护区内除执行本条例第二十三条第一款规定外，还禁止下列行为：」
-/
def check_f2a9deaf6849_24 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f2a9deaf6849_24 (x1 x2 : Bool) :
    check_f2a9deaf6849_24 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f2a9deaf6849_24]
example : (check_f2a9deaf6849_24 false false, check_f2a9deaf6849_24 false true, check_f2a9deaf6849_24 true false) =
    (false, true, true) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第二十九条　禁止下列排放水污染物的行为：
（一）利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放；
（二）将废水稀释后排放；
（三）在雨污管道分离后利用雨水管道排放；
（四）将废水通过槽车、储水罐等运输工具或者容器转移出厂非法倾倒；
（五）擅自改变污水处理方式、不经过批准的排污口排放；
（六）法律、法规规定的其他禁止性行为。
禁止行为 · 「禁止下列排放水污染物的行为：」
-/
def check_f2a9deaf6849_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f2a9deaf6849_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f2a9deaf6849_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f2a9deaf6849_29, and_assoc]
example : (check_f2a9deaf6849_29 false false false false false false, check_f2a9deaf6849_29 false false false false false true, check_f2a9deaf6849_29 true false false false false false) =
    (false, true, true) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第五十四条　违反本条例第二十三条第一款第三项规定，在水环境一、二、三级保护区销售含磷洗涤用品的，由县级以上人民政府市场监督管理部门责令限期改正，处以二万元罚款。
违反本条例第二十三条第一款第四项规定，在水环境一、二、三级保护区围湖造地的，由县级以上人民政府水行政部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处一万元以上五万元以下的罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f2a9deaf6849_54 := inBand 1000000 5000000
theorem rule_f2a9deaf6849_54 (fen : Nat) :
    check_f2a9deaf6849_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f2a9deaf6849_54 999999, check_f2a9deaf6849_54 1000000, check_f2a9deaf6849_54 5000000, check_f2a9deaf6849_54 5000001) =
    (false, true, true, false) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第五十五条　有下列行为之一的，由县级以上人民政府责令拆除或者关闭：
（一）违反本条例第二十三条第一款第一项、第二项的规定，在水环境一、二、三级保护区新建化学制浆造纸企业，或者在水环境三级保护区新建制革、化工、印染、电镀、酿造、水泥、石棉、玻璃等水污染严重的小型项目的；
（二）违反本条例第二十三条第二款规定，未经同意在水环境三级保护区新建制革、化工、印染、电镀、酿造、水泥、石棉、玻璃等水污染严重的大中型项目的；
（三）违反本条例第二十四条第一项的规定，在水环境一、二级保护区新建、扩建制革、化工、印染、电镀、酿造、水泥、石棉、玻璃等水污染严重的项目的。
任一情形 · 「有下列行为之一的，由县级以上人民政府责令拆除或者关闭：」
-/
def check_f2a9deaf6849_55 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f2a9deaf6849_55 (x1 x2 x3 : Bool) :
    check_f2a9deaf6849_55 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f2a9deaf6849_55, and_assoc]
example : (check_f2a9deaf6849_55 false false false, check_f2a9deaf6849_55 false false true, check_f2a9deaf6849_55 true false false) =
    (false, true, true) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第五十六条　违反本条例第二十五条第一款第一项规定，在水环境一级保护区新建、扩建排放水污染物建设项目的，由省巢湖管理局责令停止违法行为，处以五十万元罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第二十五条第一款第四项、第五项规定，在水环境一级保护区从事网围、网箱养殖，或者利用机械吸螺、底拖网进行捕捞作业的，由省巢湖管理局责令停止违法行为，限期采取治理措施，消除污染，处以二万元以上十万元以下的罚款。
违反本条例第二十五条第一款第六项规定，在水环境一级保护区设立畜禽养殖场的，由县级以上人民政府责令拆除或者关闭。
违反本条例第二十五条第一款第七项规定，在水环境一级保护区从事水上餐饮经营的，由省巢湖管理局责令停止经营，或者提出处理意见，移交当地县级以上人民政府责令拆除或者关闭。
违反本条例第二十五条第一款第八项规定，在水环境一级保护区开垦、围垦、填埋等改变湿地用途的，由县级以上人民政府自然资源部门或者林业部门责令停止违法行为，没收违法所得，限期恢复，并处以非法所得的百分之十以上百分之五十以下的罚款；占用湿地的，由县级以上人民政府自然资源部门或者林业部门责令停止违法行为，限期治理或者恢复，并处以非法占用湿地每平方米十元以上三十元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_f2a9deaf6849_56 := inBand 2000000 10000000
theorem rule_f2a9deaf6849_56 (fen : Nat) :
    check_f2a9deaf6849_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f2a9deaf6849_56 1999999, check_f2a9deaf6849_56 2000000, check_f2a9deaf6849_56 10000000, check_f2a9deaf6849_56 10000001) =
    (false, true, true, false) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第五十九条　违反本条例第三十一条第一款规定，在合肥市公共排水设施覆盖区域内的排水单位和个人，未按照国家有关规定将污水排入公共排水设施，或者在雨水、污水分流地区将污水排入雨水管网的，由城市管理部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处以十万元以上二十万元以下罚款，对个人处以二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_f2a9deaf6849_59 := inBand 10000000 20000000
theorem rule_f2a9deaf6849_59 (fen : Nat) :
    check_f2a9deaf6849_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_f2a9deaf6849_59 9999999, check_f2a9deaf6849_59 10000000, check_f2a9deaf6849_59 20000000, check_f2a9deaf6849_59 20000001) =
    (false, true, true, false) := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文
第二十七条　违反本条例第九条第一款规定，在风景名胜区从事建设工程活动未经管委会审核的，由管委会责令停止建设、限期拆除，对个人处二万元以上五万元以下的罚款，对单位处二十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_f60178427837_27 := inBand 2000000 5000000
theorem rule_f60178427837_27 (fen : Nat) :
    check_f60178427837_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f60178427837_27 1999999, check_f60178427837_27 2000000, check_f60178427837_27 5000000, check_f60178427837_27 5000001) =
    (false, true, true, false) := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文
第二十八条　违反本条例第十六条第二款规定，未经管委会批准野外用火，或者森林高火险期内野外用火的，由管委会责令停止违法行为，给予警告，对个人并处一千元以上三千元以下的罚款，对单位并处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_f60178427837_28 := inBand 100000 300000
theorem rule_f60178427837_28 (fen : Nat) :
    check_f60178427837_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_f60178427837_28 99999, check_f60178427837_28 100000, check_f60178427837_28 300000, check_f60178427837_28 300001) =
    (false, true, true, false) := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文
第二十九条　违反本条例第十七条第一款规定，调运松科植物及其制品进入风景名胜区的，由管委会责令停止违法行为或者采取其他补救措施，对个人可以处一千元以上三千元以下的罚款，对单位可以处二万元以上五万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_f60178427837_29 := inBand 100000 300000
theorem rule_f60178427837_29 (fen : Nat) :
    check_f60178427837_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_f60178427837_29 99999, check_f60178427837_29 100000, check_f60178427837_29 300000, check_f60178427837_29 300001) =
    (false, true, true, false) := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文
第三十一条　违反本条例第二十五条第一款、第二款规定，不遵守风景名胜区游览秩序和安全制度，或者擅自进入未开发开放区域进行游览活动，擅自进行探险、攀岩等影响景区资源安全和人身安全的活动，由管委会责令改正；拒不改正的，给予警告或者一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_f60178427837_31 := inBand 100000 300000
theorem rule_f60178427837_31 (fen : Nat) :
    check_f60178427837_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_f60178427837_31 99999, check_f60178427837_31 100000, check_f60178427837_31 300000, check_f60178427837_31 300001) =
    (false, true, true, false) := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文
第三十二条　违反本条例的规定，管委会有下列行为之一的，由黄山市人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）超过允许容量接纳旅游者或者在没有安全保障的区域开展游览活动的；
（二）未设置风景名胜区标志和路标、安全警示等标牌的；
（三）以营利为目的从事经营活动的；
（四）审核同意在风景名胜区内进行不符合风景名胜区规划的建设活动的；
（五）违反风景名胜区规划进行违章建设、损毁景物的；
（六）其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「违反本条例的规定，管委会有下列行为之一的，由黄山市人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_f60178427837_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f60178427837_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f60178427837_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f60178427837_32, and_assoc]
example : (check_f60178427837_32 false false false false false false, check_f60178427837_32 false false false false false true, check_f60178427837_32 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
