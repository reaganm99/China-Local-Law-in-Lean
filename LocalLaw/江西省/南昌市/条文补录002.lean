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

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第五十七条　违反本条例规定，在轨道交通安全保护区内，作业单位未制定安全防护方案作业或者未按照安全防护方案作业的，由市建设主管部门或者有关部门责令改正；拒不改正的，处一万元以上三万元以下罚款；造成损失或者安全事故的，依法追究法律责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_28c96519ed73_57 := inBand 1000000 3000000
theorem rule_28c96519ed73_57 (fen : Nat) :
    check_28c96519ed73_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_28c96519ed73_57 999999, check_28c96519ed73_57 1000000, check_28c96519ed73_57 3000000, check_28c96519ed73_57 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文
第二十二条　饮用水水源准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）丢弃农药、农药包装物或者清洗施药器械；
（四）破坏水源林、护岸林、与水源保护相关植被的活动；
（五）法律、法规禁止的其他行为。
禁止行为 · 「饮用水水源准保护区内禁止下列行为：」
-/
def check_acf80030145a_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_acf80030145a_22 (x1 x2 x3 x4 x5 : Bool) :
    check_acf80030145a_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_acf80030145a_22, and_assoc]
example : (check_acf80030145a_22 false false false false false, check_acf80030145a_22 false false false false true, check_acf80030145a_22 true false false false false) =
    (false, true, true) := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文
第四十条　违反本条例规定，擅自改变、损坏饮用水水源保护区、准保护区地理界标或者警示标志的，由市人民政府生态环境主管部门责令限期改正，处五百元以上二千元以下罚款。
故意损毁饮用水水源保护区、准保护区隔离防护设施或者视频监控设施的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_acf80030145a_40 := inBand 50000 200000
theorem rule_acf80030145a_40 (fen : Nat) :
    check_acf80030145a_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_acf80030145a_40 49999, check_acf80030145a_40 50000, check_acf80030145a_40 200000, check_acf80030145a_40 200001) =
    (false, true, true, false) := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文
第四十一条　违反本条例规定，在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓、种植、放养畜禽或者其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。
个人在饮用水水源一级保护区内游泳、垂钓、种植、放养畜禽或者从事其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_acf80030145a_41 := inBand 2000000 10000000
theorem rule_acf80030145a_41 (fen : Nat) :
    check_acf80030145a_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_acf80030145a_41 1999999, check_acf80030145a_41 2000000, check_acf80030145a_41 10000000, check_acf80030145a_41 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文
第四十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_acf80030145a_44 := reached 20240301
theorem rule_acf80030145a_44 (d : Nat) (h : check_acf80030145a_44 d) (later : Nat) (le : d ≤ later) :
    check_acf80030145a_44 later := reached_later h le
example : ¬ check_acf80030145a_44 20240229 ∧ check_acf80030145a_44 20240301 := by
  unfold check_acf80030145a_44 reached
  decide

end LocalLaw.Supplement
