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

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第四十条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c728bf1fa98c_40 := reached 20181001
theorem rule_c728bf1fa98c_40 (d : Nat) (h : check_c728bf1fa98c_40 d) (later : Nat) (le : d ≤ later) :
    check_c728bf1fa98c_40 later := reached_later h le
example : ¬ check_c728bf1fa98c_40 20180930 ∧ check_c728bf1fa98c_40 20181001 := by
  unfold check_c728bf1fa98c_40 reached
  decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第七十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_098a6b3f1848_72 (published day : Nat) := reached published day
theorem rule_098a6b3f1848_72 (published d later : Nat) (h : check_098a6b3f1848_72 published d) (le : d ≤ later) :
    check_098a6b3f1848_72 published later := reached_later h le
example : ¬ check_098a6b3f1848_72 20240229 20240228 := by
  unfold check_098a6b3f1848_72 reached
  decide
example : check_098a6b3f1848_72 20240229 20240229 ∧ check_098a6b3f1848_72 20240229 20240301 := by
  unfold check_098a6b3f1848_72 reached
  decide

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第三十二条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ad5a704dfeb_32 := reached 20201201
theorem rule_1ad5a704dfeb_32 (d : Nat) (h : check_1ad5a704dfeb_32 d) (later : Nat) (le : d ≤ later) :
    check_1ad5a704dfeb_32 later := reached_later h le
example : ¬ check_1ad5a704dfeb_32 20201130 ∧ check_1ad5a704dfeb_32 20201201 := by
  unfold check_1ad5a704dfeb_32 reached
  decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第三十七条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44748d93c05a_37 := reached 20191001
theorem rule_44748d93c05a_37 (d : Nat) (h : check_44748d93c05a_37 d) (later : Nat) (le : d ≤ later) :
    check_44748d93c05a_37 later := reached_later h le
example : ¬ check_44748d93c05a_37 20190930 ∧ check_44748d93c05a_37 20191001 := by
  unfold check_44748d93c05a_37 reached
  decide

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第三十三条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51ba0741494a_33 := reached 20201001
theorem rule_51ba0741494a_33 (d : Nat) (h : check_51ba0741494a_33 d) (later : Nat) (le : d ≤ later) :
    check_51ba0741494a_33 later := reached_later h le
example : ¬ check_51ba0741494a_33 20200930 ∧ check_51ba0741494a_33 20201001 := by
  unfold check_51ba0741494a_33 reached
  decide

end LocalLaw.Supplement
