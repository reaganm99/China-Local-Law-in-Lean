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

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文
第四十条　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会在该地方性法规通过后三十日内报省人民代表大会常务委员会审查批准。
日数余量 · 「三十日内」
-/
def check_64a97f9c26ef_40 := remaining .day 30
theorem rule_64a97f9c26ef_40 (used : Nat) :
    (∃ r : Int, check_64a97f9c26ef_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_64a97f9c26ef_40 .day 29, check_64a97f9c26ef_40 .day 30, check_64a97f9c26ef_40 .day 31, check_64a97f9c26ef_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文
第二十五条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_6ff530eceab7_25 := reached 20200101
theorem rule_6ff530eceab7_25 (d : Nat) (h : check_6ff530eceab7_25 d) (later : Nat) (le : d ≤ later) :
    check_6ff530eceab7_25 later := reached_later h le
example : ¬ check_6ff530eceab7_25 20191231 ∧ check_6ff530eceab7_25 20200101 := by
  unfold check_6ff530eceab7_25 reached
  decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文
第二十六条　在地质灾害预防和治理中，有下列行为之一的，市、县（区）人民政府应当按照有关规定给予表彰和奖励：
（一）单位或者个人提供有效的地质灾害前兆信息，避免或者减轻人员伤亡、重大财产损失的；
（二）在地质灾害预防和治理方面有技术创新贡献的；
（三）地质灾害预防和治理科学研究成果被实务部门采纳的；
（四）按照相关规定可以表彰和奖励的其他行为。
任一情形 · 「在地质灾害预防和治理中，有下列行为之一的，市、县（区）人民政府应当按照有关规定给予表彰和奖励：」
-/
def check_90613f378254_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_90613f378254_26 (x1 x2 x3 x4 : Bool) :
    check_90613f378254_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_90613f378254_26, and_assoc]
example : (check_90613f378254_26 false false false false, check_90613f378254_26 false false false true, check_90613f378254_26 true false false false) =
    (false, true, true) := by decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文
第三十条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_90613f378254_30 := reached 20250901
theorem rule_90613f378254_30 (d : Nat) (h : check_90613f378254_30 d) (later : Nat) (le : d ≤ later) :
    check_90613f378254_30 later := reached_later h le
