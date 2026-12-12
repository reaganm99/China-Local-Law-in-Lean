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

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文
第五十条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_285f6b16bec4_50 := reached 20250901
theorem rule_285f6b16bec4_50 (d : Nat) (h : check_285f6b16bec4_50 d) (later : Nat) (le : d ≤ later) :
    check_285f6b16bec4_50 later := reached_later h le
example : ¬ check_285f6b16bec4_50 20250831 ∧ check_285f6b16bec4_50 20250901 := by
  unfold check_285f6b16bec4_50 reached
  decide

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文
第三十五条　违反本条例第十五条第二款的规定，破坏或者损毁亚鲁王非物质文化遗产的乐器、兵器、器皿等实物的，由县级以上人民政府非物质文化遗产主管部门予以警告，责令停止违法行为，限期改正，赔偿损失；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_4ffdf117a502_35 := inBand 1000000 3000000
theorem rule_4ffdf117a502_35 (fen : Nat) :
    check_4ffdf117a502_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4ffdf117a502_35 999999, check_4ffdf117a502_35 1000000, check_4ffdf117a502_35 3000000, check_4ffdf117a502_35 3000001) =
    (false, true, true, false) := by decide

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文
第三十六条　违反本条例第十六条第二款的规定，破坏或者损毁亚鲁王非物质文化遗产的古墓、古旧建（构）筑物和遗迹、遗址、山体的，由县级以上人民政府非物质文化遗产主管部门责令停止违法行为，限期改正，赔偿损失，并对个人处五百元以上五千元以下的罚款，对单位处一千元以上一万元以下的罚款；情节严重的，对个人处五千元以上五万元以下的罚款，对单位处二万元以上十万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_4ffdf117a502_36 := inBand 50000 500000
theorem rule_4ffdf117a502_36 (fen : Nat) :
    check_4ffdf117a502_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4ffdf117a502_36 49999, check_4ffdf117a502_36 50000, check_4ffdf117a502_36 500000, check_4ffdf117a502_36 500001) =
    (false, true, true, false) := by decide

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文
第三十七条　违反本条例第十八条规定的，由县级以上人民政府非物质文化遗产主管部门给予警告，责令停止违法行为，限期改正，赔偿损失；拒不改正，情节严重的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_4ffdf117a502_37 := inBand 1000000 10000000
theorem rule_4ffdf117a502_37 (fen : Nat) :
    check_4ffdf117a502_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4ffdf117a502_37 999999, check_4ffdf117a502_37 1000000, check_4ffdf117a502_37 10000000, check_4ffdf117a502_37 10000001) =
    (false, true, true, false) := by decide

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文
第三十八条　违反本条例第二十九条第二款规定的，由县级以上人民政府非物质文化遗产主管部门责令改正、停止违法行为、消除影响；造成损失的，依法予以赔偿，并可以处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_4ffdf117a502_38 := inBand 500000 5000000
theorem rule_4ffdf117a502_38 (fen : Nat) :
    check_4ffdf117a502_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4ffdf117a502_38 499999, check_4ffdf117a502_38 500000, check_4ffdf117a502_38 5000000, check_4ffdf117a502_38 5000001) =
    (false, true, true, false) := by decide

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文
第十七条　农村公路及公路用地范围内，禁止实施下列行为：
（一）停放车辆妨碍通行、设置障碍、堆放物品、打场晒粮、摆摊设点、摆设酒席、抛扔杂物、焚烧物品、倾倒垃圾、放养牲畜、种植作物；
（二）修车、洗车、加水，堵塞、损坏、改变公路排水系统或者向路面及其边沟排放污水，或者利用公路桥梁、涵洞、排水沟等设施，设置闸门、筑坝蓄水、挖沟引水；
（三）擅自设置、移动、占用、涂改、遮挡、损毁农村公路交通信号灯、交通标志、交通标牌等；
（四）擅自在未经许可的路段开展机动车驾驶培训；
（五）擅自在农村公路上行驶铁轮车、履带车和其他可能损害路面的机具；
（六）擅自跨越、穿越公路修建桥梁、渡槽，架设管线或者埋设管道、电缆，栽立电杆等；
（七）擅自开挖搭接道口；
（八）擅自挪动、损毁农村公路标桩、界桩；
（九）法律法规禁止的其他行为。
禁止行为 · 「农村公路及公路用地范围内，禁止实施下列行为：」
-/
def check_561d2a8daa56_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_561d2a8daa56_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_561d2a8daa56_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_561d2a8daa56_17, and_assoc]
example : (check_561d2a8daa56_17 false false false false false false false false false, check_561d2a8daa56_17 false false false false false false false false true, check_561d2a8daa56_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文
第三十九条　违反本条例第十六条第一款规定擅自占用、挖掘农村公路的，由县级人民政府交通运输主管部门责令停止违法行为，限期恢复原状，可处以500元以上5000元以下的罚款；逾期不恢复原状的，由县级人民政府交通运输主管部门组织修复，费用由违法行为人承担；情节严重的，处以5000元以上3万元以下的罚款。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_561d2a8daa56_39 := inBand 50000 500000
theorem rule_561d2a8daa56_39 (fen : Nat) :
    check_561d2a8daa56_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_561d2a8daa56_39 49999, check_561d2a8daa56_39 50000, check_561d2a8daa56_39 500000, check_561d2a8daa56_39 500001) =
    (false, true, true, false) := by decide

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文
第四十条　违反本条例第十七条第一项、第二项、第三项、第八项规定的，由县级人民政府交通运输主管部门责令停止违法行为，给予警告、通报批评；造成损害的，限期恢复原状，并可处以200元以上500元以下的罚款；逾期不恢复原状的，由县级人民政府交通运输主管部门组织修复，费用由违法行为人承担；情节严重的，处以500元以上2000元以下的罚款。
违反本条例第十七条第四项规定的，由县级人民政府交通运输主管部门责令停止违法行为，给予警告、通报批评；情节严重的，对个人处以100元以上1000元以下的罚款，对单位处以500元以上5000元以下的罚款。
违反本条例第十七条第五项规定的，由县级人民政府交通运输主管部门责令停止违法行为，给予警告、通报批评；造成损害的，限期恢复原状，并可处以200元以上500元以下的罚款；逾期不恢复原状的，由县级人民政府交通运输主管部门组织修复，费用由违法行为人承担；情节严重的，处以500元以上5000元以下的罚款。
违反本条例第十七条第六项、第七项规定的，由县级人民政府交通运输主管部门责令停止违法行为，给予警告、通报批评；造成损害的，限期恢复原状，并可处以500元以上3000元以下的罚款；逾期不恢复原状的，由县级人民政府交通运输主管部门组织修复，费用由违法行为人承担；情节严重的，处以3000元以上3万元以下的罚款。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def check_561d2a8daa56_40 := inBand 50000 200000
theorem rule_561d2a8daa56_40 (fen : Nat) :
    check_561d2a8daa56_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_561d2a8daa56_40 49999, check_561d2a8daa56_40 50000, check_561d2a8daa56_40 200000, check_561d2a8daa56_40 200001) =
    (false, true, true, false) := by decide

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文
第四十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_561d2a8daa56_43 := reached 20240101
theorem rule_561d2a8daa56_43 (d : Nat) (h : check_561d2a8daa56_43 d) (later : Nat) (le : d ≤ later) :
    check_561d2a8daa56_43 later := reached_later h le
