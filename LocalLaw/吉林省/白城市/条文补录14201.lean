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

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第四十条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4759872cec30_40 := reached 20200501
theorem rule_4759872cec30_40 (d : Nat) (h : check_4759872cec30_40 d) (later : Nat) (le : d ≤ later) :
    check_4759872cec30_40 later := reached_later h le
example : ¬ check_4759872cec30_40 20200430 ∧ check_4759872cec30_40 20200501 := by
  unfold check_4759872cec30_40 reached
  decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第三十二条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a0afbdea6a5_32 := reached 20241101
theorem rule_0a0afbdea6a5_32 (d : Nat) (h : check_0a0afbdea6a5_32 d) (later : Nat) (le : d ≤ later) :
    check_0a0afbdea6a5_32 later := reached_later h le
example : ¬ check_0a0afbdea6a5_32 20241031 ∧ check_0a0afbdea6a5_32 20241101 := by
  unfold check_0a0afbdea6a5_32 reached
  decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e6f0c4a01d3_43 (published day : Nat) := reached published day
theorem rule_6e6f0c4a01d3_43 (published d later : Nat) (h : check_6e6f0c4a01d3_43 published d) (le : d ≤ later) :
    check_6e6f0c4a01d3_43 published later := reached_later h le
example : ¬ check_6e6f0c4a01d3_43 20240229 20240228 := by
  unfold check_6e6f0c4a01d3_43 reached
  decide
example : check_6e6f0c4a01d3_43 20240229 20240229 ∧ check_6e6f0c4a01d3_43 20240229 20240301 := by
  unfold check_6e6f0c4a01d3_43 reached
  decide

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54c40e0d3ebe_46 (published day : Nat) := reached published day
theorem rule_54c40e0d3ebe_46 (published d later : Nat) (h : check_54c40e0d3ebe_46 published d) (le : d ≤ later) :
    check_54c40e0d3ebe_46 published later := reached_later h le
example : ¬ check_54c40e0d3ebe_46 20240229 20240228 := by
  unfold check_54c40e0d3ebe_46 reached
  decide
example : check_54c40e0d3ebe_46 20240229 20240229 ∧ check_54c40e0d3ebe_46 20240229 20240301 := by
  unfold check_54c40e0d3ebe_46 reached
  decide

end LocalLaw.Supplement
