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

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第二十四条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa39033faa96_24 := reached 20230101
theorem rule_aa39033faa96_24 (d : Nat) (h : check_aa39033faa96_24 d) (later : Nat) (le : d ≤ later) :
    check_aa39033faa96_24 later := reached_later h le
example : ¬ check_aa39033faa96_24 20221231 ∧ check_aa39033faa96_24 20230101 := by
  unfold check_aa39033faa96_24 reached
  decide

/- 《黔西南布依族苗族自治州人民防空工程维护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d
原文节选
第十八条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a36a4677ed9_18 := reached 20240101
theorem rule_0a36a4677ed9_18 (d : Nat) (h : check_0a36a4677ed9_18 d) (later : Nat) (le : d ≤ later) :
    check_0a36a4677ed9_18 later := reached_later h le
example : ¬ check_0a36a4677ed9_18 20231231 ∧ check_0a36a4677ed9_18 20240101 := by
  unfold check_0a36a4677ed9_18 reached
  decide

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第二十五条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4e25d1c64d6_25 := reached 20250101
theorem rule_f4e25d1c64d6_25 (d : Nat) (h : check_f4e25d1c64d6_25 d) (later : Nat) (le : d ≤ later) :
    check_f4e25d1c64d6_25 later := reached_later h le
example : ¬ check_f4e25d1c64d6_25 20241231 ∧ check_f4e25d1c64d6_25 20250101 := by
  unfold check_f4e25d1c64d6_25 reached
  decide

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第二十六条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ef9ae6f3ce0_26 := reached 20171201
theorem rule_6ef9ae6f3ce0_26 (d : Nat) (h : check_6ef9ae6f3ce0_26 d) (later : Nat) (le : d ≤ later) :
    check_6ef9ae6f3ce0_26 later := reached_later h le
example : ¬ check_6ef9ae6f3ce0_26 20171130 ∧ check_6ef9ae6f3ce0_26 20171201 := by
  unfold check_6ef9ae6f3ce0_26 reached
  decide

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第五十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_236d998a8ac7_57 (published day : Nat) := reached published day
theorem rule_236d998a8ac7_57 (published d later : Nat) (h : check_236d998a8ac7_57 published d) (le : d ≤ later) :
    check_236d998a8ac7_57 published later := reached_later h le
example : ¬ check_236d998a8ac7_57 20240229 20240228 := by
  unfold check_236d998a8ac7_57 reached
  decide
example : check_236d998a8ac7_57 20240229 20240229 ∧ check_236d998a8ac7_57 20240229 20240301 := by
  unfold check_236d998a8ac7_57 reached
  decide

end LocalLaw.Supplement
