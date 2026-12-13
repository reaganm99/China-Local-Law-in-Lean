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

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第四十五条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50d1ce11ad48_45 := reached 20120301
theorem rule_50d1ce11ad48_45 (d : Nat) (h : check_50d1ce11ad48_45 d) (later : Nat) (le : d ≤ later) :
    check_50d1ce11ad48_45 later := reached_later h le
example : ¬ check_50d1ce11ad48_45 20120229 ∧ check_50d1ce11ad48_45 20120301 := by
  unfold check_50d1ce11ad48_45 reached
  decide

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文节选
第十八条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e866cfd8a3b3_18 (published day : Nat) := reached published day
theorem rule_e866cfd8a3b3_18 (published d later : Nat) (h : check_e866cfd8a3b3_18 published d) (le : d ≤ later) :
    check_e866cfd8a3b3_18 published later := reached_later h le
example : ¬ check_e866cfd8a3b3_18 20240229 20240228 := by
  unfold check_e866cfd8a3b3_18 reached
  decide
example : check_e866cfd8a3b3_18 20240229 20240229 ∧ check_e866cfd8a3b3_18 20240229 20240301 := by
  unfold check_e866cfd8a3b3_18 reached
  decide

end LocalLaw.Supplement