example : ¬ check_561d2a8daa56_43 20231231 ∧ check_561d2a8daa56_43 20240101 := by
  unfold check_561d2a8daa56_43 reached
  decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文
第五十五条　市人民代表大会及其常务委员表决通过的地方性法规，报请省人民代表大会常务委员会批准后，应当自收到批复之日起十五日内由常务委员会发布公告予以公布。
法规被修改的，应当同时公布新的地方性法规文本。
法规被废止的，除由其他法规规定废止该法规的以外，由常务委员会发布公告予以公布。
在常务委员会公报上刊登的地方性法规文本为标准文本。
日数余量 · 「自收到批复之日起十五日内」
-/
def check_f014f29b09b3_55 := remaining .day 15
theorem rule_f014f29b09b3_55 (used : Nat) :
    (∃ r : Int, check_f014f29b09b3_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f014f29b09b3_55 .day 14, check_f014f29b09b3_55 .day 15, check_f014f29b09b3_55 .day 16, check_f014f29b09b3_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文
第五十八条　市人民政府制定的规章，应当在公布后三十日内报常务委员会备案。报送备案的文件包括备案报告、规章文本和说明。
日数余量 · 「三十日内」
-/
def check_f014f29b09b3_58 := remaining .day 30
theorem rule_f014f29b09b3_58 (used : Nat) :
    (∃ r : Int, check_f014f29b09b3_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f014f29b09b3_58 .day 29, check_f014f29b09b3_58 .day 30, check_f014f29b09b3_58 .day 31, check_f014f29b09b3_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文
第六十三条　常务委员会收到省人民代表大会常务委员会主任会议决定转来的对本级人民政府制定的规章的审查意见、研究意见后，应当在七日内转交市人民政府。市人民政府应当依据本条例第六十条的规定，进行修改或者废止。修改或者废止的规章，报常务委员会备案。
常务委员会应当将市人民政府修改或废止规章的结果向省人民代表大会常务委员会报告。
日数余量 · 「七日内」
-/
def check_f014f29b09b3_63 := remaining .day 7
theorem rule_f014f29b09b3_63 (used : Nat) :
    (∃ r : Int, check_f014f29b09b3_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f014f29b09b3_63 .day 6, check_f014f29b09b3_63 .day 7, check_f014f29b09b3_63 .day 8, check_f014f29b09b3_63 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文
第十三条　具有下列情形之一的非居民用水单位，不得增加用水计划总量：
（一）内部管网泄漏，未及时修复的；
（二）用水单耗、重复利用率等主要用水指标不符合行业标准的；
（三）使用国家明令淘汰的用水技术、工艺、产品或者设备的；
（四）法律、法规规定的其他不得增加用水计划总量的情形。
任一情形 · 「具有下列情形之一的非居民用水单位，不得增加用水计划总量：」
-/
def check_6a007f76af87_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a007f76af87_13 (x1 x2 x3 x4 : Bool) :
    check_6a007f76af87_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a007f76af87_13, and_assoc]
example : (check_6a007f76af87_13 false false false false, check_6a007f76af87_13 false false false true, check_6a007f76af87_13 true false false false) =
    (false, true, true) := by decide

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文
第三十六条　本条例自 2023 年 1 月 1 日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_6a007f76af87_36 := reached 20230101
theorem rule_6a007f76af87_36 (d : Nat) (h : check_6a007f76af87_36 d) (later : Nat) (le : d ≤ later) :
    check_6a007f76af87_36 later := reached_later h le
example : ¬ check_6a007f76af87_36 20221231 ∧ check_6a007f76af87_36 20230101 := by
  unfold check_6a007f76af87_36 reached
  decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第三十二条　禁止下列危害城镇绿化及其服务设施的行为：
（一）采摘或者剪切花、果、枝、叶，攀爬、践踏损坏树木花草；
（二）拆除或者损毁绿化带、花坛、绿篱、园林小品、冠名标识等绿化设施；
（三）在树木上刻字、钉钉、剥刮树皮、捆绑铁丝绳索、架设电线；
（四）在绿地或者树池内停放车辆、排放污水、堆放物料、挖坑取土、种植农作物、饲养家禽家畜、焚烧物品；
（五）在绿地内围圈行道树、道路绿地；
（六）在树木上设置广告标牌；
（七）在绿地内搭建、修建建（构）筑物；
（八）在绿地内倾倒或者堆放生活垃圾；
（九）在绿地内倾倒有毒有害物质；
（十）其他危害城镇绿化及其服务设施的行为。
禁止行为 · 「禁止下列危害城镇绿化及其服务设施的行为：」
-/
def check_f5f96acfdd47_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f5f96acfdd47_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f5f96acfdd47_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f5f96acfdd47_32, and_assoc]
example : (check_f5f96acfdd47_32 false false false false false false false false false false, check_f5f96acfdd47_32 false false false false false false false false false true, check_f5f96acfdd47_32 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第四十条　列入重点保护名录的山体除遵守第三十二条规定外，还禁止下列行为：
（一）破山修路，劈山造城；
（二）采矿、采石、挖砂、取土；
（三）未经规划或者违反规划许可，新建、改建、扩建度假村、酒店、商品房等房地产开发项目和其他建（构）筑物；
（四）采伐林木；
（五）建造坟墓；
（六）其他侵占、损害山体绿化的行为。
禁止行为 · 「列入重点保护名录的山体除遵守第三十二条规定外，还禁止下列行为：」
-/
def check_f5f96acfdd47_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f5f96acfdd47_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f5f96acfdd47_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f5f96acfdd47_40, and_assoc]
example : (check_f5f96acfdd47_40 false false false false false false, check_f5f96acfdd47_40 false false false false false true, check_f5f96acfdd47_40 true false false false false false) =
    (false, true, true) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第四十二条　违反本条例第十条第二款规定的，责令改正、限期退还、恢复原状，处每日每平方米一百元以上二百元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_f5f96acfdd47_42 := inBand 10000 20000
theorem rule_f5f96acfdd47_42 (fen : Nat) :
    check_f5f96acfdd47_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_f5f96acfdd47_42 9999, check_f5f96acfdd47_42 10000, check_f5f96acfdd47_42 20000, check_f5f96acfdd47_42 20001) =
    (false, true, true, false) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第四十四条　违反本条例第二十四条第二款规定的，责令改正、限期退还、恢复原状，并处超期每日每平方米三十元以上一百元以下的罚款；造成损失的，应当承担赔偿责任。
