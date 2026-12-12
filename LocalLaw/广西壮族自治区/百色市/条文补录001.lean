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

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文
第十七条　在万峰湖控制区内禁止下列行为：
（一）向水体排放、倾倒油类、酸液、碱液、剧毒废液；
（二）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（三）向水体排放、倾倒工业废渣、尾矿、垃圾、秸秆和其他废弃物，或者在河湖岸坡堆放、存贮固体废弃物和其他污染物；
（四）向水体排放畜禽粪便，丢弃畜禽尸体等；
（五）毁林开垦或者擅自采矿、采石、采砂、取土等活动；
（六）使用国家禁用的农药；
（七）向河道内丢弃农药、农药包装物或者清洗施药器械；
（八）其他污染水体和破坏生态环境的行为。
禁止行为 · 「在万峰湖控制区内禁止下列行为：」
-/
def check_ab2bef1e2114_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ab2bef1e2114_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ab2bef1e2114_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ab2bef1e2114_17, and_assoc]
example : (check_ab2bef1e2114_17 false false false false false false false false, check_ab2bef1e2114_17 false false false false false false false true, check_ab2bef1e2114_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文
第三十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_ab2bef1e2114_32 := reached 20230101
theorem rule_ab2bef1e2114_32 (d : Nat) (h : check_ab2bef1e2114_32 d) (later : Nat) (le : d ≤ later) :
    check_ab2bef1e2114_32 later := reached_later h le
example : ¬ check_ab2bef1e2114_32 20221231 ∧ check_ab2bef1e2114_32 20230101 := by
  unfold check_ab2bef1e2114_32 reached
  decide

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文
第三十七条　违反本条例第二十一条规定，擅自占用住宅区内业主共有道路或者其他共有场地施划停车位的，由住房和城乡建设部门责令限期改正，给予警告，并对个人处一千元以上一万元以下罚款，对单位处五万元以上二十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d8bfaac483b1_37 := inBand 100000 1000000
theorem rule_d8bfaac483b1_37 (fen : Nat) :
    check_d8bfaac483b1_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d8bfaac483b1_37 99999, check_d8bfaac483b1_37 100000, check_d8bfaac483b1_37 1000000, check_d8bfaac483b1_37 1000001) =
    (false, true, true, false) := by decide

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文
第三十九条　违反本条例第二十九条第一项规定，擅自设置、撤除、损毁道路停车泊位的，由公安机关交通管理部门责令限期恢复原状，并处二百元以上二千元以下罚款。
违反本条例第二十九条第二项规定，擅自设置地桩、地锁或者其他障碍物影响道路停车泊位使用的，由公安机关交通管理部门责令限期清除，并处二百元以上五百元以下罚款。
违反本条例第二十九条第三项规定，占用道路停车泊位从事商品宣传促销、摆摊兜售等经营活动的，由城市管理监督部门责令改正；不接受城市管理监督部门劝阻，拒不改正的，可以扣押经营的物品和与违法行为有关的工具，并处一百元以上一千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_d8bfaac483b1_39 := inBand 20000 200000
theorem rule_d8bfaac483b1_39 (fen : Nat) :
    check_d8bfaac483b1_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_d8bfaac483b1_39 19999, check_d8bfaac483b1_39 20000, check_d8bfaac483b1_39 200000, check_d8bfaac483b1_39 200001) =
    (false, true, true, false) := by decide

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文
第四十条　违反本条例第三十二条规定，由公安机关交通管理部门按照下列规定进行处理：
（一）未按照停车标示方向，规定的停车时段、停车种类停放车辆的，责令改正，对机动车驾驶人处一百五十元罚款，非机动车驾驶人处二十元罚款；
（二）在免费道路停车泊位上车辆持续停放时间超过四十八小时的，对机动车所有人或者驾驶人处二百元以上一千元以下罚款，非机动车所有人或者驾驶人处二百元以下罚款，可以将该车辆拖移至指定地点停放，并及时告知车辆所有人或者驾驶人申领。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d8bfaac483b1_40 := inBand 20000 100000
theorem rule_d8bfaac483b1_40 (fen : Nat) :
    check_d8bfaac483b1_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d8bfaac483b1_40 19999, check_d8bfaac483b1_40 20000, check_d8bfaac483b1_40 100000, check_d8bfaac483b1_40 100001) =
    (false, true, true, false) := by decide

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文
第二十七条　农贸市场经营管理者违反本条例第十九条规定，未及时维护维修市场内摊（店）、道路、通风采光、给排水、用电、卫生、停车等设施设备，确保其完好有效的，由市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a218b639cc4c_27 := inBand 100000 1000000
theorem rule_a218b639cc4c_27 (fen : Nat) :
    check_a218b639cc4c_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a218b639cc4c_27 99999, check_a218b639cc4c_27 100000, check_a218b639cc4c_27 1000000, check_a218b639cc4c_27 1000001) =
    (false, true, true, false) := by decide

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文
第二十八条　农贸市场经营管理者违反本条例第二十二条第九项规定，未及时清理市场内的垃圾、杂物、积水，市场内存在乱挂乱吊、乱堆乱放、积水外溢、垃圾散落的，由城市管理部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_a218b639cc4c_28 := inBand 20000 200000
theorem rule_a218b639cc4c_28 (fen : Nat) :
    check_a218b639cc4c_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_a218b639cc4c_28 19999, check_a218b639cc4c_28 20000, check_a218b639cc4c_28 200000, check_a218b639cc4c_28 200001) =
    (false, true, true, false) := by decide

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文
第二十七条　在流域范围内禁止下列行为：
（一）向水体或者水岸倾倒、丢弃塑料泡沫、包装袋、玻璃瓶、饮料罐等垃圾；
（二）向水体丢弃畜禽动物尸体；
（三）擅自向水体释放或者丢弃外来水生物种；
（四）在水体中清洗含有油污物、有毒污染物的农用机具；
（五）从事洗砂活动向水体排放废水超过水污染物排放标准；
（六）法律法规规定的其他行为。
禁止行为 · 「在流域范围内禁止下列行为：」
-/
def check_61ffad8d2e7d_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_61ffad8d2e7d_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_61ffad8d2e7d_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_61ffad8d2e7d_27, and_assoc]
example : (check_61ffad8d2e7d_27 false false false false false false, check_61ffad8d2e7d_27 false false false false false true, check_61ffad8d2e7d_27 true false false false false false) =
    (false, true, true) := by decide

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文
第三十七条　违反本条例第十五条第二款规定，损毁、涂改或者擅自移动排污口标志牌的，由生态环境主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法赔偿损失，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_61ffad8d2e7d_37 := inBand 100000 1000000
theorem rule_61ffad8d2e7d_37 (fen : Nat) :
    check_61ffad8d2e7d_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_61ffad8d2e7d_37 99999, check_61ffad8d2e7d_37 100000, check_61ffad8d2e7d_37 1000000, check_61ffad8d2e7d_37 1000001) =
    (false, true, true, false) := by decide

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文
第三十八条　违反本条例第二十条第三款规定，按照以下规定进行处罚：
（一）在限养区内新建、扩建畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处二万元以上八万元以下的罚款，并报同级人民政府责令关闭或者拆除；
（二）养殖专业户迁入限养区的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处二千元以上二万元以下的罚款，并报县（市、区）人民政府责令关闭或者拆除。
罚款区间 · 「二万元以上八万元以下的罚款」
-/
def check_61ffad8d2e7d_38 := inBand 2000000 8000000
theorem rule_61ffad8d2e7d_38 (fen : Nat) :
    check_61ffad8d2e7d_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_61ffad8d2e7d_38 1999999, check_61ffad8d2e7d_38 2000000, check_61ffad8d2e7d_38 8000000, check_61ffad8d2e7d_38 8000001) =
    (false, true, true, false) := by decide

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文
第四十条　违反本条例第二十七条第五项规定，从事洗砂活动向水体排放废水超过水污染物排放标准的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_61ffad8d2e7d_40 := inBand 10000000 100000000
theorem rule_61ffad8d2e7d_40 (fen : Nat) :
    check_61ffad8d2e7d_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_61ffad8d2e7d_40 9999999, check_61ffad8d2e7d_40 10000000, check_61ffad8d2e7d_40 100000000, check_61ffad8d2e7d_40 100000001) =
    (false, true, true, false) := by decide

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文
第四十一条　市、流域内县（市、区）、乡镇人民政府和街道办事处以及负有右江流域水环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）发现监测断面水质异常未及时采取措施的；
（二）发现污染和破坏右江流域水环境违法行为或者接到举报不依法调查处理的；
（三）截留、挪用右江流域水环境保护专项资金的；
（四）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「市、流域内县（市、区）、乡镇人民政府和街道办事处以及负有右江流域水环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_61ffad8d2e7d_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_61ffad8d2e7d_41 (x1 x2 x3 x4 : Bool) :
    check_61ffad8d2e7d_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_61ffad8d2e7d_41, and_assoc]
