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

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文
第三十七条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_04431e27f7f3_37 := reached 20240901
theorem rule_04431e27f7f3_37 (d : Nat) (h : check_04431e27f7f3_37 d) (later : Nat) (le : d ≤ later) :
    check_04431e27f7f3_37 later := reached_later h le
example : ¬ check_04431e27f7f3_37 20240831 ∧ check_04431e27f7f3_37 20240901 := by
  unfold check_04431e27f7f3_37 reached
  decide

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文
第三十二条　违反本条例第二十三条第一款、第三款规定，未经公园绿地管理机构准许的车辆进入公园绿地停车场以外的区域或者准许进入公园绿地的车辆未按照公园绿地管理机构规定的路线和速度行驶的，由城市绿化主管部门责令改正；拒不改正的，对非机动车辆驾驶人处二十元以上五十元以下罚款，对机动车辆驾驶人处二百元罚款。
违反本条例第二十三条第三款规定，准许进入公园绿地的车辆未按照公园绿地管理机构指定的地点停放的，由城市绿化主管部门依照《广东省城市绿化条例》有关规定处理。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_556298360920_32 := inBand 2000 5000
theorem rule_556298360920_32 (fen : Nat) :
    check_556298360920_32 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_556298360920_32 1999, check_556298360920_32 2000, check_556298360920_32 5000, check_556298360920_32 5001) =
    (false, true, true, false) := by decide

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文
第二十四条　农村生活垃圾收集、运输单位，违反本条例第十六条规定，有下列行为之一的，依照《中华人民共和国固体废物污染环境防治法》《广东省城乡生活垃圾管理条例》等法律、法规有关规定处理：
（一）将已分类投放的生活垃圾进行混合收集或者将已分类收集的生活垃圾进行混合运输的；
（二）在运输过程中沿途丢弃、遗撒生活垃圾或者滴漏污水的。
任一情形 · 「农村生活垃圾收集、运输单位，违反本条例第十六条规定，有下列行为之一的，依照《中华人民共和国固体废物污染环境防治法》《广东省城乡生活垃圾管理条例》等法律、法规有关规定处理：」
-/
def check_aa080c3b1eb4_24 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_aa080c3b1eb4_24 (x1 x2 : Bool) :
    check_aa080c3b1eb4_24 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_aa080c3b1eb4_24]
example : (check_aa080c3b1eb4_24 false false, check_aa080c3b1eb4_24 false true, check_aa080c3b1eb4_24 true false) =
    (false, true, true) := by decide

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文
第二十六条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_aa080c3b1eb4_26 := reached 20221001
theorem rule_aa080c3b1eb4_26 (d : Nat) (h : check_aa080c3b1eb4_26 d) (later : Nat) (le : d ≤ later) :
    check_aa080c3b1eb4_26 later := reached_later h le
example : ¬ check_aa080c3b1eb4_26 20220930 ∧ check_aa080c3b1eb4_26 20221001 := by
  unfold check_aa080c3b1eb4_26 reached
  decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文