example : ¬ check_90613f378254_30 20250831 ∧ check_90613f378254_30 20250901 := by
  unfold check_90613f378254_30 reached
  decide

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文
第二十六条　禁止下列危害管廊及管线安全运行的行为：
（一）擅自占用或者损坏管廊；
（二）擅自进入管廊；
（三）损坏、擅自占用、挪移管线及附属设施；
（四）擅自移动、覆盖、涂改、拆除、损坏管廊内边界标识、安全警示标识和工程质量责任永久性标牌等标识、标牌；
（五）向管廊内倾倒污水，排放腐蚀性液体、气体；
（六）堆放易燃、易爆、有腐蚀性的物质危害管廊及管线安全；
（七）危害管廊及管线安全运行的其他行为。
禁止行为 · 「禁止下列危害管廊及管线安全运行的行为：」
-/
def check_b49acdd4bc7e_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b49acdd4bc7e_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b49acdd4bc7e_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b49acdd4bc7e_26, and_assoc]
example : (check_b49acdd4bc7e_26 false false false false false false false, check_b49acdd4bc7e_26 false false false false false false true, check_b49acdd4bc7e_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文
第三十五条　违反本条例第二十条、第二十一条规定，管廊运营单位、管线单位未履行安全管理职责的，或者对发生影响管廊安全的危险情形处置不当的，由市住房和城乡建设行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b49acdd4bc7e_35 := inBand 1000000 5000000
theorem rule_b49acdd4bc7e_35 (fen : Nat) :
    check_b49acdd4bc7e_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b49acdd4bc7e_35 999999, check_b49acdd4bc7e_35 1000000, check_b49acdd4bc7e_35 5000000, check_b49acdd4bc7e_35 5000001) =
    (false, true, true, false) := by decide

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文
第三十六条　违反本条例第二十六条规定，实施危害管廊安全行为的，由市住房和城乡建设行政主管部门责令限期改正，并依照下列规定处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项规定的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；
（二）违反第二项规定的，处二百元以上一千元以下罚款；
（三）违反第三项规定的，处二千元以上二万元以下罚款；
（四）违反第四项规定的，处二千元以上一万元以下罚款；
（五）违反第五项规定的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；
（六）违反第六项规定的，处一万元以上五万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b49acdd4bc7e_36 := inBand 20000 100000
theorem rule_b49acdd4bc7e_36 (fen : Nat) :
    check_b49acdd4bc7e_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b49acdd4bc7e_36 19999, check_b49acdd4bc7e_36 20000, check_b49acdd4bc7e_36 100000, check_b49acdd4bc7e_36 100001) =
    (false, true, true, false) := by decide

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文
第三十七条　违反本条例第二十九条规定，在管廊安全保护区从事建设活动未事先向市住房和城乡建设行政主管部门报告，并提供管廊运营单位认可的施工安全保护方案的，由市住房和城乡建设行政主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十九条规定，相关单位在管廊安全保护区内挖掘城市道路、河道水渠未按照规定修复的，由市住房和城乡建设行政主管部门责令限期改正；逾期不改正的，处二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b49acdd4bc7e_37 := inBand 200000 2000000
theorem rule_b49acdd4bc7e_37 (fen : Nat) :
    check_b49acdd4bc7e_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b49acdd4bc7e_37 199999, check_b49acdd4bc7e_37 200000, check_b49acdd4bc7e_37 2000000, check_b49acdd4bc7e_37 2000001) =
    (false, true, true, false) := by decide

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文
第三十八条　违反本条例第三十二条规定，未按照规定移交相关档案资料，或者移交的相关档案资料不真实、不准确、不完整的，由市住房和城乡建设行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b49acdd4bc7e_38 := inBand 1000000 5000000
theorem rule_b49acdd4bc7e_38 (fen : Nat) :
    check_b49acdd4bc7e_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b49acdd4bc7e_38 999999, check_b49acdd4bc7e_38 1000000, check_b49acdd4bc7e_38 5000000, check_b49acdd4bc7e_38 5000001) =
    (false, true, true, false) := by decide

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文
第四十一条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_b49acdd4bc7e_41 := reached 20221101
theorem rule_b49acdd4bc7e_41 (d : Nat) (h : check_b49acdd4bc7e_41 d) (later : Nat) (le : d ≤ later) :
    check_b49acdd4bc7e_41 later := reached_later h le
example : ¬ check_b49acdd4bc7e_41 20221031 ∧ check_b49acdd4bc7e_41 20221101 := by
  unfold check_b49acdd4bc7e_41 reached
  decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第三十三条　城市公共区域内禁止下列行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮核、饮料罐、口香糖、烟头、纸屑、包装物等废弃物或者抛撒其他物品；
（三）在街道、树坑、绿篱、花坛、草坪、雨水井、河道、沟渠等公共区域倾倒垃圾、渣土、污水、粪便及其他污物；
（四）焚烧垃圾、枝叶及其他物品；
（五）在指定的场所、器具外进行祭祀活动；
（六）张贴、喷涂、散发各类小广告；
（七）法律法规规定的其他影响环境卫生的行为。
禁止行为 · 「城市公共区域内禁止下列行为：」
-/
def check_acc75c4018f7_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_acc75c4018f7_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_acc75c4018f7_33 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_acc75c4018f7_33, and_assoc]
example : (check_acc75c4018f7_33 false false false false false false false, check_acc75c4018f7_33 false false false false false false true, check_acc75c4018f7_33 true false false false false false false) =
    (false, true, true) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第三十七条　禁止在城市排水设施及其安全区划范围内从事下列行为：
（一）堵塞、损坏排水设施；
（二）建设占压城镇排水与污水处理设施的建筑物、构筑物或者其他设施；
（三）向排水明渠、检查井、雨水井排放腐蚀性、易燃易爆等有毒有害物品和废渣；
（四）倾倒垃圾、渣土、餐饮油污及其他杂物；
（五）修建妨碍排水设施正常使用和影响其安全的建筑物、构筑物；
（六）法律法规规定的其他损坏排水设施的行为。
禁止行为 · 「禁止在城市排水设施及其安全区划范围内从事下列行为：」
-/
def check_acc75c4018f7_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_acc75c4018f7_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_acc75c4018f7_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_acc75c4018f7_37, and_assoc]
example : (check_acc75c4018f7_37 false false false false false false, check_acc75c4018f7_37 false false false false false true, check_acc75c4018f7_37 true false false false false false) =
    (false, true, true) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第三十八条　禁止在城市河道管理区区划范围内从事下列行为：
