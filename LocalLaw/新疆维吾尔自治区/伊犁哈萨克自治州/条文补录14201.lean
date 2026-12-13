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

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第四十一条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d069bc92b48a_41 := reached 20200301
theorem rule_d069bc92b48a_41 (d : Nat) (h : check_d069bc92b48a_41 d) (later : Nat) (le : d ≤ later) :
    check_d069bc92b48a_41 later := reached_later h le
example : ¬ check_d069bc92b48a_41 20200229 ∧ check_d069bc92b48a_41 20200301 := by
  unfold check_d069bc92b48a_41 reached
  decide

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第五十条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de809fdb6188_50 := reached 20250501
theorem rule_de809fdb6188_50 (d : Nat) (h : check_de809fdb6188_50 d) (later : Nat) (le : d ≤ later) :
    check_de809fdb6188_50 later := reached_later h le
example : ¬ check_de809fdb6188_50 20250430 ∧ check_de809fdb6188_50 20250501 := by
  unfold check_de809fdb6188_50 reached
  decide

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第六十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e565cc57b887_62 (published day : Nat) := reached published day
theorem rule_e565cc57b887_62 (published d later : Nat) (h : check_e565cc57b887_62 published d) (le : d ≤ later) :
    check_e565cc57b887_62 published later := reached_later h le
example : ¬ check_e565cc57b887_62 20240229 20240228 := by
  unfold check_e565cc57b887_62 reached
  decide
example : check_e565cc57b887_62 20240229 20240229 ∧ check_e565cc57b887_62 20240229 20240301 := by
  unfold check_e565cc57b887_62 reached
  decide

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第六十三条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fa4ed44f19b_63 := reached 20210301
theorem rule_9fa4ed44f19b_63 (d : Nat) (h : check_9fa4ed44f19b_63 d) (later : Nat) (le : d ≤ later) :
    check_9fa4ed44f19b_63 later := reached_later h le
example : ¬ check_9fa4ed44f19b_63 20210228 ∧ check_9fa4ed44f19b_63 20210301 := by
  unfold check_9fa4ed44f19b_63 reached
  decide

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十九条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_276688aa370e_19 := reached 20240101
theorem rule_276688aa370e_19 (d : Nat) (h : check_276688aa370e_19 d) (later : Nat) (le : d ≤ later) :
    check_276688aa370e_19 later := reached_later h le
example : ¬ check_276688aa370e_19 20231231 ∧ check_276688aa370e_19 20240101 := by
  unfold check_276688aa370e_19 reached
  decide

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第三十七条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b92641bdabe_37 := reached 20200701
theorem rule_8b92641bdabe_37 (d : Nat) (h : check_8b92641bdabe_37 d) (later : Nat) (le : d ≤ later) :
    check_8b92641bdabe_37 later := reached_later h le
example : ¬ check_8b92641bdabe_37 20200630 ∧ check_8b92641bdabe_37 20200701 := by
  unfold check_8b92641bdabe_37 reached
  decide

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第二十四条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11aac358acc0_24 := reached 20231201
theorem rule_11aac358acc0_24 (d : Nat) (h : check_11aac358acc0_24 d) (later : Nat) (le : d ≤ later) :
    check_11aac358acc0_24 later := reached_later h le
example : ¬ check_11aac358acc0_24 20231130 ∧ check_11aac358acc0_24 20231201 := by
  unfold check_11aac358acc0_24 reached
  decide

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第二十四条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89277aa35227_24 := reached 20241201
theorem rule_89277aa35227_24 (d : Nat) (h : check_89277aa35227_24 d) (later : Nat) (le : d ≤ later) :
    check_89277aa35227_24 later := reached_later h le
example : ¬ check_89277aa35227_24 20241130 ∧ check_89277aa35227_24 20241201 := by
  unfold check_89277aa35227_24 reached
  decide

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第五十八条（节选）　本条例自2019年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9019dab9155_58 := reached 20190401
theorem rule_b9019dab9155_58 (d : Nat) (h : check_b9019dab9155_58 d) (later : Nat) (le : d ≤ later) :
    check_b9019dab9155_58 later := reached_later h le
example : ¬ check_b9019dab9155_58 20190331 ∧ check_b9019dab9155_58 20190401 := by
  unfold check_b9019dab9155_58 reached
  decide

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29e59cab8284_23 (published day : Nat) := reached published day
theorem rule_29e59cab8284_23 (published d later : Nat) (h : check_29e59cab8284_23 published d) (le : d ≤ later) :
    check_29e59cab8284_23 published later := reached_later h le
example : ¬ check_29e59cab8284_23 20240229 20240228 := by
  unfold check_29e59cab8284_23 reached
  decide
example : check_29e59cab8284_23 20240229 20240229 ∧ check_29e59cab8284_23 20240229 20240301 := by
  unfold check_29e59cab8284_23 reached
  decide

end LocalLaw.Supplement
