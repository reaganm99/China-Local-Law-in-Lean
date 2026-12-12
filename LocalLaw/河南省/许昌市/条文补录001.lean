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

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文
第三十八条　水系保护区域内禁止下列行为：
（一）填河（湖）造地；
（二）倾倒垃圾、堆放物料等影响水系环境；
（三）挖坑、取土、开垦、葬坟等危害堤岸；
（四）损坏或者擅自移动、拆除公告牌、警示标志等设施；
（五）清洗动物、洗涤物品、洗刷车辆；
（六）私自采摘或者毁坏荷叶、荷花、莲蓬等水生景观植物；
（七）擅自摆摊设点；
（八）擅自捕捞；
（九）水产养殖；
（十）法律、法规规定的其他禁止行为。
禁止行为 · 「水系保护区域内禁止下列行为：」
-/
def check_27ec65d568d8_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_27ec65d568d8_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_27ec65d568d8_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_27ec65d568d8_38, and_assoc]
example : (check_27ec65d568d8_38 false false false false false false false false false false, check_27ec65d568d8_38 false false false false false false false false false true, check_27ec65d568d8_38 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文
第四十条　违反本条例第十六条第一项、第三十八条第三项和第四项规定，由水行政主管部门按照下列规定处罚：
（一）未依法审批进行河道改线、开挖人工湖泊、明河改暗河的，责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物；逾期不拆除的，依法强制拆除，所需费用由违法单位或者个人负担，并处一万元以上五万元以下罚款；
（二）挖坑、取土、开垦的，责令停止违法行为，采取补救措施，处五百元以上五千元以下罚款；
（三）损坏或者擅自移动、拆除公告牌、警示标志等设施的，责令停止违法行为，处修复费用二倍罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_27ec65d568d8_40 := inBand 1000000 5000000
theorem rule_27ec65d568d8_40 (fen : Nat) :
    check_27ec65d568d8_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_27ec65d568d8_40 999999, check_27ec65d568d8_40 1000000, check_27ec65d568d8_40 5000000, check_27ec65d568d8_40 5000001) =
    (false, true, true, false) := by decide

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文
第四十一条　违反本条例第二十五条第二款、第三十四条第一款、第三十五条第二款、第三十八条第五至第七项规定，由城市管理行政主管部门责令停止违法行为；拒不停止违法行为的，按照下列规定处罚：
（一）在水系保护重点区域进行规模以下养殖的，责令拆除或者关闭，处禽类每只十元、畜类每头一百元罚款，但最高不得超过三万元；
（二）在禁止区域和时段游泳的，处一百元罚款；
（三）违规垂钓的，处五十元以上二百元以下罚款；
（四）清洗动物、洗涤物品、洗刷车辆的，处一百元以上五百元以下罚款；
（五）私自采摘或者毁坏荷花、荷叶、莲蓬等水生景观植物的，处二十元以上二百元以下罚款；
（六）擅自摆摊设点的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_27ec65d568d8_41 := inBand 5000 20000
theorem rule_27ec65d568d8_41 (fen : Nat) :
    check_27ec65d568d8_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_27ec65d568d8_41 4999, check_27ec65d568d8_41 5000, check_27ec65d568d8_41 20000, check_27ec65d568d8_41 20001) =
    (false, true, true, false) := by decide

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文
第四十三条　违反本条例第三十八条第八项、第九项规定的，由渔业行政主管部门按照下列规定处罚：
（一）擅自捕捞的，责令停止违法行为，没收渔获物和违法所得，并处二百元以上二千元以下罚款；
（二）水产养殖的，责令限期拆除养殖设施，处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_27ec65d568d8_43 := inBand 20000 200000
theorem rule_27ec65d568d8_43 (fen : Nat) :
    check_27ec65d568d8_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_27ec65d568d8_43 19999, check_27ec65d568d8_43 20000, check_27ec65d568d8_43 200000, check_27ec65d568d8_43 200001) =
    (false, true, true, false) := by decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第十五条　城乡规划批准后，组织编制单位应当在三十日内向社会公布。
