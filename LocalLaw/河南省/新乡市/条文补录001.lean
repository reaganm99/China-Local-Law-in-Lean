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

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文
第二十七条　在工程建设和生产活动中，任何单位和个人发现文物或者疑似文物的，应当立即向文物行政主管部门报告，采取有效措施保护现场，不得哄抢、私分、藏匿或者损毁文物。文物行政主管部门接到报告后，应当在八小时内赶到现场，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_0b76e1a64b9a_27 := remaining .day 7
theorem rule_0b76e1a64b9a_27 (used : Nat) :
    (∃ r : Int, check_0b76e1a64b9a_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0b76e1a64b9a_27 .day 6, check_0b76e1a64b9a_27 .day 7, check_0b76e1a64b9a_27 .day 8, check_0b76e1a64b9a_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文
第三十三条　违反本条例规定，攀爬、踩踏、涂污、刻划文物，尚未造成严重后果的，由公安机关或者文物管理单位给予警告，可以并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_0b76e1a64b9a_33 := inBand 10000 20000
theorem rule_0b76e1a64b9a_33 (fen : Nat) :
    check_0b76e1a64b9a_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0b76e1a64b9a_33 9999, check_0b76e1a64b9a_33 10000, check_0b76e1a64b9a_33 20000, check_0b76e1a64b9a_33 20001) =
    (false, true, true, false) := by decide

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文
第三十六条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_0b76e1a64b9a_36 := reached 20220301
theorem rule_0b76e1a64b9a_36 (d : Nat) (h : check_0b76e1a64b9a_36 d) (later : Nat) (le : d ≤ later) :
    check_0b76e1a64b9a_36 later := reached_later h le
example : ¬ check_0b76e1a64b9a_36 20220228 ∧ check_0b76e1a64b9a_36 20220301 := by
  unfold check_0b76e1a64b9a_36 reached
  decide

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文
第十三条　经批准公布的中小学校、幼儿园专项规划，是本市中小学校、幼儿园建设的法定依据，任何单位和个人不得擅自变更。
有下列情形之一的，组织编制机关可以按照法定权限进行修改：
（一）行政区划调整确需修改的；
（二）因国务院或者省人民政府批准重大建设工程确需修改的；
（三）经评估确需修改的。
任一情形 · 「有下列情形之一的，组织编制机关可以按照法定权限进行修改：」
-/
def check_bc5d833a08e2_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bc5d833a08e2_13 (x1 x2 x3 : Bool) :
    check_bc5d833a08e2_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bc5d833a08e2_13, and_assoc]
example : (check_bc5d833a08e2_13 false false false, check_bc5d833a08e2_13 false false true, check_bc5d833a08e2_13 true false false) =
    (false, true, true) := by decide

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文
第三十七条　违反本条例规定，有下列行为之一的，由城乡规划行政主管部门责令停止建设、限期拆除，逾期不拆除的，由本级人民政府责成有关部门强制拆除：
（一）在中小学校、幼儿园围墙外倚建建筑物、构筑物及其他设施的；
（二）在中小学校、幼儿园用地周围新建、改建、扩建建筑物、构筑物及其他设施，导致中小学校、幼儿园建设规划无法实施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城乡规划行政主管部门责令停止建设、限期拆除，逾期不拆除的，由本级人民政府责成有关部门强制拆除：」
-/
def check_bc5d833a08e2_37 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_bc5d833a08e2_37 (x1 x2 : Bool) :
    check_bc5d833a08e2_37 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_bc5d833a08e2_37]
example : (check_bc5d833a08e2_37 false false, check_bc5d833a08e2_37 false true, check_bc5d833a08e2_37 true false) =
    (false, true, true) := by decide

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文
第三十九条　本条例自2017年9月1日起施行。
施行日 · 「本条例自2017年9月1日起施行。」
-/
def check_bc5d833a08e2_39 := reached 20170901
theorem rule_bc5d833a08e2_39 (d : Nat) (h : check_bc5d833a08e2_39 d) (later : Nat) (le : d ≤ later) :
    check_bc5d833a08e2_39 later := reached_later h le
