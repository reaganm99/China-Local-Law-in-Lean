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

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第六十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7867c84ff0fc_62 (published day : Nat) := reached published day
theorem rule_7867c84ff0fc_62 (published d later : Nat) (h : check_7867c84ff0fc_62 published d) (le : d ≤ later) :
    check_7867c84ff0fc_62 published later := reached_later h le
example : ¬ check_7867c84ff0fc_62 20240229 20240228 := by
  unfold check_7867c84ff0fc_62 reached
  decide
example : check_7867c84ff0fc_62 20240229 20240229 ∧ check_7867c84ff0fc_62 20240229 20240301 := by
  unfold check_7867c84ff0fc_62 reached
  decide

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第三十二条（节选）　本条例自2022年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_04aa9fbc68e8_32 := reached 20220401
theorem rule_04aa9fbc68e8_32 (d : Nat) (h : check_04aa9fbc68e8_32 d) (later : Nat) (le : d ≤ later) :
    check_04aa9fbc68e8_32 later := reached_later h le
example : ¬ check_04aa9fbc68e8_32 20220331 ∧ check_04aa9fbc68e8_32 20220401 := by
  unfold check_04aa9fbc68e8_32 reached
  decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cfaec50ad22c_53 (published day : Nat) := reached published day
theorem rule_cfaec50ad22c_53 (published d later : Nat) (h : check_cfaec50ad22c_53 published d) (le : d ≤ later) :
    check_cfaec50ad22c_53 published later := reached_later h le
example : ¬ check_cfaec50ad22c_53 20240229 20240228 := by
  unfold check_cfaec50ad22c_53 reached
  decide
example : check_cfaec50ad22c_53 20240229 20240229 ∧ check_cfaec50ad22c_53 20240229 20240301 := by
  unfold check_cfaec50ad22c_53 reached
  decide

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第二十二条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_896356ca6346_22 := reached 20210901
theorem rule_896356ca6346_22 (d : Nat) (h : check_896356ca6346_22 d) (later : Nat) (le : d ≤ later) :
    check_896356ca6346_22 later := reached_later h le
example : ¬ check_896356ca6346_22 20210831 ∧ check_896356ca6346_22 20210901 := by
  unfold check_896356ca6346_22 reached
  decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第三十八条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19c1c03c1a7a_38 := reached 20171201
theorem rule_19c1c03c1a7a_38 (d : Nat) (h : check_19c1c03c1a7a_38 d) (later : Nat) (le : d ≤ later) :
    check_19c1c03c1a7a_38 later := reached_later h le
example : ¬ check_19c1c03c1a7a_38 20171130 ∧ check_19c1c03c1a7a_38 20171201 := by
  unfold check_19c1c03c1a7a_38 reached
  decide

end LocalLaw.Supplement