城镇体系规划、城市总体规划、镇总体规划、乡规划、专项规划经批准后，应当通过政府网站和展示厅等进行长期公告。其他规划批准后公告时间不得少于三十日。
日数余量 · 「三十日内」
-/
def check_751fefcb07a5_15 := remaining .day 30
theorem rule_751fefcb07a5_15 (used : Nat) :
    (∃ r : Int, check_751fefcb07a5_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_751fefcb07a5_15 .day 29, check_751fefcb07a5_15 .day 30, check_751fefcb07a5_15 .day 31, check_751fefcb07a5_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第四十三条　各级人民政府和城乡规划及其他相关行政主管部门有下列行为之一的，由本级人民政府、上级人民政府有关部门或者监察机关依法责令改正，通报批评，并对负有责任的领导人员和直接责任人员，依法给予处分：
（一）依法应当编制相关专项规划、城市设计而未组织编制，或者未按照程序编制、审批、修改的；
（二）未依法在国有建设用地使用权出让前确定规划条件，或者在土地出让中擅自修改规划条件的；
（三）未按照规定的方式和要求对规划进行公示公告或者组织听证的。
任一情形 · 「各级人民政府和城乡规划及其他相关行政主管部门有下列行为之一的，由本级人民政府、上级人民政府有关部门或者监察机关依法责令改正，通报批评，并对负有责任的领导人员和直接责任人员，依法给予处分：」
-/
def check_751fefcb07a5_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_751fefcb07a5_43 (x1 x2 x3 : Bool) :
    check_751fefcb07a5_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_751fefcb07a5_43, and_assoc]
example : (check_751fefcb07a5_43 false false false, check_751fefcb07a5_43 false false true, check_751fefcb07a5_43 true false false) =
    (false, true, true) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第二十六条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮（核）、纸屑、烟蒂、包装纸（袋、盒）、饮料罐（瓶、盒）、塑料袋等废弃物和动物尸体；
