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

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文
第三十三条　各级人民政府、有关部门及其工作人员在乡村旅游促进工作中，有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他责任人员依法给予处分或者其他处理：
（一）未依法实施监督管理的；
（二）未依法配合监督管理，造成不良后果的；
（三）未依法及时受理检举、投诉和控告或者未及时进行处理的；
（四）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「各级人民政府、有关部门及其工作人员在乡村旅游促进工作中，有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他责任人员依法给予处分或者其他处理：」
-/
def check_3e788260db51_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3e788260db51_33 (x1 x2 x3 x4 : Bool) :
    check_3e788260db51_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3e788260db51_33, and_assoc]
example : (check_3e788260db51_33 false false false false, check_3e788260db51_33 false false false true, check_3e788260db51_33 true false false false) =
    (false, true, true) := by decide

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文
第三十四条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_3e788260db51_34 := reached 20241201
theorem rule_3e788260db51_34 (d : Nat) (h : check_3e788260db51_34 d) (later : Nat) (le : d ≤ later) :
    check_3e788260db51_34 later := reached_later h le
example : ¬ check_3e788260db51_34 20241130 ∧ check_3e788260db51_34 20241201 := by
  unfold check_3e788260db51_34 reached
  decide

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文
第四条　乡镇人民政府、街道办事处应当自行政规范性文件公布之日起十五日内，按照规定的格式和要求制作并向乡镇人民代表大会主席团、人大街道工委报送下列备案材料：
（一）备案报告；
（二）行政规范性文件正式文本；
（三）起草情况说明，包括制定必要性、起草过程、主要事项和公平竞争审查、合法性审查情况等内容。
乡镇人民代表大会主席团、人大街道工委应当自收到备案材料之日起三个工作日内进行形式审查。对符合备案要求的，予以登记；对不符合备案要求的，暂缓办理登记，并通知乡镇人民政府、街道办事处在五个工作日内补充报送或者重新报送；对不属于备案范围的，予以退回并书面说明理由。
乡镇人民代表大会主席团、人大街道工委应当做好行政规范性文件主动审查具体工作，细化审查内容，突出审查重点，提高主动审查质量和效率。
日数余量 · 「自行政规范性文件公布之日起十五日内」
-/
def check_b1d85655ba10_4 := remaining .day 15
theorem rule_b1d85655ba10_4 (used : Nat) :
    (∃ r : Int, check_b1d85655ba10_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b1d85655ba10_4 .day 14, check_b1d85655ba10_4 .day 15, check_b1d85655ba10_4 .day 16, check_b1d85655ba10_4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文
第九条　乡镇人民代表大会主席团、人大街道工委在开展备案审查工作时，乡镇人民政府、街道办事处应当予以配合，并根据要求说明相关情况或者提供相关材料。
乡镇人民代表大会主席团、人大街道工委认为乡镇街道行政规范性文件存在本规定第六条所列不适当情形之一的，应当与乡镇人民政府、街道办事处沟通，建议及时修改或者废止。乡镇人民政府、街道办事处同意修改或者废止的，应当暂停执行该行政规范性文件或者其中相应规定，并在十五日内提出书面处理计划和完成时限。
行政规范性文件明显违反法律、法规规定的，乡镇人民代表大会主席团、人大街道工委应当通知乡镇人民政府、街道办事处立即停止执行该行政规范性文件，或者立即停止执行其中明显违反法律、法规的规定。
乡镇人民代表大会主席团、人大街道工委认为乡镇街道行政规范性文件存在本规定第七条所列不规范情形之一的，应当函告乡镇人民政府、街道办事处予以提醒，提出意见和建议。
日数余量 · 「十五日内」
-/
def check_b1d85655ba10_9 := remaining .day 15
theorem rule_b1d85655ba10_9 (used : Nat) :
    (∃ r : Int, check_b1d85655ba10_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b1d85655ba10_9 .day 14, check_b1d85655ba10_9 .day 15, check_b1d85655ba10_9 .day 16, check_b1d85655ba10_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文
第十条　经沟通，乡镇人民政府、街道办事处不同意修改、废止行政规范性文件或者没有提出书面处理计划和完成时限的，乡镇人民代表大会主席团、人大街道工委可以发出要求修改或者废止行政规范性文件的书面审查意见。乡镇人民政府、街道办事处应当在收到书面审查意见之日起十五日内作出书面回复；同意修改或者废止的，应当提出书面处理计划和完成时限。
乡镇人民政府不同意书面审查意见或者未按照书面处理计划修改、废止行政规范性文件的，乡镇人民代表大会主席团应当依法提出撤销或者要求修改、废止、清理有关行政规范性文件的议案，提请乡镇人民代表大会审议作出决定。
街道办事处不同意书面审查意见或者未按照书面处理计划修改、废止行政规范性文件的，人大街道工委应当向区县人民代表大会常务委员会提出书面报告。区县人民代表大会常务委员会认为街道办事处行政规范性文件存在不适当情形的，应当要求本级人民政府予以改变或者撤销。
日数余量 · 「十五日内」
-/
def check_b1d85655ba10_10 := remaining .day 15
theorem rule_b1d85655ba10_10 (used : Nat) :
    (∃ r : Int, check_b1d85655ba10_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b1d85655ba10_10 .day 14, check_b1d85655ba10_10 .day 15, check_b1d85655ba10_10 .day 16, check_b1d85655ba10_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文
第十五条　本规定自2025年7月1日起施行。
施行日 · 「本规定自2025年7月1日起施行。」
-/
def check_b1d85655ba10_15 := reached 20250701
theorem rule_b1d85655ba10_15 (d : Nat) (h : check_b1d85655ba10_15 d) (later : Nat) (le : d ≤ later) :
    check_b1d85655ba10_15 later := reached_later h le
example : ¬ check_b1d85655ba10_15 20250630 ∧ check_b1d85655ba10_15 20250701 := by
  unfold check_b1d85655ba10_15 reached
  decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第七条　本市实行犬只狂犬病免疫制度。犬只出生满三个月后的十五日内或者狂犬病免疫有效期届满前三十日内，养犬人应当为犬只接种狂犬病疫苗，取得犬只狂犬病免疫证明。
农业农村部门应当按照方便接种、合理分布的原则确定犬只狂犬病免疫接种点，并向社会公布。
日数余量 · 「十五日内」
-/
def check_cc49ff1c59b4_7 := remaining .day 15
theorem rule_cc49ff1c59b4_7 (used : Nat) :
    (∃ r : Int, check_cc49ff1c59b4_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cc49ff1c59b4_7 .day 14, check_cc49ff1c59b4_7 .day 15, check_cc49ff1c59b4_7 .day 16, check_cc49ff1c59b4_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第八条　本市实行犬只准养登记制度。养犬人应当到犬只准养登记服务点或者登录养犬管理信息平台申请办理犬只准养登记。
个人申请养犬应当符合以下条件：
（一）具有完全民事行为能力；
（二）具有本市户籍或者已办理居住登记；
（三）独户居住；
（四）所养犬只符合准养条件，并持有犬只狂犬病免疫证明；
（五）无遗弃、虐待犬只的处罚记录；
（六）两年内无犬只被没收。
单位申请养犬应当能够独立承担民事责任，拥有固定且独立场所，配备犬笼、犬舍、围墙等封闭安全防护设施，安排专人饲养和管理犬只，并符合本条第二款第四项至第六项的规定。
综合行政执法部门应当自收到犬只准养登记申请之日起三个工作日内完成审核；符合条件的，准予登记并及时发放犬牌、植入电子身份标识。
违反本条第一款规定，养犬人未申请办理犬只准养登记的，由综合行政执法部门责令改正，对个人处二百元以上五百元以下罚款；对单位处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_cc49ff1c59b4_8 := inBand 20000 50000
theorem rule_cc49ff1c59b4_8 (fen : Nat) :
    check_cc49ff1c59b4_8 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_cc49ff1c59b4_8 19999, check_cc49ff1c59b4_8 20000, check_cc49ff1c59b4_8 50000, check_cc49ff1c59b4_8 50001) =
    (false, true, true, false) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第九条　犬只准养登记有效期至犬只狂犬病免疫有效期届满之日。养犬人需要继续养犬的，应当申请办理延续登记。未申请办理延续登记的，综合行政执法部门应当注销其犬只准养登记。
发生养犬信息变更、犬只失踪或者死亡等情形的，养犬人应当自相关情形发生之日起三十日内，到犬只准养登记服务点或者登录养犬管理信息平台，申请办理变更登记或者注销登记。违反规定的，由综合行政执法部门责令改正，对个人处五十元以上二百元以下罚款；对单位处二百元以上五百元以下罚款。
禁止通过提供虚假材料或者其他不正当手段取得犬只准养登记。违反规定的，由综合行政执法部门撤销登记，对个人处二百元以上一千元以下罚款；对单位处一千元以上三千元以下罚款。
禁止伪造、变造、转让、出借犬牌。违反规定的，由综合行政执法部门处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_cc49ff1c59b4_9 := inBand 5000 20000
theorem rule_cc49ff1c59b4_9 (fen : Nat) :
    check_cc49ff1c59b4_9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cc49ff1c59b4_9 4999, check_cc49ff1c59b4_9 5000, check_cc49ff1c59b4_9 20000, check_cc49ff1c59b4_9 20001) =
    (false, true, true, false) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第十条　重点管理区内个人养犬的，每一户籍且每一固定住所限养一只；单位养犬的，每个单位限养一只。
重点管理区内准养犬只繁殖幼犬的，养犬人应当在幼犬出生后三个月内将超过限养数量的犬只自行处理。
重点管理区内禁止饲养、繁殖、经营烈性犬、大型犬。禁养犬名录和标准由市公安机关会同市农业农村部门确定，并向社会公布。
违反本条第一款规定，超过限养数量的，由综合行政执法部门责令限期改正；逾期不改正的，没收其超过限养数量的犬只，每超养一只并处二百元以上五百元以下罚款。
违反本条第三款规定，在重点管理区饲养、繁殖、经营烈性犬、大型犬的，由公安机关责令限期改正；逾期不改正的，没收犬只，并处五百元以上二千元以下罚款。
残疾人饲养导盲、导听和扶助等服务犬只的，不受本条第一款、第三款规定限制。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_cc49ff1c59b4_10 := inBand 20000 50000
theorem rule_cc49ff1c59b4_10 (fen : Nat) :
    check_cc49ff1c59b4_10 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_cc49ff1c59b4_10 19999, check_cc49ff1c59b4_10 20000, check_cc49ff1c59b4_10 50000, check_cc49ff1c59b4_10 50001) =
    (false, true, true, false) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第十一条　养犬人应当遵守下列行为规范：
（一）不得干扰他人正常生活，犬吠干扰他人时，采取有效措施即时制止；
（二）不得放任或者驱使犬只恐吓、伤害他人；
（三）不得遗弃、虐待犬只；
（四）不得利用道路、桥梁、地下通道、绿地等公共场所以及楼顶、楼道、电梯间、开放式露台等建筑物共有部分饲养犬只；
（五）不得实施其他违反法律、法规规定的养犬行为。
违反本条第一款第三项、第四项规定之一的，由综合行政执法部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_cc49ff1c59b4_11 := inBand 20000 100000
theorem rule_cc49ff1c59b4_11 (fen : Nat) :
    check_cc49ff1c59b4_11 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cc49ff1c59b4_11 19999, check_cc49ff1c59b4_11 20000, check_cc49ff1c59b4_11 100000, check_cc49ff1c59b4_11 100001) =
    (false, true, true, false) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第十二条　重点管理区内携犬出户的，应当遵守以下规范：
