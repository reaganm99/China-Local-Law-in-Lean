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

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第二十九条　违反本条例规定，有下列情形之一的，按照《安徽省电动自行车管理条例》有关规定予以处罚：
（一）电动自行车驾驶人或者乘坐人未佩戴安全头盔的；
（二）电动自行车、残疾人机动轮椅车在夜间或者遇有雨、雪、雾、沙尘、冰雹等低能见度情况下行驶时未开启照明装置的；
（三）牵引动物、以手持方式拨打或者接听电话、浏览电子设备的。
任一情形 · 「违反本条例规定，有下列情形之一的，按照《安徽省电动自行车管理条例》有关规定予以处罚：」
-/
def check_a761f4bb454d_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a761f4bb454d_29 (x1 x2 x3 : Bool) :
    check_a761f4bb454d_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a761f4bb454d_29, and_assoc]
example : (check_a761f4bb454d_29 false false false, check_a761f4bb454d_29 false false true, check_a761f4bb454d_29 true false false) =
    (false, true, true) := by decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第三十一条　违反本条例第十七条第三项、第四项规定，在机动车道、非机动车道、未划定停放区域的人行道停放非机动车妨碍其他车辆和行人通行的，由公安机关交通管理部门责令改正；驾驶人在现场拒不改正的，对其处以警告或者五元以上五十元以下的罚款，驾驶人拒绝接受罚款处罚的，可以扣留其非机动车；驾驶人不在现场的，可以搬移至不妨碍交通的地点。
罚款区间 · 「五元以上五十元以下的罚款」
-/
def check_a761f4bb454d_31 := inBand 500 5000
theorem rule_a761f4bb454d_31 (fen : Nat) :
    check_a761f4bb454d_31 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_a761f4bb454d_31 499, check_a761f4bb454d_31 500, check_a761f4bb454d_31 5000, check_a761f4bb454d_31 5001) =
    (false, true, true, false) := by decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第三十二条　违反本条例第二十一条第一项规定，电动自行车在高层民用建筑物公共门厅、楼梯间、疏散通道、安全出口等共用部位充电的，由消防救援机构责令改正。拒不改正的，对经营性单位和个人处以二千元以上一万元以下的罚款，对非经营性单位和个人处以五百元以上一千元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_a761f4bb454d_32 := inBand 200000 1000000
theorem rule_a761f4bb454d_32 (fen : Nat) :
    check_a761f4bb454d_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a761f4bb454d_32 199999, check_a761f4bb454d_32 200000, check_a761f4bb454d_32 1000000, check_a761f4bb454d_32 1000001) =
    (false, true, true, false) := by decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第三十三条　违反本条例第二十六条第二项规定，互联网租赁非机动车运营企业对未在停放点停放的车辆未每日进行清理、影响行人和车辆正常通行的，由城市管理部门责令改正。拒不改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_a761f4bb454d_33 := inBand 100000 500000
theorem rule_a761f4bb454d_33 (fen : Nat) :
    check_a761f4bb454d_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a761f4bb454d_33 99999, check_a761f4bb454d_33 100000, check_a761f4bb454d_33 500000, check_a761f4bb454d_33 500001) =
    (false, true, true, false) := by decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第三十四条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_a761f4bb454d_34 := reached 20221101
theorem rule_a761f4bb454d_34 (d : Nat) (h : check_a761f4bb454d_34 d) (later : Nat) (le : d ≤ later) :
    check_a761f4bb454d_34 later := reached_later h le
example : ¬ check_a761f4bb454d_34 20221031 ∧ check_a761f4bb454d_34 20221101 := by
  unfold check_a761f4bb454d_34 reached
  decide

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文
第十六条　  市、县（区）人民代表大会批准预算后，本级人民政府财政部门应当自批准之日起30日内向各部门批复预算，并将批复报本级人大常委会备案。各部门应当自财政部门批复本部门预算之日起15日内，批复所属各单位预算。
日数余量 · 「自批准之日起30日内」
-/
def check_b0a200cd1d0b_16 := remaining .day 30
theorem rule_b0a200cd1d0b_16 (used : Nat) :
    (∃ r : Int, check_b0a200cd1d0b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b0a200cd1d0b_16 .day 29, check_b0a200cd1d0b_16 .day 30, check_b0a200cd1d0b_16 .day 31, check_b0a200cd1d0b_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文
第三十二条　   本条例自2005年12月1日起施行。
施行日 · 「本条例自2005年12月1日起施行。」
-/
def check_b0a200cd1d0b_32 := reached 20051201
theorem rule_b0a200cd1d0b_32 (d : Nat) (h : check_b0a200cd1d0b_32 d) (later : Nat) (le : d ≤ later) :
    check_b0a200cd1d0b_32 later := reached_later h le
example : ¬ check_b0a200cd1d0b_32 20051130 ∧ check_b0a200cd1d0b_32 20051201 := by
  unfold check_b0a200cd1d0b_32 reached
  decide

end LocalLaw.Supplement