example : ¬ check_bc5d833a08e2_39 20170831 ∧ check_bc5d833a08e2_39 20170901 := by
  unfold check_bc5d833a08e2_39 reached
  decide

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文
第十一条　传统村落所在地乡镇人民政府、街道办事处应当自传统村落名录公布之日起一年内，编制完成传统村落保护发展规划，并报县（市）、区人民政府审批。
编制传统村落保护发展规划，应当经村民会议或者村民代表会议讨论同意，由组织编制机关进行公示，广泛征求专家和公众的意见，公示期不少于三十日。
传统村落保护发展规划审批前，组织编制机关应当按照有关规定报相关部门组织技术审查。
保护发展规划经批准后，县（市）、区人民政府应当自批准之日起三十日内向社会公布。
依法批准的传统村落保护发展规划不得擅自修改；确需修改的，应当按照原审批程序报送审批。
日数余量 · 「自批准之日起三十日内」
-/
def check_1cb0576e86c9_11 := remaining .day 30
theorem rule_1cb0576e86c9_11 (used : Nat) :
    (∃ r : Int, check_1cb0576e86c9_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1cb0576e86c9_11 .day 29, check_1cb0576e86c9_11 .day 30, check_1cb0576e86c9_11 .day 31, check_1cb0576e86c9_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文
第二十五条　违反本条例第十三条第二款规定，在传统村落核心保护区内，改建、修缮、外部装饰装修建（构）筑物、设置标识等不符合传统村落保护发展规划要求，并与村落传统风貌不相协调的，由市、县（市）、区人民政府确定的部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上十万元以下的罚款，对个人并处五百元以上五千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1cb0576e86c9_25 := inBand 1000000 10000000
theorem rule_1cb0576e86c9_25 (fen : Nat) :
    check_1cb0576e86c9_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1cb0576e86c9_25 999999, check_1cb0576e86c9_25 1000000, check_1cb0576e86c9_25 10000000, check_1cb0576e86c9_25 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文
第二十六条　违反本条例第十四条第一项至第三项规定的，由市、县（市）、区人民政府确定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成无法恢复严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处二万元以上五万元以下的罚款。
违反本条例第十四条第四项规定，擅自拆除传统建筑的，由市、县（市）、区人民政府确定的部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_1cb0576e86c9_26 := inBand 20000000 50000000
theorem rule_1cb0576e86c9_26 (fen : Nat) :
    check_1cb0576e86c9_26 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_1cb0576e86c9_26 19999999, check_1cb0576e86c9_26 20000000, check_1cb0576e86c9_26 50000000, check_1cb0576e86c9_26 50000001) =
    (false, true, true, false) := by decide

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文
第二十九条　违反本条例第十一条第二款规定，擅自移动、损毁界桩、标识牌的，由自然资源和规划部门责令限期恢复；情节严重的，对个人处以五百元以上二千元以下罚款，对单位处以五千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_01f1c77c94f8_29 := inBand 50000 200000
theorem rule_01f1c77c94f8_29 (fen : Nat) :
    check_01f1c77c94f8_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_01f1c77c94f8_29 49999, check_01f1c77c94f8_29 50000, check_01f1c77c94f8_29 200000, check_01f1c77c94f8_29 200001) =
    (false, true, true, false) := by decide

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文
第三十一条　违反本条例第十七条第二款规定，未按照矿山生态修复方案开采土石料的，由自然资源和规划部门责令停止开采，没收采出的土石料和违法所得，处以违法所得百分之二十以上百分之五十以下罚款；没有违法所得的，处以一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01f1c77c94f8_31 := inBand 1000000 10000000
theorem rule_01f1c77c94f8_31 (fen : Nat) :
    check_01f1c77c94f8_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01f1c77c94f8_31 999999, check_01f1c77c94f8_31 1000000, check_01f1c77c94f8_31 10000000, check_01f1c77c94f8_31 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文