第十六条　立法规划、立法计划及其调整情况应当在主任会议通过后的十五日内抄送省人民代表大会常务委员会法制工作机构。
日数余量 · 「十五日内」
-/
def check_39c4f781ddd1_16 := remaining .day 15
theorem rule_39c4f781ddd1_16 (used : Nat) :
    (∃ r : Int, check_39c4f781ddd1_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_39c4f781ddd1_16 .day 14, check_39c4f781ddd1_16 .day 15, check_39c4f781ddd1_16 .day 16, check_39c4f781ddd1_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文
第六十二条　地方性法规自公布之日起十五日内，市人民代表大会常务委员会应当将常务委员会发布的公告、法规文本及其说明的纸质版本和电子版本报送省人民代表大会常务委员会。
日数余量 · 「自公布之日起十五日内」
-/
def check_39c4f781ddd1_62 := remaining .day 15
theorem rule_39c4f781ddd1_62 (used : Nat) :
    (∃ r : Int, check_39c4f781ddd1_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_39c4f781ddd1_62 .day 14, check_39c4f781ddd1_62 .day 15, check_39c4f781ddd1_62 .day 16, check_39c4f781ddd1_62 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文
第六十六条　列入常务委员会会议议程的地方性法规解释草案，由常务委员会法制工作机构在会议上作地方性法规解释草案说明。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
地方性法规的解释应当在解释作出后的十五日内报送省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_39c4f781ddd1_66 := remaining .day 15
theorem rule_39c4f781ddd1_66 (used : Nat) :
    (∃ r : Int, check_39c4f781ddd1_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_39c4f781ddd1_66 .day 14, check_39c4f781ddd1_66 .day 15, check_39c4f781ddd1_66 .day 16, check_39c4f781ddd1_66 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文
第二十九条　违反本条例第十二条第一款、第十三条第一款、第二款第三项规定，未按照分类规定投放生活垃圾，或者未按规定投放体积较大的废弃物品的，由县级以上人民政府城市环境卫生主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_adb7afb56c52_29 := inBand 5000000 50000000
theorem rule_adb7afb56c52_29 (fen : Nat) :
    check_adb7afb56c52_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_adb7afb56c52_29 4999999, check_adb7afb56c52_29 5000000, check_adb7afb56c52_29 50000000, check_adb7afb56c52_29 50000001) =
    (false, true, true, false) := by decide

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文
第三十一条　违反本条例第十九条第一款规定，新建、改建、扩建建设项目的配套生活垃圾分类投放、收集、转运设施未达到规划设计要求，或者未与主体工程、首期工程同时交付使用的，由县级以上人民政府自然资源、生态环境、城市环境卫生等有关部门根据职责分工，责令限期改正，可以处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_adb7afb56c52_31 := inBand 3000000 10000000
theorem rule_adb7afb56c52_31 (fen : Nat) :
    check_adb7afb56c52_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_adb7afb56c52_31 2999999, check_adb7afb56c52_31 3000000, check_adb7afb56c52_31 10000000, check_adb7afb56c52_31 10000001) =
    (false, true, true, false) := by decide

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文
第三十四条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_adb7afb56c52_34 := reached 20250801
theorem rule_adb7afb56c52_34 (d : Nat) (h : check_adb7afb56c52_34 d) (later : Nat) (le : d ≤ later) :
    check_adb7afb56c52_34 later := reached_later h le
example : ¬ check_adb7afb56c52_34 20250731 ∧ check_adb7afb56c52_34 20250801 := by
  unfold check_adb7afb56c52_34 reached
  decide

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文
第二十八条　违反本条例第十四条第七项规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖的，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由县级以上人民政府住房和城乡建设等主管部门责令改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d72094e7abe1_28 := inBand 5000000 10000000
theorem rule_d72094e7abe1_28 (fen : Nat) :
    check_d72094e7abe1_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d72094e7abe1_28 4999999, check_d72094e7abe1_28 5000000, check_d72094e7abe1_28 10000000, check_d72094e7abe1_28 10000001) =
    (false, true, true, false) := by decide

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文
第二十九条　违反本条例第十七条第二项至第八项和第十九条第一款规定，施工单位未按照规定采取扬尘污染防治措施的，由县级以上人民政府住房和城乡建设等主管部门按照职责责令改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d72094e7abe1_29 := inBand 5000000 10000000
theorem rule_d72094e7abe1_29 (fen : Nat) :
    check_d72094e7abe1_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d72094e7abe1_29 4999999, check_d72094e7abe1_29 5000000, check_d72094e7abe1_29 10000000, check_d72094e7abe1_29 10000001) =
    (false, true, true, false) := by decide

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文
第三十一条　违反本条例第二十一条、第二十四条规定，有下列行为之一的，由县级以上人民政府生态环境、住房和城乡建设、城市管理和综合执法等主管部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治：
（一）未密闭煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料的；
（二）对不能密闭的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的；
（三）装卸物料未采取密闭或者喷淋等方式控制扬尘排放的；
（四）码头、矿山、填埋场和消纳场未采取有效措施防治扬尘污染的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d72094e7abe1_31 := inBand 1000000 10000000
theorem rule_d72094e7abe1_31 (fen : Nat) :
    check_d72094e7abe1_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d72094e7abe1_31 999999, check_d72094e7abe1_31 1000000, check_d72094e7abe1_31 10000000, check_d72094e7abe1_31 10000001) =
    (false, true, true, false) := by decide

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文
第三十二条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_d72094e7abe1_32 := reached 20220501
theorem rule_d72094e7abe1_32 (d : Nat) (h : check_d72094e7abe1_32 d) (later : Nat) (le : d ≤ later) :
    check_d72094e7abe1_32 later := reached_later h le
