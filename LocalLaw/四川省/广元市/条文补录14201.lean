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

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第六十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6c931c2d55c_61 (published day : Nat) := reached published day
theorem rule_b6c931c2d55c_61 (published d later : Nat) (h : check_b6c931c2d55c_61 published d) (le : d ≤ later) :
    check_b6c931c2d55c_61 published later := reached_later h le
example : ¬ check_b6c931c2d55c_61 20240229 20240228 := by
  unfold check_b6c931c2d55c_61 reached
  decide
example : check_b6c931c2d55c_61 20240229 20240229 ∧ check_b6c931c2d55c_61 20240229 20240301 := by
  unfold check_b6c931c2d55c_61 reached
  decide

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第五十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76ff025e8a28_57 := reached 20200301
theorem rule_76ff025e8a28_57 (d : Nat) (h : check_76ff025e8a28_57 d) (later : Nat) (le : d ≤ later) :
    check_76ff025e8a28_57 later := reached_later h le
example : ¬ check_76ff025e8a28_57 20200229 ∧ check_76ff025e8a28_57 20200301 := by
  unfold check_76ff025e8a28_57 reached
  decide

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第四十五条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c227f46cd81_45 := reached 20190601
theorem rule_8c227f46cd81_45 (d : Nat) (h : check_8c227f46cd81_45 d) (later : Nat) (le : d ≤ later) :
    check_8c227f46cd81_45 later := reached_later h le
example : ¬ check_8c227f46cd81_45 20190531 ∧ check_8c227f46cd81_45 20190601 := by
  unfold check_8c227f46cd81_45 reached
  decide

end LocalLaw.Supplement
