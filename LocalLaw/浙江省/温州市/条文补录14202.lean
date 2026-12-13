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

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第四十七条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fe79acee7f5_47 := reached 20220101
theorem rule_9fe79acee7f5_47 (d : Nat) (h : check_9fe79acee7f5_47 d) (later : Nat) (le : d ≤ later) :
    check_9fe79acee7f5_47 later := reached_later h le
example : ¬ check_9fe79acee7f5_47 20211231 ∧ check_9fe79acee7f5_47 20220101 := by
  unfold check_9fe79acee7f5_47 reached
  decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第五十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2036c93dbaf_56 (published day : Nat) := reached published day
theorem rule_e2036c93dbaf_56 (published d later : Nat) (h : check_e2036c93dbaf_56 published d) (le : d ≤ later) :
    check_e2036c93dbaf_56 published later := reached_later h le
example : ¬ check_e2036c93dbaf_56 20240229 20240228 := by
  unfold check_e2036c93dbaf_56 reached
  decide
example : check_e2036c93dbaf_56 20240229 20240229 ∧ check_e2036c93dbaf_56 20240229 20240301 := by
  unfold check_e2036c93dbaf_56 reached
  decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第五十三条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82ed56df4de1_53 := reached 20160301
theorem rule_82ed56df4de1_53 (d : Nat) (h : check_82ed56df4de1_53 d) (later : Nat) (le : d ≤ later) :
    check_82ed56df4de1_53 later := reached_later h le
example : ¬ check_82ed56df4de1_53 20160229 ∧ check_82ed56df4de1_53 20160301 := by
  unfold check_82ed56df4de1_53 reached
  decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第四十五条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc034aa30139_45 := reached 20221001
theorem rule_dc034aa30139_45 (d : Nat) (h : check_dc034aa30139_45 d) (later : Nat) (le : d ≤ later) :
    check_dc034aa30139_45 later := reached_later h le
example : ¬ check_dc034aa30139_45 20220930 ∧ check_dc034aa30139_45 20221001 := by
  unfold check_dc034aa30139_45 reached
  decide

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第三十四条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32d176ff7408_34 := reached 20190101
theorem rule_32d176ff7408_34 (d : Nat) (h : check_32d176ff7408_34 d) (later : Nat) (le : d ≤ later) :
    check_32d176ff7408_34 later := reached_later h le
example : ¬ check_32d176ff7408_34 20181231 ∧ check_32d176ff7408_34 20190101 := by
  unfold check_32d176ff7408_34 reached
  decide

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第二十四条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_081b90d7483a_24 := reached 20200301
theorem rule_081b90d7483a_24 (d : Nat) (h : check_081b90d7483a_24 d) (later : Nat) (le : d ≤ later) :
    check_081b90d7483a_24 later := reached_later h le
example : ¬ check_081b90d7483a_24 20200229 ∧ check_081b90d7483a_24 20200301 := by
  unfold check_081b90d7483a_24 reached
  decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第七十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a02c5e47175c_72 := reached 20230501
theorem rule_a02c5e47175c_72 (d : Nat) (h : check_a02c5e47175c_72 d) (later : Nat) (le : d ≤ later) :
    check_a02c5e47175c_72 later := reached_later h le
example : ¬ check_a02c5e47175c_72 20230430 ∧ check_a02c5e47175c_72 20230501 := by
  unfold check_a02c5e47175c_72 reached
  decide

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第二十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab14418ded0d_20 := reached 20230101
theorem rule_ab14418ded0d_20 (d : Nat) (h : check_ab14418ded0d_20 d) (later : Nat) (le : d ≤ later) :
    check_ab14418ded0d_20 later := reached_later h le
example : ¬ check_ab14418ded0d_20 20221231 ∧ check_ab14418ded0d_20 20230101 := by
  unfold check_ab14418ded0d_20 reached
  decide

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第十六条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3539a86ca16b_16 := reached 20201001
theorem rule_3539a86ca16b_16 (d : Nat) (h : check_3539a86ca16b_16 d) (later : Nat) (le : d ≤ later) :
    check_3539a86ca16b_16 later := reached_later h le
example : ¬ check_3539a86ca16b_16 20200930 ∧ check_3539a86ca16b_16 20201001 := by
  unfold check_3539a86ca16b_16 reached
  decide

end LocalLaw.Supplement
