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

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二十八条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee171fc82013_28 (adopted day : Nat) := reached adopted day
theorem rule_ee171fc82013_28 (adopted d later : Nat) (h : check_ee171fc82013_28 adopted d) (le : d ≤ later) :
    check_ee171fc82013_28 adopted later := reached_later h le
example : ¬ check_ee171fc82013_28 20240229 20240228 := by
  unfold check_ee171fc82013_28 reached
  decide
example : check_ee171fc82013_28 20240229 20240229 ∧ check_ee171fc82013_28 20240229 20240301 := by
  unfold check_ee171fc82013_28 reached
  decide

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第十八条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ba45952ac7b_18 (published day : Nat) := reached published day
theorem rule_5ba45952ac7b_18 (published d later : Nat) (h : check_5ba45952ac7b_18 published d) (le : d ≤ later) :
    check_5ba45952ac7b_18 published later := reached_later h le
example : ¬ check_5ba45952ac7b_18 20240229 20240228 := by
  unfold check_5ba45952ac7b_18 reached
  decide
example : check_5ba45952ac7b_18 20240229 20240229 ∧ check_5ba45952ac7b_18 20240229 20240301 := by
  unfold check_5ba45952ac7b_18 reached
  decide

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第三十三条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2edd1c806f3_33 := reached 20170101
theorem rule_e2edd1c806f3_33 (d : Nat) (h : check_e2edd1c806f3_33 d) (later : Nat) (le : d ≤ later) :
    check_e2edd1c806f3_33 later := reached_later h le
example : ¬ check_e2edd1c806f3_33 20161231 ∧ check_e2edd1c806f3_33 20170101 := by
  unfold check_e2edd1c806f3_33 reached
  decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第四十二条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fc0fa2ae057_42 := reached 20100101
theorem rule_4fc0fa2ae057_42 (d : Nat) (h : check_4fc0fa2ae057_42 d) (later : Nat) (le : d ≤ later) :
    check_4fc0fa2ae057_42 later := reached_later h le
example : ¬ check_4fc0fa2ae057_42 20091231 ∧ check_4fc0fa2ae057_42 20100101 := by
  unfold check_4fc0fa2ae057_42 reached
  decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十九条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a29e12877af3_69 (published day : Nat) := reached published day
theorem rule_a29e12877af3_69 (published d later : Nat) (h : check_a29e12877af3_69 published d) (le : d ≤ later) :
    check_a29e12877af3_69 published later := reached_later h le
example : ¬ check_a29e12877af3_69 20240229 20240228 := by
  unfold check_a29e12877af3_69 reached
  decide
example : check_a29e12877af3_69 20240229 20240229 ∧ check_a29e12877af3_69 20240229 20240301 := by
  unfold check_a29e12877af3_69 reached
  decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第四十一条（节选）　本条例自2002年5月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1bc5351dba3_41 := reached 20020501
theorem rule_c1bc5351dba3_41 (d : Nat) (h : check_c1bc5351dba3_41 d) (later : Nat) (le : d ≤ later) :
    check_c1bc5351dba3_41 later := reached_later h le
example : ¬ check_c1bc5351dba3_41 20020430 ∧ check_c1bc5351dba3_41 20020501 := by
  unfold check_c1bc5351dba3_41 reached
  decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第四十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbfd0346473f_48 := reached 20150101
theorem rule_bbfd0346473f_48 (d : Nat) (h : check_bbfd0346473f_48 d) (later : Nat) (le : d ≤ later) :
    check_bbfd0346473f_48 later := reached_later h le
example : ¬ check_bbfd0346473f_48 20141231 ∧ check_bbfd0346473f_48 20150101 := by
  unfold check_bbfd0346473f_48 reached
  decide

end LocalLaw.Supplement
