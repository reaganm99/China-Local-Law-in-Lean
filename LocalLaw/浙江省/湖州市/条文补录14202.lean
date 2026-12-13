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

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a654801c6bd_58 (published day : Nat) := reached published day
theorem rule_1a654801c6bd_58 (published d later : Nat) (h : check_1a654801c6bd_58 published d) (le : d ≤ later) :
    check_1a654801c6bd_58 published later := reached_later h le
example : ¬ check_1a654801c6bd_58 20240229 20240228 := by
  unfold check_1a654801c6bd_58 reached
  decide
example : check_1a654801c6bd_58 20240229 20240229 ∧ check_1a654801c6bd_58 20240229 20240301 := by
  unfold check_1a654801c6bd_58 reached
  decide

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第二十八条（节选）　本规定自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7dcdbfa21c99_28 := reached 20250701
theorem rule_7dcdbfa21c99_28 (d : Nat) (h : check_7dcdbfa21c99_28 d) (later : Nat) (le : d ≤ later) :
    check_7dcdbfa21c99_28 later := reached_later h le
example : ¬ check_7dcdbfa21c99_28 20250630 ∧ check_7dcdbfa21c99_28 20250701 := by
  unfold check_7dcdbfa21c99_28 reached
  decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_772446791586_40 (published day : Nat) := reached published day
theorem rule_772446791586_40 (published d later : Nat) (h : check_772446791586_40 published d) (le : d ≤ later) :
    check_772446791586_40 published later := reached_later h le
example : ¬ check_772446791586_40 20240229 20240228 := by
  unfold check_772446791586_40 reached
  decide
example : check_772446791586_40 20240229 20240229 ∧ check_772446791586_40 20240229 20240301 := by
  unfold check_772446791586_40 reached
  decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第三十九条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e82a6e792077_39 := reached 20181001
theorem rule_e82a6e792077_39 (d : Nat) (h : check_e82a6e792077_39 d) (later : Nat) (le : d ≤ later) :
    check_e82a6e792077_39 later := reached_later h le
example : ¬ check_e82a6e792077_39 20180930 ∧ check_e82a6e792077_39 20181001 := by
  unfold check_e82a6e792077_39 reached
  decide

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第三十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c360b4b296aa_32 := reached 20230501
theorem rule_c360b4b296aa_32 (d : Nat) (h : check_c360b4b296aa_32 d) (later : Nat) (le : d ≤ later) :
    check_c360b4b296aa_32 later := reached_later h le
example : ¬ check_c360b4b296aa_32 20230430 ∧ check_c360b4b296aa_32 20230501 := by
  unfold check_c360b4b296aa_32 reached
  decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第五十四条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b20664d0edc_54 := reached 20210501
theorem rule_4b20664d0edc_54 (d : Nat) (h : check_4b20664d0edc_54 d) (later : Nat) (le : d ≤ later) :
    check_4b20664d0edc_54 later := reached_later h le
example : ¬ check_4b20664d0edc_54 20210430 ∧ check_4b20664d0edc_54 20210501 := by
  unfold check_4b20664d0edc_54 reached
  decide

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第七十八条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e345b48dcf6_78 := reached 20240501
theorem rule_8e345b48dcf6_78 (d : Nat) (h : check_8e345b48dcf6_78 d) (later : Nat) (le : d ≤ later) :
    check_8e345b48dcf6_78 later := reached_later h le
example : ¬ check_8e345b48dcf6_78 20240430 ∧ check_8e345b48dcf6_78 20240501 := by
  unfold check_8e345b48dcf6_78 reached
  decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第三十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f53673ae11d6_32 (published day : Nat) := reached published day
theorem rule_f53673ae11d6_32 (published d later : Nat) (h : check_f53673ae11d6_32 published d) (le : d ≤ later) :
    check_f53673ae11d6_32 published later := reached_later h le
example : ¬ check_f53673ae11d6_32 20240229 20240228 := by
  unfold check_f53673ae11d6_32 reached
  decide
example : check_f53673ae11d6_32 20240229 20240229 ∧ check_f53673ae11d6_32 20240229 20240301 := by
  unfold check_f53673ae11d6_32 reached
  decide

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第四十三条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52f1fd04151d_43 := reached 20251201
theorem rule_52f1fd04151d_43 (d : Nat) (h : check_52f1fd04151d_43 d) (later : Nat) (le : d ≤ later) :
    check_52f1fd04151d_43 later := reached_later h le
example : ¬ check_52f1fd04151d_43 20251130 ∧ check_52f1fd04151d_43 20251201 := by
  unfold check_52f1fd04151d_43 reached
  decide

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第四十七条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc287a6484ac_47 := reached 20190501
theorem rule_bc287a6484ac_47 (d : Nat) (h : check_bc287a6484ac_47 d) (later : Nat) (le : d ≤ later) :
    check_bc287a6484ac_47 later := reached_later h le
example : ¬ check_bc287a6484ac_47 20190430 ∧ check_bc287a6484ac_47 20190501 := by
  unfold check_bc287a6484ac_47 reached
  decide

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第四十四条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eaa655a05615_44 := reached 20210701
theorem rule_eaa655a05615_44 (d : Nat) (h : check_eaa655a05615_44 d) (later : Nat) (le : d ≤ later) :
    check_eaa655a05615_44 later := reached_later h le
example : ¬ check_eaa655a05615_44 20210630 ∧ check_eaa655a05615_44 20210701 := by
  unfold check_eaa655a05615_44 reached
  decide

end LocalLaw.Supplement