第五十一条　违反本条例第三十一条第二款规定，涂改饮用水水源保护区地理界标、警示标志和隔离设施的，由生态环境主管部门责令恢复原状或者赔偿损失，拒不履行的，处二千元以上一万元以下罚款；损毁或者擅自移动饮用水水源保护区地理界标、警示标志和隔离设施的，由生态环境主管部门责令恢复原状或者赔偿损失，拒不履行的，处一万元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_83843349cb10_51 := inBand 200000 1000000
theorem rule_83843349cb10_51 (fen : Nat) :
    check_83843349cb10_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_83843349cb10_51 199999, check_83843349cb10_51 200000, check_83843349cb10_51 1000000, check_83843349cb10_51 1000001) =
    (false, true, true, false) := by decide

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文
第二十条　禁止下列损害古树名木及其生长环境的行为：
（一）砍伐；
（二）截除树木主干、断根、剥损树皮；
（三）攀爬、折枝、刻划、钉钉、擅自修剪枝干；
（四）悬挂重物、缠绕树体、架设电线，使用树木作为支撑物或者固定物；
（五）影响树木生长的地面硬化、固化；
（六）在古树名木保护范围内修建建（构）筑物、敷设管线、挖坑取土、采石取砂；
（七）擅自移动或者损毁保护标牌、保护设施；
（八）其他损害古树名木的行为。
禁止行为 · 「禁止下列损害古树名木及其生长环境的行为：」
-/
def check_41c80db29a2b_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_41c80db29a2b_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_41c80db29a2b_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_41c80db29a2b_20, and_assoc]
example : (check_41c80db29a2b_20 false false false false false false false false, check_41c80db29a2b_20 false false false false false false false true, check_41c80db29a2b_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文
第二十一条　违反本条例规定，有下列行为之一的，由古树名木主管部门责令停止违法行为，按照下列规定予以处罚；造成损失的，应当依法赔偿：
（一）违反本条例第十条第三款规定的，处每株一万元以上十万元以下罚款；
（二）违反本条例第十九条第一款、第二十条第一项规定的，处每株十万元以上五十万元以下罚款；
（三）违反本条例第二十条第二项、第六项规定的，处五千元以上五万元以下罚款；
（四）违反本条例第二十条第三项、第四项、第五项规定的，处二百元以上二千元以下罚款；
（五）违反本条例第二十条第七项规定，擅自移动或者损毁保护标牌的，处一百元罚款；擅自移动或者损毁保护设施的，处二百元以上五百元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_41c80db29a2b_21 := inBand 1000000 10000000
theorem rule_41c80db29a2b_21 (fen : Nat) :
    check_41c80db29a2b_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_41c80db29a2b_21 999999, check_41c80db29a2b_21 1000000, check_41c80db29a2b_21 10000000, check_41c80db29a2b_21 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文
第二十三条　违反本条例第十八条第二款和第二十条第二项、第六项规定，造成古树名木严重损害的，处每株五万元以上十万元以下罚款；造成古树名木死亡的，处每株十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_41c80db29a2b_23 := inBand 5000000 10000000
theorem rule_41c80db29a2b_23 (fen : Nat) :
    check_41c80db29a2b_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_41c80db29a2b_23 4999999, check_41c80db29a2b_23 5000000, check_41c80db29a2b_23 10000000, check_41c80db29a2b_23 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文
第二十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_41c80db29a2b_27 := reached 20250101
theorem rule_41c80db29a2b_27 (d : Nat) (h : check_41c80db29a2b_27 d) (later : Nat) (le : d ≤ later) :
    check_41c80db29a2b_27 later := reached_later h le
example : ¬ check_41c80db29a2b_27 20241231 ∧ check_41c80db29a2b_27 20250101 := by
  unfold check_41c80db29a2b_27 reached
  decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第十条　任何单位和个人有权对损害城市市容和环境卫生的行为进行劝阻、举报和投诉。城市市容和环境卫生行政主管部门应当及时对举报、投诉的行为进行查处，并于接到举报、投诉之日起七日内将处理情况反馈举报、投诉人。
城市市容和环境卫生行政主管部门应当设立举报、投诉电话和网络服务平台，并向社会公布。
对在城市市容和环境卫生工作中成绩显著的单位和个人，按照国家和省有关规定，由市、县（市、区）人民政府给予表彰、奖励。
日数余量 · 「七日内」
-/
def check_c7acdcf67786_10 := remaining .day 7
theorem rule_c7acdcf67786_10 (used : Nat) :
    (∃ r : Int, check_c7acdcf67786_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c7acdcf67786_10 .day 6, check_c7acdcf67786_10 .day 7, check_c7acdcf67786_10 .day 8, check_c7acdcf67786_10 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第二十八条　在进行城市新区开发、旧城改造以及建设大型公共建筑时，应当按照城市市容和环境卫生专项规划、环境卫生设施设置标准配套建设公共厕所和生活垃圾分类收集运输等各类环境卫生设施，所需经费应当纳入建设工程概算。
配套建设的环境卫生设施，应当与建设项目主体工程同步设计、同步施工、同步验收。验收合格的，建设单位应当在验收合格后三个月内与接收使用单位办理移交手续，并于办理移交手续后十五日内书面告知所在地城市市容和环境卫生行政主管部门。验收不合格的，建设项目不得交付使用。
日数余量 · 「十五日内」
-/
def check_c7acdcf67786_28 := remaining .day 15
theorem rule_c7acdcf67786_28 (used : Nat) :
    (∃ r : Int, check_c7acdcf67786_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c7acdcf67786_28 .day 14, check_c7acdcf67786_28 .day 15, check_c7acdcf67786_28 .day 16, check_c7acdcf67786_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第四十三条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮（核）、纸屑、烟蒂、包装纸（袋、盒）、饮料罐（瓶）、口香糖渣等废弃物；
（三）乱丢电池、荧光灯管、显示器等特殊废弃物；
（四）乱扔动物尸体；
（五）其他损害公共环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_c7acdcf67786_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c7acdcf67786_43 (x1 x2 x3 x4 x5 : Bool) :
    check_c7acdcf67786_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c7acdcf67786_43, and_assoc]
example : (check_c7acdcf67786_43 false false false false false, check_c7acdcf67786_43 false false false false true, check_c7acdcf67786_43 true false false false false) =
    (false, true, true) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第四十五条　违反第十二条规定，城市市容和环境卫生责任区的责任人不履行管理责任，责任区市容和环境卫生不符合有关标准的，责令限期改正；逾期不改正的，对单位处以五百元以上二千元以下的罚款，对个人处以五十元以上二百元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_c7acdcf67786_45 := inBand 50000 200000
theorem rule_c7acdcf67786_45 (fen : Nat) :
    check_c7acdcf67786_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c7acdcf67786_45 49999, check_c7acdcf67786_45 50000, check_c7acdcf67786_45 200000, check_c7acdcf67786_45 200001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第四十六条　违反第十四条规定，按照下列规定处罚：
（一）建（构）筑物外立面出现残破等情况未及时修复的，责令限期改正；逾期不改正的，对个人处以二百元以上一千元以下的罚款，对单位处以一千元以上五千元以下的罚款；
（二）在主要街道两侧和重点区域的建筑物顶部、阳（平）台外和窗外，堆放、吊挂或者晾晒有碍城市容貌的物品的，责令立即改正；拒不改正的，处以五十元以上二百元以下的罚款；
（三）依附于建（构）筑物违法搭建附属设施的，责令限期拆除；逾期不拆除的，依法强制拆除，处以一千元以上一万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c7acdcf67786_46 := inBand 20000 100000
theorem rule_c7acdcf67786_46 (fen : Nat) :
    check_c7acdcf67786_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c7acdcf67786_46 19999, check_c7acdcf67786_46 20000, check_c7acdcf67786_46 100000, check_c7acdcf67786_46 100001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第四十七条　违反第十五条、第二十条规定，按照下列规定处罚：
（一）擅自挖掘城市道路的，由市政工程行政主管部门责令限期改正，处以二千元以上二万元以下的罚款；
（二）擅自在城市道路设置斜坡、台阶的，或者设置地桩、地锁以及放置其他障碍物圈占道路、公共场地的，责令限期改正；逾期不改正的，处以一百元以上五百元以下的罚款；
（三）挖掘道路未公布批准部门、建设单位、施工单位以及施工期限等内容的，由市政工程行政主管部门责令限期改正；未设置明显标志和安全防围设施的，或者挖掘完工后未及时拆除临时设施、清理现场、恢复原状的，由市政工程行政主管部门责令限期改正，处以二千元以上二万元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_c7acdcf67786_47 := inBand 10000 50000
theorem rule_c7acdcf67786_47 (fen : Nat) :
    check_c7acdcf67786_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c7acdcf67786_47 9999, check_c7acdcf67786_47 10000, check_c7acdcf67786_47 50000, check_c7acdcf67786_47 50001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第四十八条　违反第十六条第二款、第十七条第一款规定，擅自占用城市道路以及桥梁、地下通道、广场等公共场所从事经营活动的，临街和广场周边的经营者超出门窗、外墙进行店外经营、作业或者展示、堆放物品的，或者占用城市道路两侧的公共区域从事经营性车辆维修、清洗和装饰的，责令立即改正；拒不改正的，处以二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_c7acdcf67786_48 := inBand 20000 200000
theorem rule_c7acdcf67786_48 (fen : Nat) :
    check_c7acdcf67786_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c7acdcf67786_48 19999, check_c7acdcf67786_48 20000, check_c7acdcf67786_48 200000, check_c7acdcf67786_48 200001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第四十九条　违反第十八条规定，共享交通工具经营者有下列行为之一，按照下列规定处罚：
（一）投放的车辆不符合有关技术标准规定的，由交通运输主管部门责令限期改正；逾期不改正的，处以一万元以上五万元以下的罚款；
（二）未及时清理妨碍市容和公共交通秩序的共享交通工具的，由城市市容和环境卫生行政主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
任一情形 · 「违反第十八条规定，共享交通工具经营者有下列行为之一，按照下列规定处罚：」
-/
def check_c7acdcf67786_49 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c7acdcf67786_49 (x1 x2 : Bool) :
    check_c7acdcf67786_49 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c7acdcf67786_49]
example : (check_c7acdcf67786_49 false false, check_c7acdcf67786_49 false true, check_c7acdcf67786_49 true false) =
    (false, true, true) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十条　违反第二十二条第二款规定，责令限期改正，逾期不改正的，按照下列规定处罚：
（一）在主要街道和重点区域上空新建架空管线设施的，处以二千元以上二万元以下的罚款；
（二）对暂不能入地的架空管线，未采取有效措施进行规范致使凌乱悬挂的，处以一千元以上五千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_c7acdcf67786_50 := inBand 200000 2000000
theorem rule_c7acdcf67786_50 (fen : Nat) :
    check_c7acdcf67786_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c7acdcf67786_50 199999, check_c7acdcf67786_50 200000, check_c7acdcf67786_50 2000000, check_c7acdcf67786_50 2000001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十二条　违反第二十四条规定，按照下列规定处罚：
（一）未经市、县（市）城市市容和环境卫生行政主管部门同意，擅自设置大型户外广告，影响市容的，责令限期改正；逾期不改正的，依法强制拆除，处以一万元以上十万元以下的罚款；
（二）户外广告、招牌等不符合城市容貌标准和设置技术规范的，或者出现污损、破损、残缺等情况未及时清洗、维修、更换或者拆除的，责令限期改正；逾期不改正的，处以二百元以上一千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c7acdcf67786_52 := inBand 1000000 10000000
theorem rule_c7acdcf67786_52 (fen : Nat) :
    check_c7acdcf67786_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c7acdcf67786_52 999999, check_c7acdcf67786_52 1000000, check_c7acdcf67786_52 10000000, check_c7acdcf67786_52 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十三条　违反第三十四条规定，按照下列规定处罚：
（一）从事生活垃圾经营性清扫、收集、运输的企业未按照有关规定清运生活垃圾的，责令限期改正，处以五千元以上三万元以下的罚款；
（二）从事生活垃圾经营性处置的企业未按照有关规定处理生活垃圾的，责令限期改正，处以三万元以上十万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_c7acdcf67786_53 := inBand 500000 3000000
theorem rule_c7acdcf67786_53 (fen : Nat) :
    check_c7acdcf67786_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c7acdcf67786_53 499999, check_c7acdcf67786_53 500000, check_c7acdcf67786_53 3000000, check_c7acdcf67786_53 3000001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十四条　违反第三十八条规定，按照下列规定处罚：
（一）擅自在街道两侧和公共场地堆放物料，影响市容的，责令限期清理，处以二百元以上一千元以下的罚款；
（二）擅自搭建建（构）筑物或者其他设施，影响市容的，责令限期拆除，处以一千元以上一万元以下的罚款；
（三）未及时清除产生的垃圾等废弃物的，责令立即改正；拒不改正的，处以五百元以上一千元以下的罚款；
（四）活动结束后未及时拆除临时设施的，责令限期拆除；逾期不拆除的，依法强制拆除，处以一千元以上一万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c7acdcf67786_54 := inBand 20000 100000
theorem rule_c7acdcf67786_54 (fen : Nat) :
    check_c7acdcf67786_54 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c7acdcf67786_54 19999, check_c7acdcf67786_54 20000, check_c7acdcf67786_54 100000, check_c7acdcf67786_54 100001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十五条　违反第三十九条、第四十条规定，将落叶、纸屑、尘土等垃圾扫入下水道、绿地和河沟内的，将淤泥、污物直接堆放在城市道路上的，或者未即时清理枝叶、泥土等废弃物的，责令立即改正；拒不改正的，处以二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_c7acdcf67786_55 := inBand 20000 200000
theorem rule_c7acdcf67786_55 (fen : Nat) :
    check_c7acdcf67786_55 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c7acdcf67786_55 19999, check_c7acdcf67786_55 20000, check_c7acdcf67786_55 200000, check_c7acdcf67786_55 200001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十六条　违反第四十一条规定，运输垃圾、渣土、砂石、土方、灰浆、粪便等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由市、县（市）人民政府确定的监督管理部门按照职责分工责令改正，处以二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_c7acdcf67786_56 := inBand 200000 2000000
theorem rule_c7acdcf67786_56 (fen : Nat) :
    check_c7acdcf67786_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c7acdcf67786_56 199999, check_c7acdcf67786_56 200000, check_c7acdcf67786_56 2000000, check_c7acdcf67786_56 2000001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十七条　违反第四十二条规定，按照下列规定处罚：
（一）饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜的，责令限期处理或者予以没收；拒不处理的，处以禽类每只十元以上五十元以下的罚款，畜类每头五十元以上一百元以下的罚款；
（二）宠物在城市道路、公共场所排泄粪便的，责令饲养人或者管理人立即清理；拒不清理的，处以五十元以上二百元以下的罚款。
罚款区间 · 「十元以上五十元以下的罚款」
-/
def check_c7acdcf67786_57 := inBand 1000 5000
theorem rule_c7acdcf67786_57 (fen : Nat) :
    check_c7acdcf67786_57 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_c7acdcf67786_57 999, check_c7acdcf67786_57 1000, check_c7acdcf67786_57 5000, check_c7acdcf67786_57 5001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十八条　违反第四十三条规定，按照下列规定处罚：
（一）随地吐痰、便溺的，或者乱扔果皮（核）、纸屑、烟蒂、包装纸（袋、盒）、饮料罐（瓶）、口香糖渣等废弃物的，责令立即清理；拒不清理的，处以五十元以上二百元以下的罚款；
（二）乱丢电池、荧光灯管、显示器等特殊废弃物的，或者乱扔动物尸体的，责令立即改正；拒不改正的，处以一百元以上一千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_c7acdcf67786_58 := inBand 5000 20000
theorem rule_c7acdcf67786_58 (fen : Nat) :
    check_c7acdcf67786_58 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c7acdcf67786_58 4999, check_c7acdcf67786_58 5000, check_c7acdcf67786_58 20000, check_c7acdcf67786_58 20001) =
    (false, true, true, false) := by decide

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文
第七条　处理建筑垃圾的单位应当向有管理权限的城市管理主管部门申请城市建筑垃圾处置核准。城市管理主管部门应当在接到申请后的二十日内作出是否核准的决定。予以核准的，颁发核准文件；不予核准的，应当告知申请人，并说明理由。
个人装饰装修、维修房屋或者因抢险、救灾等特殊情况需要紧急施工的，可以不办理城市建筑垃圾处置核准，但是应当在施工作业结束后二十四小时内将建筑垃圾清运完毕。
日数余量 · 「二十日内」
-/
def check_fc7c392e9bd1_7 := remaining .day 20
theorem rule_fc7c392e9bd1_7 (used : Nat) :
    (∃ r : Int, check_fc7c392e9bd1_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fc7c392e9bd1_7 .day 19, check_fc7c392e9bd1_7 .day 20, check_fc7c392e9bd1_7 .day 21, check_fc7c392e9bd1_7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第十七条　城市绿化工程和建设工程项目附属绿化工程完成后，建设单位应当依法组织验收，并在验收合格之日起十五个工作日内，将绿化工程的竣工验收资料报送城市绿化行政主管部门备案。
工作日数余量 · 「十五个工作日内」
-/
def check_bb090d543ca6_17 := remaining .workday 15
theorem rule_bb090d543ca6_17 (used : Nat) :
    (∃ r : Int, check_bb090d543ca6_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_bb090d543ca6_17 .workday 14, check_bb090d543ca6_17 .workday 15, check_bb090d543ca6_17 .workday 16, check_bb090d543ca6_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第三十条　因抢险、救灾等紧急情况需要砍伐城市树木的，可以先行处理，二十四小时内报告城市绿化行政主管部门和绿地管理单位。险情消除后五个工作日内，砍伐单位应当向城市绿化行政主管部门补办手续。
工作日数余量 · 「五个工作日内」
-/
def check_bb090d543ca6_30 := remaining .workday 5
theorem rule_bb090d543ca6_30 (used : Nat) :
    (∃ r : Int, check_bb090d543ca6_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bb090d543ca6_30 .workday 4, check_bb090d543ca6_30 .workday 5, check_bb090d543ca6_30 .workday 6, check_bb090d543ca6_30 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第四十一条　城市绿化行政主管部门应当会同有关部门定期开展城市绿化资源调查统计，建立城市绿化资源档案和数字化信息管理系统。
下列城市绿化规划、建设、保护和管理等信息应当自形成或者批准之日起二十个工作日内向社会公开：
（一）经依法批准或者批准改变的城市绿地系统规划；
（二）经依法划定或者调整的城市绿线；
（三）城市绿化行政许可条件、程序以及依法作出的城市绿化行政许可决定；
（四）城市绿化监督检查的情况以及处理结果；
（五）其他依法应当公开的信息。
工作日数余量 · 「自形成或者批准之日起二十个工作日内」
-/
def check_bb090d543ca6_41 := remaining .workday 20
theorem rule_bb090d543ca6_41 (used : Nat) :
    (∃ r : Int, check_bb090d543ca6_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bb090d543ca6_41 .workday 19, check_bb090d543ca6_41 .workday 20, check_bb090d543ca6_41 .workday 21, check_bb090d543ca6_41 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第四十五条　违反本条例第十七条规定，建设单位在验收合格之日起十五个工作日内未将竣工验收资料报送备案的，由市、县（市）城市绿化行政主管部门责令限期改正。
工作日数余量 · 「十五个工作日内」
-/
def check_bb090d543ca6_45 := remaining .workday 15
theorem rule_bb090d543ca6_45 (used : Nat) :
    (∃ r : Int, check_bb090d543ca6_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_bb090d543ca6_45 .workday 14, check_bb090d543ca6_45 .workday 15, check_bb090d543ca6_45 .workday 16, check_bb090d543ca6_45 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第四十八条　违反本条例第二十五条规定，有下列行为之一的，由市、县（市）城市绿化行政主管部门按照以下规定予以处理：
（一）擅自占用城市绿地的，责令限期退还、恢复原状，并处每平方米一千元以上五千元以下罚款；
（二）未按照规定在占用绿地的现场设置公示牌的，责令限期改正；
（三）临时占用绿地期满后，未按照规定期限和要求恢复绿地的，责令限期改正或者采取其他补救措施。
任一情形 · 「违反本条例第二十五条规定，有下列行为之一的，由市、县（市）城市绿化行政主管部门按照以下规定予以处理：」
-/
def check_bb090d543ca6_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bb090d543ca6_48 (x1 x2 x3 : Bool) :
    check_bb090d543ca6_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bb090d543ca6_48, and_assoc]
example : (check_bb090d543ca6_48 false false false, check_bb090d543ca6_48 false false true, check_bb090d543ca6_48 true false false) =
    (false, true, true) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第四十九条　违反本条例第二十六条规定，对不服从公共绿地管理单位管理的商业、服务摊点，由市、县（市）城市绿化行政主管部门给予警告，可以并处一百元以上五百元以下罚款；情节严重的，可以提请市场监督管理行政主管部门吊销营业执照。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_bb090d543ca6_49 := inBand 10000 50000
theorem rule_bb090d543ca6_49 (fen : Nat) :
    check_bb090d543ca6_49 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_bb090d543ca6_49 9999, check_bb090d543ca6_49 10000, check_bb090d543ca6_49 50000, check_bb090d543ca6_49 50001) =
    (false, true, true, false) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第五十条　违反本条例第二十七条规定，有下列行为之一的，由市、县（市）城市绿化行政主管部门按照以下规定予以处罚：
（一）违反第一项、第二项、第三项、第四项、第七项和第九项规定之一的，责令停止侵害或者改正，并处一百元以上一千元以下罚款；
（二）违反第五项规定的，责令限期迁出或者拆除，并处一千元以上五千元以下罚款；
（三）违反第六项规定的，责令限期拆除，并处五千元以上一万元以下罚款；
（四）违反第八项规定的，责令限期恢复，并处每平方米一千元以上五千元以下罚款。
任一情形 · 「违反本条例第二十七条规定，有下列行为之一的，由市、县（市）城市绿化行政主管部门按照以下规定予以处罚：」
-/
def check_bb090d543ca6_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bb090d543ca6_50 (x1 x2 x3 x4 : Bool) :
    check_bb090d543ca6_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bb090d543ca6_50, and_assoc]
example : (check_bb090d543ca6_50 false false false false, check_bb090d543ca6_50 false false false true, check_bb090d543ca6_50 true false false false) =
    (false, true, true) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第五十一条　违反本条例第二十八条规定，擅自砍伐、移植城市树木的，由市、县（市）城市绿化行政主管部门责令停止侵害，处以每株一千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_bb090d543ca6_51 := inBand 100000 1000000
theorem rule_bb090d543ca6_51 (fen : Nat) :
    check_bb090d543ca6_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bb090d543ca6_51 99999, check_bb090d543ca6_51 100000, check_bb090d543ca6_51 1000000, check_bb090d543ca6_51 1000001) =
    (false, true, true, false) := by decide

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文
第三十三条　违反本条例第十二条规定，拒不执行停产或者限产措施的，由生态环境主管部门处以二万元以上二十万元以下罚款；拒不执行停止工地土石方作业或者建筑物拆除施工的，由住房城乡建设、交通运输、城市管理、水利等部门依据各自职责处以一万元以上十万元以下罚款；拒不执行机动车管控措施的，由公安机关交通管理部门依照有关规定予以处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_91996095d3f3_33 := inBand 2000000 20000000
theorem rule_91996095d3f3_33 (fen : Nat) :
    check_91996095d3f3_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_91996095d3f3_33 1999999, check_91996095d3f3_33 2000000, check_91996095d3f3_33 20000000, check_91996095d3f3_33 20000001) =
    (false, true, true, false) := by decide

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文
第三十四条　违反本条例第二十五条第二款规定，在公路上运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆未采取密闭或者其他措施防止物料遗撒的，由交通运输部门责令改正，处以二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_91996095d3f3_34 := inBand 200000 2000000
theorem rule_91996095d3f3_34 (fen : Nat) :
    check_91996095d3f3_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_91996095d3f3_34 199999, check_91996095d3f3_34 200000, check_91996095d3f3_34 2000000, check_91996095d3f3_34 2000001) =
    (false, true, true, false) := by decide

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文
第三十七条　违反本条例第二十九条规定，在禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理部门或者其他有监管职责的部门责令改正，没收烧烤工具和违法所得，并处以五百元以上五千元以下罚款；拒不改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_91996095d3f3_37 := inBand 50000 500000
theorem rule_91996095d3f3_37 (fen : Nat) :
    check_91996095d3f3_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_91996095d3f3_37 49999, check_91996095d3f3_37 50000, check_91996095d3f3_37 500000, check_91996095d3f3_37 500001) =
    (false, true, true, false) := by decide

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文
第三十八条　违反本条例第三十条规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处以五千元以上五万元以下罚款；拒不改正的，责令停业整治。
在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理部门责令改正；拒不改正的，责令关闭，并处以一万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_91996095d3f3_38 := inBand 500000 5000000
theorem rule_91996095d3f3_38 (fen : Nat) :
    check_91996095d3f3_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_91996095d3f3_38 499999, check_91996095d3f3_38 500000, check_91996095d3f3_38 5000000, check_91996095d3f3_38 5000001) =
    (false, true, true, false) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第十二条　设置大型户外广告应当依法申请行政许可，并按照户外广告设置许可证上载明的内容进行设置；未经许可，任何单位和个人不得设置。
