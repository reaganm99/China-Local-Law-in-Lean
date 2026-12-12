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

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文
第六条　本市金城江区、宜州区城市建成区内下列区域为禁止养犬区：
（一）机关单位的办公区以及与之相连通的生活区；
（二）公共企事业单位的办公区、生产经营服务区以及与之相连通的生活区；
（三）学校和幼儿园的教学区、运动区以及与之相连通的宿舍区。
本条例生效前在禁止养犬区养犬的，应当自本条例生效之日起三十日内自行处置犬只。
城市建成区除禁止养犬区外的区域为限制养犬区，养犬人在限制养犬区养犬的，应当按照本条例规定申请养犬登记。
日数余量 · 「自本条例生效之日起三十日内」
-/
def check_02590ca1111b_6 := remaining .day 30
theorem rule_02590ca1111b_6 (used : Nat) :
    (∃ r : Int, check_02590ca1111b_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_02590ca1111b_6 .day 29, check_02590ca1111b_6 .day 30, check_02590ca1111b_6 .day 31, check_02590ca1111b_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文
第八条　申请养犬登记应提交养犬登记申请表，并提供下列材料：
（一）个人饲养犬只的，应当提供个人身份证明、不动产权证、犬只照片及免疫证明、犬只种类和数量清单。租赁房屋养犬的还需提供租赁合同；
（二）单位饲养犬只的，应当提供单位机构证明、法定代表人或者负责人身份证明、犬只照片及免疫证明、犬只种类和数量清单。
养犬人住址变更，犬只转让、赠与、死亡、遗失的，应当在三十日内变更、注销养犬登记；犬只免疫期满未继续接种狂犬病疫苗或者被没收的，应当注销养犬登记；弃养犬只且无法自行处置的，应当送交犬只收容场所，并注销养犬登记；未办理变更、注销手续的，不得再次养犬。
日数余量 · 「三十日内」
-/
def check_02590ca1111b_8 := remaining .day 30
theorem rule_02590ca1111b_8 (used : Nat) :
    (∃ r : Int, check_02590ca1111b_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_02590ca1111b_8 .day 29, check_02590ca1111b_8 .day 30, check_02590ca1111b_8 .day 31, check_02590ca1111b_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文
第十六条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：
（一）违反第六条第一款规定，在禁止养犬区饲养犬只的，责令限期改正，处每只一千元罚款；逾期不改正的，没收犬只；
（二）违反第六条第三款规定，在限制养犬区未经登记养犬的，责令限期改正，处每只五百元罚款；逾期不改正的，没收犬只；
（三）违反第七条第二款规定，伪造、变造、转让、出借犬牌的，没收犬牌和违法所得，并处五百元以上二千元以下罚款；
（四）违反第九条规定，不依法办理养犬登记延续的，责令限期改正，处每只五百元罚款；逾期不改正的，没收犬只。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：」
-/
def check_02590ca1111b_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_02590ca1111b_16 (x1 x2 x3 x4 : Bool) :
    check_02590ca1111b_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_02590ca1111b_16, and_assoc]
example : (check_02590ca1111b_16 false false false false, check_02590ca1111b_16 false false false true, check_02590ca1111b_16 true false false false) =
    (false, true, true) := by decide

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文
第十七条　违反本条例规定，有下列行为之一的，由城市管理主管部门按照下列规定处理：
（一）违反第十条第一项规定，携犬出行不为犬只佩戴犬牌、不用犬绳（链）牵引犬只，责令改正，处一百元以上五百元以下罚款；情节严重的，没收犬只；
（二）违反第十条第三项规定，不即时清除犬只粪便的，责令清除，处五十元以上二百元以下罚款；
（三）违反第十一条规定，携犬进入禁止养犬区以及本条规定禁止进入的区域的，责令改正，处五十元以上五百元以下罚款；造成严重后果的，处五百元以上一千元以下罚款，并没收犬只。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理主管部门按照下列规定处理：」
-/
def check_02590ca1111b_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_02590ca1111b_17 (x1 x2 x3 : Bool) :
    check_02590ca1111b_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_02590ca1111b_17, and_assoc]
example : (check_02590ca1111b_17 false false false, check_02590ca1111b_17 false false true, check_02590ca1111b_17 true false false) =
    (false, true, true) := by decide

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文
第十八条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_02590ca1111b_18 := reached 20220901
theorem rule_02590ca1111b_18 (d : Nat) (h : check_02590ca1111b_18 d) (later : Nat) (le : d ≤ later) :
    check_02590ca1111b_18 later := reached_later h le