example : (check_61ffad8d2e7d_41 false false false false, check_61ffad8d2e7d_41 false false false true, check_61ffad8d2e7d_41 true false false false) =
    (false, true, true) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文
第二十九条　禁止下列损坏城市绿化和绿化设施的行为：
（一）剥损树皮、挖掘树根，向树木倾倒酸液、机油等妨害树木正常生长的物质；
（二）在城市绿化用地放养禽畜、种植蔬菜或者其他农作物；
（三）损坏树木支架、护栏、给排水等绿化设施；
（四）损坏亭、台、廊、榭、景观石等绿化设施；
（五）其他损坏城市绿化和绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化和绿化设施的行为：」
-/
def check_b254d3e25eaa_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b254d3e25eaa_29 (x1 x2 x3 x4 x5 : Bool) :
    check_b254d3e25eaa_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b254d3e25eaa_29, and_assoc]
example : (check_b254d3e25eaa_29 false false false false false, check_b254d3e25eaa_29 false false false false true, check_b254d3e25eaa_29 true false false false false) =
    (false, true, true) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文
第三十一条　违反本条例第二十二条规定，未经同意擅自改变城市绿化用地用途的，由城市绿化行政主管部门责令限期改正，恢复原状；逾期不改正的，按照改变面积处每平方米二百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b254d3e25eaa_31 := inBand 20000 50000
theorem rule_b254d3e25eaa_31 (fen : Nat) :
    check_b254d3e25eaa_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b254d3e25eaa_31 19999, check_b254d3e25eaa_31 20000, check_b254d3e25eaa_31 50000, check_b254d3e25eaa_31 50001) =
    (false, true, true, false) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文