（三）乱丢废电池、荧光灯管、显示屏等有毒有害物品；
（四）乱倒垃圾、污水、粪便；
（五）在露天场所或者垃圾收集容器内焚烧树枝（叶）、枯草、垃圾等废弃物；
（六）向花坛、绿化带、窨井、河渠、湖泊内扫入或者倾倒废弃物；
（七）占用城市道路、公共场所冲洗车辆，或者在室内清洗车辆向公共区域排放污水；
（八）餐饮门店、摊点乱倒泔水；
（九）法律、法规、规章规定的有损环境卫生的其他行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_9835f3a0e0aa_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9835f3a0e0aa_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9835f3a0e0aa_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9835f3a0e0aa_26, and_assoc]
example : (check_9835f3a0e0aa_26 false false false false false false false false false, check_9835f3a0e0aa_26 false false false false false false false false true, check_9835f3a0e0aa_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第三十九条　违反本条例第十四条第二款规定，主要街道建（构）筑物及其设施外立面结构损坏、墙面剥离或者污染的，责令限期改正；逾期未改正的，对单位处以一千元以上五千元以下罚款，对个人处以二百元以上一千元以下罚款。
违反本条例第十四条第三款规定，主要街道建（构）筑物外立面装修改变原结构的，责令限期改正；逾期未改正的，依法强制拆除，并处二千元以上一万元以下罚款。
违反本条例第十四条第四款规定，外部装修施工工地未按规定设置围挡的，责令限期改正；逾期未改正的，处以二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9835f3a0e0aa_39 := inBand 100000 500000
theorem rule_9835f3a0e0aa_39 (fen : Nat) :
    check_9835f3a0e0aa_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9835f3a0e0aa_39 99999, check_9835f3a0e0aa_39 100000, check_9835f3a0e0aa_39 500000, check_9835f3a0e0aa_39 500001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十条　违反本条例第十五条第一款规定，堆放、吊挂、晾挂物品有碍市容或者危及安全的，处以警告，责令立即改正；拒不改正的，处以二十元以上五十元以下罚款。
违反本条例第十五条第二款规定，封闭阳台、平台、外走廊等超出原建筑设计外沿的，责令限期恢复原状，处以一百元以上一千元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_9835f3a0e0aa_40 := inBand 2000 5000
theorem rule_9835f3a0e0aa_40 (fen : Nat) :
    check_9835f3a0e0aa_40 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_9835f3a0e0aa_40 1999, check_9835f3a0e0aa_40 2000, check_9835f3a0e0aa_40 5000, check_9835f3a0e0aa_40 5001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十一条　违反本条例第十七条第一款规定，擅自堆放物料影响市容的，责令限期改正，逾期未改正的，处以一百元以上五百元以下罚款；搭建临时建（构）筑物等影响市容的，责令限期改正，逾期未改正的，依法强制拆除，并处五百元以上三千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_9835f3a0e0aa_41 := inBand 10000 50000
theorem rule_9835f3a0e0aa_41 (fen : Nat) :
    check_9835f3a0e0aa_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9835f3a0e0aa_41 9999, check_9835f3a0e0aa_41 10000, check_9835f3a0e0aa_41 50000, check_9835f3a0e0aa_41 50001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十二条　违反本条例第十八条规定，擅自设摊经营、揽工、修理、加工、散发广告，不按规定的时间、地点经营的，责令立即改正；拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9835f3a0e0aa_42 := inBand 5000 20000
theorem rule_9835f3a0e0aa_42 (fen : Nat) :
    check_9835f3a0e0aa_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9835f3a0e0aa_42 4999, check_9835f3a0e0aa_42 5000, check_9835f3a0e0aa_42 20000, check_9835f3a0e0aa_42 20001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十三条　违反本条例第十九条规定，在禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_9835f3a0e0aa_43 := inBand 50000 500000
theorem rule_9835f3a0e0aa_43 (fen : Nat) :
    check_9835f3a0e0aa_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9835f3a0e0aa_43 49999, check_9835f3a0e0aa_43 50000, check_9835f3a0e0aa_43 500000, check_9835f3a0e0aa_43 500001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十四条　违反本条例第二十条第一款规定，出现污损、破损、残缺未及时刷新、维修、更换或者拆除的，责令限期改正；逾期未改正的，处以二百元以上一千元以下罚款。
违反本条例第二十条第二款规定，未经审批擅自设置或者未按照审批要求设置大型户外广告的，责令限期改正；逾期未改正的，依法强制拆除，并处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9835f3a0e0aa_44 := inBand 20000 100000
theorem rule_9835f3a0e0aa_44 (fen : Nat) :
    check_9835f3a0e0aa_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9835f3a0e0aa_44 19999, check_9835f3a0e0aa_44 20000, check_9835f3a0e0aa_44 100000, check_9835f3a0e0aa_44 100001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十五条　违反本条例第二十一条第二款规定，涂写、刻画或者擅自张贴、悬挂宣传品的，责令立即改正，并处警告、五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_9835f3a0e0aa_45 := inBand 5000 50000
theorem rule_9835f3a0e0aa_45 (fen : Nat) :
    check_9835f3a0e0aa_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_9835f3a0e0aa_45 4999, check_9835f3a0e0aa_45 5000, check_9835f3a0e0aa_45 50000, check_9835f3a0e0aa_45 50001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十六条　违反本条例第二十二条第二款规定，损坏或者擅自移动、拆除夜景灯饰的，责令限期改正，对单位处以一千元以上一万元以下罚款，对个人处以二百元以上一千元以下罚款；造成损失的，照价赔偿。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9835f3a0e0aa_46 := inBand 100000 1000000
theorem rule_9835f3a0e0aa_46 (fen : Nat) :
    check_9835f3a0e0aa_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9835f3a0e0aa_46 99999, check_9835f3a0e0aa_46 100000, check_9835f3a0e0aa_46 1000000, check_9835f3a0e0aa_46 1000001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十八条　违反本条例第二十四条规定，擅自关闭、闲置或者拆除生活垃圾处理设施的，责令改正，没收违法所得，并处十万元以上一百万元以下罚款；擅自关闭、闲置或者拆除其他环境卫生设施的，处以三千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_9835f3a0e0aa_48 := inBand 10000000 100000000
theorem rule_9835f3a0e0aa_48 (fen : Nat) :
    check_9835f3a0e0aa_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_9835f3a0e0aa_48 9999999, check_9835f3a0e0aa_48 10000000, check_9835f3a0e0aa_48 100000000, check_9835f3a0e0aa_48 100000001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十九条　违反本条例第二十六条规定，有下列行为之一的，责令改正，按照下列规定处罚：
（一）随地吐痰、便溺，乱扔果皮（核）、纸屑、废电池、荧光灯管等废弃物和动物尸体的，处以一百元以上一千元以下罚款；
（二）占用城市道路、公共场所冲洗车辆，或者在室内清洗车辆向公共区域排放污水的，处以一百元以上五百元以下罚款。
任一情形 · 「违反本条例第二十六条规定，有下列行为之一的，责令改正，按照下列规定处罚：」
-/
def check_9835f3a0e0aa_49 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9835f3a0e0aa_49 (x1 x2 : Bool) :
    check_9835f3a0e0aa_49 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9835f3a0e0aa_49]