（一）为犬只佩戴犬牌；
（二）由完全民事行为能力人以束犬绳全程牵引，束犬绳长度不得超过1.8米，或者装入犬笼、犬袋，做好安全防范；
（三）及时清除犬只便溺；
（四）主动约束犬只避让儿童、老年人、残疾人、孕妇；
（五）在楼道、电梯及人员密集场所，采取收紧束犬绳或者怀抱犬只等安全措施；
（六）法律、法规的其他有关规定。
一般管理区内的烈性犬、大型犬应当圈养或者拴养，不得进入重点管理区；因诊疗等原因需要进入重点管理区的，应当装入犬笼。一般管理区内，携烈性犬、大型犬出户应当遵守前款第一项、第二项规定，并为犬只佩戴嘴套，主动约束犬只避让他人。
违反本条第一款第一项规定的，由综合行政执法部门责令改正，处五十元以上二百元以下罚款。
违反本条第一款第三项规定的，由综合行政执法部门责令改正，处二十元以上五十元以下罚款。
违反本条第二款规定，携带烈性犬、大型犬进入重点管理区的，由公安机关责令改正，处二百元以上一千元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_cc49ff1c59b4_12 := inBand 5000 20000
theorem rule_cc49ff1c59b4_12 (fen : Nat) :
    check_cc49ff1c59b4_12 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cc49ff1c59b4_12 4999, check_cc49ff1c59b4_12 5000, check_cc49ff1c59b4_12 20000, check_cc49ff1c59b4_12 20001) =
    (false, true, true, false) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第十三条　禁止携带犬只进入托儿所、幼儿园、中小学校、医院以及商场、宾馆、饭店等人员密集场所的室内区域，或者乘坐公共交通工具。
在重大节日或者举办大型活动期间，市、区县人民政府或者经其授权的部门可以划定临时禁止携犬进入的区域。
禁止携犬进入的区域，应当设置明显标志。
违反本条第一款、第二款规定，携犬进入禁止区域的，由综合行政执法部门责令改正，处二百元以上一千元以下罚款。
残疾人携带导盲、导听和扶助等服务犬只进入禁止区域的，不受本条第一款、第二款规定限制。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_cc49ff1c59b4_13 := inBand 20000 100000
theorem rule_cc49ff1c59b4_13 (fen : Nat) :
    check_cc49ff1c59b4_13 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cc49ff1c59b4_13 19999, check_cc49ff1c59b4_13 20000, check_cc49ff1c59b4_13 100000, check_cc49ff1c59b4_13 100001) =
    (false, true, true, false) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第十八条　本规定自2022年1月1日起施行。
施行日 · 「本规定自2022年1月1日起施行。」
-/
def check_cc49ff1c59b4_18 := reached 20220101
theorem rule_cc49ff1c59b4_18 (d : Nat) (h : check_cc49ff1c59b4_18 d) (later : Nat) (le : d ≤ later) :
    check_cc49ff1c59b4_18 later := reached_later h le
example : ¬ check_cc49ff1c59b4_18 20211231 ∧ check_cc49ff1c59b4_18 20220101 := by
  unfold check_cc49ff1c59b4_18 reached
  decide

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文
第三十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_c6dcdc1f69a7_32 := reached 20250501
theorem rule_c6dcdc1f69a7_32 (d : Nat) (h : check_c6dcdc1f69a7_32 d) (later : Nat) (le : d ≤ later) :
    check_c6dcdc1f69a7_32 later := reached_later h le
