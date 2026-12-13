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

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第三十六条（节选）　本办法自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db3efb96d407_36 (released day : Nat) := reached released day
theorem rule_db3efb96d407_36 (released d later : Nat) (h : check_db3efb96d407_36 released d) (le : d ≤ later) :
    check_db3efb96d407_36 released later := reached_later h le
example : ¬ check_db3efb96d407_36 20240229 20240228 := by
  unfold check_db3efb96d407_36 reached
  decide
example : check_db3efb96d407_36 20240229 20240229 ∧ check_db3efb96d407_36 20240229 20240301 := by
  unfold check_db3efb96d407_36 reached
  decide

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第三十六条（节选）　本办法自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55aa4e3a1c75_36 (promulgated day : Nat) := reached promulgated day
theorem rule_55aa4e3a1c75_36 (promulgated d later : Nat) (h : check_55aa4e3a1c75_36 promulgated d) (le : d ≤ later) :
    check_55aa4e3a1c75_36 promulgated later := reached_later h le
example : ¬ check_55aa4e3a1c75_36 20240229 20240228 := by
  unfold check_55aa4e3a1c75_36 reached
  decide
example : check_55aa4e3a1c75_36 20240229 20240229 ∧ check_55aa4e3a1c75_36 20240229 20240301 := by
  unfold check_55aa4e3a1c75_36 reached
  decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三十九条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2128ffcf33db_39 := reached 20051001
theorem rule_2128ffcf33db_39 (d : Nat) (h : check_2128ffcf33db_39 d) (later : Nat) (le : d ≤ later) :
    check_2128ffcf33db_39 later := reached_later h le
example : ¬ check_2128ffcf33db_39 20050930 ∧ check_2128ffcf33db_39 20051001 := by
  unfold check_2128ffcf33db_39 reached
  decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第四十八条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b3e925060c1_48 := reached 20170201
theorem rule_1b3e925060c1_48 (d : Nat) (h : check_1b3e925060c1_48 d) (later : Nat) (le : d ≤ later) :
    check_1b3e925060c1_48 later := reached_later h le
example : ¬ check_1b3e925060c1_48 20170131 ∧ check_1b3e925060c1_48 20170201 := by
  unfold check_1b3e925060c1_48 reached
  decide

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十九条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5379a1fe1a7_29 (released day : Nat) := reached released day
theorem rule_c5379a1fe1a7_29 (released d later : Nat) (h : check_c5379a1fe1a7_29 released d) (le : d ≤ later) :
    check_c5379a1fe1a7_29 released later := reached_later h le
example : ¬ check_c5379a1fe1a7_29 20240229 20240228 := by
  unfold check_c5379a1fe1a7_29 reached
  decide
example : check_c5379a1fe1a7_29 20240229 20240229 ∧ check_c5379a1fe1a7_29 20240229 20240301 := by
  unfold check_c5379a1fe1a7_29 reached
  decide

end LocalLaw.Supplement