example : ¬ check_d72094e7abe1_32 20220430 ∧ check_d72094e7abe1_32 20220501 := by
  unfold check_d72094e7abe1_32 reached
  decide

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文
第三十六条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_f9df0532b0de_36 := reached 20230501
theorem rule_f9df0532b0de_36 (d : Nat) (h : check_f9df0532b0de_36 d) (later : Nat) (le : d ≤ later) :
    check_f9df0532b0de_36 later := reached_later h le
example : ¬ check_f9df0532b0de_36 20230430 ∧ check_f9df0532b0de_36 20230501 := by
  unfold check_f9df0532b0de_36 reached
  decide

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文
第二十七条　违反本条例第十四条第三款规定，春砂仁生产企业、农民专业合作社未如实记录、提供可供追溯相关生产信息的，由农业农村主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d2e7cee29fa4_27 := inBand 200000 2000000
theorem rule_d2e7cee29fa4_27 (fen : Nat) :
    check_d2e7cee29fa4_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d2e7cee29fa4_27 199999, check_d2e7cee29fa4_27 200000, check_d2e7cee29fa4_27 2000000, check_d2e7cee29fa4_27 2000001) =
    (false, true, true, false) := by decide

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文
第二十七条　本规定自2025年3月1日起施行。
施行日 · 「本规定自2025年3月1日起施行。」
-/
def check_9c88f3b46281_27 := reached 20250301
theorem rule_9c88f3b46281_27 (d : Nat) (h : check_9c88f3b46281_27 d) (later : Nat) (le : d ≤ later) :
    check_9c88f3b46281_27 later := reached_later h le
example : ¬ check_9c88f3b46281_27 20250228 ∧ check_9c88f3b46281_27 20250301 := by
  unfold check_9c88f3b46281_27 reached
  decide

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文
第四十三条　违反本条例第二十一条第二款规定，利用雨水排放系统排放污水的，由县级以上人民政府污水管网建设维护主管部门、城市管理和综合执法部门依照职权，责令改正，给予警告；拒不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_324fa73f4996_43 := inBand 10000000 20000000
theorem rule_324fa73f4996_43 (fen : Nat) :
    check_324fa73f4996_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_324fa73f4996_43 9999999, check_324fa73f4996_43 10000000, check_324fa73f4996_43 20000000, check_324fa73f4996_43 20000001) =
    (false, true, true, false) := by decide

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文
第四十六条　本条例自2018年12月30日起施行。
施行日 · 「本条例自2018年12月30日起施行。」
-/
def check_324fa73f4996_46 := reached 20181230
theorem rule_324fa73f4996_46 (d : Nat) (h : check_324fa73f4996_46 d) (later : Nat) (le : d ≤ later) :
    check_324fa73f4996_46 later := reached_later h le