example : ¬ check_02590ca1111b_18 20220831 ∧ check_02590ca1111b_18 20220901 := by
  unfold check_02590ca1111b_18 reached
  decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第三十三条　任何单位和个人应当维护城市环境卫生，不得有下列行为：
（一）擅自在城市道路、广场和公园等公共场所露天烧烤食品；
（二）乱倒垃圾、污水、污油、粪便；
（三）向花坛、绿化带、树池、窨井、雨水通道倾倒废弃物；
（四）在城市道路两旁遗留修剪产生的植物枝叶或者维修、更换供电、通讯等设施产生的废弃物；
（五）其他影响城市环境卫生的行为。
禁止行为 · 「任何单位和个人应当维护城市环境卫生，不得有下列行为：」
-/
def check_95c5dd905a4d_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_95c5dd905a4d_33 (x1 x2 x3 x4 x5 : Bool) :
    check_95c5dd905a4d_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_95c5dd905a4d_33, and_assoc]
example : (check_95c5dd905a4d_33 false false false false false, check_95c5dd905a4d_33 false false false false true, check_95c5dd905a4d_33 true false false false false) =
    (false, true, true) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第三十五条　违反本条例第十三条第二款规定的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
违反本条例第十三条第三款规定的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
违反本条例第十三条第六款规定的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_95c5dd905a4d_35 := inBand 20000 200000
theorem rule_95c5dd905a4d_35 (fen : Nat) :
    check_95c5dd905a4d_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_95c5dd905a4d_35 19999, check_95c5dd905a4d_35 20000, check_95c5dd905a4d_35 200000, check_95c5dd905a4d_35 200001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第三十六条　违反本条例第十四条规定的，由市容和环境卫生行政主管部门责令改正，限期清理、拆除；拒不改正的，处被占用面积每平方米十元以上三十元以下罚款，但最高罚款不得超过二万元。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_95c5dd905a4d_36 := inBand 1000 3000
theorem rule_95c5dd905a4d_36 (fen : Nat) :
    check_95c5dd905a4d_36 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_95c5dd905a4d_36 999, check_95c5dd905a4d_36 1000, check_95c5dd905a4d_36 3000, check_95c5dd905a4d_36 3001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第三十七条　违反本条例第十五条第一款规定的，由市容和环境卫生行政主管部门责令立即改正；拒不改正的，扣押经营的物品和与违法行为有关的工具，对单位处二千元以上二万元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_95c5dd905a4d_37 := inBand 200000 2000000
theorem rule_95c5dd905a4d_37 (fen : Nat) :
    check_95c5dd905a4d_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_95c5dd905a4d_37 199999, check_95c5dd905a4d_37 200000, check_95c5dd905a4d_37 2000000, check_95c5dd905a4d_37 2000001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第三十八条　违反本条例第十六条第一款规定的，由市容和环境卫生行政主管部门责令限期改正，处二千元以上二万元以下罚款；逾期不改正的，经县级以上人民政府批准，依法组织予以拆除。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_95c5dd905a4d_38 := inBand 200000 2000000
theorem rule_95c5dd905a4d_38 (fen : Nat) :
    check_95c5dd905a4d_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_95c5dd905a4d_38 199999, check_95c5dd905a4d_38 200000, check_95c5dd905a4d_38 2000000, check_95c5dd905a4d_38 2000001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十条　违反本条例第十八条第二款规定的，由市容和环境卫生行政主管部门责令改正，立即清理；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_95c5dd905a4d_40 := inBand 10000 100000
theorem rule_95c5dd905a4d_40 (fen : Nat) :
    check_95c5dd905a4d_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_95c5dd905a4d_40 9999, check_95c5dd905a4d_40 10000, check_95c5dd905a4d_40 100000, check_95c5dd905a4d_40 100001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十二条　违反本条例第二十条第三款规定的，由市容和环境卫生行政主管部门责令限期改正；拒不改正的，对擅自占用公共区域设置停车场或者擅自施划、撤销公共停车泊位的，处五百元以上二千元以下罚款；对设置路障、锥筒、地锁等阻碍公共停车泊位正常使用的，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_95c5dd905a4d_42 := inBand 50000 200000
theorem rule_95c5dd905a4d_42 (fen : Nat) :
    check_95c5dd905a4d_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_95c5dd905a4d_42 49999, check_95c5dd905a4d_42 50000, check_95c5dd905a4d_42 200000, check_95c5dd905a4d_42 200001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十三条　违反本条例第二十一条第二款规定的，由市容和环境卫生行政主管部门责令共享交通工具经营者改正；拒不改正的，按照违法车辆数处每辆车二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_95c5dd905a4d_43 := inBand 2000 5000