example : (check_9835f3a0e0aa_49 false false, check_9835f3a0e0aa_49 false true, check_9835f3a0e0aa_49 true false) =
    (false, true, true) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第五十一条　违反本条例第三十五条规定，建筑垃圾消纳场所、中转场所未按照规定设置车辆清洗设施，未硬化进出口路面的，责令改正，处以二万元以上十万元以下罚款；拒不改正的，责令停工整治，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_9835f3a0e0aa_51 := inBand 2000000 10000000
theorem rule_9835f3a0e0aa_51 (fen : Nat) :
    check_9835f3a0e0aa_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9835f3a0e0aa_51 1999999, check_9835f3a0e0aa_51 2000000, check_9835f3a0e0aa_51 10000000, check_9835f3a0e0aa_51 10000001) =
    (false, true, true, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第五十二条　市容环境卫生行政执法部门收集证据时，在证据可能灭失或者以后难以取得的情况下，经其负责人批准，可以依法先行登记保存违法行为人的有关工具和物品，并在七个工作日内作出处理决定。对易腐烂变质、鲜活产品以及其他不宜保存的物品实施先行登记保存时，应当在二日内作出处理。在保管期间造成损失的，应当承担赔偿责任。
工作日数余量 · 「七个工作日内」
-/
def check_9835f3a0e0aa_52 := remaining .workday 7
theorem rule_9835f3a0e0aa_52 (used : Nat) :
    (∃ r : Int, check_9835f3a0e0aa_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9835f3a0e0aa_52 .workday 6, check_9835f3a0e0aa_52 .workday 7, check_9835f3a0e0aa_52 .workday 8, check_9835f3a0e0aa_52 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文
第十二条　处理建筑垃圾的单位，应当按照管理权限向市或者县（市、区）人民政府环境卫生主管部门提出申请，获得城市建筑垃圾处理相关核准后，方可处理。
市或者县（市、区）人民政府环境卫生主管部门应当在接到申请后的二十日内作出是否核准的决定。予以核准的，颁发核准文件；不予核准的，应当告知申请人，并说明理由。
城市建筑垃圾处理相关核准的具体条件按照国家有关规定执行。
居民装饰装修及修缮房屋的零星施工或者因工程抢险等特殊情况需要紧急施工的，可以不办理建筑垃圾处理相关核准，但应当在施工作业结束后二十四小时内将建筑垃圾清运完毕。
日数余量 · 「二十日内」
-/
def check_8a509f1694d2_12 := remaining .day 20
theorem rule_8a509f1694d2_12 (used : Nat) :
    (∃ r : Int, check_8a509f1694d2_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8a509f1694d2_12 .day 19, check_8a509f1694d2_12 .day 20, check_8a509f1694d2_12 .day 21, check_8a509f1694d2_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文
第十四条　工程施工单位产生建筑垃圾的施工现场，应当符合下列规定：
（一）配备管理人员；
（二）设置符合相关技术规范的围蔽设施；
（三）分类收集、堆放建筑垃圾；
（四）拆除工程作业采取喷淋除尘措施，并设置立体式遮挡尘土防护设施；
（五）拆除工程产生的建筑垃圾在拆除作业完工后的二十日内清运完毕，其他工程施工产生的建筑垃圾在工程施工作业结束后的二十四小时内清运完毕，因特殊原因不能清运的，采取防尘、防滑坡等措施；
（六）硬化出入口道路，配备车辆清洗设备或者采取保洁措施，确保运输车辆冲洗干净出场；
（七）法律、法规规定的其他要求。
日数余量 · 「二十日内」
-/
def check_8a509f1694d2_14 := remaining .day 20
theorem rule_8a509f1694d2_14 (used : Nat) :
    (∃ r : Int, check_8a509f1694d2_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8a509f1694d2_14 .day 19, check_8a509f1694d2_14 .day 20, check_8a509f1694d2_14 .day 21, check_8a509f1694d2_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文
第二十五条　违反本条例第十六条第一款第三项、第五项规定，由市、县（市、区）人民政府环境卫生主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8a509f1694d2_25 := inBand 200000 2000000
theorem rule_8a509f1694d2_25 (fen : Nat) :
    check_8a509f1694d2_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8a509f1694d2_25 199999, check_8a509f1694d2_25 200000, check_8a509f1694d2_25 2000000, check_8a509f1694d2_25 2000001) =
    (false, true, true, false) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第二十四条　任何单位和个人不得擅自砍伐城市绿化树木。
有下列情形之一且无法移植或者无移植价值的，应当向城市绿化行政主管部门申请批准砍伐：
（一）影响城市基础设施建设规划实施的；
（二）严重影响相邻建筑物采光、通风或者通行安全的；
（三）危及人身、建筑物或者其他设施安全的；
（四）法律、法规规定的其他情形。
经批准砍伐树木的，申请人应当按照伐一补三的原则，按照城市绿化行政主管部门指定的树种和地点，易地补植树木，并保证成活。补植的树木胸径不得小于十厘米。因条件限制无法补植或者补植达不到规定标准的，由城市绿化行政主管部门组织补植，产生的费用由申请人承担。
砍伐城市树木，由绿化专业单位实施。绿化专业单位应当在施工现场设立公示牌，公示施工内容，接受公众监督。
因抢险救灾确需砍伐树木的，可以先行实施。抢险救灾结束后，应当在三日内告知城市绿化行政主管部门和保护管理责任人。
日数余量 · 「三日内」
-/
def check_a4212af67cb9_24 := remaining .day 3
theorem rule_a4212af67cb9_24 (used : Nat) :
    (∃ r : Int, check_a4212af67cb9_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a4212af67cb9_24 .day 2, check_a4212af67cb9_24 .day 3, check_a4212af67cb9_24 .day 4, check_a4212af67cb9_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第二十七条　禁止下列损害古树名木和古树后备资源的行为：
（一）砍伐、损伤古树名木和古树后备资源，擅自迁移古树名木；
（二）损坏古树名木和古树后备资源的标牌、保护设施；
（三）距古树名木和古树后备资源树冠垂直投影五米的范围内新建、改建、扩建建（构）筑物，敷设管线，挖坑、取土，倾倒污水污物；
（四）距树干三米范围内硬化地面；
（五）其他损害古树名木和古树后备资源的行为。
禁止行为 · 「禁止下列损害古树名木和古树后备资源的行为：」
-/
def check_a4212af67cb9_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a4212af67cb9_27 (x1 x2 x3 x4 x5 : Bool) :
    check_a4212af67cb9_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a4212af67cb9_27, and_assoc]
example : (check_a4212af67cb9_27 false false false false false, check_a4212af67cb9_27 false false false false true, check_a4212af67cb9_27 true false false false false) =
    (false, true, true) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第三十条　违反本条例第十五条第二款规定，未保持与树木规定的安全间距或者未采取保护措施的，责令限期改正、赔偿损失，并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_a4212af67cb9_30 := inBand 50000 500000
theorem rule_a4212af67cb9_30 (fen : Nat) :
    check_a4212af67cb9_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a4212af67cb9_30 49999, check_a4212af67cb9_30 50000, check_a4212af67cb9_30 500000, check_a4212af67cb9_30 500001) =
    (false, true, true, false) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第三十一条　违反本条例第二十二条规定，擅自占用城市绿地的，责令限期退还、恢复原状，并按照所占面积处每平方米一千元以上五千元以下罚款；临时占用期满未恢复原状的，责令限期恢复，逾期不恢复的，从逾期之日起按照所占面积处每日每平方米五十元以上一百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a4212af67cb9_31 := inBand 100000 500000
theorem rule_a4212af67cb9_31 (fen : Nat) :
    check_a4212af67cb9_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a4212af67cb9_31 99999, check_a4212af67cb9_31 100000, check_a4212af67cb9_31 500000, check_a4212af67cb9_31 500001) =
    (false, true, true, false) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第三十三条　违反本条例第二十五条规定，有下列行为之一的，责令停止侵害，并依照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项至第三项规定的，处一百元以上一千元以下罚款；违反第四项规定的，处五百元以上五千元以下罚款；违反第八项规定的，处二百元以上二千元以下罚款；
（二）违反第五项规定的，处每平方米二百元以上五百元以下罚款；
（三）违反第六项规定的，处重置价二倍罚款；
（四）违反第七项规定，擅自设置营业摊点的，处警告或者一百元以上五百元以下罚款，情节严重的，依法吊销营业执照；擅自搭建建（构）筑物的，责令限期拆除、恢复原状，并处每处五千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_a4212af67cb9_33 := inBand 10000 100000
theorem rule_a4212af67cb9_33 (fen : Nat) :
    check_a4212af67cb9_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a4212af67cb9_33 9999, check_a4212af67cb9_33 10000, check_a4212af67cb9_33 100000, check_a4212af67cb9_33 100001) =
    (false, true, true, false) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第三十四条　违反本条例第二十七条规定，有下列行为之一的，责令停止侵害，并依照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项规定，砍伐、损伤或者擅自迁移古树名木的，处每株五万元以上五十万元以下罚款；砍伐、损伤古树后备资源的，处每株五千元以上五万元以下罚款；