设置非大型户外广告的，设置人应当自设置之日起十日内向户外广告设置信息管理系统明示设置信息，城市管理行政主管部门依法进行事中事后监督管理。
日数余量 · 「自设置之日起十日内」
-/
def check_fc66f68e80e6_12 := remaining .day 10
theorem rule_fc66f68e80e6_12 (used : Nat) :
    (∃ r : Int, check_fc66f68e80e6_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fc66f68e80e6_12 .day 9, check_fc66f68e80e6_12 .day 10, check_fc66f68e80e6_12 .day 11, check_fc66f68e80e6_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第十五条　举办文化、旅游、体育、公益活动或者商品展销会、交易会等活动需要设置临时性大型户外广告的，设置人应当在活动举办七日前向户外广告设施所在地城市管理行政主管部门提出申请，并提交下列材料：
（一）临时性户外广告设置申请表；
（二）营业执照或者其他证明主体资格合法有效的文件；
（三）临时性户外广告设置形式和范围的书面说明；
（四）活动需经有关部门批准的，应当提供批准文件。
申请设置临时性大型户外广告的，城市管理行政主管部门应当自受理之日起一个工作日内作出决定。
工作日数余量 · 「自受理之日起一个工作日内」
-/
def check_fc66f68e80e6_15 := remaining .workday 1
theorem rule_fc66f68e80e6_15 (used : Nat) :
    (∃ r : Int, check_fc66f68e80e6_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_fc66f68e80e6_15 .workday 0, check_fc66f68e80e6_15 .workday 1, check_fc66f68e80e6_15 .workday 2, check_fc66f68e80e6_15 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第十七条　临时性大型户外广告设置有效期与活动期限相适应，设置人应当于有效期届满之日起二日内自行拆除。
日数余量 · 「二日内」
-/
def check_fc66f68e80e6_17 := remaining .day 2
theorem rule_fc66f68e80e6_17 (used : Nat) :
    (∃ r : Int, check_fc66f68e80e6_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_fc66f68e80e6_17 .day 1, check_fc66f68e80e6_17 .day 2, check_fc66f68e80e6_17 .day 3, check_fc66f68e80e6_17 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第二十四条　城市管理行政主管部门应当健全户外广告设置举报、投诉处理制度，对属于本部门职权范围内的举报、投诉，应当在三十日内办结，并将处理情况反馈举报、投诉人。
日数余量 · 「三十日内」
-/
def check_fc66f68e80e6_24 := remaining .day 30
theorem rule_fc66f68e80e6_24 (used : Nat) :
    (∃ r : Int, check_fc66f68e80e6_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fc66f68e80e6_24 .day 29, check_fc66f68e80e6_24 .day 30, check_fc66f68e80e6_24 .day 31, check_fc66f68e80e6_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第三十一条　违反本条例第十二条第一款、第十六条第二款规定，未经许可擅自设置大型户外广告、未按照户外广告设置许可证上载明的内容进行设置、户外广告设施设置有效期届满后未按照规定拆除的，由城市管理行政主管部门责令限期改正；逾期不改正的，依法强制拆除，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_fc66f68e80e6_31 := inBand 1000000 10000000
theorem rule_fc66f68e80e6_31 (fen : Nat) :
    check_fc66f68e80e6_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fc66f68e80e6_31 999999, check_fc66f68e80e6_31 1000000, check_fc66f68e80e6_31 10000000, check_fc66f68e80e6_31 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第三十二条　违反本条例第二十七条第一款规定，未进行安全检测的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_fc66f68e80e6_32 := inBand 200000 2000000
theorem rule_fc66f68e80e6_32 (fen : Nat) :
    check_fc66f68e80e6_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fc66f68e80e6_32 199999, check_fc66f68e80e6_32 200000, check_fc66f68e80e6_32 2000000, check_fc66f68e80e6_32 2000001) =
    (false, true, true, false) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第三十三条　违反本条例第二十八条规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，依法强制拆除，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_fc66f68e80e6_33 := inBand 50000 200000
theorem rule_fc66f68e80e6_33 (fen : Nat) :
    check_fc66f68e80e6_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_fc66f68e80e6_33 49999, check_fc66f68e80e6_33 50000, check_fc66f68e80e6_33 200000, check_fc66f68e80e6_33 200001) =
    (false, true, true, false) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第三十八条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_fc66f68e80e6_38 := reached 20210501
theorem rule_fc66f68e80e6_38 (d : Nat) (h : check_fc66f68e80e6_38 d) (later : Nat) (le : d ≤ later) :
    check_fc66f68e80e6_38 later := reached_later h le
example : ¬ check_fc66f68e80e6_38 20210430 ∧ check_fc66f68e80e6_38 20210501 := by
  unfold check_fc66f68e80e6_38 reached
  decide

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文
第三十八条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_2ddb49be5c22_38 := reached 20240301
theorem rule_2ddb49be5c22_38 (d : Nat) (h : check_2ddb49be5c22_38 d) (later : Nat) (le : d ≤ later) :
    check_2ddb49be5c22_38 later := reached_later h le
example : ¬ check_2ddb49be5c22_38 20240229 ∧ check_2ddb49be5c22_38 20240301 := by
  unfold check_2ddb49be5c22_38 reached
  decide

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文
第二十八条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_7455332e5ef5_28 := reached 20220801
theorem rule_7455332e5ef5_28 (d : Nat) (h : check_7455332e5ef5_28 d) (later : Nat) (le : d ≤ later) :
    check_7455332e5ef5_28 later := reached_later h le
example : ¬ check_7455332e5ef5_28 20220731 ∧ check_7455332e5ef5_28 20220801 := by
  unfold check_7455332e5ef5_28 reached
  decide

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文
第三十八条　违反本条例第十八条第一项规定的，由水行政主管部门责令停止违法行为、限期拆除；逾期不拆除的，强行拆除，所需费用由违法者承担，并处一万元以上五万元以下罚款。
违反本条例第十八条第二项规定的，由水行政主管部门责令停止违法行为、限期清除；逾期不清除的，每亩处二百元以上二千元以下罚款，罚款总额最高不超过五万元。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1804721f0bae_38 := inBand 1000000 5000000
theorem rule_1804721f0bae_38 (fen : Nat) :
    check_1804721f0bae_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1804721f0bae_38 999999, check_1804721f0bae_38 1000000, check_1804721f0bae_38 5000000, check_1804721f0bae_38 5000001) =
    (false, true, true, false) := by decide

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文
第四十一条　违反本条例第二十一条规定，未经许可擅自从事河道采砂活动的，由水行政主管部门责令停止违法行为，没收违法所得和所采砂石；违法采砂一百吨以下的，并处五万元以上十万元以下罚款；违法采砂超过一百吨的，并处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1804721f0bae_41 := inBand 5000000 10000000
theorem rule_1804721f0bae_41 (fen : Nat) :
    check_1804721f0bae_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1804721f0bae_41 4999999, check_1804721f0bae_41 5000000, check_1804721f0bae_41 10000000, check_1804721f0bae_41 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文
第四十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_1804721f0bae_44 := reached 20230101
theorem rule_1804721f0bae_44 (d : Nat) (h : check_1804721f0bae_44 d) (later : Nat) (le : d ≤ later) :
    check_1804721f0bae_44 later := reached_later h le
example : ¬ check_1804721f0bae_44 20221231 ∧ check_1804721f0bae_44 20230101 := by
  unfold check_1804721f0bae_44 reached
  decide

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文
第十八条　网格长、网格员在履职过程中不得有下列行为：
（一）泄露国家秘密、商业秘密或者个人隐私；
（二）利用工作之便谋取私利；
（三）在工作中弄虚作假、推诿塞责；
（四）态度蛮横、行为粗暴或者故意刁难服务管理对象；
（五）其他违反网格化服务管理规定的行为。
禁止行为 · 「网格长、网格员在履职过程中不得有下列行为：」
-/
def check_b000c7a555cc_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b000c7a555cc_18 (x1 x2 x3 x4 x5 : Bool) :
    check_b000c7a555cc_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b000c7a555cc_18, and_assoc]
