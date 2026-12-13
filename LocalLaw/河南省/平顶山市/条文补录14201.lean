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

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第四十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc9e81568cf3_45 := reached 20180101
theorem rule_fc9e81568cf3_45 (d : Nat) (h : check_fc9e81568cf3_45 d) (later : Nat) (le : d ≤ later) :
    check_fc9e81568cf3_45 later := reached_later h le
example : ¬ check_fc9e81568cf3_45 20171231 ∧ check_fc9e81568cf3_45 20180101 := by
  unfold check_fc9e81568cf3_45 reached
  decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第三十条（节选）　本条例自2026年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93cc26c20709_30 := reached 20260101
theorem rule_93cc26c20709_30 (d : Nat) (h : check_93cc26c20709_30 d) (later : Nat) (le : d ≤ later) :
    check_93cc26c20709_30 later := reached_later h le
example : ¬ check_93cc26c20709_30 20251231 ∧ check_93cc26c20709_30 20260101 := by
  unfold check_93cc26c20709_30 reached
  decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第五十七条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f98936faa82b_57 := reached 20200101
theorem rule_f98936faa82b_57 (d : Nat) (h : check_f98936faa82b_57 d) (later : Nat) (le : d ≤ later) :
    check_f98936faa82b_57 later := reached_later h le
example : ¬ check_f98936faa82b_57 20191231 ∧ check_f98936faa82b_57 20200101 := by
  unfold check_f98936faa82b_57 reached
  decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第四十七条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64d87ce544c6_47 := reached 20190101
theorem rule_64d87ce544c6_47 (d : Nat) (h : check_64d87ce544c6_47 d) (later : Nat) (le : d ≤ later) :
    check_64d87ce544c6_47 later := reached_later h le
example : ¬ check_64d87ce544c6_47 20181231 ∧ check_64d87ce544c6_47 20190101 := by
  unfold check_64d87ce544c6_47 reached
  decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第二十六条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a44181cdb2bd_26 := reached 20200301
theorem rule_a44181cdb2bd_26 (d : Nat) (h : check_a44181cdb2bd_26 d) (later : Nat) (le : d ≤ later) :
    check_a44181cdb2bd_26 later := reached_later h le
example : ¬ check_a44181cdb2bd_26 20200229 ∧ check_a44181cdb2bd_26 20200301 := by
  unfold check_a44181cdb2bd_26 reached
  decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第四十四条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64c74ade5b74_44 := reached 20210301
theorem rule_64c74ade5b74_44 (d : Nat) (h : check_64c74ade5b74_44 d) (later : Nat) (le : d ≤ later) :
    check_64c74ade5b74_44 later := reached_later h le
example : ¬ check_64c74ade5b74_44 20210228 ∧ check_64c74ade5b74_44 20210301 := by
  unfold check_64c74ade5b74_44 reached
  decide

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第三十四条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e66fd5f03f7b_34 := reached 20211101
theorem rule_e66fd5f03f7b_34 (d : Nat) (h : check_e66fd5f03f7b_34 d) (later : Nat) (le : d ≤ later) :
    check_e66fd5f03f7b_34 later := reached_later h le
example : ¬ check_e66fd5f03f7b_34 20211031 ∧ check_e66fd5f03f7b_34 20211101 := by
  unfold check_e66fd5f03f7b_34 reached
  decide

end LocalLaw.Supplement
