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

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第二十六条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f631fac10cb9_26 := reached 20201101
theorem rule_f631fac10cb9_26 (d : Nat) (h : check_f631fac10cb9_26 d) (later : Nat) (le : d ≤ later) :
    check_f631fac10cb9_26 later := reached_later h le
example : ¬ check_f631fac10cb9_26 20201031 ∧ check_f631fac10cb9_26 20201101 := by
  unfold check_f631fac10cb9_26 reached
  decide

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95a4e6def065_15 (published day : Nat) := reached published day
theorem rule_95a4e6def065_15 (published d later : Nat) (h : check_95a4e6def065_15 published d) (le : d ≤ later) :
    check_95a4e6def065_15 published later := reached_later h le
example : ¬ check_95a4e6def065_15 20240229 20240228 := by
  unfold check_95a4e6def065_15 reached
  decide
example : check_95a4e6def065_15 20240229 20240229 ∧ check_95a4e6def065_15 20240229 20240301 := by
  unfold check_95a4e6def065_15 reached
  decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第四十九条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ef4a50c3a1c_49 := reached 20190301
theorem rule_3ef4a50c3a1c_49 (d : Nat) (h : check_3ef4a50c3a1c_49 d) (later : Nat) (le : d ≤ later) :
    check_3ef4a50c3a1c_49 later := reached_later h le
example : ¬ check_3ef4a50c3a1c_49 20190228 ∧ check_3ef4a50c3a1c_49 20190301 := by
  unfold check_3ef4a50c3a1c_49 reached
  decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第七十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_738e59bdae18_72 (published day : Nat) := reached published day
theorem rule_738e59bdae18_72 (published d later : Nat) (h : check_738e59bdae18_72 published d) (le : d ≤ later) :
    check_738e59bdae18_72 published later := reached_later h le
example : ¬ check_738e59bdae18_72 20240229 20240228 := by
  unfold check_738e59bdae18_72 reached
  decide
example : check_738e59bdae18_72 20240229 20240229 ∧ check_738e59bdae18_72 20240229 20240301 := by
  unfold check_738e59bdae18_72 reached
  decide

end LocalLaw.Supplement
