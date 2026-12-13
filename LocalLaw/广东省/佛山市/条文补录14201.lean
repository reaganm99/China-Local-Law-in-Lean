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

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第七十八条（节选）　本条例自2021年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d79d5dd38fd4_78 := reached 20210401
theorem rule_d79d5dd38fd4_78 (d : Nat) (h : check_d79d5dd38fd4_78 d) (later : Nat) (le : d ≤ later) :
    check_d79d5dd38fd4_78 later := reached_later h le
example : ¬ check_d79d5dd38fd4_78 20210331 ∧ check_d79d5dd38fd4_78 20210401 := by
  unfold check_d79d5dd38fd4_78 reached
  decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第六十三条（节选）　本条例自2016年5月26日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2dca31dee04a_63 := reached 20160526
theorem rule_2dca31dee04a_63 (d : Nat) (h : check_2dca31dee04a_63 d) (later : Nat) (le : d ≤ later) :
    check_2dca31dee04a_63 later := reached_later h le
example : ¬ check_2dca31dee04a_63 20160525 ∧ check_2dca31dee04a_63 20160526 := by
  unfold check_2dca31dee04a_63 reached
  decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第五十五条（节选）　本条例自2016年3月21日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_998ca2410280_55 := reached 20160321
theorem rule_998ca2410280_55 (d : Nat) (h : check_998ca2410280_55 d) (later : Nat) (le : d ≤ later) :
    check_998ca2410280_55 later := reached_later h le
example : ¬ check_998ca2410280_55 20160320 ∧ check_998ca2410280_55 20160321 := by
  unfold check_998ca2410280_55 reached
  decide

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第三十条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db5909ecc6ec_30 := reached 20240701
theorem rule_db5909ecc6ec_30 (d : Nat) (h : check_db5909ecc6ec_30 d) (later : Nat) (le : d ≤ later) :
    check_db5909ecc6ec_30 later := reached_later h le
example : ¬ check_db5909ecc6ec_30 20240630 ∧ check_db5909ecc6ec_30 20240701 := by
  unfold check_db5909ecc6ec_30 reached
  decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第三十六条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1a3000fc9b2_36 := reached 20180101
theorem rule_c1a3000fc9b2_36 (d : Nat) (h : check_c1a3000fc9b2_36 d) (later : Nat) (le : d ≤ later) :
    check_c1a3000fc9b2_36 later := reached_later h le
example : ¬ check_c1a3000fc9b2_36 20171231 ∧ check_c1a3000fc9b2_36 20180101 := by
  unfold check_c1a3000fc9b2_36 reached
  decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第四十条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a285240b510d_40 := reached 20190701
theorem rule_a285240b510d_40 (d : Nat) (h : check_a285240b510d_40 d) (later : Nat) (le : d ≤ later) :
    check_a285240b510d_40 later := reached_later h le
example : ¬ check_a285240b510d_40 20190630 ∧ check_a285240b510d_40 20190701 := by
  unfold check_a285240b510d_40 reached
  decide

end LocalLaw.Supplement
