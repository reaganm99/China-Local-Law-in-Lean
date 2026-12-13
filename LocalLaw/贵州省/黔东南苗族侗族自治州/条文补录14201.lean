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

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十九条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a1b3fc336a1_59 := reached 20200301
theorem rule_5a1b3fc336a1_59 (d : Nat) (h : check_5a1b3fc336a1_59 d) (later : Nat) (le : d ≤ later) :
    check_5a1b3fc336a1_59 later := reached_later h le
example : ¬ check_5a1b3fc336a1_59 20200229 ∧ check_5a1b3fc336a1_59 20200301 := by
  unfold check_5a1b3fc336a1_59 reached
  decide

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十九条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b92b0c33d88_39 := reached 20211001
theorem rule_1b92b0c33d88_39 (d : Nat) (h : check_1b92b0c33d88_39 d) (later : Nat) (le : d ≤ later) :
    check_1b92b0c33d88_39 later := reached_later h le
example : ¬ check_1b92b0c33d88_39 20210930 ∧ check_1b92b0c33d88_39 20211001 := by
  unfold check_1b92b0c33d88_39 reached
  decide

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第三十三条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97375c274624_33 := reached 20190701
theorem rule_97375c274624_33 (d : Nat) (h : check_97375c274624_33 d) (later : Nat) (le : d ≤ later) :
    check_97375c274624_33 later := reached_later h le
example : ¬ check_97375c274624_33 20190630 ∧ check_97375c274624_33 20190701 := by
  unfold check_97375c274624_33 reached
  decide

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第三十五条（节选）　本条例自2026年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f70057ee054_35 := reached 20260201
theorem rule_7f70057ee054_35 (d : Nat) (h : check_7f70057ee054_35 d) (later : Nat) (le : d ≤ later) :
    check_7f70057ee054_35 later := reached_later h le
example : ¬ check_7f70057ee054_35 20260131 ∧ check_7f70057ee054_35 20260201 := by
  unfold check_7f70057ee054_35 reached
  decide

end LocalLaw.Supplement