（一）违法采砂、采石；
（二）擅自搭建建筑物、构筑物、弃置物体或者种植林木以及高秆作物等阻碍行洪的；
（三）法律法规禁止的其他行为。
禁止行为 · 「禁止在城市河道管理区区划范围内从事下列行为：」
-/
def check_acc75c4018f7_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_acc75c4018f7_38 (x1 x2 x3 : Bool) :
    check_acc75c4018f7_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_acc75c4018f7_38, and_assoc]
example : (check_acc75c4018f7_38 false false false, check_acc75c4018f7_38 false false true, check_acc75c4018f7_38 true false false) =
    (false, true, true) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第五十六条　有下列情形之一的，由城市管理主管部门责令限期改正；逾期未改正的，处以二百元以上二千元以下罚款：
（一）临街建筑物、构筑物外立面污损影响市容的；
（二）未经城市管理主管部门批准，擅自设置户外广告设施的；
（三）设置门店招牌、标志牌、宣传栏、阅报栏、招贴栏、霓虹灯等不符合城市容貌标准或者危及公共安全的；
（四）景观灯光设施不符合亮化要求或者产权单位未按照要求使用设施的。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_acc75c4018f7_56 := inBand 20000 200000
theorem rule_acc75c4018f7_56 (fen : Nat) :
    check_acc75c4018f7_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_acc75c4018f7_56 19999, check_acc75c4018f7_56 20000, check_acc75c4018f7_56 200000, check_acc75c4018f7_56 200001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第五十七条　违反本条例第十八条第一款规定的，由城市管理主管部门责令限期改正；逾期未改正的，个人处以二百元以上二千元以下罚款，单位处以二千元以上二万元以下罚款。
违反第二款规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城乡规划主管部门依照有关规定处罚。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_acc75c4018f7_57 := inBand 20000 200000
theorem rule_acc75c4018f7_57 (fen : Nat) :
    check_acc75c4018f7_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_acc75c4018f7_57 19999, check_acc75c4018f7_57 20000, check_acc75c4018f7_57 200000, check_acc75c4018f7_57 200001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第五十九条　违反本条例第二十三条第一项规定的，由城市管理主管部门责令停止违法行为，限期改正，对单位处以五千元以上二万元以下罚款，对个人处以二百元以下罚款；违反第二项、第三项、第四项规定的，由城市管理主管部门责令限期改正，拒不改正的，处以二万元以下罚款，造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_acc75c4018f7_59 := inBand 500000 2000000
theorem rule_acc75c4018f7_59 (fen : Nat) :
    check_acc75c4018f7_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_acc75c4018f7_59 499999, check_acc75c4018f7_59 500000, check_acc75c4018f7_59 2000000, check_acc75c4018f7_59 2000001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十一条　违反本条例第二十六条规定，有下列行为之一的，由城市园林绿化主管部门责令停止侵害、限期改正，可以并处罚款；造成损失的，应当负赔偿责任；违反治安管理处罚规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）损坏花坛、绿篱、绿带、浇灌等城市绿化设施或其他城市景观设施的，处以二百元以上一千元以下罚款；
（二）擅自砍伐城市树木的，处以被砍伐树木价值的二至五倍罚款；
（三）损坏树木、花草、草坪等城市绿化物的，处以五百元以下罚款；
（四）损伤、损毁古树名木的，依照有关规定处罚。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_acc75c4018f7_61 := inBand 20000 100000
theorem rule_acc75c4018f7_61 (fen : Nat) :
    check_acc75c4018f7_61 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_acc75c4018f7_61 19999, check_acc75c4018f7_61 20000, check_acc75c4018f7_61 100000, check_acc75c4018f7_61 100001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十二条　违反本条例第二十七条规定的，由住房和城乡建设主管部门责令限期改正，处以一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_acc75c4018f7_62 := inBand 1000000 10000000
