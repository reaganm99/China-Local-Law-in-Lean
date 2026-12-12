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

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第二十三条　立法建议项目有下列情形之一的，不予列入年度立法计划：
（一）超越立法权限或者主要内容与上位法相抵触的；
（二）拟解决的主要问题已经通过其他立法解决的；
（三）立法目的不明确或者拟设定的制度、规范难以实现立法目的的；
（四）主要内容难以操作执行的；
（五）与主要内容相关的上位法正在修改，即将出台的。
任一情形 · 「立法建议项目有下列情形之一的，不予列入年度立法计划：」
-/
def check_d623301e6458_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d623301e6458_23 (x1 x2 x3 x4 x5 : Bool) :
    check_d623301e6458_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d623301e6458_23, and_assoc]
example : (check_d623301e6458_23 false false false false false, check_d623301e6458_23 false false false false true, check_d623301e6458_23 true false false false false) =
    (false, true, true) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第八十条　地方性法规有下列情形之一的，由常务委员会解释：
（一）地方性法规的规定需要进一步明确具体含义的；
（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
任一情形 · 「地方性法规有下列情形之一的，由常务委员会解释：」
-/
def check_d623301e6458_80 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d623301e6458_80 (x1 x2 : Bool) :
    check_d623301e6458_80 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d623301e6458_80]
example : (check_d623301e6458_80 false false, check_d623301e6458_80 false true, check_d623301e6458_80 true false) =
    (false, true, true) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第八十七条　市人民政府制定的规章应当在公布后三十日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
市人民政府应当按要求提交备案所需材料，并同时报送相关电子文本。
日数余量 · 「三十日内」
-/
def check_d623301e6458_87 := remaining .day 30
theorem rule_d623301e6458_87 (used : Nat) :
    (∃ r : Int, check_d623301e6458_87 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d623301e6458_87 .day 29, check_d623301e6458_87 .day 30, check_d623301e6458_87 .day 31, check_d623301e6458_87 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文
第三十二条　畜禽散养密集区内的畜禽养殖专业户、散养户等规模以下畜禽养殖户在集中处理设施外倾倒、排放畜禽粪污，污染水体的，由乡镇人民政府、街道办事处责令改正，处一千元以上三千元以下的罚款。畜禽散养密集区外的畜禽养殖专业户、散养户等规模以下养殖户未及时对畜禽粪污等进行收集、贮存、清运，导致渗出、泄漏，污染水体的，由乡镇人民政府、街道办事处责令改正，处五百元以上二千元以下的罚款。属于初次违法且危害后果轻微并及时改正的，可以不予处罚。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_4f04aee2ba23_32 := inBand 100000 300000
theorem rule_4f04aee2ba23_32 (fen : Nat) :
    check_4f04aee2ba23_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_4f04aee2ba23_32 99999, check_4f04aee2ba23_32 100000, check_4f04aee2ba23_32 300000, check_4f04aee2ba23_32 300001) =
    (false, true, true, false) := by decide

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文
第十一条　转让、买卖医疗废物的，由生态环境主管部门责令转让、买卖双方立即停止违法行为，给予警告，没收违法所得；违法所得5000元以上的，处违法所得2倍以上5倍以下罚款；没有违法所得或者违法所得不足5000元的，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_a2e226b1d298_11 := inBand 500000 2000000
theorem rule_a2e226b1d298_11 (fen : Nat) :
    check_a2e226b1d298_11 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a2e226b1d298_11 499999, check_a2e226b1d298_11 500000, check_a2e226b1d298_11 2000000, check_a2e226b1d298_11 2000001) =
    (false, true, true, false) := by decide

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文
第十三条　医疗卫生机构、医疗废物集中处置单位有下列情形之一的，由县级以上人民政府卫生健康主管部门或者生态环境主管部门按照各自的职责责令限期改正，给予警告，并处5000元以上1万元以下罚款；逾期不改正的，处1万元以上3万元以下罚款；造成传染病传播或者环境污染事故的，由原发证部门暂扣或者吊销执业许可证件或者经营许可证件：
（一）丢弃、掩埋、焚烧以及以其他方式擅自处置医疗废物，在非贮存地点倾倒、堆放医疗废物或者将医疗废物混入其他废物和生活垃圾的；
（二）将医疗废物交给未取得经营许可证的单位或者个人收集、运输、贮存、处置的；
（三）对医疗废物的处置不符合国家规定的环境保护、卫生等标准和规范的；
（四）未按照本规定对污水、传染病病人或者疑似传染病病人的排泄物进行严格消毒，或者未达到国家规定的排放标准排入污水处理系统的；
（五）对收治的传染病病人或者疑似传染病病人产生的生活垃圾，未按照医疗废物进行管理和处置的。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_a2e226b1d298_13 := inBand 500000 1000000
theorem rule_a2e226b1d298_13 (fen : Nat) :
    check_a2e226b1d298_13 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a2e226b1d298_13 499999, check_a2e226b1d298_13 500000, check_a2e226b1d298_13 1000000, check_a2e226b1d298_13 1000001) =
    (false, true, true, false) := by decide

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文
第三十七条　违反本条例第二十三条第一款规定的，对超过《声环境质量标准》规定的环境噪声排放标准的，由市城市管理行政主管部门依法处罚。对违反在各公园规定的时段和区域进行体育健身娱乐活动的，由市园林行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8541475737e4_37 := inBand 5000 20000
theorem rule_8541475737e4_37 (fen : Nat) :
    check_8541475737e4_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8541475737e4_37 4999, check_8541475737e4_37 5000, check_8541475737e4_37 20000, check_8541475737e4_37 20001) =
    (false, true, true, false) := by decide

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文
第三十九条　违反本条例第二十六条规定的，由市园林行政主管部门依据相关法律、法规予以处罚；法律、法规没有规定的给予警告，并责令改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8541475737e4_39 := inBand 5000 20000
theorem rule_8541475737e4_39 (fen : Nat) :
    check_8541475737e4_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8541475737e4_39 4999, check_8541475737e4_39 5000, check_8541475737e4_39 20000, check_8541475737e4_39 20001) =
    (false, true, true, false) := by decide

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文
第四十二条　本条例自2018年8月8日起施行。
施行日 · 「本条例自2018年8月8日起施行。」
-/
def check_8541475737e4_42 := reached 20180808
theorem rule_8541475737e4_42 (d : Nat) (h : check_8541475737e4_42 d) (later : Nat) (le : d ≤ later) :
    check_8541475737e4_42 later := reached_later h le