example : (check_b000c7a555cc_18 false false false false false, check_b000c7a555cc_18 false false false false true, check_b000c7a555cc_18 true false false false false) =
    (false, true, true) := by decide

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文
第二十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_b000c7a555cc_23 := reached 20260101
theorem rule_b000c7a555cc_23 (d : Nat) (h : check_b000c7a555cc_23 d) (later : Nat) (le : d ≤ later) :
    check_b000c7a555cc_23 later := reached_later h le
example : ¬ check_b000c7a555cc_23 20251231 ∧ check_b000c7a555cc_23 20260101 := by
  unfold check_b000c7a555cc_23 reached
  decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第二十六条　热用户有权就供热质量、供热服务、供热收费、设施使用维护等事项向热经营企业投诉或者查询，热经营企业应当及时处理或者答复，不能当日处理或者答复的，应当在二日内处理或者答复。
日数余量 · 「二日内」
-/
def check_31d9dd2d0ee7_26 := remaining .day 2
theorem rule_31d9dd2d0ee7_26 (used : Nat) :
    (∃ r : Int, check_31d9dd2d0ee7_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_31d9dd2d0ee7_26 .day 1, check_31d9dd2d0ee7_26 .day 2, check_31d9dd2d0ee7_26 .day 3, check_31d9dd2d0ee7_26 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第三十二条　集中供热主管部门应当会同市场监管、应急管理等部门，按照国家有关标准和规范划定供热设施安全保护范围，热生产企业和热经营企业应当设置安全保护界限标志。
在供热设施安全保护范围内，任何单位和个人不得有下列行为：
（一）损坏或者擅自改装、拆除、迁移公共供热设施；
（二）擅自修建建（构）筑物或者堆放物料；
（三）擅自挖坑、掘土、打桩、顶管；
（四）爆破作业；
（五）利用供热管道和支架敷设管线、悬挂物体；
（六）其他影响供热设施安全的行为。
禁止行为 · 「在供热设施安全保护范围内，任何单位和个人不得有下列行为：」
-/
def check_31d9dd2d0ee7_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_31d9dd2d0ee7_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_31d9dd2d0ee7_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_31d9dd2d0ee7_32, and_assoc]
example : (check_31d9dd2d0ee7_32 false false false false false false, check_31d9dd2d0ee7_32 false false false false false true, check_31d9dd2d0ee7_32 true false false false false false) =
    (false, true, true) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第三十四条　热用户不得有下列行为：