theorem rule_95c5dd905a4d_43 (fen : Nat) :
    check_95c5dd905a4d_43 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_95c5dd905a4d_43 1999, check_95c5dd905a4d_43 2000, check_95c5dd905a4d_43 5000, check_95c5dd905a4d_43 5001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十五条　违反本条例第二十五条第二款规定的，由市容和环境卫生行政主管部门责令改正，限期清理；情节严重的，对单位处五万元以上二十万元以下罚款，对个人处一百元以上一千元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_95c5dd905a4d_45 := inBand 5000000 20000000
theorem rule_95c5dd905a4d_45 (fen : Nat) :
    check_95c5dd905a4d_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_95c5dd905a4d_45 4999999, check_95c5dd905a4d_45 5000000, check_95c5dd905a4d_45 20000000, check_95c5dd905a4d_45 20000001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十六条　违反本条例第二十八条第二款、第二十九条第一款规定的，由市容和环境卫生行政主管部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_95c5dd905a4d_46 := inBand 20000 100000
theorem rule_95c5dd905a4d_46 (fen : Nat) :
    check_95c5dd905a4d_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_95c5dd905a4d_46 19999, check_95c5dd905a4d_46 20000, check_95c5dd905a4d_46 100000, check_95c5dd905a4d_46 100001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十七条　违反本条例第三十条规定的，市容和环境卫生行政主管部门依照有关法律法规规定可以扣押车辆并责令立即清理，并按照被污染道路面积处以每平方米十五元以上四十元以下罚款。
罚款区间 · 「十五元以上四十元以下罚款」
-/
def check_95c5dd905a4d_47 := inBand 1500 4000
theorem rule_95c5dd905a4d_47 (fen : Nat) :
    check_95c5dd905a4d_47 fen = true ↔ 1500 ≤ fen ∧ fen - 1500 ≤ 2500 :=
  offset_iff 1500 4000 fen (by decide)
example : (check_95c5dd905a4d_47 1499, check_95c5dd905a4d_47 1500, check_95c5dd905a4d_47 4000, check_95c5dd905a4d_47 4001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十八条　违反本条例第三十二条第一款第二至第四项规定的，由市容和环境卫生行政主管部门责令限期改正，可处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_95c5dd905a4d_48 := inBand 20000 200000
theorem rule_95c5dd905a4d_48 (fen : Nat) :
    check_95c5dd905a4d_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_95c5dd905a4d_48 19999, check_95c5dd905a4d_48 20000, check_95c5dd905a4d_48 200000, check_95c5dd905a4d_48 200001) =
    (false, true, true, false) := by decide

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文
第四十九条　违反本条例第三十三条第二至第四项规定的，由市容和环境卫生行政主管部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_95c5dd905a4d_49 := inBand 20000 100000
theorem rule_95c5dd905a4d_49 (fen : Nat) :
    check_95c5dd905a4d_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_95c5dd905a4d_49 19999, check_95c5dd905a4d_49 20000, check_95c5dd905a4d_49 100000, check_95c5dd905a4d_49 100001) =
    (false, true, true, false) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第八条　向施工场地外排放建筑垃圾的，建设单位应当在建设工程开工前向工程所在地的市容环境卫生主管部门申请办理《建筑垃圾处置（排放）许可证》。