example : ¬ check_8541475737e4_42 20180807 ∧ check_8541475737e4_42 20180808 := by
  unfold check_8541475737e4_42 reached
  decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第二十九条　在城市绿地范围内禁止下列损害城市绿化及其附属设施的行为：
（一）践踏草坪、折损花草、停放车辆、堆放物品、挖沙取土、种植作物、饲养家禽家畜等损害绿地的；
（二）攀折、刻划、缠绕、剥皮、挖根、吊挂物品等损害树木的；
（三）利用树木搭建建筑物、构筑物的；
（四）损毁树木支架、护栏、标识标牌等绿化附属设施的；
（五）其他损害城市绿化及其附属设施的行为。
禁止行为 · 「在城市绿地范围内禁止下列损害城市绿化及其附属设施的行为：」
-/
def check_3394170469fc_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3394170469fc_29 (x1 x2 x3 x4 x5 : Bool) :
    check_3394170469fc_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3394170469fc_29, and_assoc]
example : (check_3394170469fc_29 false false false false false, check_3394170469fc_29 false false false false true, check_3394170469fc_29 true false false false false) =
    (false, true, true) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第三十六条　违反本条例第二十九条规定，由城市绿化行政主管部门按照下列规定予以处罚，造成损失的，应当负赔偿责任：
践踏草坪、折损花草、停放车辆、堆放物品、挖沙取土损害绿地的，责令停止侵害，恢复原状，情节严重的直接责任人可处以一百元以上五百元以下罚款；
（二）种植作物损害绿地的，责令限期改正，恢复原状，处以五百元以上一千元以下罚款；
（三）饲养家禽家畜损害绿地的，责令限期改正，恢复原状；逾期未改正的，处以每只五十元的罚款；
（四）攀折、刻划、缠绕损害树木的，处以每处二百元以上五百元以下罚款；
（五）剥皮、挖根损害树木的，责令停止侵害，处以五百元以上一千元以下罚款；
（六）吊挂物品损害树木的，责令改正；拒不改正的，处以一百元罚款；
（七）损毁树木支架、护栏、标识标牌等绿化附属设施的，责令停止侵害，恢复原状，对情节严重的直接责任人可按其造价二倍处以罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_3394170469fc_36 := inBand 10000 50000
theorem rule_3394170469fc_36 (fen : Nat) :
    check_3394170469fc_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_3394170469fc_36 9999, check_3394170469fc_36 10000, check_3394170469fc_36 50000, check_3394170469fc_36 50001) =
    (false, true, true, false) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第三十九条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_3394170469fc_39 := reached 20230801