第三十二条　违反本条例第二十三条规定，未经同意擅自占用城市绿化用地或者临时占用城市绿化用地超过批准期限的，由城市绿化行政主管部门责令限期退还、恢复原状，可以按照占用面积并处每平方米一百元以上二百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_b254d3e25eaa_32 := inBand 10000 20000
theorem rule_b254d3e25eaa_32 (fen : Nat) :
    check_b254d3e25eaa_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b254d3e25eaa_32 9999, check_b254d3e25eaa_32 10000, check_b254d3e25eaa_32 20000, check_b254d3e25eaa_32 20001) =
    (false, true, true, false) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文
第三十三条　违反本条例第二十七条规定，擅自砍伐城市树木的，由城市绿化行政主管部门责令停止侵害，可以并处一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_b254d3e25eaa_33 := inBand 100000 1000000
theorem rule_b254d3e25eaa_33 (fen : Nat) :
    check_b254d3e25eaa_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b254d3e25eaa_33 99999, check_b254d3e25eaa_33 100000, check_b254d3e25eaa_33 1000000, check_b254d3e25eaa_33 1000001) =
    (false, true, true, false) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文
第三十四条　违反本条例第二十九条规定，有下列行为之一的，由城市绿化行政主管部门责令停止侵害，可以按照下列规定进行处罚；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）剥损树皮、挖掘树根，向树木倾倒酸液、机油等妨害树木正常生长的物质，在城市绿化用地放养禽畜、种植蔬菜或者其他农作物的，可以处二百元以上二千元以下罚款；
（二）损坏树木支架、护栏、给排水或者亭、台、廊、榭、景观石等绿化设施的，可以处五百元以上五千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_b254d3e25eaa_34 := inBand 20000 200000
theorem rule_b254d3e25eaa_34 (fen : Nat) :
    check_b254d3e25eaa_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b254d3e25eaa_34 19999, check_b254d3e25eaa_34 20000, check_b254d3e25eaa_34 200000, check_b254d3e25eaa_34 200001) =
    (false, true, true, false) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文
第三十六条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_b254d3e25eaa_36 := reached 20230101
theorem rule_b254d3e25eaa_36 (d : Nat) (h : check_b254d3e25eaa_36 d) (later : Nat) (le : d ≤ later) :
    check_b254d3e25eaa_36 later := reached_later h le
example : ¬ check_b254d3e25eaa_36 20221231 ∧ check_b254d3e25eaa_36 20230101 := by
  unfold check_b254d3e25eaa_36 reached
  decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第二十二条　任何单位和个人应当维护市容和环境卫生秩序，禁止下列行为：
