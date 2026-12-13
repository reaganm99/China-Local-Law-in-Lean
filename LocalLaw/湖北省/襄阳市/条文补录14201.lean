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

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第三十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afa446c5bbe6_37 := reached 20200301
theorem rule_afa446c5bbe6_37 (d : Nat) (h : check_afa446c5bbe6_37 d) (later : Nat) (le : d ≤ later) :
    check_afa446c5bbe6_37 later := reached_later h le
example : ¬ check_afa446c5bbe6_37 20200229 ∧ check_afa446c5bbe6_37 20200301 := by
  unfold check_afa446c5bbe6_37 reached
  decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第五十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fa823215d34_57 (published day : Nat) := reached published day
theorem rule_4fa823215d34_57 (published d later : Nat) (h : check_4fa823215d34_57 published d) (le : d ≤ later) :
    check_4fa823215d34_57 published later := reached_later h le
example : ¬ check_4fa823215d34_57 20240229 20240228 := by
  unfold check_4fa823215d34_57 reached
  decide
example : check_4fa823215d34_57 20240229 20240229 ∧ check_4fa823215d34_57 20240229 20240301 := by
  unfold check_4fa823215d34_57 reached
  decide

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第二十八条（节选）　本条例自2018年3月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b262f58a21a_28 := reached 20180320
theorem rule_3b262f58a21a_28 (d : Nat) (h : check_3b262f58a21a_28 d) (later : Nat) (le : d ≤ later) :
    check_3b262f58a21a_28 later := reached_later h le
example : ¬ check_3b262f58a21a_28 20180319 ∧ check_3b262f58a21a_28 20180320 := by
  unfold check_3b262f58a21a_28 reached
  decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第四十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c79171b821f6_43 := reached 20190101
theorem rule_c79171b821f6_43 (d : Nat) (h : check_c79171b821f6_43 d) (later : Nat) (le : d ≤ later) :
    check_c79171b821f6_43 later := reached_later h le
example : ¬ check_c79171b821f6_43 20181231 ∧ check_c79171b821f6_43 20190101 := by
  unfold check_c79171b821f6_43 reached
  decide

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第十九条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af7edc5a3775_19 := reached 20230301
theorem rule_af7edc5a3775_19 (d : Nat) (h : check_af7edc5a3775_19 d) (later : Nat) (le : d ≤ later) :
    check_af7edc5a3775_19 later := reached_later h le
example : ¬ check_af7edc5a3775_19 20230228 ∧ check_af7edc5a3775_19 20230301 := by
  unfold check_af7edc5a3775_19 reached
  decide

end LocalLaw.Supplement