违反本条例第二十四条第三款规定的，责令改正；拒不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「三十元以上一百元以下的罚款」
-/
def check_f5f96acfdd47_44 := inBand 3000 10000
theorem rule_f5f96acfdd47_44 (fen : Nat) :
    check_f5f96acfdd47_44 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 7000 :=
  offset_iff 3000 10000 fen (by decide)
example : (check_f5f96acfdd47_44 2999, check_f5f96acfdd47_44 3000, check_f5f96acfdd47_44 10000, check_f5f96acfdd47_44 10001) =
    (false, true, true, false) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第四十五条　违反本条例第二十七条第一款规定的，责令停止违法行为，情节较轻的，处二十元以上五十元以下的罚款，情节严重的，处五十元以上五百元以下的罚款；造成损失的，应当承担赔偿责任。
违反本条例第二十七条第二款规定的，责令限期改正；逾期不改正的，对养护管理责任人处一百元以上一千元以下的罚款。
违反本条例第二十九条、第三十条规定的，责令停止侵害、补种树木，并处擅自移植、砍伐树木价值二倍以上五倍以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def check_f5f96acfdd47_45 := inBand 2000 5000
theorem rule_f5f96acfdd47_45 (fen : Nat) :
    check_f5f96acfdd47_45 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_f5f96acfdd47_45 1999, check_f5f96acfdd47_45 2000, check_f5f96acfdd47_45 5000, check_f5f96acfdd47_45 5001) =
    (false, true, true, false) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第四十六条　违反本条例第三十二条第一项至第五项规定的，责令停止违法行为、采取补救措施、恢复原状，处一百元以上一千元以下的罚款；造成损失的，应当承担赔偿责任。