（一）随地吐痰、便溺和乱扔瓜果皮核、烟头、纸屑、食品包装等废弃物；
（二）从楼上向地面抛撒各种垃圾废弃物；
（三）将门前垃圾扫入道路、下水道；
（四）向车外抛撒纸钱、鞭炮、垃圾等物品；
（五）在城市道路、公共场所筛选、堆放或者晾晒建筑材料、谷物和其他杂物；
（六）沿街从事家禽家畜屠宰、肉类和水产品加工等活动；
（七）在道路两旁堆积清掏出的下水道污泥；
（八）乱倒生活垃圾、渣土、粪便、污水；
（九）将固体废弃物丢进下水道和厕所管道；
（十）在城市道路、绿地、广场、垃圾收集器内焚烧各种废弃物；
（十一）其他损害市容和环境卫生的行为。
禁止行为 · 「任何单位和个人应当维护市容和环境卫生秩序，禁止下列行为：」
-/
def check_5e148edcf900_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_5e148edcf900_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_5e148edcf900_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_5e148edcf900_22, and_assoc]
example : (check_5e148edcf900_22 false false false false false false false false false false false, check_5e148edcf900_22 false false false false false false false false false false true, check_5e148edcf900_22 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第三十二条　违反本条例第九条规定，责任人不履行市容和环境卫生义务的，由市容环境卫生行政主管部门责令限期改正；逾期不改正的，对单位处二百元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_5e148edcf900_32 := inBand 20000 200000
theorem rule_5e148edcf900_32 (fen : Nat) :
    check_5e148edcf900_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5e148edcf900_32 19999, check_5e148edcf900_32 20000, check_5e148edcf900_32 200000, check_5e148edcf900_32 200001) =
    (false, true, true, false) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第三十三条　违反本条例第十条规定的，由市容环境卫生行政主管部门责令所有权人或者使用权人限期改正；逾期不改正的，按照以下规定进行处罚：
（一）临街建筑物、构筑物外立面出现破损、污损未及时修复的，处一百元以上一千元以下罚款；
（二）临街建筑物、构筑物上的安全网、空调、太阳能设施、通讯设备、遮雨（阳）棚等附属设施不按照城市容貌标准设置或者在临街建筑物、构筑物的顶部、阳台、平台、外走廊、外立面堆放、吊挂有碍市容物品的，处二百元以上二千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_5e148edcf900_33 := inBand 10000 100000
theorem rule_5e148edcf900_33 (fen : Nat) :
    check_5e148edcf900_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_5e148edcf900_33 9999, check_5e148edcf900_33 10000, check_5e148edcf900_33 100000, check_5e148edcf900_33 100001) =
    (false, true, true, false) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第三十四条　违反本条例第十三条第一款规定，未经许可占用城市道路、桥涵、人行天桥、广场、公园、河堤步道等公共场所或者在道路规划红线、现状道路边线与建筑物外缘之间的开放式场地从事商品宣传促销、摆摊兜售等经营活动的，由市容环境卫生行政主管部门责令改正；不接受市容环境卫生行政主管部门劝阻，拒不改正的，可以扣押经营的物品和与违法行为有关的工具，并处一百元以上一千元以下罚款。
违反本条例第十三条第二款规定，临街店铺经营者擅自超出门窗、外墙占用户外场地进行经营、作业以及摆放广告牌、灯箱、展示商品的，由市容环境卫生行政主管部门责令改正；不接受市容环境卫生行政主管部门劝阻，拒不改正的，可以扣押经营的物品和与违法行为有关的工具，并处五十元以上五百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_5e148edcf900_34 := inBand 10000 100000
theorem rule_5e148edcf900_34 (fen : Nat) :
    check_5e148edcf900_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_5e148edcf900_34 9999, check_5e148edcf900_34 10000, check_5e148edcf900_34 100000, check_5e148edcf900_34 100001) =
    (false, true, true, false) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第三十五条　违反本条例第十四条第二款规定，便民摊点经营者未按照规定的地点、时段经营或者未做好经营场地清洁的，由市容环境卫生行政主管部门责令改正，采取补救措施；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_5e148edcf900_35 := inBand 20000 100000
theorem rule_5e148edcf900_35 (fen : Nat) :
    check_5e148edcf900_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5e148edcf900_35 19999, check_5e148edcf900_35 20000, check_5e148edcf900_35 100000, check_5e148edcf900_35 100001) =
    (false, true, true, false) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第三十六条　违反本条例第十五条第二款规定，互联网租赁自行车经营单位未及时整理违规停放的车辆，或者未收回故障、破损、废弃车辆的，由市容环境卫生行政主管部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_5e148edcf900_36 := inBand 50000 500000
