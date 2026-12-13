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

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第八十三条（节选）　本条例自2018年4月26日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2cfa1cf6481_83 := reached 20180426
theorem rule_b2cfa1cf6481_83 (d : Nat) (h : check_b2cfa1cf6481_83 d) (later : Nat) (le : d ≤ later) :
    check_b2cfa1cf6481_83 later := reached_later h le
example : ¬ check_b2cfa1cf6481_83 20180425 ∧ check_b2cfa1cf6481_83 20180426 := by
  unfold check_b2cfa1cf6481_83 reached
  decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第三十八条（节选）　本条例自2020年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2908e4d3bf54_38 := reached 20200401
theorem rule_2908e4d3bf54_38 (d : Nat) (h : check_2908e4d3bf54_38 d) (later : Nat) (le : d ≤ later) :
    check_2908e4d3bf54_38 later := reached_later h le
example : ¬ check_2908e4d3bf54_38 20200331 ∧ check_2908e4d3bf54_38 20200401 := by
  unfold check_2908e4d3bf54_38 reached
  decide

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第二十八条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82cd2ca53bbc_28 := reached 20220101
theorem rule_82cd2ca53bbc_28 (d : Nat) (h : check_82cd2ca53bbc_28 d) (later : Nat) (le : d ≤ later) :
    check_82cd2ca53bbc_28 later := reached_later h le
example : ¬ check_82cd2ca53bbc_28 20211231 ∧ check_82cd2ca53bbc_28 20220101 := by
  unfold check_82cd2ca53bbc_28 reached
  decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第六十七条（节选）　本条例自2018年6月28日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f83da281729f_67 := reached 20180628
theorem rule_f83da281729f_67 (d : Nat) (h : check_f83da281729f_67 d) (later : Nat) (le : d ≤ later) :
    check_f83da281729f_67 later := reached_later h le
example : ¬ check_f83da281729f_67 20180627 ∧ check_f83da281729f_67 20180628 := by
  unfold check_f83da281729f_67 reached
  decide

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第十六条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c876273e193c_16 := reached 20240301
theorem rule_c876273e193c_16 (d : Nat) (h : check_c876273e193c_16 d) (later : Nat) (le : d ≤ later) :
    check_c876273e193c_16 later := reached_later h le
example : ¬ check_c876273e193c_16 20240229 ∧ check_c876273e193c_16 20240301 := by
  unfold check_c876273e193c_16 reached
  decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第三十五条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1c99735ff53_35 := reached 20201201
theorem rule_b1c99735ff53_35 (d : Nat) (h : check_b1c99735ff53_35 d) (later : Nat) (le : d ≤ later) :
    check_b1c99735ff53_35 later := reached_later h le
example : ¬ check_b1c99735ff53_35 20201130 ∧ check_b1c99735ff53_35 20201201 := by
  unfold check_b1c99735ff53_35 reached
  decide

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第十七条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98797d239613_17 := reached 20250301
theorem rule_98797d239613_17 (d : Nat) (h : check_98797d239613_17 d) (later : Nat) (le : d ≤ later) :
    check_98797d239613_17 later := reached_later h le
example : ¬ check_98797d239613_17 20250228 ∧ check_98797d239613_17 20250301 := by
  unfold check_98797d239613_17 reached
  decide

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第三十条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fd96715f185_30 := reached 20191201
theorem rule_3fd96715f185_30 (d : Nat) (h : check_3fd96715f185_30 d) (later : Nat) (le : d ≤ later) :
    check_3fd96715f185_30 later := reached_later h le
example : ¬ check_3fd96715f185_30 20191130 ∧ check_3fd96715f185_30 20191201 := by
  unfold check_3fd96715f185_30 reached
  decide

end LocalLaw.Supplement