theorem rule_acc75c4018f7_62 (fen : Nat) :
    check_acc75c4018f7_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_acc75c4018f7_62 999999, check_acc75c4018f7_62 1000000, check_acc75c4018f7_62 10000000, check_acc75c4018f7_62 10000001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十三条　违反本条例第二十八条规定的，由城市管理主管部门责令改正，处以二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行使。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_acc75c4018f7_63 := inBand 200000 2000000
theorem rule_acc75c4018f7_63 (fen : Nat) :
    check_acc75c4018f7_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_acc75c4018f7_63 199999, check_acc75c4018f7_63 200000, check_acc75c4018f7_63 2000000, check_acc75c4018f7_63 2000001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十四条　违反本条例第二十九条规定的，由城市管理主管部门责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_acc75c4018f7_64 := inBand 20000 100000
theorem rule_acc75c4018f7_64 (fen : Nat) :
    check_acc75c4018f7_64 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_acc75c4018f7_64 19999, check_acc75c4018f7_64 20000, check_acc75c4018f7_64 100000, check_acc75c4018f7_64 100001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十五条　违反本条例第三十二条第二款规定的，由城市管理主管部门责令改正，对单位处以五千元以上五万元以下罚款；对个人处以五十元以上二百元以下罚款。
违反第三款规定的，由城市管理主管部门责令限期缴纳；逾期不缴纳的，对单位可处以应交城市生活垃圾处理费三倍以下且不超过三万元的罚款，对个人可处以应交城市生活垃圾处理费三倍以下且不超过一千元的罚款。
违反第四款规定的，由城市管理主管部门责令停止违法行为，并处以三万元罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_acc75c4018f7_65 := inBand 500000 5000000
theorem rule_acc75c4018f7_65 (fen : Nat) :
    check_acc75c4018f7_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_acc75c4018f7_65 499999, check_acc75c4018f7_65 500000, check_acc75c4018f7_65 5000000, check_acc75c4018f7_65 5000001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十六条　违反本条例第三十三条规定之一的，由城市管理主管部门责令改正，处以五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_acc75c4018f7_66 := inBand 5000 50000
theorem rule_acc75c4018f7_66 (fen : Nat) :
    check_acc75c4018f7_66 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_acc75c4018f7_66 4999, check_acc75c4018f7_66 5000, check_acc75c4018f7_66 50000, check_acc75c4018f7_66 50001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十七条　违反本条例第三十四条第一款规定的，由城市管理主管部门责令限期处理；逾期不处理的，处以五十元以上五百元以下罚款。
违反第二款规定的，由城市管理主管部门责令改正；拒不改正的，处以五十元以上二百元以下罚款。
违反第三款规定，养犬人未经登记擅自养犬的，由公安机关责令限期改正；逾期不改正的，没收犬只，处以每只一千元罚款。
违反第四款规定的，由公安机关责令改正，处以二百元罚款。
违反第五款规定的，由公安机关予以警告，责令改正；拒不改正的，处以二百元以上五百元以下罚款，并可以没收犬只。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_acc75c4018f7_67 := inBand 5000 50000
theorem rule_acc75c4018f7_67 (fen : Nat) :
    check_acc75c4018f7_67 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_acc75c4018f7_67 4999, check_acc75c4018f7_67 5000, check_acc75c4018f7_67 50000, check_acc75c4018f7_67 50001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第六十八条　违反本条例第三十五条第一款规定之一的，由公安机关责令停止燃放，处以一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
违反第二款规定的，由公安机关责令停止燃放，对责任单位处以一万元以上五万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_acc75c4018f7_68 := inBand 10000 50000
theorem rule_acc75c4018f7_68 (fen : Nat) :
    check_acc75c4018f7_68 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_acc75c4018f7_68 9999, check_acc75c4018f7_68 10000, check_acc75c4018f7_68 50000, check_acc75c4018f7_68 50001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第七十条　违反本条例第三十七条规定之一的，由住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处以十万元以上三十万元以下罚款，对个人处以二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_acc75c4018f7_70 := inBand 10000000 30000000
theorem rule_acc75c4018f7_70 (fen : Nat) :
    check_acc75c4018f7_70 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_acc75c4018f7_70 9999999, check_acc75c4018f7_70 10000000, check_acc75c4018f7_70 30000000, check_acc75c4018f7_70 30000001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第七十二条　违反本条例第三十九条规定的，由生态环境主管部门责令改正，处以五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_acc75c4018f7_72 := inBand 500000 5000000
