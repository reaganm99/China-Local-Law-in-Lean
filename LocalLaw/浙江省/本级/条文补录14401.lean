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

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第四十八条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_baf7d672ccde_48 := reached 20220101
theorem rule_baf7d672ccde_48 (d : Nat) (h : check_baf7d672ccde_48 d) (later : Nat) (le : d ≤ later) :
    check_baf7d672ccde_48 later := reached_later h le
example : ¬ check_baf7d672ccde_48 20211231 ∧ check_baf7d672ccde_48 20220101 := by
  unfold check_baf7d672ccde_48 reached
  decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第五十六条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07db8d648960_56 := reached 20071201
theorem rule_07db8d648960_56 (d : Nat) (h : check_07db8d648960_56 d) (later : Nat) (le : d ≤ later) :
    check_07db8d648960_56 later := reached_later h le
example : ¬ check_07db8d648960_56 20071130 ∧ check_07db8d648960_56 20071201 := by
  unfold check_07db8d648960_56 reached
  decide

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第五十条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5c92af4539d_50 := reached 20071001
theorem rule_d5c92af4539d_50 (d : Nat) (h : check_d5c92af4539d_50 d) (later : Nat) (le : d ≤ later) :
    check_d5c92af4539d_50 later := reached_later h le
example : ¬ check_d5c92af4539d_50 20070930 ∧ check_d5c92af4539d_50 20071001 := by
  unfold check_d5c92af4539d_50 reached
  decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第二十五条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a1744aeb26f_25 := reached 20130101
theorem rule_2a1744aeb26f_25 (d : Nat) (h : check_2a1744aeb26f_25 d) (later : Nat) (le : d ≤ later) :
    check_2a1744aeb26f_25 later := reached_later h le
example : ¬ check_2a1744aeb26f_25 20121231 ∧ check_2a1744aeb26f_25 20130101 := by
  unfold check_2a1744aeb26f_25 reached
  decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第六十九条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c86310b273e_69 := reached 20160701
theorem rule_3c86310b273e_69 (d : Nat) (h : check_3c86310b273e_69 d) (later : Nat) (le : d ≤ later) :
    check_3c86310b273e_69 later := reached_later h le
example : ¬ check_3c86310b273e_69 20160630 ∧ check_3c86310b273e_69 20160701 := by
  unfold check_3c86310b273e_69 reached
  decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第五十四条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45cded9256a2_54 := reached 20220501
theorem rule_45cded9256a2_54 (d : Nat) (h : check_45cded9256a2_54 d) (later : Nat) (le : d ≤ later) :
    check_45cded9256a2_54 later := reached_later h le
example : ¬ check_45cded9256a2_54 20220430 ∧ check_45cded9256a2_54 20220501 := by
  unfold check_45cded9256a2_54 reached
  decide

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第二十六条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87c4c658a4ee_26 := reached 20110101
theorem rule_87c4c658a4ee_26 (d : Nat) (h : check_87c4c658a4ee_26 d) (later : Nat) (le : d ≤ later) :
    check_87c4c658a4ee_26 later := reached_later h le
example : ¬ check_87c4c658a4ee_26 20101231 ∧ check_87c4c658a4ee_26 20110101 := by
  unfold check_87c4c658a4ee_26 reached
  decide

end LocalLaw.Supplement
