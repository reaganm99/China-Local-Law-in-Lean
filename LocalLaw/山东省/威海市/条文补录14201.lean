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

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第四十四条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4c35e0d212c_44 := reached 20230301
theorem rule_c4c35e0d212c_44 (d : Nat) (h : check_c4c35e0d212c_44 d) (later : Nat) (le : d ≤ later) :
    check_c4c35e0d212c_44 later := reached_later h le
example : ¬ check_c4c35e0d212c_44 20230228 ∧ check_c4c35e0d212c_44 20230301 := by
  unfold check_c4c35e0d212c_44 reached
  decide

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第七十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8dabf71afec6_78 (published day : Nat) := reached published day
theorem rule_8dabf71afec6_78 (published d later : Nat) (h : check_8dabf71afec6_78 published d) (le : d ≤ later) :
    check_8dabf71afec6_78 published later := reached_later h le
example : ¬ check_8dabf71afec6_78 20240229 20240228 := by
  unfold check_8dabf71afec6_78 reached
  decide
example : check_8dabf71afec6_78 20240229 20240229 ∧ check_8dabf71afec6_78 20240229 20240301 := by
  unfold check_8dabf71afec6_78 reached
  decide

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第五十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ab13944d29f_52 (published day : Nat) := reached published day
theorem rule_7ab13944d29f_52 (published d later : Nat) (h : check_7ab13944d29f_52 published d) (le : d ≤ later) :
    check_7ab13944d29f_52 published later := reached_later h le
example : ¬ check_7ab13944d29f_52 20240229 20240228 := by
  unfold check_7ab13944d29f_52 reached
  decide
example : check_7ab13944d29f_52 20240229 20240229 ∧ check_7ab13944d29f_52 20240229 20240301 := by
  unfold check_7ab13944d29f_52 reached
  decide

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第五十三条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa6d0d64f364_53 := reached 20161101
theorem rule_aa6d0d64f364_53 (d : Nat) (h : check_aa6d0d64f364_53 d) (later : Nat) (le : d ≤ later) :
    check_aa6d0d64f364_53 later := reached_later h le
example : ¬ check_aa6d0d64f364_53 20161031 ∧ check_aa6d0d64f364_53 20161101 := by
  unfold check_aa6d0d64f364_53 reached
  decide

/- 《威海市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e
原文节选
第九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c95bba14146_9 (published day : Nat) := reached published day
theorem rule_3c95bba14146_9 (published d later : Nat) (h : check_3c95bba14146_9 published d) (le : d ≤ later) :
    check_3c95bba14146_9 published later := reached_later h le
example : ¬ check_3c95bba14146_9 20240229 20240228 := by
  unfold check_3c95bba14146_9 reached
  decide
example : check_3c95bba14146_9 20240229 20240229 ∧ check_3c95bba14146_9 20240229 20240301 := by
  unfold check_3c95bba14146_9 reached
  decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第六十二条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fc48d1f0467_62 := reached 20190701
theorem rule_8fc48d1f0467_62 (d : Nat) (h : check_8fc48d1f0467_62 d) (later : Nat) (le : d ≤ later) :
    check_8fc48d1f0467_62 later := reached_later h le
example : ¬ check_8fc48d1f0467_62 20190630 ∧ check_8fc48d1f0467_62 20190701 := by
  unfold check_8fc48d1f0467_62 reached
  decide

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第四十二条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_329ec2c4b1d8_42 := reached 20180701
theorem rule_329ec2c4b1d8_42 (d : Nat) (h : check_329ec2c4b1d8_42 d) (later : Nat) (le : d ≤ later) :
    check_329ec2c4b1d8_42 later := reached_later h le
example : ¬ check_329ec2c4b1d8_42 20180630 ∧ check_329ec2c4b1d8_42 20180701 := by
  unfold check_329ec2c4b1d8_42 reached
  decide

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第二十一条（节选）　本规定自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bcd00716b3e_21 := reached 20241101
theorem rule_4bcd00716b3e_21 (d : Nat) (h : check_4bcd00716b3e_21 d) (later : Nat) (le : d ≤ later) :
    check_4bcd00716b3e_21 later := reached_later h le
example : ¬ check_4bcd00716b3e_21 20241031 ∧ check_4bcd00716b3e_21 20241101 := by
  unfold check_4bcd00716b3e_21 reached
  decide

end LocalLaw.Supplement