example : ¬ check_324fa73f4996_46 20181229 ∧ check_324fa73f4996_46 20181230 := by
  unfold check_324fa73f4996_46 reached
  decide

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文
第三十二条　违反本条例规定，有下列行为之一的，由生态环境主管部门依法予以处理：
（一）未采取有效措施，导致恶臭气体和畜禽养殖废弃物渗出、泄漏的；
（二）违反排污许可重点管理或者登记管理排放畜禽养殖污染物的；
（三）将畜禽养殖废弃物用作肥料还田，超出土地消纳能力，造成环境污染的；
（四）向环境直接排放未经处理的畜禽养殖污染物的；
（五）超过广东省畜禽养殖业污染物排放标准和本市的重点污染物排放总量控制指标排放畜禽养殖污染物的。
任一情形 · 「违反本条例规定，有下列行为之一的，由生态环境主管部门依法予以处理：」
-/
def check_7819ce498627_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7819ce498627_32 (x1 x2 x3 x4 x5 : Bool) :
    check_7819ce498627_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7819ce498627_32, and_assoc]
example : (check_7819ce498627_32 false false false false false, check_7819ce498627_32 false false false false true, check_7819ce498627_32 true false false false false) =
    (false, true, true) := by decide

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文
第三十三条　违反本条例第十七条第二款规定，对染疫畜禽及其排泄物、染疫畜禽产品或者被染疫畜禽、畜禽产品污染的运载工具、垫料、包装物、容器等未按照规定处置的，由农业农村主管部门责令限期处理；逾期不处理的，由农业农村主管部门委托有关单位代为处理，所需费用由违法行为人承担，处五千元以上五万元以下罚款。
违反本条例第十七条第三款规定，未按照规定处理或者随意弃置病死畜禽、病害畜禽产品的，由农业农村主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
造成环境污染或者生态破坏的，依照环境保护有关法律法规进行处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7819ce498627_33 := inBand 500000 5000000
theorem rule_7819ce498627_33 (fen : Nat) :
    check_7819ce498627_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7819ce498627_33 499999, check_7819ce498627_33 500000, check_7819ce498627_33 5000000, check_7819ce498627_33 5000001) =
    (false, true, true, false) := by decide

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文
第三十五条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_7819ce498627_35 := reached 20251201
theorem rule_7819ce498627_35 (d : Nat) (h : check_7819ce498627_35 d) (later : Nat) (le : d ≤ later) :
    check_7819ce498627_35 later := reached_later h le
example : ¬ check_7819ce498627_35 20251130 ∧ check_7819ce498627_35 20251201 := by
  unfold check_7819ce498627_35 reached
  decide

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文
第九条　石望铸钱遗址保护范围内禁止下列行为：
（一）损毁遗址或遗址保护标志；
（二）刻划、涂污或者以其他方式故意损坏遗址、文物；
（三）擅自取土、采石、采矿；
（四）违法排放污水、废气和其他污染物；
（五）存放危害文物安全的易燃、易爆、放射性、腐蚀性危险物品；
（六）未经批准进行其他建设工程；
（七）新建坟墓；
（八）擅自进行爆破、钻探、挖掘等作业；
（九）发现文物后藏匿不报或者拒不上交；
（十）其他可能影响遗址安全、污染遗址及其环境的行为。
禁止行为 · 「石望铸钱遗址保护范围内禁止下列行为：」
-/
def check_e518e128b07e_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e518e128b07e_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e518e128b07e_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e518e128b07e_9, and_assoc]
example : (check_e518e128b07e_9 false false false false false false false false false false, check_e518e128b07e_9 false false false false false false false false false true, check_e518e128b07e_9 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文
第二十条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_e518e128b07e_20 := reached 20231201
theorem rule_e518e128b07e_20 (d : Nat) (h : check_e518e128b07e_20 d) (later : Nat) (le : d ≤ later) :
    check_e518e128b07e_20 later := reached_later h le
example : ¬ check_e518e128b07e_20 20231130 ∧ check_e518e128b07e_20 20231201 := by
  unfold check_e518e128b07e_20 reached
  decide

end LocalLaw.Supplement