example : ¬ check_c6dcdc1f69a7_32 20250430 ∧ check_c6dcdc1f69a7_32 20250501 := by
  unfold check_c6dcdc1f69a7_32 reached
  decide

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文
第十一条　城乡社区体育健身设施管理单位应当履行下列日常管理职责：
（一）建立健全管理维护制度和服务规范，公布体育健身设施开放时间、维护责任人和联系方式；
（二）使用符合有关标准和要求的体育健身设施，并定期检查、维护、更换，保证设施的安全、完好和正常使用；
（三）在醒目位置标明体育健身设施的使用方法和安全提示等事项；
（四）对损坏体育健身设施、妨碍体育健身设施正常使用的行为及时予以劝阻；
（五）法律、法规规定的其他职责。
行政村（社区）级公共体育健身设施管理单位应当在设施投入使用之日或者设施工程竣工验收合格之日起三十日内，将名称、地址、服务项目等内容，向区县体育主管部门备案。
日数余量 · 「三十日内」
-/
def check_62ccfc1bdc97_11 := remaining .day 30
theorem rule_62ccfc1bdc97_11 (used : Nat) :
    (∃ r : Int, check_62ccfc1bdc97_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_62ccfc1bdc97_11 .day 29, check_62ccfc1bdc97_11 .day 30, check_62ccfc1bdc97_11 .day 31, check_62ccfc1bdc97_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文
第十四条　任何单位和个人都有权向体育主管部门或者其他有关单位投诉、举报城乡社区体育健身设施规划、建设、使用和管理方面的违法行为。
体育主管部门或者其他有关单位应当及时对投诉、举报进行调查核实，并在三个工作日内答复；情况复杂的，应当在十五个工作日内答复。
工作日数余量 · 「三个工作日内」
-/
def check_62ccfc1bdc97_14 := remaining .workday 3
theorem rule_62ccfc1bdc97_14 (used : Nat) :
    (∃ r : Int, check_62ccfc1bdc97_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_62ccfc1bdc97_14 .workday 2, check_62ccfc1bdc97_14 .workday 3, check_62ccfc1bdc97_14 .workday 4, check_62ccfc1bdc97_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文
第十九条　各级人民政府、有关部门及其工作人员在城乡社区体育健身设施管理工作中，有下列行为之一的，由有权机关责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分或者其他处理：
（一）未依法实施或者配合监督管理，造成不良后果的；
（二）未依法及时受理投诉、举报，或者未及时处理反馈的；（三）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「各级人民政府、有关部门及其工作人员在城乡社区体育健身设施管理工作中，有下列行为之一的，由有权机关责令改正，对负有责任的主管人员和其他直接责任人员依法给予处分或者其他处理：」
-/
def check_62ccfc1bdc97_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_62ccfc1bdc97_19 (x1 x2 x3 : Bool) :
    check_62ccfc1bdc97_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_62ccfc1bdc97_19, and_assoc]
example : (check_62ccfc1bdc97_19 false false false, check_62ccfc1bdc97_19 false false true, check_62ccfc1bdc97_19 true false false) =
    (false, true, true) := by decide

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文
第二十条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_62ccfc1bdc97_20 := reached 20250501
theorem rule_62ccfc1bdc97_20 (d : Nat) (h : check_62ccfc1bdc97_20 d) (later : Nat) (le : d ≤ later) :
    check_62ccfc1bdc97_20 later := reached_later h le
example : ¬ check_62ccfc1bdc97_20 20250430 ∧ check_62ccfc1bdc97_20 20250501 := by
  unfold check_62ccfc1bdc97_20 reached
  decide

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文
第十三条　用于吸附工艺处理挥发性有机物的活性炭产品或者其包装上应当标明规格、技术指标以及所含主要成份的名称、含量。生态环境、市场监督管理等部门应当对生产、销售、使用的活性炭规格、技术指标进行监督检查。
企业事业单位和其他生产经营者使用活性炭处理挥发性有机物，应当符合国家、省相关标准和技术要求。
违反本条第二款规定，使用活性炭的技术指标、填充量或者更换周期未达到国家、省相关标准和技术要求的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_7dcdbfa21c99_13 := inBand 2000000 20000000
theorem rule_7dcdbfa21c99_13 (fen : Nat) :
    check_7dcdbfa21c99_13 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_7dcdbfa21c99_13 1999999, check_7dcdbfa21c99_13 2000000, check_7dcdbfa21c99_13 20000000, check_7dcdbfa21c99_13 20000001) =
    (false, true, true, false) := by decide

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文
第十八条　运输煤炭、垃圾、渣土、砂石、土方、灰浆、混凝土等散装、流体物料的车辆，应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定时间和路线行驶。
装卸、输送物料应当采取密闭或者吸尘、喷淋等方式控制扬尘排放。
公路、城市道路、广场、停车场等公共区域以及工业园区、厂区、港口、码头、道路货物运输站场，应当保持路面整洁，推行清洁动力机械化清扫等低尘作业方式。
违反本条第一款规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆、混凝土等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由生态环境主管部门、交通运输主管部门按照各自职责责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
违反本条第二款规定，装卸、输送物料未采取密闭或者吸尘、喷淋等方式控制扬尘排放的，由生态环境主管部门、交通运输主管部门按照各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7dcdbfa21c99_18 := inBand 200000 2000000
theorem rule_7dcdbfa21c99_18 (fen : Nat) :
    check_7dcdbfa21c99_18 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7dcdbfa21c99_18 199999, check_7dcdbfa21c99_18 200000, check_7dcdbfa21c99_18 2000000, check_7dcdbfa21c99_18 2000001) =
    (false, true, true, false) := by decide

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文
第二十一条　在未配套设立专用烟道的商住综合楼内产生油烟、异味、废气的已建餐饮服务项目，应当加装专用烟道。无法加装专用烟道的，由综合行政执法部门责令限期搬迁。
排放油烟的餐饮服务业经营者应当安装油烟净化设施并定期清洗维护，保持其正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。禁止将油烟直接排入下水道。
排放油烟的餐饮服务业经营者应当至少每季度对油烟净化设施进行一次清洗维护并记录。
违反本条第二款规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由生态环境主管部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7dcdbfa21c99_21 := inBand 500000 5000000
theorem rule_7dcdbfa21c99_21 (fen : Nat) :
    check_7dcdbfa21c99_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7dcdbfa21c99_21 499999, check_7dcdbfa21c99_21 500000, check_7dcdbfa21c99_21 5000000, check_7dcdbfa21c99_21 5000001) =
    (false, true, true, false) := by decide

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文
第十三条　在太湖溇港遗产保护利用专项规划确定的保护区内，任何单位和个人不得有下列行为：
（一）擅自占用、填埋、阻塞、开挖溇港、横塘、湖漾；
（二）擅自移动、遮挡、涂改或者损毁太湖溇港遗产保护标志、界桩；
（三）在核心保护区内建设住宅、商业用房、办公用房、厂房；
（四）其他破坏或者妨害太湖溇港遗产保护的行为。
禁止行为 · 「在太湖溇港遗产保护利用专项规划确定的保护区内，任何单位和个人不得有下列行为：」
-/
def check_4757eb847b6e_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4757eb847b6e_13 (x1 x2 x3 x4 : Bool) :
    check_4757eb847b6e_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4757eb847b6e_13, and_assoc]
example : (check_4757eb847b6e_13 false false false false, check_4757eb847b6e_13 false false false true, check_4757eb847b6e_13 true false false false) =
    (false, true, true) := by decide

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文
第二十二条　市、区县人民政府，有关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分或者其他处理：
（一）违反本条例第十五条第二款规定，未组织保护清单的调查、编制、修订工作的；
（二）因保护和管理不善，致使列入保护清单的太湖溇港遗产要素损毁的；
（三）其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「市、区县人民政府，有关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分或者其他处理：」
-/
def check_4757eb847b6e_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4757eb847b6e_22 (x1 x2 x3 : Bool) :
    check_4757eb847b6e_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4757eb847b6e_22, and_assoc]
example : (check_4757eb847b6e_22 false false false, check_4757eb847b6e_22 false false true, check_4757eb847b6e_22 true false false) =
    (false, true, true) := by decide

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文
第二十四条　本条例自2022年6月20日起施行。
施行日 · 「本条例自2022年6月20日起施行。」
-/
def check_4757eb847b6e_24 := reached 20220620
theorem rule_4757eb847b6e_24 (d : Nat) (h : check_4757eb847b6e_24 d) (later : Nat) (le : d ≤ later) :
    check_4757eb847b6e_24 later := reached_later h le
example : ¬ check_4757eb847b6e_24 20220619 ∧ check_4757eb847b6e_24 20220620 := by
  unfold check_4757eb847b6e_24 reached
  decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第十一条　巡游车经营者有下列情形之一的，由交通运输主管部门收回相应的巡游车营运权：
（一）取得营运权后无正当理由超过一百八十日未投入符合要求车辆营运的；
（二）出租、擅自转让营运权的；
（三）营运权期限届满未申请延续或者未被准予延续的；
（四）车辆营运证被依法吊销的；
（五）法律、法规规定或者经营协议约定的其他情形。
任一情形 · 「巡游车经营者有下列情形之一的，由交通运输主管部门收回相应的巡游车营运权：」
-/
def check_7a0e1e066337_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7a0e1e066337_11 (x1 x2 x3 x4 x5 : Bool) :
    check_7a0e1e066337_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7a0e1e066337_11, and_assoc]
example : (check_7a0e1e066337_11 false false false false false, check_7a0e1e066337_11 false false false false true, check_7a0e1e066337_11 true false false false false) =
    (false, true, true) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第十二条　申请巡游车经营许可的，应当符合《浙江省道路运输条例》规定的条件。
申请网约车经营许可的，应当符合下列条件：
（一）具有企业法人资格；
（二）具备符合规定的线上服务能力，并且在本行政区域内有相应服务机构及服务能力；
（三）网络服务数据按照规定接入交通运输主管部门监管平台；
（四）有健全的经营管理、安全生产管理、服务质量保障等制度；
（五）法律、法规规定的其他条件。
全部条件 · 「申请网约车经营许可的，应当符合下列条件：」
-/
def check_7a0e1e066337_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7a0e1e066337_12 (x1 x2 x3 x4 x5 : Bool) :
    check_7a0e1e066337_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7a0e1e066337_12, and_assoc]
example : (check_7a0e1e066337_12 true true true true true, check_7a0e1e066337_12 true true true true false, check_7a0e1e066337_12 false true true true true) =
    (true, false, false) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第十三条　申请办理客运出租汽车营运证的车辆，应当符合下列条件：