市容环境卫生主管部门应当在受理申请之日起七个工作日内作出决定。符合条件的，予以核发；不符合条件的，不予核发，并书面告知申请人原因。
工作日数余量 · 「七个工作日内」
-/
def check_409349986b61_8 := remaining .workday 7
theorem rule_409349986b61_8 (used : Nat) :
    (∃ r : Int, check_409349986b61_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_409349986b61_8 .workday 6, check_409349986b61_8 .workday 7, check_409349986b61_8 .workday 8, check_409349986b61_8 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第二十三条　设置建筑垃圾专用消纳场的，应当符合《建筑垃圾处理技术规范》等相关行业标准要求，向消纳场所在地的市容环境卫生主管部门申请办理《建筑垃圾处置（专用消纳）许可证》。
市容环境卫生主管部门应当在接到申请之日起七个工作日内作出决定。符合条件的，予以核发；不符合条件的，不予核发，并书面告知申请人原因。
工作日数余量 · 「七个工作日内」
-/
def check_409349986b61_23 := remaining .workday 7
theorem rule_409349986b61_23 (used : Nat) :
    (∃ r : Int, check_409349986b61_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_409349986b61_23 .workday 6, check_409349986b61_23 .workday 7, check_409349986b61_23 .workday 8, check_409349986b61_23 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第二十四条　单位或者个人设置建筑垃圾临时消纳场，应当向消纳场所在地的市容环境卫生主管部门申请办理《建筑垃圾处置（临时消纳）许可证》。
市容环境卫生主管部门应当在受理申请之日起七个工作日内作出决定。符合条件的，予以核发；不符合条件的，不予核发，并书面告知申请人原因。
工作日数余量 · 「七个工作日内」
-/
def check_409349986b61_24 := remaining .workday 7
theorem rule_409349986b61_24 (used : Nat) :
    (∃ r : Int, check_409349986b61_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_409349986b61_24 .workday 6, check_409349986b61_24 .workday 7, check_409349986b61_24 .workday 8, check_409349986b61_24 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第三十六条　违反本条例第十条第二款规定的，由城市管理执法主管部门没收违法所得，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_409349986b61_36 := inBand 500000 2000000
theorem rule_409349986b61_36 (fen : Nat) :
    check_409349986b61_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_409349986b61_36 499999, check_409349986b61_36 500000, check_409349986b61_36 2000000, check_409349986b61_36 2000001) =
    (false, true, true, false) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第三十七条　违反本条例第十二条第一、二项及第十三条第一款规定的，由城市管理执法主管部门责令限期改正，处二千元以上五千元以下罚款；拒不整改或者限期内整改不合格的，可以责令停工整顿。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_409349986b61_37 := inBand 200000 500000
theorem rule_409349986b61_37 (fen : Nat) :
    check_409349986b61_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_409349986b61_37 199999, check_409349986b61_37 200000, check_409349986b61_37 500000, check_409349986b61_37 500001) =
    (false, true, true, false) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第三十八条　单位违反本条例第十五条规定的，由城市管理执法主管部门责令限期改正，处二千元以上五千元以下罚款。
个人有前款行为的，由城市管理执法主管部门责令限期改正；拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_409349986b61_38 := inBand 200000 500000
theorem rule_409349986b61_38 (fen : Nat) :
    check_409349986b61_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_409349986b61_38 199999, check_409349986b61_38 200000, check_409349986b61_38 500000, check_409349986b61_38 500001) =
    (false, true, true, false) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第三十九条　建筑垃圾运输企业或者个人违反本条例规定，有下列行为之一的，由城市管理执法主管部门按照下列规定予以处理：
（一）未使用全密闭运输机械装置、密闭苫盖装置或者未使用行驶记录、卫星定位等电子装置的，责令限期改正；拒不改正的，处一千元以上五千元以下罚款；
（二）未经市容环境卫生主管部门许可擅自运输建筑垃圾或者运输未按照本条例规定办理排放许可的建筑垃圾的，责令限期改正，处每车次二千元以上五千元以下罚款；
（三）将建筑垃圾运输至未经许可的建筑垃圾消纳场的，责令限期改正，处每车次二千元以上五千元以下罚款；
（四）运输建筑垃圾沿途遗撒、泄漏或者运输车辆带泥驶入城市道路，造成路面污染的，责令立即清除，并按照污染道路面积每平方米处十五元以上四十元以下罚款。责任人拒不清除或者不能清除的，可以依法代为清除，所需费用由责任人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_409349986b61_39 := inBand 100000 500000
theorem rule_409349986b61_39 (fen : Nat) :
    check_409349986b61_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_409349986b61_39 99999, check_409349986b61_39 100000, check_409349986b61_39 500000, check_409349986b61_39 500001) =
    (false, true, true, false) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第四十一条　未经许可擅自受纳建筑垃圾的，由城市管理执法主管部门责令限期改正，没收违法所得，处五千元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_409349986b61_41 := inBand 500000 5000000
theorem rule_409349986b61_41 (fen : Nat) :
    check_409349986b61_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_409349986b61_41 499999, check_409349986b61_41 500000, check_409349986b61_41 5000000, check_409349986b61_41 5000001) =
    (false, true, true, false) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文
第四十二条　违反本条例第二十五条第二、五、七项规定的，由城市管理执法主管部门责令限期改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_409349986b61_42 := inBand 50000 500000
theorem rule_409349986b61_42 (fen : Nat) :
    check_409349986b61_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_409349986b61_42 49999, check_409349986b61_42 50000, check_409349986b61_42 500000, check_409349986b61_42 500001) =
    (false, true, true, false) := by decide

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文
第十二条　在天然优质饮用水资源水源保护区内，除相关法律法规禁止的行为外，还禁止下列行为：
（一）堆放、焚烧垃圾；
（二）使用毒药、炸药、电具等捕杀水生动物；
（三）餐饮经营、野炊、露营；
（四）新种植速生桉等轮伐期不足十年且不利于涵养水源的用材林；
（五）其他可能造成天然优质饮用水资源水源污染及破坏的行为。
禁止行为 · 「在天然优质饮用水资源水源保护区内，除相关法律法规禁止的行为外，还禁止下列行为：」
-/
def check_74554da5cc20_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_74554da5cc20_12 (x1 x2 x3 x4 x5 : Bool) :
    check_74554da5cc20_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_74554da5cc20_12, and_assoc]
