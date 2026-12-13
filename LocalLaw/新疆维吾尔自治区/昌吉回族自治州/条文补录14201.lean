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

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第六十八条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5618bb46c001_68 := reached 20250501
theorem rule_5618bb46c001_68 (d : Nat) (h : check_5618bb46c001_68 d) (later : Nat) (le : d ≤ later) :
    check_5618bb46c001_68 later := reached_later h le
example : ¬ check_5618bb46c001_68 20250430 ∧ check_5618bb46c001_68 20250501 := by
  unfold check_5618bb46c001_68 reached
  decide

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第二十四条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc943311556c_24 := reached 20210701
theorem rule_bc943311556c_24 (d : Nat) (h : check_bc943311556c_24 d) (later : Nat) (le : d ≤ later) :
    check_bc943311556c_24 later := reached_later h le
example : ¬ check_bc943311556c_24 20210630 ∧ check_bc943311556c_24 20210701 := by
  unfold check_bc943311556c_24 reached
  decide

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第二十二条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bed2e30dbb4_22 := reached 20240701
theorem rule_4bed2e30dbb4_22 (d : Nat) (h : check_4bed2e30dbb4_22 d) (later : Nat) (le : d ≤ later) :
    check_4bed2e30dbb4_22 later := reached_later h le
example : ¬ check_4bed2e30dbb4_22 20240630 ∧ check_4bed2e30dbb4_22 20240701 := by
  unfold check_4bed2e30dbb4_22 reached
  decide

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五十八条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4761baa7bf7_58 := reached 20210501
theorem rule_a4761baa7bf7_58 (d : Nat) (h : check_a4761baa7bf7_58 d) (later : Nat) (le : d ≤ later) :
    check_a4761baa7bf7_58 later := reached_later h le
example : ¬ check_a4761baa7bf7_58 20210430 ∧ check_a4761baa7bf7_58 20210501 := by
  unfold check_a4761baa7bf7_58 reached
  decide

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第二十七条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_557ac8777303_27 := reached 20250501
theorem rule_557ac8777303_27 (d : Nat) (h : check_557ac8777303_27 d) (later : Nat) (le : d ≤ later) :
    check_557ac8777303_27 later := reached_later h le
example : ¬ check_557ac8777303_27 20250430 ∧ check_557ac8777303_27 20250501 := by
  unfold check_557ac8777303_27 reached
  decide

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第二十四条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_775e4a0c3ed5_24 := reached 20230901
theorem rule_775e4a0c3ed5_24 (d : Nat) (h : check_775e4a0c3ed5_24 d) (later : Nat) (le : d ≤ later) :
    check_775e4a0c3ed5_24 later := reached_later h le
example : ¬ check_775e4a0c3ed5_24 20230831 ∧ check_775e4a0c3ed5_24 20230901 := by
  unfold check_775e4a0c3ed5_24 reached
  decide

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第四十三条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_858cca8d8c7f_43 := reached 20200101
theorem rule_858cca8d8c7f_43 (d : Nat) (h : check_858cca8d8c7f_43 d) (later : Nat) (le : d ≤ later) :
    check_858cca8d8c7f_43 later := reached_later h le
example : ¬ check_858cca8d8c7f_43 20191231 ∧ check_858cca8d8c7f_43 20200101 := by
  unfold check_858cca8d8c7f_43 reached
  decide

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第四十六条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c2b5acbd204_46 := reached 20230701
theorem rule_9c2b5acbd204_46 (d : Nat) (h : check_9c2b5acbd204_46 d) (later : Nat) (le : d ≤ later) :
    check_9c2b5acbd204_46 later := reached_later h le
example : ¬ check_9c2b5acbd204_46 20230630 ∧ check_9c2b5acbd204_46 20230701 := by
  unfold check_9c2b5acbd204_46 reached
  decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第五十八条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da8b8b846083_58 := reached 20110501
theorem rule_da8b8b846083_58 (d : Nat) (h : check_da8b8b846083_58 d) (later : Nat) (le : d ≤ later) :
    check_da8b8b846083_58 later := reached_later h le
example : ¬ check_da8b8b846083_58 20110430 ∧ check_da8b8b846083_58 20110501 := by
  unfold check_da8b8b846083_58 reached
  decide

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二十九条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ca042374963_29 := reached 20260901
theorem rule_0ca042374963_29 (d : Nat) (h : check_0ca042374963_29 d) (later : Nat) (le : d ≤ later) :
    check_0ca042374963_29 later := reached_later h le
example : ¬ check_0ca042374963_29 20260831 ∧ check_0ca042374963_29 20260901 := by
  unfold check_0ca042374963_29 reached
  decide

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二十七条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e806c429d3f_27 := reached 20250701
theorem rule_9e806c429d3f_27 (d : Nat) (h : check_9e806c429d3f_27 d) (later : Nat) (le : d ≤ later) :
    check_9e806c429d3f_27 later := reached_later h le
example : ¬ check_9e806c429d3f_27 20250630 ∧ check_9e806c429d3f_27 20250701 := by
  unfold check_9e806c429d3f_27 reached
  decide

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第二十三条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2604c7f7ecb3_23 := reached 20250901
theorem rule_2604c7f7ecb3_23 (d : Nat) (h : check_2604c7f7ecb3_23 d) (later : Nat) (le : d ≤ later) :
    check_2604c7f7ecb3_23 later := reached_later h le
example : ¬ check_2604c7f7ecb3_23 20250831 ∧ check_2604c7f7ecb3_23 20250901 := by
  unfold check_2604c7f7ecb3_23 reached
  decide

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第二十五条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81200a7c2e1b_25 := reached 20240901
theorem rule_81200a7c2e1b_25 (d : Nat) (h : check_81200a7c2e1b_25 d) (later : Nat) (le : d ≤ later) :
    check_81200a7c2e1b_25 later := reached_later h le
example : ¬ check_81200a7c2e1b_25 20240831 ∧ check_81200a7c2e1b_25 20240901 := by
  unfold check_81200a7c2e1b_25 reached
  decide

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第十七条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72517a167d62_17 := reached 20240701
theorem rule_72517a167d62_17 (d : Nat) (h : check_72517a167d62_17 d) (later : Nat) (le : d ≤ later) :
    check_72517a167d62_17 later := reached_later h le
example : ¬ check_72517a167d62_17 20240630 ∧ check_72517a167d62_17 20240701 := by
  unfold check_72517a167d62_17 reached
  decide

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二十七条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa508585ef3c_27 := reached 20190101
theorem rule_aa508585ef3c_27 (d : Nat) (h : check_aa508585ef3c_27 d) (later : Nat) (le : d ≤ later) :
    check_aa508585ef3c_27 later := reached_later h le
example : ¬ check_aa508585ef3c_27 20181231 ∧ check_aa508585ef3c_27 20190101 := by
  unfold check_aa508585ef3c_27 reached
  decide

end LocalLaw.Supplement