theorem rule_5e148edcf900_36 (fen : Nat) :
    check_5e148edcf900_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_5e148edcf900_36 49999, check_5e148edcf900_36 50000, check_5e148edcf900_36 500000, check_5e148edcf900_36 500001) =
    (false, true, true, false) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第三十八条　违反本条例第十七条第一款规定，在城市建筑物、构筑物、设施、街道地面、杆线、灯箱、路牌以及树木上涂写、喷绘、刻画的，由市容环境卫生行政主管部门责令改正，采取补救措施，处五十元以上五百元以下罚款；对组织他人从事上述行为的，处一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十七条第二款规定，擅自在公共场所悬挂、张贴宣传品的，由市容环境卫生行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款；对组织他人从事上述行为的，处五百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_5e148edcf900_38 := inBand 5000 50000
theorem rule_5e148edcf900_38 (fen : Nat) :
    check_5e148edcf900_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_5e148edcf900_38 4999, check_5e148edcf900_38 5000, check_5e148edcf900_38 50000, check_5e148edcf900_38 50001) =
    (false, true, true, false) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第三十九条　违反本条例第二十三条规定，占用城市道路从事车辆维修、清洗等经营活动或者未采取有效措施造成污水、污泥、油污等污染物污染环境卫生的，由市容环境卫生行政主管部门责令改正，限期清理；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_5e148edcf900_39 := inBand 20000 100000
theorem rule_5e148edcf900_39 (fen : Nat) :
    check_5e148edcf900_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5e148edcf900_39 19999, check_5e148edcf900_39 20000, check_5e148edcf900_39 100000, check_5e148edcf900_39 100001) =
    (false, true, true, false) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第四十条　违反本条例第二十四条规定，有下列情形之一的，由住房城乡建设主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）施工场地与市政道路连接的道路未硬化的；
（二）场内未设置集水池、沉淀池、排水沟的；
（三）出口处未设置冲洗平台的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5e148edcf900_40 := inBand 1000000 10000000
theorem rule_5e148edcf900_40 (fen : Nat) :
    check_5e148edcf900_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5e148edcf900_40 999999, check_5e148edcf900_40 1000000, check_5e148edcf900_40 10000000, check_5e148edcf900_40 10000001) =
    (false, true, true, false) := by decide

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文
第二十四条　违反本条例第八条第二款、第三款规定，有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）未按照规定安装、使用扬尘在线监控设施并保证其正常运行的；
（二）未按照规定与有关行政主管部门的监控平台联网并实现数据实时传输的；
（三）损毁或者擅自关闭、遮挡、移动、拆除、闲置扬尘在线监控设施，或者篡改、伪造监控数据的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_dda2eaa1bdba_24 := inBand 2000000 20000000
theorem rule_dda2eaa1bdba_24 (fen : Nat) :
    check_dda2eaa1bdba_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_dda2eaa1bdba_24 1999999, check_dda2eaa1bdba_24 2000000, check_dda2eaa1bdba_24 20000000, check_dda2eaa1bdba_24 20000001) =
    (false, true, true, false) := by decide

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文
第二十五条　违反本条例第十五条规定，有下列行为之一的，由城市管理行政主管部门责令改正；拒不改正的，处二千元以上二万元以下罚款:
（一）施工和养护作业结束后四十八小时内未清运种植土、弃土的；
（二）栽植行道树所挖树穴在四十八小时内不能栽植，未对树穴和种植土采取覆盖、洒水等防尘措施的；
（三）对道路中心隔离带、分车带以及路边进行绿化，回填土边缘未低于路缘石，造成回填土遗撒污染城市道路的；
（四）对绿化带、行道树下的裸露土地未进行覆盖的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_dda2eaa1bdba_25 := inBand 200000 2000000
theorem rule_dda2eaa1bdba_25 (fen : Nat) :
    check_dda2eaa1bdba_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_dda2eaa1bdba_25 199999, check_dda2eaa1bdba_25 200000, check_dda2eaa1bdba_25 2000000, check_dda2eaa1bdba_25 2000001) =
    (false, true, true, false) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文
