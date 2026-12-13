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

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第二十六条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f80de44b6b3_26 := reached 20211101
theorem rule_9f80de44b6b3_26 (d : Nat) (h : check_9f80de44b6b3_26 d) (later : Nat) (le : d ≤ later) :
    check_9f80de44b6b3_26 later := reached_later h le
example : ¬ check_9f80de44b6b3_26 20211031 ∧ check_9f80de44b6b3_26 20211101 := by
  unfold check_9f80de44b6b3_26 reached
  decide

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77fa3048e858_68 (published day : Nat) := reached published day
theorem rule_77fa3048e858_68 (published d later : Nat) (h : check_77fa3048e858_68 published d) (le : d ≤ later) :
    check_77fa3048e858_68 published later := reached_later h le
example : ¬ check_77fa3048e858_68 20240229 20240228 := by
  unfold check_77fa3048e858_68 reached
  decide
example : check_77fa3048e858_68 20240229 20240229 ∧ check_77fa3048e858_68 20240229 20240301 := by
  unfold check_77fa3048e858_68 reached
  decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第四十四条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_331ac3496683_44 := reached 20180501
theorem rule_331ac3496683_44 (d : Nat) (h : check_331ac3496683_44 d) (later : Nat) (le : d ≤ later) :
    check_331ac3496683_44 later := reached_later h le
example : ¬ check_331ac3496683_44 20180430 ∧ check_331ac3496683_44 20180501 := by
  unfold check_331ac3496683_44 reached
  decide

/- 《烟台市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e
原文节选
第十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d84e3e4c5e29_13 (published day : Nat) := reached published day
theorem rule_d84e3e4c5e29_13 (published d later : Nat) (h : check_d84e3e4c5e29_13 published d) (le : d ≤ later) :
    check_d84e3e4c5e29_13 published later := reached_later h le
example : ¬ check_d84e3e4c5e29_13 20240229 20240228 := by
  unfold check_d84e3e4c5e29_13 reached
  decide
example : check_d84e3e4c5e29_13 20240229 20240229 ∧ check_d84e3e4c5e29_13 20240229 20240301 := by
  unfold check_d84e3e4c5e29_13 reached
  decide

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第四十五条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4325cb4e769_45 := reached 20200901
theorem rule_b4325cb4e769_45 (d : Nat) (h : check_b4325cb4e769_45 d) (later : Nat) (le : d ≤ later) :
    check_b4325cb4e769_45 later := reached_later h le
example : ¬ check_b4325cb4e769_45 20200831 ∧ check_b4325cb4e769_45 20200901 := by
  unfold check_b4325cb4e769_45 reached
  decide

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第四十六条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4c982dcb40d_46 := reached 20221201
theorem rule_e4c982dcb40d_46 (d : Nat) (h : check_e4c982dcb40d_46 d) (later : Nat) (le : d ≤ later) :
    check_e4c982dcb40d_46 later := reached_later h le
example : ¬ check_e4c982dcb40d_46 20221130 ∧ check_e4c982dcb40d_46 20221201 := by
  unfold check_e4c982dcb40d_46 reached
  decide

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第二十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80597f13aeed_25 := reached 20220101
theorem rule_80597f13aeed_25 (d : Nat) (h : check_80597f13aeed_25 d) (later : Nat) (le : d ≤ later) :
    check_80597f13aeed_25 later := reached_later h le
example : ¬ check_80597f13aeed_25 20211231 ∧ check_80597f13aeed_25 20220101 := by
  unfold check_80597f13aeed_25 reached
  decide

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第二十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9ce413369ea_26 (published day : Nat) := reached published day
theorem rule_d9ce413369ea_26 (published d later : Nat) (h : check_d9ce413369ea_26 published d) (le : d ≤ later) :
    check_d9ce413369ea_26 published later := reached_later h le
example : ¬ check_d9ce413369ea_26 20240229 20240228 := by
  unfold check_d9ce413369ea_26 reached
  decide
example : check_d9ce413369ea_26 20240229 20240229 ∧ check_d9ce413369ea_26 20240229 20240301 := by
  unfold check_d9ce413369ea_26 reached
  decide

end LocalLaw.Supplement