（二）违反第二项规定，损坏古树名木和古树后备资源标牌的，处五十元以上二百元以下罚款；损坏古树名木和古树后备资源保护设施的，处一千元以上五千元以下罚款；
（三）违反第三项、第四项规定的，责令限期改正或者拆除，并处二千元以上一万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_a4212af67cb9_34 := inBand 5000000 50000000
theorem rule_a4212af67cb9_34 (fen : Nat) :
    check_a4212af67cb9_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a4212af67cb9_34 4999999, check_a4212af67cb9_34 5000000, check_a4212af67cb9_34 50000000, check_a4212af67cb9_34 50000001) =
    (false, true, true, false) := by decide

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文
第三十九条　违反本条例第三十条第二款规定的，由消防救援机构责令限期改正；逾期不改正的，对单位处以三千元以上三万元以下罚款，对个人处以五百元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_61699d00a318_39 := inBand 300000 3000000
theorem rule_61699d00a318_39 (fen : Nat) :
    check_61699d00a318_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_61699d00a318_39 299999, check_61699d00a318_39 300000, check_61699d00a318_39 3000000, check_61699d00a318_39 3000001) =
    (false, true, true, false) := by decide

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文
第四十条　违反本条例第三十三条第四项规定的，由消防救援机构责令改正，对单位处以五千元以上五万元以下罚款，对个人处以二百元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_61699d00a318_40 := inBand 500000 5000000
theorem rule_61699d00a318_40 (fen : Nat) :
    check_61699d00a318_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_61699d00a318_40 499999, check_61699d00a318_40 500000, check_61699d00a318_40 5000000, check_61699d00a318_40 5000001) =
    (false, true, true, false) := by decide

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文
第四十二条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_61699d00a318_42 := reached 20221101
theorem rule_61699d00a318_42 (d : Nat) (h : check_61699d00a318_42 d) (later : Nat) (le : d ≤ later) :
    check_61699d00a318_42 later := reached_later h le
