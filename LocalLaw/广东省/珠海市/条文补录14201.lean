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

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第四十条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_301cf70e3713_40 := reached 19980101
theorem rule_301cf70e3713_40 (d : Nat) (h : check_301cf70e3713_40 d) (later : Nat) (le : d ≤ later) :
    check_301cf70e3713_40 later := reached_later h le
example : ¬ check_301cf70e3713_40 19971231 ∧ check_301cf70e3713_40 19980101 := by
  unfold check_301cf70e3713_40 reached
  decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第五十八条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5f1db6603dc_58 := reached 20090801
theorem rule_e5f1db6603dc_58 (d : Nat) (h : check_e5f1db6603dc_58 d) (later : Nat) (le : d ≤ later) :
    check_e5f1db6603dc_58 later := reached_later h le
example : ¬ check_e5f1db6603dc_58 20090731 ∧ check_e5f1db6603dc_58 20090801 := by
  unfold check_e5f1db6603dc_58 reached
  decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第三十三条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0a529df17ad_33 := reached 20080301
theorem rule_c0a529df17ad_33 (d : Nat) (h : check_c0a529df17ad_33 d) (later : Nat) (le : d ≤ later) :
    check_c0a529df17ad_33 later := reached_later h le
example : ¬ check_c0a529df17ad_33 20080229 ∧ check_c0a529df17ad_33 20080301 := by
  unfold check_c0a529df17ad_33 reached
  decide

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第三十二条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccfc7a60feb6_32 := reached 20101201
theorem rule_ccfc7a60feb6_32 (d : Nat) (h : check_ccfc7a60feb6_32 d) (later : Nat) (le : d ≤ later) :
    check_ccfc7a60feb6_32 later := reached_later h le
example : ¬ check_ccfc7a60feb6_32 20101130 ∧ check_ccfc7a60feb6_32 20101201 := by
  unfold check_ccfc7a60feb6_32 reached
  decide

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第三十二条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_020f70037f84_32 := reached 20060701
theorem rule_020f70037f84_32 (d : Nat) (h : check_020f70037f84_32 d) (later : Nat) (le : d ≤ later) :
    check_020f70037f84_32 later := reached_later h le
example : ¬ check_020f70037f84_32 20060630 ∧ check_020f70037f84_32 20060701 := by
  unfold check_020f70037f84_32 reached
  decide

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第三十二条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6fe909cd165b_32 := reached 20060701
theorem rule_6fe909cd165b_32 (d : Nat) (h : check_6fe909cd165b_32 d) (later : Nat) (le : d ≤ later) :
    check_6fe909cd165b_32 later := reached_later h le
example : ¬ check_6fe909cd165b_32 20060630 ∧ check_6fe909cd165b_32 20060701 := by
  unfold check_6fe909cd165b_32 reached
  decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第四十九条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe9a5c343e04_49 := reached 20040101
theorem rule_fe9a5c343e04_49 (d : Nat) (h : check_fe9a5c343e04_49 d) (later : Nat) (le : d ≤ later) :
    check_fe9a5c343e04_49 later := reached_later h le
example : ¬ check_fe9a5c343e04_49 20031231 ∧ check_fe9a5c343e04_49 20040101 := by
  unfold check_fe9a5c343e04_49 reached
  decide

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第四十四条（节选）　本条例自2002年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ad8bd349c7e_44 := reached 20020701
theorem rule_4ad8bd349c7e_44 (d : Nat) (h : check_4ad8bd349c7e_44 d) (later : Nat) (le : d ≤ later) :
    check_4ad8bd349c7e_44 later := reached_later h le
example : ¬ check_4ad8bd349c7e_44 20020630 ∧ check_4ad8bd349c7e_44 20020701 := by
  unfold check_4ad8bd349c7e_44 reached
  decide

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第二十五条（节选）　本条例自2000年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dca747e4086d_25 := reached 20001201
theorem rule_dca747e4086d_25 (d : Nat) (h : check_dca747e4086d_25 d) (later : Nat) (le : d ≤ later) :
    check_dca747e4086d_25 later := reached_later h le
example : ¬ check_dca747e4086d_25 20001130 ∧ check_dca747e4086d_25 20001201 := by
  unfold check_dca747e4086d_25 reached
  decide

end LocalLaw.Supplement
