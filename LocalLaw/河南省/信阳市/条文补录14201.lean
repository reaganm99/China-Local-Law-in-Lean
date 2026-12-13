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

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第三十八条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37343e54f7f2_38 := reached 20230901
theorem rule_37343e54f7f2_38 (d : Nat) (h : check_37343e54f7f2_38 d) (later : Nat) (le : d ≤ later) :
    check_37343e54f7f2_38 later := reached_later h le
example : ¬ check_37343e54f7f2_38 20230831 ∧ check_37343e54f7f2_38 20230901 := by
  unfold check_37343e54f7f2_38 reached
  decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第五十条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e96b4b3ef705_50 := reached 20180101
theorem rule_e96b4b3ef705_50 (d : Nat) (h : check_e96b4b3ef705_50 d) (later : Nat) (le : d ≤ later) :
    check_e96b4b3ef705_50 later := reached_later h le
example : ¬ check_e96b4b3ef705_50 20171231 ∧ check_e96b4b3ef705_50 20180101 := by
  unfold check_e96b4b3ef705_50 reached
  decide

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第三十九条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75bcef496782_39 := reached 20201101
theorem rule_75bcef496782_39 (d : Nat) (h : check_75bcef496782_39 d) (later : Nat) (le : d ≤ later) :
    check_75bcef496782_39 later := reached_later h le
example : ¬ check_75bcef496782_39 20201031 ∧ check_75bcef496782_39 20201101 := by
  unfold check_75bcef496782_39 reached
  decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第三十九条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d080b10cadfd_39 := reached 20171001
theorem rule_d080b10cadfd_39 (d : Nat) (h : check_d080b10cadfd_39 d) (later : Nat) (le : d ≤ later) :
    check_d080b10cadfd_39 later := reached_later h le
example : ¬ check_d080b10cadfd_39 20170930 ∧ check_d080b10cadfd_39 20171001 := by
  unfold check_d080b10cadfd_39 reached
  decide

end LocalLaw.Supplement
