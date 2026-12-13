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

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第五十八条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee63266b09b3_58 := reached 20101001
theorem rule_ee63266b09b3_58 (d : Nat) (h : check_ee63266b09b3_58 d) (later : Nat) (le : d ≤ later) :
    check_ee63266b09b3_58 later := reached_later h le
example : ¬ check_ee63266b09b3_58 20100930 ∧ check_ee63266b09b3_58 20101001 := by
  unfold check_ee63266b09b3_58 reached
  decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第二十九条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6747831494dc_29 := reached 20070701
theorem rule_6747831494dc_29 (d : Nat) (h : check_6747831494dc_29 d) (later : Nat) (le : d ≤ later) :
    check_6747831494dc_29 later := reached_later h le
example : ¬ check_6747831494dc_29 20070630 ∧ check_6747831494dc_29 20070701 := by
  unfold check_6747831494dc_29 reached
  decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第四十条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac0b4c0a419e_40 := reached 20200501
theorem rule_ac0b4c0a419e_40 (d : Nat) (h : check_ac0b4c0a419e_40 d) (later : Nat) (le : d ≤ later) :
    check_ac0b4c0a419e_40 later := reached_later h le
example : ¬ check_ac0b4c0a419e_40 20200430 ∧ check_ac0b4c0a419e_40 20200501 := by
  unfold check_ac0b4c0a419e_40 reached
  decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第五十八条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0900a18a86fb_58 := reached 20160101
theorem rule_0900a18a86fb_58 (d : Nat) (h : check_0900a18a86fb_58 d) (later : Nat) (le : d ≤ later) :
    check_0900a18a86fb_58 later := reached_later h le
example : ¬ check_0900a18a86fb_58 20151231 ∧ check_0900a18a86fb_58 20160101 := by
  unfold check_0900a18a86fb_58 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第四十四条（节选）　本办法自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3bd5ca8520a_44 := reached 20060301
theorem rule_a3bd5ca8520a_44 (d : Nat) (h : check_a3bd5ca8520a_44 d) (later : Nat) (le : d ≤ later) :
    check_a3bd5ca8520a_44 later := reached_later h le
example : ¬ check_a3bd5ca8520a_44 20060228 ∧ check_a3bd5ca8520a_44 20060301 := by
  unfold check_a3bd5ca8520a_44 reached
  decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第六十九条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1006d1b24f5_69 := reached 20101201
theorem rule_f1006d1b24f5_69 (d : Nat) (h : check_f1006d1b24f5_69 d) (later : Nat) (le : d ≤ later) :
    check_f1006d1b24f5_69 later := reached_later h le
example : ¬ check_f1006d1b24f5_69 20101130 ∧ check_f1006d1b24f5_69 20101201 := by
  unfold check_f1006d1b24f5_69 reached
  decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第六十二条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ebdd3694c9a4_62 := reached 20221001
theorem rule_ebdd3694c9a4_62 (d : Nat) (h : check_ebdd3694c9a4_62 d) (later : Nat) (le : d ≤ later) :
    check_ebdd3694c9a4_62 later := reached_later h le
example : ¬ check_ebdd3694c9a4_62 20220930 ∧ check_ebdd3694c9a4_62 20221001 := by
  unfold check_ebdd3694c9a4_62 reached
  decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第二十五条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_460ee8a1af61_25 := reached 20221001
theorem rule_460ee8a1af61_25 (d : Nat) (h : check_460ee8a1af61_25 d) (later : Nat) (le : d ≤ later) :
    check_460ee8a1af61_25 later := reached_later h le
example : ¬ check_460ee8a1af61_25 20220930 ∧ check_460ee8a1af61_25 20221001 := by
  unfold check_460ee8a1af61_25 reached
  decide

end LocalLaw.Supplement