example : ¬ check_61699d00a318_42 20221031 ∧ check_61699d00a318_42 20221101 := by
  unfold check_61699d00a318_42 reached
  decide

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文
第四十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_c8ebe208d210_42 := reached 20260101
theorem rule_c8ebe208d210_42 (d : Nat) (h : check_c8ebe208d210_42 d) (later : Nat) (le : d ≤ later) :
    check_c8ebe208d210_42 later := reached_later h le
example : ¬ check_c8ebe208d210_42 20251231 ∧ check_c8ebe208d210_42 20260101 := by
  unfold check_c8ebe208d210_42 reached
  decide

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文
第十七条　违反本规定第十条第二款规定的，由市场监督管理部门责令改正，没收违法所得，可以并处一千元以下罚款；拒不改正、屡次违反价费分离规定、违法所得金额较大等情节严重的，可以并处一千元以上五千元以下罚款。
违反本规定第十二条第三项、第四项规定的，由消防救援机构或者公安派出所责令改正；拒不改正的，处二百元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_683f9d47e9aa_17 := inBand 100000 500000
theorem rule_683f9d47e9aa_17 (fen : Nat) :
    check_683f9d47e9aa_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_683f9d47e9aa_17 99999, check_683f9d47e9aa_17 100000, check_683f9d47e9aa_17 500000, check_683f9d47e9aa_17 500001) =
    (false, true, true, false) := by decide

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文
第二十五条　符合本条例规定，有下列情形之一的，由市、县（市、区）人民政府按照有关规定，对有关单位或者个人给予资金奖励：
（一）成功申报省级以上高新技术产业开发区、创新型产业集群、农业科技园区等产业创新载体的；
（二）完成重大研发任务或者获得国家、省科学技术奖的；
（三）首次成功申报或者复核通过创新龙头企业、高新技术企业的；
（四）成功在科创板上市的；
（五）首次成功创建省级以上科技企业孵化器等创新创业孵化载体的；
（六）建成省级以上技术研发平台或者基础研究平台的；
（七）建成院士工作站、中原学者工作站、博士后科研工作站等高端人才平台的；
（八）法律、法规规定的其他情形。
任一情形 · 「符合本条例规定，有下列情形之一的，由市、县（市、区）人民政府按照有关规定，对有关单位或者个人给予资金奖励：」
-/
def check_feeca2d03bf8_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_feeca2d03bf8_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_feeca2d03bf8_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_feeca2d03bf8_25, and_assoc]
example : (check_feeca2d03bf8_25 false false false false false false false false, check_feeca2d03bf8_25 false false false false false false false true, check_feeca2d03bf8_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文
第二十七条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_feeca2d03bf8_27 := reached 20220101
theorem rule_feeca2d03bf8_27 (d : Nat) (h : check_feeca2d03bf8_27 d) (later : Nat) (le : d ≤ later) :
    check_feeca2d03bf8_27 later := reached_later h le
example : ¬ check_feeca2d03bf8_27 20211231 ∧ check_feeca2d03bf8_27 20220101 := by
  unfold check_feeca2d03bf8_27 reached
  decide

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文
第三十七条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_947351cf4aa2_37 := reached 20241001
theorem rule_947351cf4aa2_37 (d : Nat) (h : check_947351cf4aa2_37 d) (later : Nat) (le : d ≤ later) :
    check_947351cf4aa2_37 later := reached_later h le
example : ¬ check_947351cf4aa2_37 20240930 ∧ check_947351cf4aa2_37 20241001 := by
  unfold check_947351cf4aa2_37 reached
  decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文
第八条　集中供热行政主管部门、发展改革部门等有关部门应当建立供热用热投诉举报制度，公开投诉举报的途径和方式。投诉、举报事项涉及的部门应当及时调查、处理，并在接到投诉、举报之日起五个工作日内向投诉举报人反馈调查、处理情况。
工作日数余量 · 「五个工作日内」
-/
def check_c1de39ad20a4_8 := remaining .workday 5
theorem rule_c1de39ad20a4_8 (used : Nat) :
    (∃ r : Int, check_c1de39ad20a4_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c1de39ad20a4_8 .workday 4, check_c1de39ad20a4_8 .workday 5, check_c1de39ad20a4_8 .workday 6, check_c1de39ad20a4_8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文
第三十三条　热用户不得有下列行为：
（一）擅自拆改、连接或者隔断供热设施；
（二）在供热设施上安装放水装置，或者擅自安装热水循环装置；
（三）破坏或者擅自安装、改装、拆卸、干扰热计量表具及其他附件；
（四）擅自启闭、调节、移动、拆除入户供热阀门，损坏阀门铅封；
（五）擅自扩大供热面积，改变用热性质、方式；
（六）阻碍热经营企业对供热设施进行检查、维修、保养和更新改造；
（七）其他危害供热设施安全或者影响供热用热的行为。
禁止行为 · 「热用户不得有下列行为：」
-/
def check_c1de39ad20a4_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c1de39ad20a4_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c1de39ad20a4_33 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c1de39ad20a4_33, and_assoc]
example : (check_c1de39ad20a4_33 false false false false false false false, check_c1de39ad20a4_33 false false false false false false true, check_c1de39ad20a4_33 true false false false false false false) =
    (false, true, true) := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文
第四十二条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_c1de39ad20a4_42 := reached 20251001
theorem rule_c1de39ad20a4_42 (d : Nat) (h : check_c1de39ad20a4_42 d) (later : Nat) (le : d ≤ later) :
    check_c1de39ad20a4_42 later := reached_later h le
example : ¬ check_c1de39ad20a4_42 20250930 ∧ check_c1de39ad20a4_42 20251001 := by
  unfold check_c1de39ad20a4_42 reached
  decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文
第十八条　在餐厨垃圾产生、投放、收集、运输、处理活动中禁止下列行为：
（一）随意倾倒、抛撒、堆放餐厨垃圾；
（二）未将餐厨垃圾交由餐厨垃圾收集、运输、处理企业进行无害化处理；
（三）畜禽养殖场利用未经无害化处理的餐厨垃圾饲喂畜禽；
（四）在运输过程中沿途丢弃、遗撒餐厨垃圾；
（五）以餐厨垃圾为原料生产、加工食用油或者其他食品，或者使用以餐厨垃圾为原料加工的食用油从事食品生产经营活动；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「在餐厨垃圾产生、投放、收集、运输、处理活动中禁止下列行为：」
-/
def check_00fb21695229_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_00fb21695229_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_00fb21695229_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_00fb21695229_18, and_assoc]
example : (check_00fb21695229_18 false false false false false false, check_00fb21695229_18 false false false false false true, check_00fb21695229_18 true false false false false false) =
    (false, true, true) := by decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文
第二十二条　违反本条例第十二条第三款规定，未取得餐厨垃圾收集、运输、处理相应许可和经营权的单位和个人，擅自从事餐厨垃圾收集、运输、处理活动的，由城市管理部门责令停止违法行为，没收违法所得，对单位处一万元以上三万元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_00fb21695229_22 := inBand 1000000 3000000
theorem rule_00fb21695229_22 (fen : Nat) :
    check_00fb21695229_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_00fb21695229_22 999999, check_00fb21695229_22 1000000, check_00fb21695229_22 3000000, check_00fb21695229_22 3000001) =
    (false, true, true, false) := by decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文
第二十四条　违反本条例第十五条第二项规定，餐厨垃圾产生者未单独收集、密闭存放餐厨垃圾的，由城市管理部门责令立即改正；拒不改正的，对单位处一千元以上三千元以下的罚款，对个人处二百元以上五百元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_00fb21695229_24 := inBand 100000 300000
theorem rule_00fb21695229_24 (fen : Nat) :
    check_00fb21695229_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_00fb21695229_24 99999, check_00fb21695229_24 100000, check_00fb21695229_24 300000, check_00fb21695229_24 300001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
