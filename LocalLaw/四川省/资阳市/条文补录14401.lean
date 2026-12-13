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

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第四十三条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5a06f06bd49_43 := reached 20200601
theorem rule_c5a06f06bd49_43 (d : Nat) (h : check_c5a06f06bd49_43 d) (later : Nat) (le : d ≤ later) :
    check_c5a06f06bd49_43 later := reached_later h le
example : ¬ check_c5a06f06bd49_43 20200531 ∧ check_c5a06f06bd49_43 20200601 := by
  unfold check_c5a06f06bd49_43 reached
  decide

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第三十四条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8467c397cbfe_34 := reached 20210201
theorem rule_8467c397cbfe_34 (d : Nat) (h : check_8467c397cbfe_34 d) (later : Nat) (le : d ≤ later) :
    check_8467c397cbfe_34 later := reached_later h le
example : ¬ check_8467c397cbfe_34 20210131 ∧ check_8467c397cbfe_34 20210201 := by
  unfold check_8467c397cbfe_34 reached
  decide

end LocalLaw.Supplement