（一）具有本市机动车号牌的七座及以下乘用车，车辆登记使用性质为“出租客运”或者“预约出租客运”；
（二）符合安全和环保标准，参数、性能、车况等要求符合交通运输主管部门的规定；
（三）依照法律、行政法规投保营运车辆强制保险；
（四）安装具有行驶记录功能的卫星定位终端设备、智能视频监控报警装置；
（五）巡游车车身按照规定喷刷车辆标志色，设置顶灯和专用待租、暂停营业的标志，安装计价器，在醒目位置标明起步价和车公里运价等运费标准、经营者名称或者姓名以及监督电话；
（六）法律、法规规定的其他条件。
全部条件 · 「申请办理客运出租汽车营运证的车辆，应当符合下列条件：」
-/
def check_7a0e1e066337_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_7a0e1e066337_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7a0e1e066337_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_7a0e1e066337_13, and_assoc]
example : (check_7a0e1e066337_13 true true true true true true, check_7a0e1e066337_13 true true true true true false, check_7a0e1e066337_13 false true true true true true) =
    (true, false, false) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第十六条　申请办理客运出租汽车驾驶员从业资格证的，应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历，最近连续三个记分周期内无记满十二分记录；
（二）无暴力犯罪、危险驾驶犯罪、交通肇事犯罪记录，无吸毒记录，无饮酒后驾驶记录；
（三）年龄不超过六十五周岁；
（四）客运出租汽车驾驶员从业资格考试合格；
（五）法律、法规规定的其他条件。
全部条件 · 「申请办理客运出租汽车驾驶员从业资格证的，应当符合下列条件：」
-/
def check_7a0e1e066337_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7a0e1e066337_16 (x1 x2 x3 x4 x5 : Bool) :
    check_7a0e1e066337_16 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7a0e1e066337_16, and_assoc]
example : (check_7a0e1e066337_16 true true true true true, check_7a0e1e066337_16 true true true true false, check_7a0e1e066337_16 false true true true true) =
    (true, false, false) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第三十六条　任何单位或者个人在巡游车以外的车辆上喷刷巡游车外观，使用顶灯、计价器和专用待租、暂停营业标志等巡游车专用营运设备的，由交通运输主管部门责令改正；拒不改正的，没收巡游车专用营运设备，按每辆车处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_7a0e1e066337_36 := inBand 100000 300000
theorem rule_7a0e1e066337_36 (fen : Nat) :
    check_7a0e1e066337_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_7a0e1e066337_36 99999, check_7a0e1e066337_36 100000, check_7a0e1e066337_36 300000, check_7a0e1e066337_36 300001) =
    (false, true, true, false) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第三十八条　网约车平台经营者有下列行为之一的，由交通运输主管部门责令改正，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款：
（一）未向社会公布计价规则的；
（二）未向乘客如实提供驾驶员基本信息、车辆号牌及服务评价结果的；
（三）不配合相关部门依法调取查阅相关数据信息的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_7a0e1e066337_38 := inBand 500000 1000000
theorem rule_7a0e1e066337_38 (fen : Nat) :
    check_7a0e1e066337_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7a0e1e066337_38 499999, check_7a0e1e066337_38 500000, check_7a0e1e066337_38 1000000, check_7a0e1e066337_38 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第三十九条　聚合平台接入未取得交通运输主管部门许可的网约车平台经营者的，由交通运输主管部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7a0e1e066337_39 := inBand 1000000 3000000
theorem rule_7a0e1e066337_39 (fen : Nat) :
    check_7a0e1e066337_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7a0e1e066337_39 999999, check_7a0e1e066337_39 1000000, check_7a0e1e066337_39 3000000, check_7a0e1e066337_39 3000001) =
    (false, true, true, false) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第四十条　客运出租汽车驾驶员有下列行为之一的，由交通运输主管部门责令改正，处二百元以上二千元以下罚款：
（一）车辆营运设备损毁或者失效时仍然从事营运活动的；
（二）巡游车驾驶员离开车辆招揽乘客的；
（三）网约车驾驶员在巡游车专用通道候客、揽客的。
客运出租汽车驾驶员侮辱或者殴打乘客、管理人员，受到行政拘留处罚或者被追究刑事责任的，由交通运输主管部门吊销其从业资格证。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7a0e1e066337_40 := inBand 20000 200000
theorem rule_7a0e1e066337_40 (fen : Nat) :
    check_7a0e1e066337_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7a0e1e066337_40 19999, check_7a0e1e066337_40 20000, check_7a0e1e066337_40 200000, check_7a0e1e066337_40 200001) =
    (false, true, true, false) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文
第四十一条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_7a0e1e066337_41 := reached 20231001
theorem rule_7a0e1e066337_41 (d : Nat) (h : check_7a0e1e066337_41 d) (later : Nat) (le : d ≤ later) :
    check_7a0e1e066337_41 later := reached_later h le
example : ¬ check_7a0e1e066337_41 20230930 ∧ check_7a0e1e066337_41 20231001 := by
  unfold check_7a0e1e066337_41 reached
  decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文
第十五条　住宅小区配套建设的居家养老服务用房经验收合格后，建设单位应当按照土地使用权出让合同等约定移交给乡镇人民政府、街道办事处，并协助办理不动产登记。乡镇人民政府、街道办事处应当在接收后十五个工作日内，将移交信息报送区县民政部门。
配套建设的居家养老服务用房不得擅自改变用途或者拆除。因城乡建设需要，经依法批准改变用途或者拆除的，应当按照不少于原建筑面积原地重建或者就近建设、置换。
工作日数余量 · 「十五个工作日内」
-/
def check_0f1d40b64078_15 := remaining .workday 15
theorem rule_0f1d40b64078_15 (used : Nat) :
    (∃ r : Int, check_0f1d40b64078_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0f1d40b64078_15 .workday 14, check_0f1d40b64078_15 .workday 15, check_0f1d40b64078_15 .workday 16, check_0f1d40b64078_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文
第四十二条　违反本条例第十五条第二款规定，擅自改变居家养老服务用房用途的，由自然资源和规划部门责令限期改正，没收违法所得，对个人处二千元以上二万元以下罚款，对单位处一万元以上十万元以下罚款。
擅自拆除居家养老服务用房的，由民政部门责令限期改正，逾期不改正的，处五万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0f1d40b64078_42 := inBand 200000 2000000
theorem rule_0f1d40b64078_42 (fen : Nat) :
    check_0f1d40b64078_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0f1d40b64078_42 199999, check_0f1d40b64078_42 200000, check_0f1d40b64078_42 2000000, check_0f1d40b64078_42 2000001) =
    (false, true, true, false) := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文
第四十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_0f1d40b64078_44 := reached 20230101
theorem rule_0f1d40b64078_44 (d : Nat) (h : check_0f1d40b64078_44 d) (later : Nat) (le : d ≤ later) :
    check_0f1d40b64078_44 later := reached_later h le
example : ¬ check_0f1d40b64078_44 20221231 ∧ check_0f1d40b64078_44 20230101 := by
  unfold check_0f1d40b64078_44 reached
  decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第十条　市容和环境卫生责任区责任人应当履行下列责任：
（一）保持责任区内环境卫生清洁，无暴露垃圾、废弃物、粪便、污水和蚊蝇孳生地；
（二）保持责任区内市容整洁有序，无乱设摊、乱搭建、乱堆放、乱停车、乱张贴、乱刻画、乱吊挂、乱晾晒等现象；
（三）维护责任区内建筑物外立面、招牌标识、绿化设施等整洁、完好；
（四）按照规定在责任区内设置环境卫生设施，保持设施整洁、完好；
（五）法律、法规、规章规定的其他市容和环境卫生责任。
责任人违反前款第一、二、三、四项规定，不履行市容和环境卫生责任的，责令限期改正；逾期不改正的，对单位处五百元以上三千元以下的罚款，对个人处五十元以上三百元以下的罚款。法律、行政法规、省的地方性法规和本条例另有规定的，依照规定处罚。
责任人为市容环境卫生行政主管部门、镇（乡）人民政府、街道办事处的，由所在单位或者上级主管部门对直接负责的主管人员给予处理。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_772446791586_10 := inBand 50000 300000
theorem rule_772446791586_10 (fen : Nat) :
    check_772446791586_10 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_772446791586_10 49999, check_772446791586_10 50000, check_772446791586_10 300000, check_772446791586_10 300001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第十五条　禁止擅自设置车挡、地桩、地锁等障碍物占用道路公共停车泊位。