第十六条　禁止盗掘、哄抢、藏匿、私分、非法买卖旧石器时代文物。
在核定公布为各级文物保护单位的旧石器时代遗址保护范围内禁止下列行为：
（一）刻划、涂污、损毁或者擅自移动、拆除旧石器时代遗址保护标志和地理界标等；
（二）燃放烟花爆竹；
（三）野炊或者焚烧祭祀品、树叶、荒草等；
（四）葬坟、建窑、取土、采石、采砂、采矿、毁林、爆破；
（五）排放污染物，倾倒、堆放垃圾等废弃物；
（六）存放易燃、易爆、有毒、有腐蚀性等危害旧石器时代遗址安全的物品；
（七）打井、挖塘、开渠；
（八）建设畜禽养殖场、养殖小区；
（九）擅自设立高压线塔、通讯铁塔等设施或者违法搭建建筑物、构筑物；
（十）其他危害旧石器时代遗址安全或者环境的行为。
禁止行为 · 「在核定公布为各级文物保护单位的旧石器时代遗址保护范围内禁止下列行为：」
-/
def check_751e73347d25_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_751e73347d25_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_751e73347d25_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_751e73347d25_16, and_assoc]
example : (check_751e73347d25_16 false false false false false false false false false false, check_751e73347d25_16 false false false false false false false false false true, check_751e73347d25_16 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文
第二十八条　违反本条例第十六条第二款第七项规定，打井、挖塘、开渠的，由文物行政主管部门责令改正，依法限期拆除、恢复原貌，可以处一万元以上五万元以下罚款；对旧石器时代遗址造成损坏的，责令赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_751e73347d25_28 := inBand 1000000 5000000
theorem rule_751e73347d25_28 (fen : Nat) :
    check_751e73347d25_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_751e73347d25_28 999999, check_751e73347d25_28 1000000, check_751e73347d25_28 5000000, check_751e73347d25_28 5000001) =
    (false, true, true, false) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文
第三十条　违反本条例第十六条第二款第九项规定，擅自设立高压线塔、通讯铁塔等设施或者违法搭建建筑物、构筑物，尚不构成犯罪的，由文物行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_751e73347d25_30 := inBand 5000000 50000000
theorem rule_751e73347d25_30 (fen : Nat) :
    check_751e73347d25_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_751e73347d25_30 4999999, check_751e73347d25_30 5000000, check_751e73347d25_30 50000000, check_751e73347d25_30 50000001) =
    (false, true, true, false) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文
第三十一条　市、县（市、区）文物行政主管部门及其工作人员在旧石器时代遗址保护管理工作中有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）接到破坏旧石器时代遗址行为的举报后，不及时调查处理的；
（二）对尚未核定公布为文物保护单位的旧石器时代遗址不予登记公布的；
（三）未及时启动应急预案或者未实行定期检查报告制度的；
（四）有其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、县（市、区）文物行政主管部门及其工作人员在旧石器时代遗址保护管理工作中有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_751e73347d25_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_751e73347d25_31 (x1 x2 x3 x4 : Bool) :
    check_751e73347d25_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_751e73347d25_31, and_assoc]
example : (check_751e73347d25_31 false false false false, check_751e73347d25_31 false false false true, check_751e73347d25_31 true false false false) =
    (false, true, true) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文
第三十二条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_751e73347d25_32 := reached 20211001
theorem rule_751e73347d25_32 (d : Nat) (h : check_751e73347d25_32 d) (later : Nat) (le : d ≤ later) :
    check_751e73347d25_32 later := reached_later h le
example : ¬ check_751e73347d25_32 20210930 ∧ check_751e73347d25_32 20211001 := by
  unfold check_751e73347d25_32 reached
  decide

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文
第十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_0201aaa4c06d_18 := reached 20260101
theorem rule_0201aaa4c06d_18 (d : Nat) (h : check_0201aaa4c06d_18 d) (later : Nat) (le : d ≤ later) :
    check_0201aaa4c06d_18 later := reached_later h le
example : ¬ check_0201aaa4c06d_18 20251231 ∧ check_0201aaa4c06d_18 20260101 := by
  unfold check_0201aaa4c06d_18 reached
  decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文
第十四条　在水库饮用水水源准保护区内，禁止下列行为：
（一）在河道管理范围内种植农作物；
（二）使用灯光诱捕、抬网、地笼网、底拖网、拦河网、迷魂阵、水下射鱼枪等破坏渔业资源的捕捞方法或者渔具进行捕捞；
（三）法律、法规规定的其他行为。
禁止行为 · 「在水库饮用水水源准保护区内，禁止下列行为：」
-/
def check_1f6e60c8bd0c_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1f6e60c8bd0c_14 (x1 x2 x3 : Bool) :
    check_1f6e60c8bd0c_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1f6e60c8bd0c_14, and_assoc]
