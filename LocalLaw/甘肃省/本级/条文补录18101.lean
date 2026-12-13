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

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第六十二条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c41837ddbaee_62 (published day : Nat) := reached published day
theorem rule_c41837ddbaee_62 (published d later : Nat) (h : check_c41837ddbaee_62 published d) (le : d ≤ later) :
    check_c41837ddbaee_62 published later := reached_later h le
example : ¬ check_c41837ddbaee_62 20240229 20240228 := by
  unfold check_c41837ddbaee_62 reached
  decide
example : check_c41837ddbaee_62 20240229 20240229 ∧ check_c41837ddbaee_62 20240229 20240301 := by
  unfold check_c41837ddbaee_62 reached
  decide

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第三十七条（节选）　本办法自一九九九年十月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27584b7c4922_37 := reached 19991001
theorem rule_27584b7c4922_37 (d : Nat) (h : check_27584b7c4922_37 d) (later : Nat) (le : d ≤ later) :
    check_27584b7c4922_37 later := reached_later h le
example : ¬ check_27584b7c4922_37 19990930 ∧ check_27584b7c4922_37 19991001 := by
  unfold check_27584b7c4922_37 reached
  decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第三十四条（节选）　本条例自2018年9月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_633c78c6f876_34 := reached 20180901
theorem rule_633c78c6f876_34 (d : Nat) (h : check_633c78c6f876_34 d) (later : Nat) (le : d ≤ later) :
    check_633c78c6f876_34 later := reached_later h le
example : ¬ check_633c78c6f876_34 20180831 ∧ check_633c78c6f876_34 20180901 := by
  unfold check_633c78c6f876_34 reached
  decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第二十七条（节选）　本条例自2022年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1aced5cf45ae_27 := reached 20220101
theorem rule_1aced5cf45ae_27 (d : Nat) (h : check_1aced5cf45ae_27 d) (later : Nat) (le : d ≤ later) :
    check_1aced5cf45ae_27 later := reached_later h le
example : ¬ check_1aced5cf45ae_27 20211231 ∧ check_1aced5cf45ae_27 20220101 := by
  unfold check_1aced5cf45ae_27 reached
  decide

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第十二条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ef96a9ef18e_12 (adopted day : Nat) := reached adopted day
theorem rule_0ef96a9ef18e_12 (adopted d later : Nat) (h : check_0ef96a9ef18e_12 adopted d) (le : d ≤ later) :
    check_0ef96a9ef18e_12 adopted later := reached_later h le
example : ¬ check_0ef96a9ef18e_12 20240229 20240228 := by
  unfold check_0ef96a9ef18e_12 reached
  decide
example : check_0ef96a9ef18e_12 20240229 20240229 ∧ check_0ef96a9ef18e_12 20240229 20240301 := by
  unfold check_0ef96a9ef18e_12 reached
  decide

end LocalLaw.Supplement