违反前款规定的，由公安机关交通管理、综合行政执法部门按照各自职责责令拆除，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_772446791586_15 := inBand 50000 500000
theorem rule_772446791586_15 (fen : Nat) :
    check_772446791586_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_772446791586_15 49999, check_772446791586_15 50000, check_772446791586_15 500000, check_772446791586_15 500001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第十七条　城市道路路面出现坍塌、坑漕、水毁、隆起等损毁情况，按照有关技术规范需要修复的，养护、维修责任单位应当在发现或者接报后七日内修复，因损毁严重无法在七日内修复的，由市政工程主管部门确定修复期限。
城市道路和其他公共场地上设置的井（箱）盖、雨箅丢失、破损、移位的，产权单位或者管理单位发现或者接报后应当立即补缺、修复；无法立即补缺、修复的，应当采取有效的安全防护措施，并在二十四小时内进行补缺、修复。
违反第二款规定的，责令限期改正，可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_772446791586_17 := inBand 200000 2000000
theorem rule_772446791586_17 (fen : Nat) :
    check_772446791586_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_772446791586_17 199999, check_772446791586_17 200000, check_772446791586_17 2000000, check_772446791586_17 2000001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第十九条　禁止在树木、地面、杆架、建（构）筑物、道路附着物或者其他设施上任意刻画、喷（涂）写、张贴。
违反前款规定的，责令限期清除；逾期不清除的，对刻画、喷（涂）写、张贴者可以处五十元以上三百元以下的罚款，对张贴组织者可以处五百元以上三千元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
采取覆盖、替换方式清除的，应当与原材质色彩保持一致。
刻画、喷（涂）写、张贴的内容违法且公布通信工具号码的，综合行政执法部门发现后应当通知电信业务经营者；电信业务经营者应当依照电信管理法律、法规的规定和电信服务合同的约定及时处理。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_772446791586_19 := inBand 5000 30000
theorem rule_772446791586_19 (fen : Nat) :
    check_772446791586_19 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_772446791586_19 4999, check_772446791586_19 5000, check_772446791586_19 30000, check_772446791586_19 30001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第二十一条　照明灯光、广告灯光、景观灯光等设置不得妨碍公共设施功能，应当按照规定控制亮度，严格采取光污染限制措施。
景观灯光设施污浊、腐蚀、陈旧、损坏或者图案、文字、灯光显示不全的，应当及时修复或者更换。
违反第二款规定的，责令限期改正；逾期不改正的，处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_772446791586_21 := inBand 5000 50000
theorem rule_772446791586_21 (fen : Nat) :
    check_772446791586_21 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_772446791586_21 4999, check_772446791586_21 5000, check_772446791586_21 50000, check_772446791586_21 50001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第二十二条　从事房屋建筑、市政基础设施建设、园林绿化建设、建筑物拆除、水利工程建设等施工单位在施工期间应当遵守以下规定：
（一）施工现场应当按照建筑施工安全标准设置砖砌围墙、定型化工具式围墙或者设有防溢座的封闭围挡；
（二）施工现场应当在工程车辆的出入口内侧设置与工程规模相适应的车辆冲洗设施和废水防溢、收集、处置设施，并保证设施的正常使用；车辆驶离工地前，应当保持车身和轮胎清洁；
（三）施工现场内的道路和与城市道路的连接段，应当进行混凝土硬化或者铺设钢板，与城市道路的连接段路面不得粘带泥土；
（四）作业时应当采取覆盖、分段作业、择时施工、洒水喷淋抑尘等措施；遇到重污染预警天气，应当按照市、区县人民政府采取的应急响应措施要求，停止或者限制产生扬尘的施工作业。
违反前款规定未采取有效防尘降尘措施的，由住房城乡建设、综合行政执法等主管部门按照各自职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治，并可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并及时采取措施制止违法行为。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_772446791586_22 := inBand 1000000 10000000
theorem rule_772446791586_22 (fen : Nat) :
    check_772446791586_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_772446791586_22 999999, check_772446791586_22 1000000, check_772446791586_22 10000000, check_772446791586_22 10000001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第二十三条　尚未开工且空置三十日以上的建设工程用地，除依照法律规定应当采取有效防尘降尘措施外，还应当设置遮挡围墙或者封闭围栏；围墙或者围栏的外观应当符合城市容貌标准，与环境相协调。
违反前款规定，未设置遮挡围墙、封闭围栏或者设置的遮挡围墙、封闭围栏外观不符合城市容貌标准的，责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_772446791586_23 := inBand 50000 300000
theorem rule_772446791586_23 (fen : Nat) :
    check_772446791586_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_772446791586_23 49999, check_772446791586_23 50000, check_772446791586_23 300000, check_772446791586_23 300001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第二十五条　农贸市场举办者应当制止经营场所内占道、搭建、扩摊行为或者流动经营行为，督促经营户保持摊位、店面整洁、卫生，按要求分类投放、处理垃圾。
违反前款规定的，由市场监督管理部门责令农贸市场举办者限期改正；逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_772446791586_25 := inBand 200000 2000000
theorem rule_772446791586_25 (fen : Nat) :
    check_772446791586_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_772446791586_25 199999, check_772446791586_25 200000, check_772446791586_25 2000000, check_772446791586_25 2000001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第三十条　经依法批准临时占用公共区域举办文化、宣传、商业等活动的，应当按照要求设置环境卫生设施，并在活动结束后及时撤除、清扫，保持周围市容环境卫生整洁。
禁止在立交桥、高架桥、地下通道、主要道路两侧等公共区域散发广告。
违反第二款规定的，责令改正；拒不改正的，对广告散发者处五十元以下的罚款，对广告散发组织者处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_772446791586_30 := inBand 50000 300000
theorem rule_772446791586_30 (fen : Nat) :
    check_772446791586_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_772446791586_30 49999, check_772446791586_30 50000, check_772446791586_30 300000, check_772446791586_30 300001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第三十一条　现有架空管线应当定期进行清（整）理，符合城市容貌标准。
重要街道和重要区块上空的现有管线不符合城市容貌标准的，应当逐步予以改造或者采取隐蔽措施。
违反前两款规定的，责令限期改正；逾期不改正的，对管线设置管理单位处一千元以上一万元以下的罚款。
重要街道和重要区块由市、区县人民政府确定并公布。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_772446791586_31 := inBand 100000 1000000
theorem rule_772446791586_31 (fen : Nat) :
    check_772446791586_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_772446791586_31 99999, check_772446791586_31 100000, check_772446791586_31 1000000, check_772446791586_31 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第三十二条　互联网租赁自行车经营服务企业应当依法规范经营，并遵守下列规定：
（一）将车辆投放动态总量、重点投放区域、停放位置等涉及公共利益的信息，实时、完整、准确地接入本市互联网租赁自行车行业监管平台；
（二）按照总量、地点要求，合理有序投放车辆；
（三）在重要商业区域、公交站点、交通枢纽、住宅小区、旅游景区周边等规定的投放（停放）地点建设电子围栏或者纳入公共电子围栏；
（四）及时清（整）理未按规定停放的车辆。
违反前款规定之一的，由交通运输主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_772446791586_32 := inBand 500000 5000000
theorem rule_772446791586_32 (fen : Nat) :
    check_772446791586_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_772446791586_32 499999, check_772446791586_32 500000, check_772446791586_32 5000000, check_772446791586_32 5000001) =
    (false, true, true, false) := by decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文
第二十九条　违反本条例第十一条第一款规定，在城市、镇建成区内携犬出户，未履行约束犬只义务的，由市人民政府确定的养犬主管部门处警告；警告后不改正的，处五十元以上五百元以下罚款。在城市、镇建成区内携犬出户时不及时清除所携犬只粪便的，由市人民政府确定的养犬主管部门责令改正，处二十元以上五十元以下罚款。
违反本条例第十一条第二款规定，携带除军警犬、引导犬之外的犬只出入托儿所、幼儿园、中小学校以及医院、商场、宾馆、饭店等人员密集场所的室内区域和乘坐公共交通工具的，由市人民政府确定的养犬主管部门责令改正，可以处二百元以上五百元以下罚款；情节严重的，可以处五百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_e82a6e792077_29 := inBand 5000 50000
theorem rule_e82a6e792077_29 (fen : Nat) :
    check_e82a6e792077_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_e82a6e792077_29 4999, check_e82a6e792077_29 5000, check_e82a6e792077_29 50000, check_e82a6e792077_29 50001) =
    (false, true, true, false) := by decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文