example : (check_1f6e60c8bd0c_14 false false false, check_1f6e60c8bd0c_14 false false true, check_1f6e60c8bd0c_14 true false false) =
    (false, true, true) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文
第十五条　在水库饮用水水源二级保护区内，除应当遵守本条例第十四条规定外，还禁止下列行为：
（一）向水体或者在水岸丢弃塑料泡沫、包装袋、玻璃瓶、饮料罐等垃圾；
（二）法律、法规规定的其他行为。
禁止行为 · 「在水库饮用水水源二级保护区内，除应当遵守本条例第十四条规定外，还禁止下列行为：」
-/
def check_1f6e60c8bd0c_15 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1f6e60c8bd0c_15 (x1 x2 : Bool) :
    check_1f6e60c8bd0c_15 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1f6e60c8bd0c_15]
example : (check_1f6e60c8bd0c_15 false false, check_1f6e60c8bd0c_15 false true, check_1f6e60c8bd0c_15 true false) =
    (false, true, true) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文
第十六条　在水库饮用水水源一级保护区内，除应当遵守本条例第十四条、第十五条规定外，还禁止下列行为：
（一）与防汛、抢险救灾、水质监测保护或者水利工程管理需要无关的船舶驶入；
（二）露营、野炊、水上运动或者其他可能污染水质的休闲娱乐活动；
（三）法律、法规规定的其他行为。
禁止行为 · 「在水库饮用水水源一级保护区内，除应当遵守本条例第十四条、第十五条规定外，还禁止下列行为：」
-/
def check_1f6e60c8bd0c_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1f6e60c8bd0c_16 (x1 x2 x3 : Bool) :
    check_1f6e60c8bd0c_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1f6e60c8bd0c_16, and_assoc]
example : (check_1f6e60c8bd0c_16 false false false, check_1f6e60c8bd0c_16 false false true, check_1f6e60c8bd0c_16 true false false) =
    (false, true, true) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文
第二十六条　市人民政府和右江区、凌云县人民政府水行政、环境保护等有关部门和水库管理机构应当向社会公布举报电话、通讯地址，受理对污染、破坏水库水质行为的举报、投诉，依法及时查处违法行为；对不属于本单位管辖的，应当立即移送有管辖权的单位依法处理。
有管辖权的单位应当在处理完毕后五个工作日内向移送的单位和举报人、投诉人反馈处理情况。有关单位应当对举报人、投诉人的相关信息予以保密。
工作日数余量 · 「五个工作日内」
-/
def check_1f6e60c8bd0c_26 := remaining .workday 5
theorem rule_1f6e60c8bd0c_26 (used : Nat) :
    (∃ r : Int, check_1f6e60c8bd0c_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1f6e60c8bd0c_26 .workday 4, check_1f6e60c8bd0c_26 .workday 5, check_1f6e60c8bd0c_26 .workday 6, check_1f6e60c8bd0c_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文
第二十七条　市人民政府和右江区、凌云县人民政府及其有关部门和管理机构，未履行本条例规定职责，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）发现污染、破坏水库水质违法行为或者接到对违法行为的投诉和举报，不依法查处的；
（二）未落实水库水质保护目标管理责任制和考核评价制度的；
（三）截留、侵占或者挪用水库水质保护经费的；
（四）篡改、伪造监测数据的；
（五）发生重大污染事故，造成严重后果的；
（六）其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「市人民政府和右江区、凌云县人民政府及其有关部门和管理机构，未履行本条例规定职责，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1f6e60c8bd0c_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f6e60c8bd0c_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f6e60c8bd0c_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f6e60c8bd0c_27, and_assoc]
example : (check_1f6e60c8bd0c_27 false false false false false false, check_1f6e60c8bd0c_27 false false false false false true, check_1f6e60c8bd0c_27 true false false false false false) =
    (false, true, true) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文
