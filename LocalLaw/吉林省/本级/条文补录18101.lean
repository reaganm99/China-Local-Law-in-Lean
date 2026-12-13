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

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第二十三条（节选）　本守则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9c75906eda6_23 (adopted day : Nat) := reached adopted day
theorem rule_f9c75906eda6_23 (adopted d later : Nat) (h : check_f9c75906eda6_23 adopted d) (le : d ≤ later) :
    check_f9c75906eda6_23 adopted later := reached_later h le
example : ¬ check_f9c75906eda6_23 20240229 20240228 := by
  unfold check_f9c75906eda6_23 reached
  decide
example : check_f9c75906eda6_23 20240229 20240229 ∧ check_f9c75906eda6_23 20240229 20240301 := by
  unfold check_f9c75906eda6_23 reached
  decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第五十五条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b609e7393bec_55 (published day : Nat) := reached published day
theorem rule_b609e7393bec_55 (published d later : Nat) (h : check_b609e7393bec_55 published d) (le : d ≤ later) :
    check_b609e7393bec_55 published later := reached_later h le
example : ¬ check_b609e7393bec_55 20240229 20240228 := by
  unfold check_b609e7393bec_55 reached
  decide
example : check_b609e7393bec_55 20240229 20240229 ∧ check_b609e7393bec_55 20240229 20240301 := by
  unfold check_b609e7393bec_55 reached
  decide

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第三十二条（节选）　本条例自一九八七年五月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc76a49b776c_32 := reached 19870501
theorem rule_bc76a49b776c_32 (d : Nat) (h : check_bc76a49b776c_32 d) (later : Nat) (le : d ≤ later) :
    check_bc76a49b776c_32 later := reached_later h le
example : ¬ check_bc76a49b776c_32 19870430 ∧ check_bc76a49b776c_32 19870501 := by
  unfold check_bc76a49b776c_32 reached
  decide

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第十七条（节选）　本条例自颁布之日起生效。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de1b0fa35d92_17 (promulgated day : Nat) := reached promulgated day
theorem rule_de1b0fa35d92_17 (promulgated d later : Nat) (h : check_de1b0fa35d92_17 promulgated d) (le : d ≤ later) :
    check_de1b0fa35d92_17 promulgated later := reached_later h le
example : ¬ check_de1b0fa35d92_17 20240229 20240228 := by
  unfold check_de1b0fa35d92_17 reached
  decide
example : check_de1b0fa35d92_17 20240229 20240229 ∧ check_de1b0fa35d92_17 20240229 20240301 := by
  unfold check_de1b0fa35d92_17 reached
  decide

/- 《吉林省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016395966bbd4206
原文节选
第十条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8510047262ae_10 (adopted day : Nat) := reached adopted day
theorem rule_8510047262ae_10 (adopted d later : Nat) (h : check_8510047262ae_10 adopted d) (le : d ≤ later) :
    check_8510047262ae_10 adopted later := reached_later h le
example : ¬ check_8510047262ae_10 20240229 20240228 := by
  unfold check_8510047262ae_10 reached
  decide
example : check_8510047262ae_10 20240229 20240229 ∧ check_8510047262ae_10 20240229 20240301 := by
  unfold check_8510047262ae_10 reached
  decide

end LocalLaw.Supplement