theorem rule_acc75c4018f7_72 (fen : Nat) :
    check_acc75c4018f7_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_acc75c4018f7_72 499999, check_acc75c4018f7_72 500000, check_acc75c4018f7_72 5000000, check_acc75c4018f7_72 5000001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第七十三条　违反本条例第四十条规定的，由生态环境主管部门责令改正，处以二千元以上二万元以下罚款，拒不改正的，责令停业整治。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_acc75c4018f7_73 := inBand 200000 2000000
theorem rule_acc75c4018f7_73 (fen : Nat) :
    check_acc75c4018f7_73 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_acc75c4018f7_73 199999, check_acc75c4018f7_73 200000, check_acc75c4018f7_73 2000000, check_acc75c4018f7_73 2000001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第七十四条　违反本条例第四十一条规定的，由城市管理主管部门责令限期改正；逾期未改正的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_acc75c4018f7_74 := inBand 20000 200000
theorem rule_acc75c4018f7_74 (fen : Nat) :
    check_acc75c4018f7_74 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_acc75c4018f7_74 19999, check_acc75c4018f7_74 20000, check_acc75c4018f7_74 200000, check_acc75c4018f7_74 200001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第七十五条　违反本条例第四十二条规定的，由城市管理主管部门责令限期改正；逾期未改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_acc75c4018f7_75 := inBand 5000 20000
theorem rule_acc75c4018f7_75 (fen : Nat) :
    check_acc75c4018f7_75 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_acc75c4018f7_75 4999, check_acc75c4018f7_75 5000, check_acc75c4018f7_75 20000, check_acc75c4018f7_75 20001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第七十六条　违反本条例第四十三条规定的情形之一的，由城市管理主管部门责令改正，拒不改正的，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_acc75c4018f7_76 := inBand 10000 50000
theorem rule_acc75c4018f7_76 (fen : Nat) :
    check_acc75c4018f7_76 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_acc75c4018f7_76 9999, check_acc75c4018f7_76 10000, check_acc75c4018f7_76 50000, check_acc75c4018f7_76 50001) =
    (false, true, true, false) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第七十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_acc75c4018f7_79 := reached 20260101
theorem rule_acc75c4018f7_79 (d : Nat) (h : check_acc75c4018f7_79 d) (later : Nat) (le : d ≤ later) :
    check_acc75c4018f7_79 later := reached_later h le
example : ¬ check_acc75c4018f7_79 20251231 ∧ check_acc75c4018f7_79 20260101 := by
  unfold check_acc75c4018f7_79 reached
  decide

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文
第五十二条　本条例自2023年2月1日起施行。
施行日 · 「本条例自2023年2月1日起施行。」
-/
def check_f0e6ee2ddbb1_52 := reached 20230201
theorem rule_f0e6ee2ddbb1_52 (d : Nat) (h : check_f0e6ee2ddbb1_52 d) (later : Nat) (le : d ≤ later) :
    check_f0e6ee2ddbb1_52 later := reached_later h le
example : ¬ check_f0e6ee2ddbb1_52 20230131 ∧ check_f0e6ee2ddbb1_52 20230201 := by
  unfold check_f0e6ee2ddbb1_52 reached
  decide

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文
第四十六条　市、县（区）平安建设组织协调机构对成员单位落实平安建设目标责任制的情况进行监督检查，发现有下列情形之一的，应当根据情节轻重，采取通报、约谈、挂牌督办等形式进行督导，并责令限期整改：
（一）区域内、系统内或者行业内重大安全隐患未及时整改的；
（二）未落实风险排查、研判、处置等职责，导致发生群体性事件、公共安全事件的；
（三）未及时采取措施处置群众反映强烈的社会治安和公共安全问题的；
（四）因决策失误造成严重后果，引发重大负面舆情的；
（五）瞒报、漏报、拒报平安建设考评数据、资料的；
（六）平安建设考评评价等次为一般的；
（七）其他需要督导整改的情形。
任一情形 · 「市、县（区）平安建设组织协调机构对成员单位落实平安建设目标责任制的情况进行监督检查，发现有下列情形之一的，应当根据情节轻重，采取通报、约谈、挂牌督办等形式进行督导，并责令限期整改：」
-/
def check_f044ec505346_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f044ec505346_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f044ec505346_46 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f044ec505346_46, and_assoc]
example : (check_f044ec505346_46 false false false false false false false, check_f044ec505346_46 false false false false false false true, check_f044ec505346_46 true false false false false false false) =
    (false, true, true) := by decide

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文
第五十一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_f044ec505346_51 := reached 20241001
theorem rule_f044ec505346_51 (d : Nat) (h : check_f044ec505346_51 d) (later : Nat) (le : d ≤ later) :
    check_f044ec505346_51 later := reached_later h le
