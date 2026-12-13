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

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第五十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d8b49744c72_56 := reached 20200101
theorem rule_6d8b49744c72_56 (d : Nat) (h : check_6d8b49744c72_56 d) (later : Nat) (le : d ≤ later) :
    check_6d8b49744c72_56 later := reached_later h le
example : ¬ check_6d8b49744c72_56 20191231 ∧ check_6d8b49744c72_56 20200101 := by
  unfold check_6d8b49744c72_56 reached
  decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第六十五条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6bc161365c4e_65 := reached 20140501
theorem rule_6bc161365c4e_65 (d : Nat) (h : check_6bc161365c4e_65 d) (later : Nat) (le : d ≤ later) :
    check_6bc161365c4e_65 later := reached_later h le
example : ¬ check_6bc161365c4e_65 20140430 ∧ check_6bc161365c4e_65 20140501 := by
  unfold check_6bc161365c4e_65 reached
  decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第六十条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16bc05201aec_60 := reached 20160101
theorem rule_16bc05201aec_60 (d : Nat) (h : check_16bc05201aec_60 d) (later : Nat) (le : d ≤ later) :
    check_16bc05201aec_60 later := reached_later h le
example : ¬ check_16bc05201aec_60 20151231 ∧ check_16bc05201aec_60 20160101 := by
  unfold check_16bc05201aec_60 reached
  decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第四十三条（节选）　本办法自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef334dbfde52_43 := reached 20130101
theorem rule_ef334dbfde52_43 (d : Nat) (h : check_ef334dbfde52_43 d) (later : Nat) (le : d ≤ later) :
    check_ef334dbfde52_43 later := reached_later h le
example : ¬ check_ef334dbfde52_43 20121231 ∧ check_ef334dbfde52_43 20130101 := by
  unfold check_ef334dbfde52_43 reached
  decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第三十条（节选）　本条例自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a45a8e9afb35_30 := reached 20260701
theorem rule_a45a8e9afb35_30 (d : Nat) (h : check_a45a8e9afb35_30 d) (later : Nat) (le : d ≤ later) :
    check_a45a8e9afb35_30 later := reached_later h le
example : ¬ check_a45a8e9afb35_30 20260630 ∧ check_a45a8e9afb35_30 20260701 := by
  unfold check_a45a8e9afb35_30 reached
  decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第九十四条（节选）　本条例自2010年11月9日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af7a4912421b_94 := reached 20101109
theorem rule_af7a4912421b_94 (d : Nat) (h : check_af7a4912421b_94 d) (later : Nat) (le : d ≤ later) :
    check_af7a4912421b_94 later := reached_later h le
example : ¬ check_af7a4912421b_94 20101108 ∧ check_af7a4912421b_94 20101109 := by
  unfold check_af7a4912421b_94 reached
  decide

end LocalLaw.Supplement