theorem rule_3394170469fc_39 (d : Nat) (h : check_3394170469fc_39 d) (later : Nat) (le : d ≤ later) :
    check_3394170469fc_39 later := reached_later h le
example : ¬ check_3394170469fc_39 20230731 ∧ check_3394170469fc_39 20230801 := by
  unfold check_3394170469fc_39 reached
  decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第十八条　工程施工单位应当及时清运工程施工过程中产生的建筑垃圾等固体废物，并按照有关规定进行利用或者处置。
施工单位进行管线铺设、道路开挖、管道清污、绿化等施工作业的，应当在施工完成后二十四小时内将建筑垃圾清运完毕；拆除建筑物、构筑物后，应当在十五日内将建筑垃圾清运完毕。
日数余量 · 「十五日内」
-/
def check_0404b09ee550_18 := remaining .day 15
theorem rule_0404b09ee550_18 (used : Nat) :
    (∃ r : Int, check_0404b09ee550_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0404b09ee550_18 .day 14, check_0404b09ee550_18 .day 15, check_0404b09ee550_18 .day 16, check_0404b09ee550_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第二十七条　违反本条例第十五条第二项规定，未及时清运装饰装修垃圾的，由城市管理主管部门责令改正，没收违法所得，对工程施工单位处十万元以上一百万元以下罚款；对其他单位和个人处二百元以上两千元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_0404b09ee550_27 := inBand 10000000 100000000
theorem rule_0404b09ee550_27 (fen : Nat) :
    check_0404b09ee550_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_0404b09ee550_27 9999999, check_0404b09ee550_27 10000000, check_0404b09ee550_27 100000000, check_0404b09ee550_27 100000001) =
    (false, true, true, false) := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第二十九条　违反本条例第十七条规定，随意倾倒、抛撒、堆放建筑垃圾的，由城市管理主管部门责令改正，没收违法所得，对工程施工单位处十万元以上一百万元以下罚款；对其他单位处五千元以上五万元以下罚款；对个人处二百元以上两千元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_0404b09ee550_29 := inBand 10000000 100000000
theorem rule_0404b09ee550_29 (fen : Nat) :
    check_0404b09ee550_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_0404b09ee550_29 9999999, check_0404b09ee550_29 10000000, check_0404b09ee550_29 100000000, check_0404b09ee550_29 100000001) =
    (false, true, true, false) := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第三十条　违反本条例第二十条规定，将建筑垃圾交给不符合相关法律、法规规定的个人或者建筑垃圾运输单位运输的，由城市管理主管部门责令改正，给予警告，对工程施工单位处一万元以上十万元以下罚款；对其他单位和个人处二百元以上两千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0404b09ee550_30 := inBand 1000000 10000000
theorem rule_0404b09ee550_30 (fen : Nat) :
    check_0404b09ee550_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0404b09ee550_30 999999, check_0404b09ee550_30 1000000, check_0404b09ee550_30 10000000, check_0404b09ee550_30 10000001) =
    (false, true, true, false) := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第三十二条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_0404b09ee550_32 := reached 20250901
theorem rule_0404b09ee550_32 (d : Nat) (h : check_0404b09ee550_32 d) (later : Nat) (le : d ≤ later) :
    check_0404b09ee550_32 later := reached_later h le