第三十一条　违反本条例第十三条第一款、第二款规定，在禁止吸烟的公共场所、公共交通工具内吸烟的，由卫生健康主管部门责令改正，处五十元以上二百元以下罚款。
违反本条例第十三条第三款规定，公共场所、公共交通工具的经营管理单位对吸烟行为不予劝阻、制止，不及时报告的，由卫生健康主管部门给予警告，并处五百元以上五千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e82a6e792077_31 := inBand 5000 20000
theorem rule_e82a6e792077_31 (fen : Nat) :
    check_e82a6e792077_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e82a6e792077_31 4999, check_e82a6e792077_31 5000, check_e82a6e792077_31 20000, check_e82a6e792077_31 20001) =
    (false, true, true, false) := by decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文
第三十三条　违反本条例第十六条第一款规定，驾驶或者乘坐机动车时向车外抛撒物品，属驾驶人行为的，由公安机关交通管理部门处二百元罚款；属乘车人行为的，由公安机关交通管理部门处五十元罚款。驾驶非机动车时抛撒物品的，由公安机关交通管理部门处二十元以上五十元以下罚款。
违反本条例第十六条第二款规定，驾驶机动车行经积水路段未低速通过，溅起积水，妨碍其他车辆、行人安全通行的，由公安机关交通管理部门处五十元以上二百元以下罚款。
违反本条例第十六条第三款规定，行人在车行道上招呼停车、等车、发放广告、兜售物品等的，由公安机关交通管理部门处五十元罚款；通过没有交通信号灯的人行横道时滞留、嬉闹的，由公安机关交通管理部门指出违法行为，给予口头警告。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_e82a6e792077_33 := inBand 2000 5000
theorem rule_e82a6e792077_33 (fen : Nat) :
    check_e82a6e792077_33 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_e82a6e792077_33 1999, check_e82a6e792077_33 2000, check_e82a6e792077_33 5000, check_e82a6e792077_33 5001) =
    (false, true, true, false) := by decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文
第三十四条　违反本条例第十七条第一款规定，在允许临时停放机动车的城市道路、广场、公共停车场上未按路面指示方式停放车辆的，由公安机关交通管理、综合行政执法部门按照各自职责责令改正。
违反本条例第十七条第二款规定，以摆放物品、清洗车辆等方式妨碍道路公共停车泊位使用的，由公安机关交通管理、综合行政执法部门按照各自职责责令改正；拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_e82a6e792077_34 := inBand 5000 50000
theorem rule_e82a6e792077_34 (fen : Nat) :
    check_e82a6e792077_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_e82a6e792077_34 4999, check_e82a6e792077_34 5000, check_e82a6e792077_34 50000, check_e82a6e792077_34 50001) =
    (false, true, true, false) := by decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文
第三十五条　违反本条例第十八条第一款规定，在住宅小区内驾驶人停放机动车时妨碍共有道路通行、堵塞他人车库门的，由综合行政执法部门责令改正。驾驶人停放机动车时占用绿地的，由综合行政执法部门责令限期改正、恢复原状；造成损失的，依法承担赔偿责任，并可以处一百元以上一千元以下罚款。驾驶人停放机动车时占用、堵塞消防车通道的，由消防主管部门给予警告或者处五百元以下罚款。
违反本条例第十八条第二款规定，在住宅小区内违反用电安全要求私拉电线和插座的，由消防主管部门责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_e82a6e792077_35 := inBand 10000 100000
theorem rule_e82a6e792077_35 (fen : Nat) :
    check_e82a6e792077_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_e82a6e792077_35 9999, check_e82a6e792077_35 10000, check_e82a6e792077_35 100000, check_e82a6e792077_35 100001) =
    (false, true, true, false) := by decide

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文
第十六条　桑基鱼塘系统保护区域内禁止下列行为：
（一）违反桑基鱼塘系统保护与发展专项规划开挖、填埋鱼塘；
（二）毁坏塘基、桑树；
（三）擅自移动、遮挡、涂改、损毁标志、界桩；
（四）未按照桑基鱼塘系统保护与利用技术性规范开展种植养殖；
（五）其他破坏桑基鱼塘系统的行为。
禁止行为 · 「桑基鱼塘系统保护区域内禁止下列行为：」
-/
def check_84f01610e703_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_84f01610e703_16 (x1 x2 x3 x4 x5 : Bool) :
    check_84f01610e703_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_84f01610e703_16, and_assoc]
example : (check_84f01610e703_16 false false false false false, check_84f01610e703_16 false false false false true, check_84f01610e703_16 true false false false false) =
    (false, true, true) := by decide

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文
第二十三条　本规定自2024年2月1日起施行。
施行日 · 「本规定自2024年2月1日起施行。」
-/
def check_84f01610e703_23 := reached 20240201
theorem rule_84f01610e703_23 (d : Nat) (h : check_84f01610e703_23 d) (later : Nat) (le : d ≤ later) :
    check_84f01610e703_23 later := reached_later h le
example : ¬ check_84f01610e703_23 20240131 ∧ check_84f01610e703_23 20240201 := by
  unfold check_84f01610e703_23 reached
  decide

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文
第十四条　村规民约应当以社会主义核心价值观为引领，规范村民日常行为、维护公共秩序、保障群众权益、调解民间纠纷、引导民风民俗等，并可以对尊老爱幼、垃圾分类、村容村貌管理、餐饮消费和公共设施维护等内容提出约束要求和违约惩戒措施。
制定或者修改村规民约，可以主动征求乡镇人民政府、街道办事处的意见。
村规民约应当在村民会议表决通过后十日内报乡镇人民政府、街道办事处备案。村规民约有与宪法、法律、法规和国家政策相抵触或者有侵犯村民合法权益内容的，乡镇人民政府、街道办事处应当在其备案后的三十日内责令改正。
支持执法部门、司法机关尊重村规民约，依法处理相关案件。
日数余量 · 「三十日内」
-/
def check_595fdbf562f6_14 := remaining .day 30
theorem rule_595fdbf562f6_14 (used : Nat) :
    (∃ r : Int, check_595fdbf562f6_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_595fdbf562f6_14 .day 29, check_595fdbf562f6_14 .day 30, check_595fdbf562f6_14 .day 31, check_595fdbf562f6_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文
第三十八条　违反本条例第三十四条第四款规定，建筑施工企业、农村建筑工匠偷工减料、使用不合格的建筑材料、建筑构（配）件和设备，或者未采取安全施工措施、未及时发现和消除施工、消防等安全隐患的，由住房和城乡建设主管部门责令限期改正，处五千元以上三万元以下的罚款；情节严重的，由住房和城乡建设主管部门责令停止违法行为，处三万元以上十万元以下的罚款；造成农村住房质量不符合规定标准的，负责返工、修理，并赔偿因此造成的损失。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_595fdbf562f6_38 := inBand 500000 3000000
theorem rule_595fdbf562f6_38 (fen : Nat) :
    check_595fdbf562f6_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_595fdbf562f6_38 499999, check_595fdbf562f6_38 500000, check_595fdbf562f6_38 3000000, check_595fdbf562f6_38 3000001) =
    (false, true, true, false) := by decide

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文
第四十一条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_595fdbf562f6_41 := reached 20201101
theorem rule_595fdbf562f6_41 (d : Nat) (h : check_595fdbf562f6_41 d) (later : Nat) (le : d ≤ later) :
    check_595fdbf562f6_41 later := reached_later h le
example : ¬ check_595fdbf562f6_41 20201031 ∧ check_595fdbf562f6_41 20201101 := by
  unfold check_595fdbf562f6_41 reached
  decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第十二条　物业管理区域具备业主大会成立条件的，街道办事处、乡镇人民政府指导业主成立业主大会筹备组（以下简称筹备组），筹备召开首次业主大会会议。区县物业主管部门应当对筹备召开首次业主大会会议给予业务指导。