第二十八条　违反本条例第十四条第一项规定，在河道管理范围内种植农作物的，由水行政主管部门责令停止违法行为、采取补救措施，可以处一百元以上一千元以下罚款；情节严重的，可以处一千元以上二万元以下罚款。
违反本条例第十四条第二项规定，使用灯光诱捕、抬网、地笼网、底拖网、拦河网、迷魂阵、水下射鱼枪等破坏渔业资源的捕捞方法或者渔具进行捕捞的，由农业农村主管部门没收渔获物和违法所得，并处二千元以上一万元以下罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_1f6e60c8bd0c_28 := inBand 10000 100000
theorem rule_1f6e60c8bd0c_28 (fen : Nat) :
    check_1f6e60c8bd0c_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_1f6e60c8bd0c_28 9999, check_1f6e60c8bd0c_28 10000, check_1f6e60c8bd0c_28 100000, check_1f6e60c8bd0c_28 100001) =
    (false, true, true, false) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文
第二十五条　列入年度立法计划的项目，有关的专门委员会、常务委员会有关工作机构应当组织做好立法调研活动。开展立法调研，可以邀请各级人民代表大会代表参加。
立法调研活动由有关的专门委员会、常务委员会有关工作机构提出调研方案，报主任会议审定。调研结束后，组织调研的有关专门委员会、常务委员会有关工作机构应当在三十日内向主任会议提交书面调研报告，并抄送常务委员会法制工作机构。
日数余量 · 「三十日内」
-/
def check_a34a827487c2_25 := remaining .day 30
theorem rule_a34a827487c2_25 (used : Nat) :
    (∃ r : Int, check_a34a827487c2_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a34a827487c2_25 .day 29, check_a34a827487c2_25 .day 30, check_a34a827487c2_25 .day 31, check_a34a827487c2_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文
第五十八条　市人民代表大会及其常务委员会通过的地方性法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准后施行。
报请批准法规的书面报告、法规文本及其说明、立法指引等有关资料的准备和报送工作，由常务委员会法制工作机构负责办理。
日数余量 · 「自通过之日起三十日内」
-/
def check_a34a827487c2_58 := remaining .day 30
theorem rule_a34a827487c2_58 (used : Nat) :
    (∃ r : Int, check_a34a827487c2_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a34a827487c2_58 .day 29, check_a34a827487c2_58 .day 30, check_a34a827487c2_58 .day 31, check_a34a827487c2_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文
第六十条　经自治区人民代表大会常务委员会批准的地方性法规，由常务委员会及时在常务委员会公报、百色市人大网以及《右江日报》上发布公告予以公布，并在公布之日起十日内依法备案。
在常务委员会公报上刊登的地方性法规文本为标准文本。
公布法规、报送法规备案材料的具体工作由常务委员会法制工作机构负责。
日数余量 · 「十日内」
-/
def check_a34a827487c2_60 := remaining .day 10
theorem rule_a34a827487c2_60 (used : Nat) :
    (∃ r : Int, check_a34a827487c2_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a34a827487c2_60 .day 9, check_a34a827487c2_60 .day 10, check_a34a827487c2_60 .day 11, check_a34a827487c2_60 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文
第七十一条　市人民政府规章制定程序按国务院的有关规定执行。
市人民政府制定的规章应当自公布之日起三十日内，报国务院和市人民代表大会常务委员会备案，同时报自治区人民代表大会常务委员会和自治区人民政府备案。常务委员会对报请备案的规章的审查，依照国家和自治区有关规定执行。
日数余量 · 「自公布之日起三十日内」
-/
def check_a34a827487c2_71 := remaining .day 30
theorem rule_a34a827487c2_71 (used : Nat) :
    (∃ r : Int, check_a34a827487c2_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a34a827487c2_71 .day 29, check_a34a827487c2_71 .day 30, check_a34a827487c2_71 .day 31, check_a34a827487c2_71 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文
第三十九条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_ce0ed6dd129c_39 := reached 20240501
theorem rule_ce0ed6dd129c_39 (d : Nat) (h : check_ce0ed6dd129c_39 d) (later : Nat) (le : d ≤ later) :
    check_ce0ed6dd129c_39 later := reached_later h le
example : ¬ check_ce0ed6dd129c_39 20240430 ∧ check_ce0ed6dd129c_39 20240501 := by
  unfold check_ce0ed6dd129c_39 reached
  decide

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文
第三十一条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_7c6bd195432b_31 := reached 20231201
theorem rule_7c6bd195432b_31 (d : Nat) (h : check_7c6bd195432b_31 d) (later : Nat) (le : d ≤ later) :
    check_7c6bd195432b_31 later := reached_later h le
example : ¬ check_7c6bd195432b_31 20231130 ∧ check_7c6bd195432b_31 20231201 := by
  unfold check_7c6bd195432b_31 reached
  decide

end LocalLaw.Supplement