违反本条例第三十二条第六项、第七项规定的，责令停止违法行为、限期拆除、恢复原状，处五百元以上五千元以下的罚款。
违反本条例第三十二条第八项规定的，对单位责令改正，拒不改正的，处五万元以上五十万元以下的罚款；对个人责令改正，处一百元以上一千元以下的罚款；造成损失的，应当承担赔偿责任。
违反本条例第三十二条第九项规定的，责令停止违法行为、限期改正，处一万元以上十万元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_f5f96acfdd47_46 := inBand 50000 500000
theorem rule_f5f96acfdd47_46 (fen : Nat) :
    check_f5f96acfdd47_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f5f96acfdd47_46 49999, check_f5f96acfdd47_46 50000, check_f5f96acfdd47_46 500000, check_f5f96acfdd47_46 500001) =
    (false, true, true, false) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第四十七条　违反本条例第四十条第一项规定的，责令停止侵害、限期修补；修补不符合要求的，由自然资源、绿化、林业等部门组织修补，费用由责任人承担；情节严重的，并处十万元以上一百万元以下的罚款。
违反本条例第四十条第二项规定的，责令停止开采、恢复原貌，没收开采设备和违法所得，限期修补或者由自然资源、绿化、林业等部门组织修补，费用由责任人承担；情节严重的，并处三万元以上三十万元以下的罚款。
违反本条例第四十条第三项规定的，责令停止建设、限期改正，并处建设工程造价百分之一以上百分之五以下的罚款。
违反本条例第四十条第四项规定的，责令停止采伐，有违法所得的，没收违法所得，限期补植；补植不符合要求的，由绿化、林业等部门组织补植，费用由责任人承担；情节严重的，处被伐林木价值二倍以下的罚款。
违反本条例第四十条第五项规定的，责令停止侵害、限期修补；修补不符合原有地貌的，由自然资源、绿化、林业等部门组织修补，费用由责任人承担；情节严重的，每个墓穴处一千元以上一万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_f5f96acfdd47_47 := inBand 10000000 100000000
theorem rule_f5f96acfdd47_47 (fen : Nat) :
    check_f5f96acfdd47_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_f5f96acfdd47_47 9999999, check_f5f96acfdd47_47 10000000, check_f5f96acfdd47_47 100000000, check_f5f96acfdd47_47 100000001) =
    (false, true, true, false) := by decide

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文
第三十五条　违反本条例第二十一条第一项规定的，由有关主管部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_edc6d03ca419_35 := inBand 20000 100000
theorem rule_edc6d03ca419_35 (fen : Nat) :
    check_edc6d03ca419_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_edc6d03ca419_35 19999, check_edc6d03ca419_35 20000, check_edc6d03ca419_35 100000, check_edc6d03ca419_35 100001) =
    (false, true, true, false) := by decide

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文
第三十六条　违反本条例第二十二条第一项、第二项、第四项、第五项、第六项规定的，行人、乘车人、非机动车驾驶人由公安交通管理部门处警告或者五元以上五十元以下的罚款；机动车驾驶人由公安交通管理部门处警告或者二十元以上二百元以下的罚款。
罚款区间 · 「五元以上五十元以下的罚款」
-/
def check_edc6d03ca419_36 := inBand 500 5000
theorem rule_edc6d03ca419_36 (fen : Nat) :
    check_edc6d03ca419_36 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_edc6d03ca419_36 499, check_edc6d03ca419_36 500, check_edc6d03ca419_36 5000, check_edc6d03ca419_36 5001) =
    (false, true, true, false) := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第十七条　接待团队旅游的购物场所应当符合安全管理、卫生健康、生态环境保护等规定，向公众开放；在经营场所显著位置标明与营业执照登记一致的企业名称；安装图像采集设施设备并正常使用，设置显著提示标识，收集的视频图像信息保存期限不得少于三十日。