筹备组由业主和建设单位、街道办事处、乡镇人民政府、居（村）民委员会的人员组成。筹备组组长由街道办事处、乡镇人民政府或者居（村）民委员会的人员担任。
筹备组由五至十一人单数组成，其中业主人数不低于筹备组总人数的百分之五十。参加筹备组的业主由街道办事处、乡镇人民政府或者居（村）民委员会组织业主推荐产生。
筹备组应当自成立之日起三日内，将成员名单在物业管理区域内显著位置公示，公示时间不得少于七日，可以同时通过电子信息技术的方式告知全体业主。业主对成员名单有异议的，由街道办事处、乡镇人民政府协调解决。
日数余量 · 「自成立之日起三日内」
-/
def check_4b20664d0edc_12 := remaining .day 3
theorem rule_4b20664d0edc_12 (used : Nat) :
    (∃ r : Int, check_4b20664d0edc_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4b20664d0edc_12 .day 2, check_4b20664d0edc_12 .day 3, check_4b20664d0edc_12 .day 4, check_4b20664d0edc_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第十八条　业主委员会成员应当认真履行职责、承担业主委员会安排的工作任务，不得有下列行为：
（一）本人、配偶及其直系亲属在本物业管理区域的物业服务企业任职或者投资入股；
（二）擅自动用建筑物及其附属设施的维修资金、公共收益，或者侵占、挪用业主共有财物；
（三）利用职务上的便利，索取或者非法收受物业服务人、有利害关系的单位或者个人提供的利益，接受减免物业费或者其他费用；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）违规使用业主大会或者业主委员会印章；
（六）隐匿、篡改、毁弃或者拖延、拒绝提供有关资料；
（七）其他损害业主共同利益或者妨碍公正履职的行为。
禁止行为 · 「业主委员会成员应当认真履行职责、承担业主委员会安排的工作任务，不得有下列行为：」
-/
def check_4b20664d0edc_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4b20664d0edc_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4b20664d0edc_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4b20664d0edc_18, and_assoc]
example : (check_4b20664d0edc_18 false false false false false false false, check_4b20664d0edc_18 false false false false false false true, check_4b20664d0edc_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第二十二条　业主委员会任期届满前六十日，应当按照有关规定组织换届选举。
业主委员会在规定时间内不组织换届选举的，街道办事处、乡镇人民政府应当督促其限期组织换届选举，居（村）民委员会应当对业主委员会换届选举予以指导、协助。
新一届业主委员会履职之日起十日内，原业主委员会应当在街道办事处、乡镇人民政府的指导和监督下，将保管的档案资料、印章以及其他属于业主共有的财物等移交新一届业主委员会。
业主委员会任期届满和业主委员会主任离任时，经业主共同决定，可以进行经济责任审计。街道办事处、乡镇人民政府、居（村）民委员会应当予以指导和协助。
日数余量 · 「十日内」
-/
def check_4b20664d0edc_22 := remaining .day 10
theorem rule_4b20664d0edc_22 (used : Nat) :
    (∃ r : Int, check_4b20664d0edc_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4b20664d0edc_22 .day 9, check_4b20664d0edc_22 .day 10, check_4b20664d0edc_22 .day 11, check_4b20664d0edc_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第二十九条　鼓励业主大会通过公开招投标方式选聘物业服务人。
物业服务人选聘方案应当包括拟选聘物业服务人的信用状况、服务实绩、服务内容要求及收费标准、人员配备、合同期限和选聘方式等内容。
物业服务人应当在物业服务合同签订或者变更之日起十五日内，将合同报送区县物业主管部门备案。备案机关应当及时将物业服务合同转送相关的街道办事处、乡镇人民政府和居（村）民委员会。
日数余量 · 「十五日内」
-/
def check_4b20664d0edc_29 := remaining .day 15
theorem rule_4b20664d0edc_29 (used : Nat) :
    (∃ r : Int, check_4b20664d0edc_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4b20664d0edc_29 .day 14, check_4b20664d0edc_29 .day 15, check_4b20664d0edc_29 .day 16, check_4b20664d0edc_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第四十八条　违反本条例第十八条规定，业主委员会成员实施相关禁止行为的，由区县物业主管部门责令改正，没收违法所得，并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_4b20664d0edc_48 := inBand 100000 1000000
theorem rule_4b20664d0edc_48 (fen : Nat) :
    check_4b20664d0edc_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4b20664d0edc_48 99999, check_4b20664d0edc_48 100000, check_4b20664d0edc_48 1000000, check_4b20664d0edc_48 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第四十九条　违反本条例第二十六条第二款、第三款规定，建设单位未按照要求提供物业服务用房的，由区县物业主管部门责令限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4b20664d0edc_49 := inBand 5000000 10000000
theorem rule_4b20664d0edc_49 (fen : Nat) :
    check_4b20664d0edc_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4b20664d0edc_49 4999999, check_4b20664d0edc_49 5000000, check_4b20664d0edc_49 10000000, check_4b20664d0edc_49 10000001) =
    (false, true, true, false) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第五十条　违反本条例第二十七条第二款规定，建设单位和物业服务人在承接查验过程中共同侵害业主利益的，由区县物业主管部门责令限期改正，分别处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4b20664d0edc_50 := inBand 5000000 10000000
theorem rule_4b20664d0edc_50 (fen : Nat) :
    check_4b20664d0edc_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4b20664d0edc_50 4999999, check_4b20664d0edc_50 5000000, check_4b20664d0edc_50 10000000, check_4b20664d0edc_50 10000001) =
    (false, true, true, false) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第五十一条　违反本条例第三十一条规定，物业服务人未按照规定公示信息的，由区县物业主管部门责令限期改正；逾期未改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_4b20664d0edc_51 := inBand 500000 5000000
theorem rule_4b20664d0edc_51 (fen : Nat) :
    check_4b20664d0edc_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4b20664d0edc_51 499999, check_4b20664d0edc_51 500000, check_4b20664d0edc_51 5000000, check_4b20664d0edc_51 5000001) =
    (false, true, true, false) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第五十二条　违反本条例第三十五条第一款规定，原物业服务人未按照规定退出物业管理区域和移交相关资料、财物的，由区县物业主管部门责令限期改正；逾期未改正的，给予通报批评，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_4b20664d0edc_52 := inBand 1000000 10000000
theorem rule_4b20664d0edc_52 (fen : Nat) :
    check_4b20664d0edc_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4b20664d0edc_52 999999, check_4b20664d0edc_52 1000000, check_4b20664d0edc_52 10000000, check_4b20664d0edc_52 10000001) =
    (false, true, true, false) := by decide

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文
第七十七条　国家机关及其工作人员在生态文明典范城市建设工作中，有下列行为之一的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分：
（一）由于主观原因，未完成生态文明典范城市建设相关目标，造成不良后果的；
（二）未依法实施监督管理的；
（三）应当依法公开生态文明典范城市建设信息而未公开或者弄虚作假的；
（四）未依法及时受理检举、投诉和控告或者未及时进行处理的；
（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「国家机关及其工作人员在生态文明典范城市建设工作中，有下列行为之一的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_8e345b48dcf6_77 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8e345b48dcf6_77 (x1 x2 x3 x4 x5 : Bool) :
    check_8e345b48dcf6_77 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8e345b48dcf6_77, and_assoc]
example : (check_8e345b48dcf6_77 false false false false false, check_8e345b48dcf6_77 false false false false true, check_8e345b48dcf6_77 true false false false false) =
    (false, true, true) := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文
第十九条　电梯维护保养单位在本市首次开展业务前，应当将维护保养单位名称、人员情况和联系方式等信息报告市特种设备安全监督管理部门；相关信息发生变更的，应当在变更前或者变更后三十日内，向市特种设备安全监督管理部门报告变更信息。
市特种设备安全监督管理部门应当在接到报告后十个工作日内，向社会公开维护保养单位信息或者变更信息。
日数余量 · 「三十日内」
-/
def check_f53673ae11d6_19 := remaining .day 30
theorem rule_f53673ae11d6_19 (used : Nat) :
    (∃ r : Int, check_f53673ae11d6_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f53673ae11d6_19 .day 29, check_f53673ae11d6_19 .day 30, check_f53673ae11d6_19 .day 31, check_f53673ae11d6_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文
第二十七条　违反本条例第十条规定，建设单位或者电梯管理责任人有下列行为之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款：
（一）乘客电梯轿厢内没有实现公共移动通信网络信号覆盖的；
（二）新安装的乘客电梯未配置运行管理智能化装置或者视频监控设施的；
（三）已投入使用的乘客电梯，在重大修理或者改造时，未加装运行管理智能化装置或者视频监控设施的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f53673ae11d6_27 := inBand 1000000 5000000
theorem rule_f53673ae11d6_27 (fen : Nat) :
    check_f53673ae11d6_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f53673ae11d6_27 999999, check_f53673ae11d6_27 1000000, check_f53673ae11d6_27 5000000, check_f53673ae11d6_27 5000001) =
    (false, true, true, false) := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文
