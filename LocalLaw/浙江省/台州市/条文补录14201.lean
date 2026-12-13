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

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第三十九条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb7ff3bd2059_39 := reached 20190301
theorem rule_eb7ff3bd2059_39 (d : Nat) (h : check_eb7ff3bd2059_39 d) (later : Nat) (le : d ≤ later) :
    check_eb7ff3bd2059_39 later := reached_later h le
example : ¬ check_eb7ff3bd2059_39 20190228 ∧ check_eb7ff3bd2059_39 20190301 := by
  unfold check_eb7ff3bd2059_39 reached
  decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53d701852949_58 (published day : Nat) := reached published day
theorem rule_53d701852949_58 (published d later : Nat) (h : check_53d701852949_58 published d) (le : d ≤ later) :
    check_53d701852949_58 published later := reached_later h le
example : ¬ check_53d701852949_58 20240229 20240228 := by
  unfold check_53d701852949_58 reached
  decide
example : check_53d701852949_58 20240229 20240229 ∧ check_53d701852949_58 20240229 20240301 := by
  unfold check_53d701852949_58 reached
  decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第五十二条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a0e015fb313_52 := reached 20161001
theorem rule_4a0e015fb313_52 (d : Nat) (h : check_4a0e015fb313_52 d) (later : Nat) (le : d ≤ later) :
    check_4a0e015fb313_52 later := reached_later h le
example : ¬ check_4a0e015fb313_52 20160930 ∧ check_4a0e015fb313_52 20161001 := by
  unfold check_4a0e015fb313_52 reached
  decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第五十三条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b709531ec42e_53 := reached 20250301
theorem rule_b709531ec42e_53 (d : Nat) (h : check_b709531ec42e_53 d) (later : Nat) (le : d ≤ later) :
    check_b709531ec42e_53 later := reached_later h le
example : ¬ check_b709531ec42e_53 20250228 ∧ check_b709531ec42e_53 20250301 := by
  unfold check_b709531ec42e_53 reached
  decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第二十八条（节选）　本规定自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2492acd9a8e_28 := reached 20190701
theorem rule_b2492acd9a8e_28 (d : Nat) (h : check_b2492acd9a8e_28 d) (later : Nat) (le : d ≤ later) :
    check_b2492acd9a8e_28 later := reached_later h le
example : ¬ check_b2492acd9a8e_28 20190630 ∧ check_b2492acd9a8e_28 20190701 := by
  unfold check_b2492acd9a8e_28 reached
  decide

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第三十四条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac19a48ff19b_34 := reached 20230501
theorem rule_ac19a48ff19b_34 (d : Nat) (h : check_ac19a48ff19b_34 d) (later : Nat) (le : d ≤ later) :
    check_ac19a48ff19b_34 later := reached_later h le
example : ¬ check_ac19a48ff19b_34 20230430 ∧ check_ac19a48ff19b_34 20230501 := by
  unfold check_ac19a48ff19b_34 reached
  decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第五十九条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a6797460486_59 := reached 20210501
theorem rule_2a6797460486_59 (d : Nat) (h : check_2a6797460486_59 d) (later : Nat) (le : d ≤ later) :
    check_2a6797460486_59 later := reached_later h le
example : ¬ check_2a6797460486_59 20210430 ∧ check_2a6797460486_59 20210501 := by
  unfold check_2a6797460486_59 reached
  decide

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第二十五条（节选）　本条例自2024年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1893699d781c_25 := reached 20240101
theorem rule_1893699d781c_25 (d : Nat) (h : check_1893699d781c_25 d) (later : Nat) (le : d ≤ later) :
    check_1893699d781c_25 later := reached_later h le
example : ¬ check_1893699d781c_25 20231231 ∧ check_1893699d781c_25 20240101 := by
  unfold check_1893699d781c_25 reached
  decide

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第二十八条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b34c6488b7fd_28 := reached 20201001
theorem rule_b34c6488b7fd_28 (d : Nat) (h : check_b34c6488b7fd_28 d) (later : Nat) (le : d ≤ later) :
    check_b34c6488b7fd_28 later := reached_later h le
example : ¬ check_b34c6488b7fd_28 20200930 ∧ check_b34c6488b7fd_28 20201001 := by
  unfold check_b34c6488b7fd_28 reached
  decide

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第二十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_898bf84f1a66_28 := reached 20180101
theorem rule_898bf84f1a66_28 (d : Nat) (h : check_898bf84f1a66_28 d) (later : Nat) (le : d ≤ later) :
    check_898bf84f1a66_28 later := reached_later h le
example : ¬ check_898bf84f1a66_28 20171231 ∧ check_898bf84f1a66_28 20180101 := by
  unfold check_898bf84f1a66_28 reached
  decide

end LocalLaw.Supplement
