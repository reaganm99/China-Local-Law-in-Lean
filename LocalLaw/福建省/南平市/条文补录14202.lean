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

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第七十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_650a97aa7304_70 (published day : Nat) := reached published day
theorem rule_650a97aa7304_70 (published d later : Nat) (h : check_650a97aa7304_70 published d) (le : d ≤ later) :
    check_650a97aa7304_70 published later := reached_later h le
example : ¬ check_650a97aa7304_70 20240229 20240228 := by
  unfold check_650a97aa7304_70 reached
  decide
example : check_650a97aa7304_70 20240229 20240229 ∧ check_650a97aa7304_70 20240229 20240301 := by
  unfold check_650a97aa7304_70 reached
  decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第二十一条（节选）　本办法自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb5617368fec_21 := reached 20190601
theorem rule_fb5617368fec_21 (d : Nat) (h : check_fb5617368fec_21 d) (later : Nat) (le : d ≤ later) :
    check_fb5617368fec_21 later := reached_later h le
example : ¬ check_fb5617368fec_21 20190531 ∧ check_fb5617368fec_21 20190601 := by
  unfold check_fb5617368fec_21 reached
  decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第四十二条（节选）　本办法自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d5594b6f57e_42 := reached 20171101
theorem rule_0d5594b6f57e_42 (d : Nat) (h : check_0d5594b6f57e_42 d) (later : Nat) (le : d ≤ later) :
    check_0d5594b6f57e_42 later := reached_later h le
example : ¬ check_0d5594b6f57e_42 20171031 ∧ check_0d5594b6f57e_42 20171101 := by
  unfold check_0d5594b6f57e_42 reached
  decide

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第三十五条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d39b0398f916_35 := reached 20190301
theorem rule_d39b0398f916_35 (d : Nat) (h : check_d39b0398f916_35 d) (later : Nat) (le : d ≤ later) :
    check_d39b0398f916_35 later := reached_later h le
example : ¬ check_d39b0398f916_35 20190228 ∧ check_d39b0398f916_35 20190301 := by
  unfold check_d39b0398f916_35 reached
  decide

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第三十五条（节选）　本办法自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a11bec652210_35 := reached 20181201
theorem rule_a11bec652210_35 (d : Nat) (h : check_a11bec652210_35 d) (later : Nat) (le : d ≤ later) :
    check_a11bec652210_35 later := reached_later h le
example : ¬ check_a11bec652210_35 20181130 ∧ check_a11bec652210_35 20181201 := by
  unfold check_a11bec652210_35 reached
  decide

end LocalLaw.Supplement
