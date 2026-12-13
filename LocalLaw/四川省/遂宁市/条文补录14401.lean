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

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第三十三条（节选）　本条例自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e89975e9bbcb_33 := reached 20230201
theorem rule_e89975e9bbcb_33 (d : Nat) (h : check_e89975e9bbcb_33 d) (later : Nat) (le : d ≤ later) :
    check_e89975e9bbcb_33 later := reached_later h le
example : ¬ check_e89975e9bbcb_33 20230131 ∧ check_e89975e9bbcb_33 20230201 := by
  unfold check_e89975e9bbcb_33 reached
  decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第七十七条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a4e2b8569ae_77 := reached 20180701
theorem rule_7a4e2b8569ae_77 (d : Nat) (h : check_7a4e2b8569ae_77 d) (later : Nat) (le : d ≤ later) :
    check_7a4e2b8569ae_77 later := reached_later h le
example : ¬ check_7a4e2b8569ae_77 20180630 ∧ check_7a4e2b8569ae_77 20180701 := by
  unfold check_7a4e2b8569ae_77 reached
  decide

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第三十九条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5414b83900be_39 := reached 20201101
theorem rule_5414b83900be_39 (d : Nat) (h : check_5414b83900be_39 d) (later : Nat) (le : d ≤ later) :
    check_5414b83900be_39 later := reached_later h le
example : ¬ check_5414b83900be_39 20201031 ∧ check_5414b83900be_39 20201101 := by
  unfold check_5414b83900be_39 reached
  decide

end LocalLaw.Supplement