接待团队旅游的购物场所经营者不得有下列行为：
（一）设置相对封闭的购物区域，以休息、听课、体验等名义或者形式，哄骗、诱导旅游者购物；
（二）拒绝非团队客人进入；
（三）采用佩戴号牌等方式标识旅游者身份；
（四）向旅行社、导游等相关人员给付回扣等不正当利益；
（五）法律、法规禁止的其他行为。
禁止行为 · 「接待团队旅游的购物场所经营者不得有下列行为：」
-/
def check_8aa33b648334_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8aa33b648334_17 (x1 x2 x3 x4 x5 : Bool) :
    check_8aa33b648334_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8aa33b648334_17, and_assoc]
example : (check_8aa33b648334_17 false false false false false, check_8aa33b648334_17 false false false false true, check_8aa33b648334_17 true false false false false) =
    (false, true, true) := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第二十二条　旅游景区游览服务活动中禁止下列行为：
（一）以游览旅游景区景点名义，诱骗旅游者前往旅游景区外围区域观景；
（二）组织旅游者进入旅游景区内未开发、未开放区域游览；
（三）以逃避票务检验、违反旅游景区安全管理规定等方式，组织旅游者进入旅游景区游览；
（四）法律、法规禁止的其他行为。
禁止行为 · 「旅游景区游览服务活动中禁止下列行为：」
-/
def check_8aa33b648334_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8aa33b648334_22 (x1 x2 x3 x4 : Bool) :
    check_8aa33b648334_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8aa33b648334_22, and_assoc]