example : ¬ check_f044ec505346_51 20240930 ∧ check_f044ec505346_51 20241001 := by
  unfold check_f044ec505346_51 reached
  decide

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文
第五十八条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_1d37096abfea_58 := reached 20210901
theorem rule_1d37096abfea_58 (d : Nat) (h : check_1d37096abfea_58 d) (later : Nat) (le : d ≤ later) :
    check_1d37096abfea_58 later := reached_later h le
example : ¬ check_1d37096abfea_58 20210831 ∧ check_1d37096abfea_58 20210901 := by
  unfold check_1d37096abfea_58 reached
  decide

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文
第三十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_872408d1a3ee_38 := reached 20240101
theorem rule_872408d1a3ee_38 (d : Nat) (h : check_872408d1a3ee_38 d) (later : Nat) (le : d ≤ later) :
    check_872408d1a3ee_38 later := reached_later h le
example : ¬ check_872408d1a3ee_38 20231231 ∧ check_872408d1a3ee_38 20240101 := by
  unfold check_872408d1a3ee_38 reached
  decide

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文
第四十条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_80f7b6d93112_40 := reached 20200701
theorem rule_80f7b6d93112_40 (d : Nat) (h : check_80f7b6d93112_40 d) (later : Nat) (le : d ≤ later) :
    check_80f7b6d93112_40 later := reached_later h le
example : ¬ check_80f7b6d93112_40 20200630 ∧ check_80f7b6d93112_40 20200701 := by
  unfold check_80f7b6d93112_40 reached
  decide

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文
第五十一条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_bb8826a2bb84_51 := reached 20200101
theorem rule_bb8826a2bb84_51 (d : Nat) (h : check_bb8826a2bb84_51 d) (later : Nat) (le : d ≤ later) :
    check_bb8826a2bb84_51 later := reached_later h le
example : ¬ check_bb8826a2bb84_51 20191231 ∧ check_bb8826a2bb84_51 20200101 := by
  unfold check_bb8826a2bb84_51 reached
  decide

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文
第四十五条　村庄内禁止下列行为：
（一）擅自侵占、损毁村庄环境保护基础设施；
（二）在公共场所、村庄道路、田间通道、沟渠倾倒废料废渣、垃圾、生活污水、粪便以及堆放柴草、焚烧秸秆、杂物等；
（三）擅自在村庄建筑物及其他公共设施上喷涂、张贴广告、海报等宣传品；
（四）丢弃农药、化肥包装物和农用薄膜等污染村庄环境卫生的生产废弃物；
（五）损坏村内环境绿化物及附属设施；
（六）其他损害村庄公共利益，影响村容村貌和环境卫生的行为。
禁止行为 · 「村庄内禁止下列行为：」
-/
def check_8935f8495fab_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8935f8495fab_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8935f8495fab_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8935f8495fab_45, and_assoc]
example : (check_8935f8495fab_45 false false false false false false, check_8935f8495fab_45 false false false false false true, check_8935f8495fab_45 true false false false false false) =
    (false, true, true) := by decide

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文
第五十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_8935f8495fab_57 := reached 20210101
theorem rule_8935f8495fab_57 (d : Nat) (h : check_8935f8495fab_57 d) (later : Nat) (le : d ≤ later) :
    check_8935f8495fab_57 later := reached_later h le
example : ¬ check_8935f8495fab_57 20201231 ∧ check_8935f8495fab_57 20210101 := by
  unfold check_8935f8495fab_57 reached
  decide

end LocalLaw.Supplement
