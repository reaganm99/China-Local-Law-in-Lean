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

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第四十三条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a4ffbbdf7ea_43 := reached 20220301
theorem rule_1a4ffbbdf7ea_43 (d : Nat) (h : check_1a4ffbbdf7ea_43 d) (later : Nat) (le : d ≤ later) :
    check_1a4ffbbdf7ea_43 later := reached_later h le
example : ¬ check_1a4ffbbdf7ea_43 20220228 ∧ check_1a4ffbbdf7ea_43 20220301 := by
  unfold check_1a4ffbbdf7ea_43 reached
  decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第二十八条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9afbb6882797_28 := reached 20190701
theorem rule_9afbb6882797_28 (d : Nat) (h : check_9afbb6882797_28 d) (later : Nat) (le : d ≤ later) :
    check_9afbb6882797_28 later := reached_later h le
example : ¬ check_9afbb6882797_28 20190630 ∧ check_9afbb6882797_28 20190701 := by
  unfold check_9afbb6882797_28 reached
  decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第六十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75f964af02f9_62 (published day : Nat) := reached published day
theorem rule_75f964af02f9_62 (published d later : Nat) (h : check_75f964af02f9_62 published d) (le : d ≤ later) :
    check_75f964af02f9_62 published later := reached_later h le
example : ¬ check_75f964af02f9_62 20240229 20240228 := by
  unfold check_75f964af02f9_62 reached
  decide
example : check_75f964af02f9_62 20240229 20240229 ∧ check_75f964af02f9_62 20240229 20240301 := by
  unfold check_75f964af02f9_62 reached
  decide

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第三十二条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44e3c0022ed4_32 := reached 20170701
theorem rule_44e3c0022ed4_32 (d : Nat) (h : check_44e3c0022ed4_32 d) (later : Nat) (le : d ≤ later) :
    check_44e3c0022ed4_32 later := reached_later h le
example : ¬ check_44e3c0022ed4_32 20170630 ∧ check_44e3c0022ed4_32 20170701 := by
  unfold check_44e3c0022ed4_32 reached
  decide

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第二十二条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0731239c3c7e_22 := reached 20180801
theorem rule_0731239c3c7e_22 (d : Nat) (h : check_0731239c3c7e_22 d) (later : Nat) (le : d ≤ later) :
    check_0731239c3c7e_22 later := reached_later h le
example : ¬ check_0731239c3c7e_22 20180731 ∧ check_0731239c3c7e_22 20180801 := by
  unfold check_0731239c3c7e_22 reached
  decide

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第二十二条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29dd184984ab_22 := reached 20160501
theorem rule_29dd184984ab_22 (d : Nat) (h : check_29dd184984ab_22 d) (later : Nat) (le : d ≤ later) :
    check_29dd184984ab_22 later := reached_later h le
example : ¬ check_29dd184984ab_22 20160430 ∧ check_29dd184984ab_22 20160501 := by
  unfold check_29dd184984ab_22 reached
  decide

end LocalLaw.Supplement