example : (check_8aa33b648334_22 false false false false, check_8aa33b648334_22 false false false true, check_8aa33b648334_22 true false false false) =
    (false, true, true) := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第二十五条　违反本条例第十七条第二款第一项规定的，由市场监督管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8aa33b648334_25 := inBand 500000 3000000
theorem rule_8aa33b648334_25 (fen : Nat) :
    check_8aa33b648334_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8aa33b648334_25 499999, check_8aa33b648334_25 500000, check_8aa33b648334_25 3000000, check_8aa33b648334_25 3000001) =
    (false, true, true, false) := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第二十六条　违反本条例第二十二条第一项规定的，由风景名胜区管理机构或者旅游主管部门责令改正；构成违反治安管理行为的，由公安机关依法处理。
违反本条例第二十二条第二项、第三项规定的，由风景名胜区管理机构或者旅游主管部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8aa33b648334_26 := inBand 50000 200000
theorem rule_8aa33b648334_26 (fen : Nat) :
    check_8aa33b648334_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8aa33b648334_26 49999, check_8aa33b648334_26 50000, check_8aa33b648334_26 200000, check_8aa33b648334_26 200001) =
    (false, true, true, false) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第十六条　农村村民建房应当向村民委员会或者村集体经济组织提出书面申请。
对符合宅基地申请条件，并经7日公示期无异议的，由村民委员会签署意见报乡级人民政府审批。
乡级人民政府应当在20日内，依法出具农村宅基地批准书，并报县级人民政府农业农村主管部门备案。
日数余量 · 「20日内」
-/
def check_e20c5a812fd7_16 := remaining .day 20
theorem rule_e20c5a812fd7_16 (used : Nat) :
    (∃ r : Int, check_e20c5a812fd7_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e20c5a812fd7_16 .day 19, check_e20c5a812fd7_16 .day 20, check_e20c5a812fd7_16 .day 21, check_e20c5a812fd7_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第十七条　有下列情形之一的，不予批准宅基地申请：
（一）不符合村寨规划和村土地利用规划的；
（二）不符合一户一宅规定或者宅基地用地标准规定的；
（三）未经依法批准将农用地作为宅基地使用的；
（四）出卖、出租、赠与他人住房或者以其他形式转让住房，又提出宅基地申请的；
（五）拒绝签订原有宅基地退还协议的；
（六）在确定搬迁的自然村现有宅基地上改扩建住宅的；
（七）所申请宅基地存在权属争议的；
（八）法律、法规规定有其他情形的。
任一情形 · 「有下列情形之一的，不予批准宅基地申请：」
-/
def check_e20c5a812fd7_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e20c5a812fd7_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e20c5a812fd7_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e20c5a812fd7_17, and_assoc]
example : (check_e20c5a812fd7_17 false false false false false false false false, check_e20c5a812fd7_17 false false false false false false false true, check_e20c5a812fd7_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第三十二条　县级人民政府应当将村寨规划、建设和管理工作纳入年度目标考核和监督管理。
县级人民政府农业农村、自然资源、住房和城乡建设主管部门应当加强对村寨规划、建设和管理工作的监督检查。
乡级人民政府根据本条例作出行政处罚决定后，应当在5日内将处罚决定向县级人民政府有关行政主管部门备案。
日数余量 · 「5日内」
-/
def check_e20c5a812fd7_32 := remaining .day 5
theorem rule_e20c5a812fd7_32 (used : Nat) :
    (∃ r : Int, check_e20c5a812fd7_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e20c5a812fd7_32 .day 4, check_e20c5a812fd7_32 .day 5, check_e20c5a812fd7_32 .day 6, check_e20c5a812fd7_32 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第三十六条　违反本条例第十三条第一款规定的，由乡级人民政府责令限期拆除，恢复原貌；逾期不拆除的，可以依法拆除，并可处以5000元以上5万元以下罚款。
违反本条例第十三条第四款规定的，由乡级人民政府责令停止建设，限期改正；逾期不改正的，可以依法拆除，并可处以2000元以上2万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_e20c5a812fd7_36 := inBand 500000 5000000
theorem rule_e20c5a812fd7_36 (fen : Nat) :
    check_e20c5a812fd7_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e20c5a812fd7_36 499999, check_e20c5a812fd7_36 500000, check_e20c5a812fd7_36 5000000, check_e20c5a812fd7_36 5000001) =
    (false, true, true, false) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第三十七条　违反本条例第十四条第一款的规定，农村村民将宅基地及其建（构）筑物出售给城镇居民的，由乡级人民政府没收违法所得，并可处以2000元以上2万元以下罚款；城镇居民到农村购买宅基地及其建（构）筑物的，由乡级人民政府责令改正，并可处以5000元以上5万元以下罚款；城镇居民在购买的宅基地上建房的，责令停止建设，限期拆除，逾期不拆除的，可以依法拆除。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_e20c5a812fd7_37 := inBand 200000 2000000
theorem rule_e20c5a812fd7_37 (fen : Nat) :
    check_e20c5a812fd7_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e20c5a812fd7_37 199999, check_e20c5a812fd7_37 200000, check_e20c5a812fd7_37 2000000, check_e20c5a812fd7_37 2000001) =
    (false, true, true, false) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第四十条　违反本条例第二十三条第一项、第二项、第三项规定的，由乡级人民政府责令停止建设、限期拆除、恢复原貌；逾期不改正的，可以依法拆除；情节严重的，并可处以5000元以上5万元以下罚款。