第二十九条　违反本条例规定，电梯维护保养单位有下列行为之一的，由特种设备安全监督管理部门按照下列规定予以处罚：
（一）违反第十八条第一项规定，使用不具有相应资格的维护保养作业人员的，责令限期改正；逾期未改正的，责令停业整顿，处一万元以上五万元以下的罚款；
（二）违反第十八条第二项至第七项、第二十条第一款规定，未履行相关义务的，转包、分包或者变相转包、分包维护保养业务的，责令改正，处一万元以上十万元以下的罚款；有违法所得的，没收违法所得；
（三）违反第十九条第一款规定，未按规定报告相关信息的，责令限期改正；逾期未改正的，处一万元以上三万元以下的罚款。
任一情形 · 「违反本条例规定，电梯维护保养单位有下列行为之一的，由特种设备安全监督管理部门按照下列规定予以处罚：」
-/
def check_f53673ae11d6_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f53673ae11d6_29 (x1 x2 x3 : Bool) :
    check_f53673ae11d6_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f53673ae11d6_29, and_assoc]
example : (check_f53673ae11d6_29 false false false, check_f53673ae11d6_29 false false true, check_f53673ae11d6_29 true false false) =
    (false, true, true) := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文
第十六条　已取得烟花爆竹经营许可证的从事烟花爆竹批发的企业、零售经营者，违反本规定第三条规定经营烟花爆竹的，由应急管理部门责令停止销售，没收违法经营的烟花爆竹以及违法所得，对从事烟花爆竹批发的企业并处一万元以上五万元以下的罚款，对零售经营者并处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9a146a120946_16 := inBand 1000000 5000000
theorem rule_9a146a120946_16 (fen : Nat) :
    check_9a146a120946_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9a146a120946_16 999999, check_9a146a120946_16 1000000, check_9a146a120946_16 5000000, check_9a146a120946_16 5000001) =
    (false, true, true, false) := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文
第十七条　违反本规定第三条、第四条、第六条规定，在禁止燃放烟花爆竹的区域、地点范围、重污染天气期间燃放烟花爆竹的，由公安部门责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_9a146a120946_17 := inBand 10000 50000
theorem rule_9a146a120946_17 (fen : Nat) :
    check_9a146a120946_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9a146a120946_17 9999, check_9a146a120946_17 10000, check_9a146a120946_17 50000, check_9a146a120946_17 50001) =
    (false, true, true, false) := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文
第十八条　违反本规定第五条第二款规定，污损、破坏禁止销售、燃放烟花爆竹标志的，由公安部门责令恢复原状，可以处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_9a146a120946_18 := inBand 10000 50000
theorem rule_9a146a120946_18 (fen : Nat) :
    check_9a146a120946_18 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9a146a120946_18 9999, check_9a146a120946_18 10000, check_9a146a120946_18 50000, check_9a146a120946_18 50001) =
    (false, true, true, false) := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文
第十九条　违反本规定第十一条规定，未建立经营档案，或者未按规定出具、保存凭证，由应急管理部门责令限期改正；逾期未改正的，对批发经营企业处一千元以上一万元以下的罚款，对零售经营者处一百元以上一千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_9a146a120946_19 := inBand 100000 1000000
theorem rule_9a146a120946_19 (fen : Nat) :
    check_9a146a120946_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9a146a120946_19 99999, check_9a146a120946_19 100000, check_9a146a120946_19 1000000, check_9a146a120946_19 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文
第二十一条　违反本规定第十四条规定，未履行告知义务，发生燃放烟花爆竹行为的，由公安部门处二百元以上五百元以下的罚款；提供燃放烟花爆竹有关服务的，由公安部门责令改正，处一千元以上三千元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_9a146a120946_21 := inBand 20000 50000
theorem rule_9a146a120946_21 (fen : Nat) :
    check_9a146a120946_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9a146a120946_21 19999, check_9a146a120946_21 20000, check_9a146a120946_21 50000, check_9a146a120946_21 50001) =
    (false, true, true, false) := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文
第二十二条　公安、应急管理等部门及其工作人员违反本规定，有下列行为之一的，由有权机关按照管理权限，对负有责任的领导人员和直接责任人员给予处分：
（一）未依法实施行政许可的；
（二）未依法履行监督管理职责的；
（三）发现违法行为未依法予以处理的；
（四）其他玩忽职守、徇私舞弊、滥用职权行为。
任一情形 · 「公安、应急管理等部门及其工作人员违反本规定，有下列行为之一的，由有权机关按照管理权限，对负有责任的领导人员和直接责任人员给予处分：」
-/
def check_9a146a120946_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9a146a120946_22 (x1 x2 x3 x4 : Bool) :
    check_9a146a120946_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9a146a120946_22, and_assoc]
example : (check_9a146a120946_22 false false false false, check_9a146a120946_22 false false false true, check_9a146a120946_22 true false false false) =
    (false, true, true) := by decide

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文
第四十条　违反本条例第二十四条第二款规定，除危险废物及其预处理产物以外的船舶水污染物接收单位，未按照电子联单填报要求，在国家和省规定的监管服务信息系统上如实记录船舶水污染物相关信息或者运行电子联单的，由交通运输主管部门责令改正，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_52f1fd04151d_40 := inBand 500000 1000000
theorem rule_52f1fd04151d_40 (fen : Nat) :
    check_52f1fd04151d_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_52f1fd04151d_40 499999, check_52f1fd04151d_40 500000, check_52f1fd04151d_40 1000000, check_52f1fd04151d_40 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文
第四十一条　违反本条例第二十七条第二款规定，船舶运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由交通运输主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_52f1fd04151d_41 := inBand 200000 2000000
theorem rule_52f1fd04151d_41 (fen : Nat) :
    check_52f1fd04151d_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_52f1fd04151d_41 199999, check_52f1fd04151d_41 200000, check_52f1fd04151d_41 2000000, check_52f1fd04151d_41 2000001) =
    (false, true, true, false) := by decide

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文
第四十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_27125dec9468_45 := reached 20220101
theorem rule_27125dec9468_45 (d : Nat) (h : check_27125dec9468_45 d) (later : Nat) (le : d ≤ later) :
    check_27125dec9468_45 later := reached_later h le
example : ¬ check_27125dec9468_45 20211231 ∧ check_27125dec9468_45 20220101 := by
  unfold check_27125dec9468_45 reached
  decide

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文
第十七条　公安机关交通管理部门、综合行政执法部门应当按照职责分工，根据城市道路条件、交通流量和停车需求变化等情况，会同建设部门对道路停车泊位适时开展评估。
有下列情形之一的，应当依法对道路停车泊位予以调整或者撤除：
（一）道路交通状况发生变化，已经影响车辆、行人正常通行的；
（二）道路周边停车场能够满足停车需求的；
（三）妨碍市政设施安全运行的；
（四）影响消防车通道、无障碍设施使用的；
（五）因城市基础设施建设或者其他公共项目建设需要的；
（六）其他需要调整或者撤除的情形。
任一情形 · 「有下列情形之一的，应当依法对道路停车泊位予以调整或者撤除：」
-/
def check_613df14624c2_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_613df14624c2_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_613df14624c2_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_613df14624c2_17, and_assoc]
example : (check_613df14624c2_17 false false false false false false, check_613df14624c2_17 false false false false false true, check_613df14624c2_17 true false false false false false) =
    (false, true, true) := by decide

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文
第三十四条　违反本条例第二十一条第一款第一项规定，未保持交通标志、标线准确清晰的，由综合行政执法部门责令限期改正；逾期不改正的，处二百元以上五百元以下罚款。
违反本条例第二十一条第一款第三项规定，未规范设置公示牌的，由综合行政执法部门责令限期改正；逾期不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_613df14624c2_34 := inBand 20000 50000
theorem rule_613df14624c2_34 (fen : Nat) :
    check_613df14624c2_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_613df14624c2_34 19999, check_613df14624c2_34 20000, check_613df14624c2_34 50000, check_613df14624c2_34 50001) =
    (false, true, true, false) := by decide

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文
第三十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_613df14624c2_37 := reached 20240101
theorem rule_613df14624c2_37 (d : Nat) (h : check_613df14624c2_37 d) (later : Nat) (le : d ≤ later) :
    check_613df14624c2_37 later := reached_later h le
example : ¬ check_613df14624c2_37 20231231 ∧ check_613df14624c2_37 20240101 := by
  unfold check_613df14624c2_37 reached
  decide

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文
第三十三条　本条例自2026年5月20日起施行。
施行日 · 「本条例自2026年5月20日起施行。」
-/
def check_ffaaabdffade_33 := reached 20260520
theorem rule_ffaaabdffade_33 (d : Nat) (h : check_ffaaabdffade_33 d) (later : Nat) (le : d ≤ later) :
    check_ffaaabdffade_33 later := reached_later h le
example : ¬ check_ffaaabdffade_33 20260519 ∧ check_ffaaabdffade_33 20260520 := by
  unfold check_ffaaabdffade_33 reached
  decide

end LocalLaw.Supplement
