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

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二十七条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10e42e71b973_27 := reached 20180601
theorem rule_10e42e71b973_27 (d : Nat) (h : check_10e42e71b973_27 d) (later : Nat) (le : d ≤ later) :
    check_10e42e71b973_27 later := reached_later h le
example : ¬ check_10e42e71b973_27 20180531 ∧ check_10e42e71b973_27 20180601 := by
  unfold check_10e42e71b973_27 reached
  decide

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十九条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25a9e8f2d5c8_39 := reached 20211201
theorem rule_25a9e8f2d5c8_39 (d : Nat) (h : check_25a9e8f2d5c8_39 d) (later : Nat) (le : d ≤ later) :
    check_25a9e8f2d5c8_39 later := reached_later h le
example : ¬ check_25a9e8f2d5c8_39 20211130 ∧ check_25a9e8f2d5c8_39 20211201 := by
  unfold check_25a9e8f2d5c8_39 reached
  decide

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第三十二条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73beec086c2f_32 := reached 20190101
theorem rule_73beec086c2f_32 (d : Nat) (h : check_73beec086c2f_32 d) (later : Nat) (le : d ≤ later) :
    check_73beec086c2f_32 later := reached_later h le
example : ¬ check_73beec086c2f_32 20181231 ∧ check_73beec086c2f_32 20190101 := by
  unfold check_73beec086c2f_32 reached
  decide

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第四十四条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_045539edf29e_44 := reached 20200301
theorem rule_045539edf29e_44 (d : Nat) (h : check_045539edf29e_44 d) (later : Nat) (le : d ≤ later) :
    check_045539edf29e_44 later := reached_later h le
example : ¬ check_045539edf29e_44 20200229 ∧ check_045539edf29e_44 20200301 := by
  unfold check_045539edf29e_44 reached
  decide

end LocalLaw.Supplement