example : (check_74554da5cc20_12 false false false false false, check_74554da5cc20_12 false false false false true, check_74554da5cc20_12 true false false false false) =
    (false, true, true) := by decide

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文
第十八条　违反本条例第十条第二款规定，损毁、涂改、遮盖或者擅自移动天然优质饮用水资源水源保护区地理界标、警示标志或者防护设施的，由市生态环境主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法赔偿损失，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_74554da5cc20_18 := inBand 100000 1000000
theorem rule_74554da5cc20_18 (fen : Nat) :
    check_74554da5cc20_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_74554da5cc20_18 99999, check_74554da5cc20_18 100000, check_74554da5cc20_18 1000000, check_74554da5cc20_18 1000001) =
    (false, true, true, false) := by decide

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文
第十九条　违反本条例第十二条第三项规定，在天然优质饮用水资源水源保护区内，从事餐饮经营的，由市、县（区）市场监督管理部门责令停止违法行为，采取补救措施，没收违法所得，并处二千元以上一万元以下罚款。
进行野炊或者露营的，由天然优质饮用水资源保护区管理机构处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_74554da5cc20_19 := inBand 200000 1000000
theorem rule_74554da5cc20_19 (fen : Nat) :
    check_74554da5cc20_19 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_74554da5cc20_19 199999, check_74554da5cc20_19 200000, check_74554da5cc20_19 1000000, check_74554da5cc20_19 1000001) =
    (false, true, true, false) := by decide

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文
第九条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_7d17ccbfc9fd_9 := reached 20240301
theorem rule_7d17ccbfc9fd_9 (d : Nat) (h : check_7d17ccbfc9fd_9 d) (later : Nat) (le : d ≤ later) :
    check_7d17ccbfc9fd_9 later := reached_later h le
example : ¬ check_7d17ccbfc9fd_9 20240229 ∧ check_7d17ccbfc9fd_9 20240301 := by
  unfold check_7d17ccbfc9fd_9 reached
  decide

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文
第十二条　有下列情形之一的，市、县人民政府公安机关交通管理部门应当及时调整或者撤除道路停车泊位并提前公告：
（一）道路周边的其他停车场已经满足停车需求；
（二）道路交通状况发生变化，道路停车泊位妨碍车辆、行人通行；
（三）道路需要改建、扩建及维修、养护；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，市、县人民政府公安机关交通管理部门应当及时调整或者撤除道路停车泊位并提前公告：」
-/
def check_73ed7a73f7ae_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_73ed7a73f7ae_12 (x1 x2 x3 x4 : Bool) :
    check_73ed7a73f7ae_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_73ed7a73f7ae_12, and_assoc]
example : (check_73ed7a73f7ae_12 false false false false, check_73ed7a73f7ae_12 false false false true, check_73ed7a73f7ae_12 true false false false) =
    (false, true, true) := by decide

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文
第二十一条　违反本条例第十八条规定，按照下列规定处理：
（一）违反第一项规定，在道路停车泊位未按照规定的停放方向、时段、准停车型停放车辆的，由公安机关交通管理部门责令改正；驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百五十元罚款；
（二）违反第四项规定，在道路停车泊位和免费的公共停车场，驾驶人占用两个以上停车泊位的，由公安机关交通管理部门责令改正；驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百五十元罚款；
（三）违反第五项规定，在同一实施免费道路停车泊位上车辆持续停放时间超过七十二小时的，由公安机关交通管理部门责令改正；驾驶人不在现场或者虽在现场但拒绝立即驶离的，处一百五十元罚款，可以将该机动车拖移至指定地点停放，并及时告知机动车所有人或者驾驶人申领；
（四）违反第六项规定，在道路停车泊位停放待售、待租等机动车的，由城市管理主管部门责令改正；拒不改正的，可以扣押经营的物品，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_73ed7a73f7ae_21 := inBand 20000 100000
theorem rule_73ed7a73f7ae_21 (fen : Nat) :
    check_73ed7a73f7ae_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_73ed7a73f7ae_21 19999, check_73ed7a73f7ae_21 20000, check_73ed7a73f7ae_21 100000, check_73ed7a73f7ae_21 100001) =
    (false, true, true, false) := by decide

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文
第四十二条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_f16056c8603f_42 := reached 20200101
theorem rule_f16056c8603f_42 (d : Nat) (h : check_f16056c8603f_42 d) (later : Nat) (le : d ≤ later) :
    check_f16056c8603f_42 later := reached_later h le
