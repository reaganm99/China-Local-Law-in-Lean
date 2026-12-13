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

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第六十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72594047bd5b_65 (published day : Nat) := reached published day
theorem rule_72594047bd5b_65 (published d later : Nat) (h : check_72594047bd5b_65 published d) (le : d ≤ later) :
    check_72594047bd5b_65 published later := reached_later h le
example : ¬ check_72594047bd5b_65 20240229 20240228 := by
  unfold check_72594047bd5b_65 reached
  decide
example : check_72594047bd5b_65 20240229 20240229 ∧ check_72594047bd5b_65 20240229 20240301 := by
  unfold check_72594047bd5b_65 reached
  decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第五十三条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b618fdf92f3_53 := reached 20250601
theorem rule_6b618fdf92f3_53 (d : Nat) (h : check_6b618fdf92f3_53 d) (later : Nat) (le : d ≤ later) :
    check_6b618fdf92f3_53 later := reached_later h le
example : ¬ check_6b618fdf92f3_53 20250531 ∧ check_6b618fdf92f3_53 20250601 := by
  unfold check_6b618fdf92f3_53 reached
  decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第七十条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76429ab315e3_70 := reached 20170301
theorem rule_76429ab315e3_70 (d : Nat) (h : check_76429ab315e3_70 d) (later : Nat) (le : d ≤ later) :
    check_76429ab315e3_70 later := reached_later h le
example : ¬ check_76429ab315e3_70 20170228 ∧ check_76429ab315e3_70 20170301 := by
  unfold check_76429ab315e3_70 reached
  decide

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第五十一条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_958467b713fd_51 := reached 20240501
theorem rule_958467b713fd_51 (d : Nat) (h : check_958467b713fd_51 d) (later : Nat) (le : d ≤ later) :
    check_958467b713fd_51 later := reached_later h le
example : ¬ check_958467b713fd_51 20240430 ∧ check_958467b713fd_51 20240501 := by
  unfold check_958467b713fd_51 reached
  decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四十七条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f64256987074_47 := reached 20230501
theorem rule_f64256987074_47 (d : Nat) (h : check_f64256987074_47 d) (later : Nat) (le : d ≤ later) :
    check_f64256987074_47 later := reached_later h le
example : ¬ check_f64256987074_47 20230430 ∧ check_f64256987074_47 20230501 := by
  unfold check_f64256987074_47 reached
  decide

end LocalLaw.Supplement