example : ¬ check_0404b09ee550_32 20250831 ∧ check_0404b09ee550_32 20250901 := by
  unfold check_0404b09ee550_32 reached
  decide

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文
第十三条　在禁止区域内焚烧祭祀用品的，由城市管理主管部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_5e45bb5eadd5_13 := inBand 50000 200000
theorem rule_5e45bb5eadd5_13 (fen : Nat) :
    check_5e45bb5eadd5_13 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_5e45bb5eadd5_13 49999, check_5e45bb5eadd5_13 50000, check_5e45bb5eadd5_13 200000, check_5e45bb5eadd5_13 200001) =
    (false, true, true, false) := by decide

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文
第二十四条　在公共卫生方面，禁止下列不文明行为：
(一)随地吐痰、便溺，乱丢烟头、果皮、纸屑、塑料袋等废弃物；
(二)在禁止吸烟场所或者排队等候队伍中吸烟；
(三)在公共建筑物、公共设施设备、居民楼内外乱写乱画、乱贴小广告；
(四)在道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品；
(五)随意倾倒垃圾，不按规定进行垃圾分类；
(六)非法猎捕、交易、运输、食用野生动物。
禁止行为 · 「在公共卫生方面，禁止下列不文明行为：」
-/
def check_eeaafe91fb3f_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_eeaafe91fb3f_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_eeaafe91fb3f_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_eeaafe91fb3f_24, and_assoc]
example : (check_eeaafe91fb3f_24 false false false false false false, check_eeaafe91fb3f_24 false false false false false true, check_eeaafe91fb3f_24 true false false false false false) =
    (false, true, true) := by decide

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文
第二十八条　在网络建设方面，禁止下列不文明行为：
(一)编造、发布和传播恐怖、暴力、色情、封建迷信等不良信息；
(二)擅自泄露、传播他人信息和隐私；
(三)拨打骚扰电话，发送骚扰短信；
(四)以发帖、跟帖、转发、评论等方式侮辱、诽谤他人。
禁止行为 · 「在网络建设方面，禁止下列不文明行为：」
-/
def check_eeaafe91fb3f_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eeaafe91fb3f_28 (x1 x2 x3 x4 : Bool) :
    check_eeaafe91fb3f_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eeaafe91fb3f_28, and_assoc]
example : (check_eeaafe91fb3f_28 false false false false, check_eeaafe91fb3f_28 false false false true, check_eeaafe91fb3f_28 true false false false) =
    (false, true, true) := by decide

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文
第三十二条　在公共建筑物、公共设施设备、居民楼内外乱写乱画、乱贴小广告的，由城市管理主管部门责令清除，并处以每处二百元以上五百元以下罚款。
在道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品的，由城市管理主管部门处二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_eeaafe91fb3f_32 := inBand 20000 50000
theorem rule_eeaafe91fb3f_32 (fen : Nat) :
    check_eeaafe91fb3f_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_eeaafe91fb3f_32 19999, check_eeaafe91fb3f_32 20000, check_eeaafe91fb3f_32 50000, check_eeaafe91fb3f_32 50001) =
    (false, true, true, false) := by decide

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文
第三十三条　在车行道上乞讨或向车辆兜售物品、散发广告的，由公安机关交通管理部门处警告或者五元以上五十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_eeaafe91fb3f_33 := inBand 500 5000
theorem rule_eeaafe91fb3f_33 (fen : Nat) :
    check_eeaafe91fb3f_33 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_eeaafe91fb3f_33 499, check_eeaafe91fb3f_33 500, check_eeaafe91fb3f_33 5000, check_eeaafe91fb3f_33 5001) =
    (false, true, true, false) := by decide

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文
第三十四条　巡游出租汽车驾驶人拒载、议价、途中甩客、故意绕道行驶，未经乘客同意搭载其他乘客，不按照规定使用计程计价设备、违规收费，不按照规定使用文明用语、车容车貌不符合要求的，由交通运输主管部门责令改正，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_eeaafe91fb3f_34 := inBand 20000 200000
theorem rule_eeaafe91fb3f_34 (fen : Nat) :
    check_eeaafe91fb3f_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_eeaafe91fb3f_34 19999, check_eeaafe91fb3f_34 20000, check_eeaafe91fb3f_34 200000, check_eeaafe91fb3f_34 200001) =
    (false, true, true, false) := by decide

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文
第三十五条　在居民区饲养烈性犬和大型犬的，由公安机关责令限期改正，并处五百元以上一千元以下罚款。
携犬出户未采取牵引等安全措施的，携带犬只进入禁入场所和公共交通工具的，由公安机关处一百元以上五百元以下罚款。
未及时清理犬只在公共区域排泄粪便的，由城市管理主管部门责令改正；拒不改正的，处一百元罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_eeaafe91fb3f_35 := inBand 50000 100000
theorem rule_eeaafe91fb3f_35 (fen : Nat) :
    check_eeaafe91fb3f_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_eeaafe91fb3f_35 49999, check_eeaafe91fb3f_35 50000, check_eeaafe91fb3f_35 100000, check_eeaafe91fb3f_35 100001) =
    (false, true, true, false) := by decide

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文
第三十六条　本条例自2021年3月5日起施行。
施行日 · 「本条例自2021年3月5日起施行。」
-/
def check_eeaafe91fb3f_36 := reached 20210305
theorem rule_eeaafe91fb3f_36 (d : Nat) (h : check_eeaafe91fb3f_36 d) (later : Nat) (le : d ≤ later) :
    check_eeaafe91fb3f_36 later := reached_later h le