example : ¬ check_f16056c8603f_42 20191231 ∧ check_f16056c8603f_42 20200101 := by
  unfold check_f16056c8603f_42 reached
  decide

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文
第十九条　本规定自2025年6月1日起施行。
施行日 · 「本规定自2025年6月1日起施行。」
-/
def check_fff945b99c09_19 := reached 20250601
theorem rule_fff945b99c09_19 (d : Nat) (h : check_fff945b99c09_19 d) (later : Nat) (le : d ≤ later) :
    check_fff945b99c09_19 later := reached_later h le
example : ¬ check_fff945b99c09_19 20250531 ∧ check_fff945b99c09_19 20250601 := by
  unfold check_fff945b99c09_19 reached
  decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文
第三十六条　向常务委员会提出的法规案，先交专门委员会审议的，有关专门委员会应当在交办之日起六十日内完成审议，提出报告。
审议报告的内容应当包括制定该法规的必要性，法规草案的可行性，有关方面在主要问题上的不同意见，有无执法主体和职责权限划分等未能协调一致的问题，有无需要研究的重大问题，本委员会对法规案是否列入常务委员会会议议程的意见。
日数余量 · 「六十日内」
-/
def check_905f717b5231_36 := remaining .day 60
theorem rule_905f717b5231_36 (used : Nat) :
    (∃ r : Int, check_905f717b5231_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_905f717b5231_36 .day 59, check_905f717b5231_36 .day 60, check_905f717b5231_36 .day 61, check_905f717b5231_36 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文
第五十四条　市人民代表大会及其常务委员会审议通过的法规，应当自通过之日起三十日内报请自治区人民代表大会常务委员会批准后施行。
报请批准法规的报告、法规文本及其说明、立法指引等有关资料的准备和报送工作，由常务委员会法制工作机构负责。
日数余量 · 「自通过之日起三十日内」
-/
def check_905f717b5231_54 := remaining .day 30
theorem rule_905f717b5231_54 (used : Nat) :
    (∃ r : Int, check_905f717b5231_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_905f717b5231_54 .day 29, check_905f717b5231_54 .day 30, check_905f717b5231_54 .day 31, check_905f717b5231_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文
第五十六条　报请的地方性法规经批准后，由常务委员会自批准之日起三十日内在常务委员会公报、河池人大网和河池日报上发布公告予以公布，并及时报自治区人民代表大会常务委员会备案。
法规公布和报送备案的具体工作由常务委员会法制工作机构负责。
日数余量 · 「自批准之日起三十日内」
-/
def check_905f717b5231_56 := remaining .day 30
theorem rule_905f717b5231_56 (used : Nat) :
    (∃ r : Int, check_905f717b5231_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_905f717b5231_56 .day 29, check_905f717b5231_56 .day 30, check_905f717b5231_56 .day 31, check_905f717b5231_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文
第六十一条　地方性法规解释草案表决稿，由主任会议决定提请常务委员会会议表决，常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在作出解释后三十日内报自治区人民代表大会常务委员会备案。
地方性法规的解释同地方性法规具有同等效力。
日数余量 · 「三十日内」
-/
def check_905f717b5231_61 := remaining .day 30
theorem rule_905f717b5231_61 (used : Nat) :
    (∃ r : Int, check_905f717b5231_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_905f717b5231_61 .day 29, check_905f717b5231_61 .day 30, check_905f717b5231_61 .day 31, check_905f717b5231_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文
第六十七条　地方性法规规定由市人民政府对专门事项作出配套的具体规定的，市人民政府应当自法规施行之日起一年内作出规定，法规对配套的具体规定制定期限另有规定的，从其规定。法规的配套具体规定自公布之日起三十日内报市人民代表大会常务委员会备案。未能在规定期限内作出配套的具体规定的，应当向常务委员会主任会议说明情况。
日数余量 · 「自公布之日起三十日内」
-/
def check_905f717b5231_67 := remaining .day 30
theorem rule_905f717b5231_67 (used : Nat) :
    (∃ r : Int, check_905f717b5231_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_905f717b5231_67 .day 29, check_905f717b5231_67 .day 30, check_905f717b5231_67 .day 31, check_905f717b5231_67 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文
第十七条　在红色文化遗址及其保护范围和建设控制地带内禁止下列行为：
（一）损毁或者擅自迁移、拆除红色文化遗址；
（二）擅自修缮红色文化遗址明显改变原状；
（三）擅自进行爆破、钻探、挖掘、施工等作业；
（四）采石、采矿、毁林、取土、养殖、建墓；
（五）排放污染物，倾倒、焚烧垃圾或者其他废弃物；
（六）堆放易燃、易爆、易腐蚀物品；
（七）在红色文化遗址本体及其附属设施上刻画、涂污或者张贴广告；
（八）擅自设置、移动、污损、拆除保护标志及其他保护设施；
（九）其他危害、破坏红色文化遗址安全和环境的行为。
禁止行为 · 「在红色文化遗址及其保护范围和建设控制地带内禁止下列行为：」
-/
def check_53e49207fe77_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_53e49207fe77_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_53e49207fe77_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_53e49207fe77_17, and_assoc]
example : (check_53e49207fe77_17 false false false false false false false false false, check_53e49207fe77_17 false false false false false false false false true, check_53e49207fe77_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文
第二十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_53e49207fe77_22 := reached 20230101
theorem rule_53e49207fe77_22 (d : Nat) (h : check_53e49207fe77_22 d) (later : Nat) (le : d ≤ later) :
    check_53e49207fe77_22 later := reached_later h le
example : ¬ check_53e49207fe77_22 20221231 ∧ check_53e49207fe77_22 20230101 := by
  unfold check_53e49207fe77_22 reached
  decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文
第十四条　违法建设处置部门和乡（镇）人民政府应当建立和完善违法建设防控和查处日常巡查制度，发现疑似违法建设的应当及时调查取证并在七个工作日内作出认定。
工作日数余量 · 「七个工作日内」
-/
def check_1160d2022599_14 := remaining .workday 7
theorem rule_1160d2022599_14 (used : Nat) :
    (∃ r : Int, check_1160d2022599_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1160d2022599_14 .workday 6, check_1160d2022599_14 .workday 7, check_1160d2022599_14 .workday 8, check_1160d2022599_14 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文
第十八条　对已建成的违法建筑物、构筑物，违法建设处置部门或者乡（镇）人民政府应当在确认违法建筑物、构筑物后七个工作日内，书面告知利用该违法建筑物、构筑物作为生产经营场所的单位和个人停止生产经营活动。
工作日数余量 · 「七个工作日内」
-/
def check_1160d2022599_18 := remaining .workday 7
theorem rule_1160d2022599_18 (used : Nat) :
    (∃ r : Int, check_1160d2022599_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1160d2022599_18 .workday 6, check_1160d2022599_18 .workday 7, check_1160d2022599_18 .workday 8, check_1160d2022599_18 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文
第十九条　公民、法人和非法人组织有权举报违法建设行为。
居民委员会、村民委员会、物业服务企业等组织和单位发现本区域内违法建设的，应当予以劝阻，并向违法建设处置部门或者乡（镇）人民政府报告。
违法建设处置部门和乡（镇）人民政府应当建立完善违法建设举报制度，向社会公布电子邮箱、举报电话等举报方式，受理对违法建设的举报，应当在七个工作日内将处理情况反馈举报人并予以保密。举报查证属实的，应当对举报人给予奖励。
工作日数余量 · 「七个工作日内」
-/
def check_1160d2022599_19 := remaining .workday 7
theorem rule_1160d2022599_19 (used : Nat) :
    (∃ r : Int, check_1160d2022599_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1160d2022599_19 .workday 6, check_1160d2022599_19 .workday 7, check_1160d2022599_19 .workday 8, check_1160d2022599_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文
第二十一条　有下列情形之一的，可以认定为尚可采取改正措施消除对规划实施影响的违法建设，违法建设处置部门或者乡（镇）人民政府应当责令采取改正措施，违法建设处置部门可依法并处罚款：
（一）取得建设工程规划许可证或者乡村建设规划许可证，但未按照许可证的内容进行建设，在限期内采取改正措施能够符合规划许可证要求的；
（二）未取得建设工程规划许可证或者乡村建设规划许可证，但建设工程设计方案已经城乡规划主管部门依法审定，建设内容符合或者采取改正措施后符合经审定的建设工程设计方案要求的；
（三）未取得建设工程规划许可证或者乡村建设规划许可证，且建设工程设计方案未经城乡规划主管部门依法审定，但建设内容符合用地规划、控制性详细规划、修建性详细规划要求且不影响公共利益和他人合法权益的。
任一情形 · 「有下列情形之一的，可以认定为尚可采取改正措施消除对规划实施影响的违法建设，违法建设处置部门或者乡（镇）人民政府应当责令采取改正措施，违法建设处置部门可依法并处罚款：」
-/
def check_1160d2022599_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1160d2022599_21 (x1 x2 x3 : Bool) :
    check_1160d2022599_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1160d2022599_21, and_assoc]
example : (check_1160d2022599_21 false false false, check_1160d2022599_21 false false true, check_1160d2022599_21 true false false) =
    (false, true, true) := by decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文
第二十二条　有下列情形之一的，可以认定为无法采取改正措施消除影响的违法建设，由违法建设处置部门或者乡（镇）人民政府责令限期拆除，违法建设处置部门可依法并处罚款：
（一）未依法取得建设工程规划许可证，且不符合城镇控制性详细规划的强制性内容或者超过规划条件确定的容积率、建筑密度、建筑高度的；
（二）在已竣工验收的建设工程项目范围内擅自新建、搭建，或者利用建设工程擅自新建、搭建的；
（三）存在建筑安全隐患、影响相邻建筑安全，或者导致相邻建筑无法满足国家和自治区有关强制性标准的；
（四）侵占城乡道路、消防通道、地下管线、防洪泄洪、广场、公共绿地、城市景观等公共设施、公共场所用地的；
（五）其他应当认定为无法采取改正措施消除影响的情形。
任一情形 · 「有下列情形之一的，可以认定为无法采取改正措施消除影响的违法建设，由违法建设处置部门或者乡（镇）人民政府责令限期拆除，违法建设处置部门可依法并处罚款：」
-/
def check_1160d2022599_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1160d2022599_22 (x1 x2 x3 x4 x5 : Bool) :
    check_1160d2022599_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1160d2022599_22, and_assoc]
example : (check_1160d2022599_22 false false false false false, check_1160d2022599_22 false false false false true, check_1160d2022599_22 true false false false false) =
    (false, true, true) := by decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文
第三十四条　违反本条例第十七条规定，自用或者向他人提供违法建筑物、构筑物作为生产、经营场所的，由违法建设处置部门责令改正，没收违法所得，并处五千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款。承租人明知没有规划许可证件或者不动产登记证明的建筑物、构筑物而使用该场所作为生产经营场所的，由违法建设处置部门责令改正，没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1160d2022599_34 := inBand 500000 2000000
theorem rule_1160d2022599_34 (fen : Nat) :
    check_1160d2022599_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1160d2022599_34 499999, check_1160d2022599_34 500000, check_1160d2022599_34 2000000, check_1160d2022599_34 2000001) =
    (false, true, true, false) := by decide

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文
第十一条　对申报的代表性名录项目，文化主管部门要调查其历史、现状、价值和濒危状况，严格按照项目申报条件和程序申报。
申报列入非物质文化遗产代表性项目名录的项目，应当符合下列条件：
（一）具有历史、文学、艺术、科学价值的；
（二）具有民间文化传统，世代相传，有鲜明地方特点和民族特色的；
（三）具有优秀传统文化的典型性、代表性的；
（四）具有传统工艺和技能的；
（五）具有见证各民族活态文化传统独特价值的。
全部条件 · 「申报列入非物质文化遗产代表性项目名录的项目，应当符合下列条件：」
-/
def check_7554250bfca3_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7554250bfca3_11 (x1 x2 x3 x4 x5 : Bool) :
    check_7554250bfca3_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7554250bfca3_11, and_assoc]
example : (check_7554250bfca3_11 true true true true true, check_7554250bfca3_11 true true true true false, check_7554250bfca3_11 false true true true true) =
    (true, false, false) := by decide

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文
第二十五条　市、县（区）人民政府文化主管部门和其他有关部门的工作人员在非物质文化遗产保护、保存工作中有下列情形之一的，由有关部门按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行法定职责，致使非物质文化遗产珍贵资料和实物受到毁损、被盗和遗失的；
（二）开展非物质文化遗产调查时不尊重民族风俗、信仰和习惯，造成严重后果的；
（三）未采取有效保护措施，造成濒危非物质文化遗产失传的；
（四）截留、挤占、挪用非物质文化遗产保护、保存经费的；
（五）其他违反非物质文化遗产保护、保存有关规定的行为。
任一情形 · 「市、县（区）人民政府文化主管部门和其他有关部门的工作人员在非物质文化遗产保护、保存工作中有下列情形之一的，由有关部门按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_7554250bfca3_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7554250bfca3_25 (x1 x2 x3 x4 x5 : Bool) :
    check_7554250bfca3_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7554250bfca3_25, and_assoc]
example : (check_7554250bfca3_25 false false false false false, check_7554250bfca3_25 false false false false true, check_7554250bfca3_25 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