（一）擅自拆改、连接或者隔断供热设施；
（二）安装热水循环装置；
（三）从供热设施中取用热能；
（四）改动、损坏热计量以及温控设施；
（五）擅自开启锁闭阀；
（六）其他损坏供热设施或者影响供热用热的行为。
禁止行为 · 「热用户不得有下列行为：」
-/
def check_31d9dd2d0ee7_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_31d9dd2d0ee7_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_31d9dd2d0ee7_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_31d9dd2d0ee7_34, and_assoc]
example : (check_31d9dd2d0ee7_34 false false false false false false, check_31d9dd2d0ee7_34 false false false false false true, check_31d9dd2d0ee7_34 true false false false false false) =
    (false, true, true) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第三十八条　热生产企业、热经营企业违反本条例规定的，由集中供热主管部门责令限期改正；逾期不改正的，按照下列规定予以处罚；对热用户造成损失的，依法承担赔偿责任：
（一）违反本条例第十六条第一款规定，热生产企业以电量指标限制热电联产机组对外供热的，处五十万元以上一百万元以下罚款；
（二）违反本条例第二十一条第二款规定，室内温度连续四十八小时以上不达标，未减收或者免收热费的，处一万元以上五万元以下罚款；
（三）违反本条例第三十五条第二款规定，发现供热事故或者接到供热事故报告后，未在一小时内到达现场并组织抢修的，处一万元以上五万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_31d9dd2d0ee7_38 := inBand 50000000 100000000
theorem rule_31d9dd2d0ee7_38 (fen : Nat) :
    check_31d9dd2d0ee7_38 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_31d9dd2d0ee7_38 49999999, check_31d9dd2d0ee7_38 50000000, check_31d9dd2d0ee7_38 100000000, check_31d9dd2d0ee7_38 100000001) =
    (false, true, true, false) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第三十九条　违反本条例第三十一条第二款规定的，由集中供热主管部门责令限期恢复原状或者采取其他补救措施；逾期未恢复原状或者采取其他补救措施的，对单位处一万元以上五万元以下罚款，对个人处五百元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_31d9dd2d0ee7_39 := inBand 1000000 5000000
theorem rule_31d9dd2d0ee7_39 (fen : Nat) :
    check_31d9dd2d0ee7_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_31d9dd2d0ee7_39 999999, check_31d9dd2d0ee7_39 1000000, check_31d9dd2d0ee7_39 5000000, check_31d9dd2d0ee7_39 5000001) =
    (false, true, true, false) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第四十三条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_31d9dd2d0ee7_43 := reached 20241101
theorem rule_31d9dd2d0ee7_43 (d : Nat) (h : check_31d9dd2d0ee7_43 d) (later : Nat) (le : d ≤ later) :
    check_31d9dd2d0ee7_43 later := reached_later h le
example : ¬ check_31d9dd2d0ee7_43 20241031 ∧ check_31d9dd2d0ee7_43 20241101 := by
  unfold check_31d9dd2d0ee7_43 reached
  decide

end LocalLaw.Supplement