违反本条例第二十三条第四项、第五项规定的，由乡级人民政府责令停止建设、限期改正、恢复原貌；逾期不改正或者无法改正的，可以依法拆除；情节严重的，对个人处以2000元以上2万元以下罚款，对单位处以1万元以上10万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_e20c5a812fd7_40 := inBand 500000 5000000
theorem rule_e20c5a812fd7_40 (fen : Nat) :
    check_e20c5a812fd7_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e20c5a812fd7_40 499999, check_e20c5a812fd7_40 500000, check_e20c5a812fd7_40 5000000, check_e20c5a812fd7_40 5000001) =
    (false, true, true, false) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第四十四条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_e20c5a812fd7_44 := reached 20210601
theorem rule_e20c5a812fd7_44 (d : Nat) (h : check_e20c5a812fd7_44 d) (later : Nat) (le : d ≤ later) :
    check_e20c5a812fd7_44 later := reached_later h le
example : ¬ check_e20c5a812fd7_44 20210531 ∧ check_e20c5a812fd7_44 20210601 := by
  unfold check_e20c5a812fd7_44 reached
  decide

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文
第三十二条　违反本条例第二十三条第一款规定的，由住房和城乡建设、水务、城市管理等部门按照职责分工责令改正，恢复原状或者采取其他补救措施，处五万元以上十万元以下罚款；造成严重后果的，处十万元以上三十万元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_71817b51683f_32 := inBand 5000000 10000000
theorem rule_71817b51683f_32 (fen : Nat) :
    check_71817b51683f_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_71817b51683f_32 4999999, check_71817b51683f_32 5000000, check_71817b51683f_32 10000000, check_71817b51683f_32 10000001) =
    (false, true, true, false) := by decide

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文
第三十五条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_71817b51683f_35 := reached 20241001
theorem rule_71817b51683f_35 (d : Nat) (h : check_71817b51683f_35 d) (later : Nat) (le : d ≤ later) :
    check_71817b51683f_35 later := reached_later h le
example : ¬ check_71817b51683f_35 20240930 ∧ check_71817b51683f_35 20241001 := by
  unfold check_71817b51683f_35 reached
  decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文
