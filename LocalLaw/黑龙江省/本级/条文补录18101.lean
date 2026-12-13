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

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二十八条（节选）　本条例自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95416d903dba_28 (adopted day : Nat) := reached adopted day
theorem rule_95416d903dba_28 (adopted d later : Nat) (h : check_95416d903dba_28 adopted d) (le : d ≤ later) :
    check_95416d903dba_28 adopted later := reached_later h le
example : ¬ check_95416d903dba_28 20240229 20240228 := by
  unfold check_95416d903dba_28 reached
  decide
example : check_95416d903dba_28 20240229 20240229 ∧ check_95416d903dba_28 20240229 20240301 := by
  unfold check_95416d903dba_28 reached
  decide

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第十二条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dfa7aa0849b_12 (adopted day : Nat) := reached adopted day
theorem rule_1dfa7aa0849b_12 (adopted d later : Nat) (h : check_1dfa7aa0849b_12 adopted d) (le : d ≤ later) :
    check_1dfa7aa0849b_12 adopted later := reached_later h le
example : ¬ check_1dfa7aa0849b_12 20240229 20240228 := by
  unfold check_1dfa7aa0849b_12 reached
  decide
example : check_1dfa7aa0849b_12 20240229 20240229 ∧ check_1dfa7aa0849b_12 20240229 20240301 := by
  unfold check_1dfa7aa0849b_12 reached
  decide

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第二十五条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f951edc41cab_25 (published day : Nat) := reached published day
theorem rule_f951edc41cab_25 (published d later : Nat) (h : check_f951edc41cab_25 published d) (le : d ≤ later) :
    check_f951edc41cab_25 published later := reached_later h le
example : ¬ check_f951edc41cab_25 20240229 20240228 := by
  unfold check_f951edc41cab_25 reached
  decide
example : check_f951edc41cab_25 20240229 20240229 ∧ check_f951edc41cab_25 20240229 20240301 := by
  unfold check_f951edc41cab_25 reached
  decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第五十一条（节选）　本条例自二OO七年三月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad98c66443ab_51 := reached 20070301
theorem rule_ad98c66443ab_51 (d : Nat) (h : check_ad98c66443ab_51 d) (later : Nat) (le : d ≤ later) :
    check_ad98c66443ab_51 later := reached_later h le
example : ¬ check_ad98c66443ab_51 20070228 ∧ check_ad98c66443ab_51 20070301 := by
  unfold check_ad98c66443ab_51 reached
  decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第二十三条（节选）　本条例自二OO三年十月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89e90b813dbc_23 := reached 20031001
theorem rule_89e90b813dbc_23 (d : Nat) (h : check_89e90b813dbc_23 d) (later : Nat) (le : d ≤ later) :
    check_89e90b813dbc_23 later := reached_later h le
example : ¬ check_89e90b813dbc_23 20030930 ∧ check_89e90b813dbc_23 20031001 := by
  unfold check_89e90b813dbc_23 reached
  decide

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第二十六条（节选）　本条例自一九九六年三月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c060a090c18_26 := reached 19960301
theorem rule_8c060a090c18_26 (d : Nat) (h : check_8c060a090c18_26 d) (later : Nat) (le : d ≤ later) :
    check_8c060a090c18_26 later := reached_later h le
example : ¬ check_8c060a090c18_26 19960229 ∧ check_8c060a090c18_26 19960301 := by
  unfold check_8c060a090c18_26 reached
  decide

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第二十八条（节选）　本办法自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a7fc570db0b_28 (released day : Nat) := reached released day
theorem rule_4a7fc570db0b_28 (released d later : Nat) (h : check_4a7fc570db0b_28 released d) (le : d ≤ later) :
    check_4a7fc570db0b_28 released later := reached_later h le
example : ¬ check_4a7fc570db0b_28 20240229 20240228 := by
  unfold check_4a7fc570db0b_28 reached
  decide
example : check_4a7fc570db0b_28 20240229 20240229 ∧ check_4a7fc570db0b_28 20240229 20240301 := by
  unfold check_4a7fc570db0b_28 reached
  decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第四十条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba49bb382bdf_40 := reached 20090101
theorem rule_ba49bb382bdf_40 (d : Nat) (h : check_ba49bb382bdf_40 d) (later : Nat) (le : d ≤ later) :
    check_ba49bb382bdf_40 later := reached_later h le
example : ¬ check_ba49bb382bdf_40 20081231 ∧ check_ba49bb382bdf_40 20090101 := by
  unfold check_ba49bb382bdf_40 reached
  decide

end LocalLaw.Supplement