example : ¬ check_eeaafe91fb3f_36 20210304 ∧ check_eeaafe91fb3f_36 20210305 := by
  unfold check_eeaafe91fb3f_36 reached
  decide

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文
第三十一条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_db33760e3529_31 := reached 20221101
theorem rule_db33760e3529_31 (d : Nat) (h : check_db33760e3529_31 d) (later : Nat) (le : d ≤ later) :
    check_db33760e3529_31 later := reached_later h le
example : ¬ check_db33760e3529_31 20221031 ∧ check_db33760e3529_31 20221101 := by
  unfold check_db33760e3529_31 reached
  decide

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文
第二十七条　违反本条例规定，有下列情形之一，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款：
（一）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧煤矸石的；
（二）未采取防范措施，造成煤矸石扬散、流失、渗漏或者其他环境污染的；
（三）贮存煤矸石未采取符合国家生态环境保护标准的防护措施，或者临时堆放场（库）堆放超过其储存量造成环境污染的；
（四）产生煤矸石的单位，违反本条例第十六条第一款规定委托他人运输、利用、处置煤矸石的。
有第一项情形的，还应当采取治理措施消除污染，没收违法所得；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
有第二项、第三项、第四项情形之一，情节严重的，报经有批准权的人民政府批准，责令停业、关闭；有第三项、第四项情形之一的，应当同时没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_2a112754cd8e_27 := inBand 10000000 100000000
theorem rule_2a112754cd8e_27 (fen : Nat) :
    check_2a112754cd8e_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_2a112754cd8e_27 9999999, check_2a112754cd8e_27 10000000, check_2a112754cd8e_27 100000000, check_2a112754cd8e_27 100000001) =
    (false, true, true, false) := by decide

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文
第三十一条　违反本条例第二十一条第二款规定，个人擅自丢弃、倾倒、遗撒、堆放农业投入品的包装废弃物或者农用薄膜的，由农业农村主管部门责令改正，可以处以二百元以上二千元以下的罚款。违反本款规定的其他违法行为依照《中华人民共和国土壤污染防治法》予以处罚。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_e0e6eb9a73f8_31 := inBand 20000 200000
theorem rule_e0e6eb9a73f8_31 (fen : Nat) :
    check_e0e6eb9a73f8_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e0e6eb9a73f8_31 19999, check_e0e6eb9a73f8_31 20000, check_e0e6eb9a73f8_31 200000, check_e0e6eb9a73f8_31 200001) =
    (false, true, true, false) := by decide

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文
第三十二条　违反本条例第二十六条第二款规定，畜禽养殖户未采取有效措施导致恶臭气体或者养殖废弃物渗出、泄漏的，由生态环境主管部门或者乡（镇）人民政府责令停止违法行为，限期采取措施消除污染，处以一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_e0e6eb9a73f8_32 := inBand 100000 300000
theorem rule_e0e6eb9a73f8_32 (fen : Nat) :
    check_e0e6eb9a73f8_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_e0e6eb9a73f8_32 99999, check_e0e6eb9a73f8_32 100000, check_e0e6eb9a73f8_32 300000, check_e0e6eb9a73f8_32 300001) =
    (false, true, true, false) := by decide

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文
第三十三条　违反本条例第二十九条第五项规定，将建筑垃圾向指定场所以外的农村转移、倾倒、填埋的，由环境卫生主管部门或者乡（镇）人民政府依照《中华人民共和国固体废物污染环境防治法》予以处罚；对个人处以每处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_e0e6eb9a73f8_33 := inBand 50000 100000
theorem rule_e0e6eb9a73f8_33 (fen : Nat) :
    check_e0e6eb9a73f8_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e0e6eb9a73f8_33 49999, check_e0e6eb9a73f8_33 50000, check_e0e6eb9a73f8_33 100000, check_e0e6eb9a73f8_33 100001) =
    (false, true, true, false) := by decide

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文
第三十八条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_e0e6eb9a73f8_38 := reached 20231201
theorem rule_e0e6eb9a73f8_38 (d : Nat) (h : check_e0e6eb9a73f8_38 d) (later : Nat) (le : d ≤ later) :
    check_e0e6eb9a73f8_38 later := reached_later h le
example : ¬ check_e0e6eb9a73f8_38 20231130 ∧ check_e0e6eb9a73f8_38 20231201 := by
  unfold check_e0e6eb9a73f8_38 reached
  decide

end LocalLaw.Supplement