第十九条　为保护虹山湖水生态环境，禁止下列行为：
（一）向水体倾倒、乱扔建筑垃圾或者生活垃圾等废弃物；
（二）网箱养殖；
（三）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器；
（四）向水体排放生产、生活污水；
（五）改变水资源、水环境自然状态活动；
（六）其他污染或者破坏虹山湖水生态环境的行为。
禁止行为 · 「为保护虹山湖水生态环境，禁止下列行为：」
-/
def check_5948e66cd92b_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5948e66cd92b_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5948e66cd92b_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5948e66cd92b_19, and_assoc]
example : (check_5948e66cd92b_19 false false false false false false, check_5948e66cd92b_19 false false false false false true, check_5948e66cd92b_19 true false false false false false) =
    (false, true, true) := by decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文
第二十五条　违反本条例第十八条规定的，由虹山湖公园管理机构或者有关行政主管部门按照下列规定予以处罚：
（一）违反第三项、第五项、第七项、第八项规定的，给予警告，责令停止违法行为，限期恢复原状或者采取其他补救措施；情节严重的，处五十元以上五百元以下的罚款；
（二）违反第四项规定的，说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款；
（三）违反第九项规定的，给予警告，责令停止违法行为，采取其他补救措施；情节严重的，处五百元以上二千元以下的罚款；造成损失的，应当赔偿；
（四）违反第十项、第十一项规定的，给予警告，责令停止违法行为，采取其他补救措施；情节严重的，处五百元以上五千元以下的罚款；造成损失的，应当赔偿；
（五）违反第十三项规定的，责令改正，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（六）违反第十四项规定的，责令停止违法行为，限期恢复原状，没收违法所得，对单位处二万元以上二十万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_5948e66cd92b_25 := inBand 5000 50000
theorem rule_5948e66cd92b_25 (fen : Nat) :
    check_5948e66cd92b_25 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_5948e66cd92b_25 4999, check_5948e66cd92b_25 5000, check_5948e66cd92b_25 50000, check_5948e66cd92b_25 50001) =
    (false, true, true, false) := by decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文
第二十六条　违反本条例第十九条规定的，由虹山湖公园管理机构或者有关行政主管部门按照下列规定予以处罚：
（一）违反第二项规定的，责令停止违法行为，对单位处二千元以上二万元以下的罚款；对个人处五百元以上五千元以下的罚款；
（二）违反第三项规定的，责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（三）违反第五项规定的，责令停止违法行为，限期恢复原状，对单位处五万元以上十万元以下的罚款；对个人处一千元以上一万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_5948e66cd92b_26 := inBand 200000 2000000
theorem rule_5948e66cd92b_26 (fen : Nat) :
    check_5948e66cd92b_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5948e66cd92b_26 199999, check_5948e66cd92b_26 200000, check_5948e66cd92b_26 2000000, check_5948e66cd92b_26 2000001) =
    (false, true, true, false) := by decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文
第二十八条　违反本条例第二十二条规定，未经批准举办大型游乐等活动的，由虹山湖公园管理机构或者有关行政主管部门责令停止违法行为，有违法所得的，没收违法所得，并可以处一万元以上五万元以下的罚款；对公园环境造成破坏的，限期恢复原状或者采取其他补救措施；情节严重的，可以处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5948e66cd92b_28 := inBand 1000000 5000000
theorem rule_5948e66cd92b_28 (fen : Nat) :
    check_5948e66cd92b_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5948e66cd92b_28 999999, check_5948e66cd92b_28 1000000, check_5948e66cd92b_28 5000000, check_5948e66cd92b_28 5000001) =
    (false, true, true, false) := by decide

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文
第四十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_e8b59fe22a8a_45 := reached 20260101
theorem rule_e8b59fe22a8a_45 (d : Nat) (h : check_e8b59fe22a8a_45 d) (later : Nat) (le : d ≤ later) :
    check_e8b59fe22a8a_45 later := reached_later h le
example : ¬ check_e8b59fe22a8a_45 20251231 ∧ check_e8b59fe22a8a_45 20260101 := by
  unfold check_e8b59fe22a8a_45 reached
  decide

end LocalLaw.Supplement
