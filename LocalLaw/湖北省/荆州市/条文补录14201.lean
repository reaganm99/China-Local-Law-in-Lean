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

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第三十九条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be6abbd573cf_39 := reached 20170501
theorem rule_be6abbd573cf_39 (d : Nat) (h : check_be6abbd573cf_39 d) (later : Nat) (le : d ≤ later) :
    check_be6abbd573cf_39 later := reached_later h le
example : ¬ check_be6abbd573cf_39 20170430 ∧ check_be6abbd573cf_39 20170501 := by
  unfold check_be6abbd573cf_39 reached
  decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76a43f957cc2_66 (published day : Nat) := reached published day
theorem rule_76a43f957cc2_66 (published d later : Nat) (h : check_76a43f957cc2_66 published d) (le : d ≤ later) :
    check_76a43f957cc2_66 published later := reached_later h le
example : ¬ check_76a43f957cc2_66 20240229 20240228 := by
  unfold check_76a43f957cc2_66 reached
  decide
example : check_76a43f957cc2_66 20240229 20240229 ∧ check_76a43f957cc2_66 20240229 20240301 := by
  unfold check_76a43f957cc2_66 reached
  decide

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第三十三条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c25b2964ba1_33 := reached 20191001
theorem rule_7c25b2964ba1_33 (d : Nat) (h : check_7c25b2964ba1_33 d) (later : Nat) (le : d ≤ later) :
    check_7c25b2964ba1_33 later := reached_later h le
example : ¬ check_7c25b2964ba1_33 20190930 ∧ check_7c25b2964ba1_33 20191001 := by
  unfold check_7c25b2964ba1_33 reached
  decide

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第五十三条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eec162da5149_53 := reached 20250101
theorem rule_eec162da5149_53 (d : Nat) (h : check_eec162da5149_53 d) (later : Nat) (le : d ≤ later) :
    check_eec162da5149_53 later := reached_later h le
example : ¬ check_eec162da5149_53 20241231 ∧ check_eec162da5149_53 20250101 := by
  unfold check_eec162da5149_53 reached
  decide

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第四十六条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da85bf6c716e_46 := reached 20240301
theorem rule_da85bf6c716e_46 (d : Nat) (h : check_da85bf6c716e_46 d) (later : Nat) (le : d ≤ later) :
    check_da85bf6c716e_46 later := reached_later h le
example : ¬ check_da85bf6c716e_46 20240229 ∧ check_da85bf6c716e_46 20240301 := by
  unfold check_da85bf6c716e_46 reached
  decide

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第二十四条（节选）　本条例自2026年3月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de020c3de45f_24 := reached 20260305
theorem rule_de020c3de45f_24 (d : Nat) (h : check_de020c3de45f_24 d) (later : Nat) (le : d ≤ later) :
    check_de020c3de45f_24 later := reached_later h le
example : ¬ check_de020c3de45f_24 20260304 ∧ check_de020c3de45f_24 20260305 := by
  unfold check_de020c3de45f_24 reached
  decide

end LocalLaw.Supplement
