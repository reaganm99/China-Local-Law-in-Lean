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

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第二十七条（节选）　本条例自2022年9月25日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7e42252e9a9_27 := reached 20220925
theorem rule_b7e42252e9a9_27 (d : Nat) (h : check_b7e42252e9a9_27 d) (later : Nat) (le : d ≤ later) :
    check_b7e42252e9a9_27 later := reached_later h le
example : ¬ check_b7e42252e9a9_27 20220924 ∧ check_b7e42252e9a9_27 20220925 := by
  unfold check_b7e42252e9a9_27 reached
  decide

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第五十五条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93011bd100b7_55 := reached 20241201
theorem rule_93011bd100b7_55 (d : Nat) (h : check_93011bd100b7_55 d) (later : Nat) (le : d ≤ later) :
    check_93011bd100b7_55 later := reached_later h le
example : ¬ check_93011bd100b7_55 20241130 ∧ check_93011bd100b7_55 20241201 := by
  unfold check_93011bd100b7_55 reached
  decide

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第六十八条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36941edfa4e5_68 := reached 20190701
theorem rule_36941edfa4e5_68 (d : Nat) (h : check_36941edfa4e5_68 d) (later : Nat) (le : d ≤ later) :
    check_36941edfa4e5_68 later := reached_later h le
example : ¬ check_36941edfa4e5_68 20190630 ∧ check_36941edfa4e5_68 20190701 := by
  unfold check_36941edfa4e5_68 reached
  decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第六十九条（节选）　本条例自2020年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f8457095d3f_69 := reached 20200605
theorem rule_6f8457095d3f_69 (d : Nat) (h : check_6f8457095d3f_69 d) (later : Nat) (le : d ≤ later) :
    check_6f8457095d3f_69 later := reached_later h le
example : ¬ check_6f8457095d3f_69 20200604 ∧ check_6f8457095d3f_69 20200605 := by
  unfold check_6f8457095d3f_69 reached
  decide

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第三十条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f91168fe104d_30 := reached 20221101
theorem rule_f91168fe104d_30 (d : Nat) (h : check_f91168fe104d_30 d) (later : Nat) (le : d ≤ later) :
    check_f91168fe104d_30 later := reached_later h le
example : ¬ check_f91168fe104d_30 20221031 ∧ check_f91168fe104d_30 20221101 := by
  unfold check_f91168fe104d_30 reached
  decide

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第五十六条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_409d5a319aa2_56 := reached 20240101
theorem rule_409d5a319aa2_56 (d : Nat) (h : check_409d5a319aa2_56 d) (later : Nat) (le : d ≤ later) :
    check_409d5a319aa2_56 later := reached_later h le
example : ¬ check_409d5a319aa2_56 20231231 ∧ check_409d5a319aa2_56 20240101 := by
  unfold check_409d5a319aa2_56 reached
  decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第七十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c81645cd16c_70 (published day : Nat) := reached published day
theorem rule_0c81645cd16c_70 (published d later : Nat) (h : check_0c81645cd16c_70 published d) (le : d ≤ later) :
    check_0c81645cd16c_70 published later := reached_later h le
example : ¬ check_0c81645cd16c_70 20240229 20240228 := by
  unfold check_0c81645cd16c_70 reached
  decide
example : check_0c81645cd16c_70 20240229 20240229 ∧ check_0c81645cd16c_70 20240229 20240301 := by
  unfold check_0c81645cd16c_70 reached
  decide

end LocalLaw.Supplement
