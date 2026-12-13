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

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第四十八条（节选）　本条例自2008年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_864f6caba34a_48 := reached 20080501
theorem rule_864f6caba34a_48 (d : Nat) (h : check_864f6caba34a_48 d) (later : Nat) (le : d ≤ later) :
    check_864f6caba34a_48 later := reached_later h le
example : ¬ check_864f6caba34a_48 20080430 ∧ check_864f6caba34a_48 20080501 := by
  unfold check_864f6caba34a_48 reached
  decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第四十一条（节选）　本条例自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4291c2ce2b84_41 := reached 20121101
theorem rule_4291c2ce2b84_41 (d : Nat) (h : check_4291c2ce2b84_41 d) (later : Nat) (le : d ≤ later) :
    check_4291c2ce2b84_41 later := reached_later h le
example : ¬ check_4291c2ce2b84_41 20121031 ∧ check_4291c2ce2b84_41 20121101 := by
  unfold check_4291c2ce2b84_41 reached
  decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第四十二条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1f945b5241f_42 := reached 20240301
theorem rule_b1f945b5241f_42 (d : Nat) (h : check_b1f945b5241f_42 d) (later : Nat) (le : d ≤ later) :
    check_b1f945b5241f_42 later := reached_later h le
example : ¬ check_b1f945b5241f_42 20240229 ∧ check_b1f945b5241f_42 20240301 := by
  unfold check_b1f945b5241f_42 reached
  decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第二十五条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99e94f673fd2_25 := reached 20100101
theorem rule_99e94f673fd2_25 (d : Nat) (h : check_99e94f673fd2_25 d) (later : Nat) (le : d ≤ later) :
    check_99e94f673fd2_25 later := reached_later h le
example : ¬ check_99e94f673fd2_25 20091231 ∧ check_99e94f673fd2_25 20100101 := by
  unfold check_99e94f673fd2_25 reached
  decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第五十一条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2c9fc2b78f2_51 := reached 20170501
theorem rule_f2c9fc2b78f2_51 (d : Nat) (h : check_f2c9fc2b78f2_51 d) (later : Nat) (le : d ≤ later) :
    check_f2c9fc2b78f2_51 later := reached_later h le
example : ¬ check_f2c9fc2b78f2_51 20170430 ∧ check_f2c9fc2b78f2_51 20170501 := by
  unfold check_f2c9fc2b78f2_51 reached
  decide

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第二十七条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ee7c0d77968_27 := reached 20200101
theorem rule_1ee7c0d77968_27 (d : Nat) (h : check_1ee7c0d77968_27 d) (later : Nat) (le : d ≤ later) :
    check_1ee7c0d77968_27 later := reached_later h le
example : ¬ check_1ee7c0d77968_27 20191231 ∧ check_1ee7c0d77968_27 20200101 := by
  unfold check_1ee7c0d77968_27 reached
  decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第三十六条（节选）　本条例自2005年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37a3203e9b91_36 := reached 20050801
theorem rule_37a3203e9b91_36 (d : Nat) (h : check_37a3203e9b91_36 d) (later : Nat) (le : d ≤ later) :
    check_37a3203e9b91_36 later := reached_later h le
example : ¬ check_37a3203e9b91_36 20050731 ∧ check_37a3203e9b91_36 20050801 := by
  unfold check_37a3203e9b91_36 reached
  decide

end LocalLaw.Supplement
