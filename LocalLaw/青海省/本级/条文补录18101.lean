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

/- 《青海省人大常委会关于预算审查前听取省人大代表和社会各界意见建议的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801801142fb
原文节选
第八条（节选）　本规定自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_534bc7be58d3_8 (adopted day : Nat) := reached adopted day
theorem rule_534bc7be58d3_8 (adopted d later : Nat) (h : check_534bc7be58d3_8 adopted d) (le : d ≤ later) :
    check_534bc7be58d3_8 adopted later := reached_later h le
example : ¬ check_534bc7be58d3_8 20240229 20240228 := by
  unfold check_534bc7be58d3_8 reached
  decide
example : check_534bc7be58d3_8 20240229 20240229 ∧ check_534bc7be58d3_8 20240229 20240301 := by
  unfold check_534bc7be58d3_8 reached
  decide

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第十四条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a595edca2ff9_14 (adopted day : Nat) := reached adopted day
theorem rule_a595edca2ff9_14 (adopted d later : Nat) (h : check_a595edca2ff9_14 adopted d) (le : d ≤ later) :
    check_a595edca2ff9_14 adopted later := reached_later h le
example : ¬ check_a595edca2ff9_14 20240229 20240228 := by
  unfold check_a595edca2ff9_14 reached
  decide
example : check_a595edca2ff9_14 20240229 20240229 ∧ check_a595edca2ff9_14 20240229 20240301 := by
  unfold check_a595edca2ff9_14 reached
  decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第四十三条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68dd06430c95_43 (adopted day : Nat) := reached adopted day
theorem rule_68dd06430c95_43 (adopted d later : Nat) (h : check_68dd06430c95_43 adopted d) (le : d ≤ later) :
    check_68dd06430c95_43 adopted later := reached_later h le
example : ¬ check_68dd06430c95_43 20240229 20240228 := by
  unfold check_68dd06430c95_43 reached
  decide
example : check_68dd06430c95_43 20240229 20240229 ∧ check_68dd06430c95_43 20240229 20240301 := by
  unfold check_68dd06430c95_43 reached
  decide

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第四十五条（节选）　本条例自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07c7abefa00e_45 (adopted day : Nat) := reached adopted day
theorem rule_07c7abefa00e_45 (adopted d later : Nat) (h : check_07c7abefa00e_45 adopted d) (le : d ≤ later) :
    check_07c7abefa00e_45 adopted later := reached_later h le
example : ¬ check_07c7abefa00e_45 20240229 20240228 := by
  unfold check_07c7abefa00e_45 reached
  decide
example : check_07c7abefa00e_45 20240229 20240229 ∧ check_07c7abefa00e_45 20240229 20240301 := by
  unfold check_07c7abefa00e_45 reached
  decide

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第二十六条（节选）　本实施办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf03917619ca_26 (adopted day : Nat) := reached adopted day
theorem rule_cf03917619ca_26 (adopted d later : Nat) (h : check_cf03917619ca_26 adopted d) (le : d ≤ later) :
    check_cf03917619ca_26 adopted later := reached_later h le
example : ¬ check_cf03917619ca_26 20240229 20240228 := by
  unfold check_cf03917619ca_26 reached
  decide
example : check_cf03917619ca_26 20240229 20240229 ∧ check_cf03917619ca_26 20240229 20240301 := by
  unfold check_cf03917619ca_26 reached
  decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第六十条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_934efe060df5_60 (adopted day : Nat) := reached adopted day
theorem rule_934efe060df5_60 (adopted d later : Nat) (h : check_934efe060df5_60 adopted d) (le : d ≤ later) :
    check_934efe060df5_60 adopted later := reached_later h le
example : ¬ check_934efe060df5_60 20240229 20240228 := by
  unfold check_934efe060df5_60 reached
  decide
example : check_934efe060df5_60 20240229 20240229 ∧ check_934efe060df5_60 20240229 20240301 := by
  unfold check_934efe060df5_60 reached
  decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十八条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f133be2ef77_68 (published day : Nat) := reached published day
theorem rule_3f133be2ef77_68 (published d later : Nat) (h : check_3f133be2ef77_68 published d) (le : d ≤ later) :
    check_3f133be2ef77_68 published later := reached_later h le
example : ¬ check_3f133be2ef77_68 20240229 20240228 := by
  unfold check_3f133be2ef77_68 reached
  decide
example : check_3f133be2ef77_68 20240229 20240229 ∧ check_3f133be2ef77_68 20240229 20240301 := by
  unfold check_3f133be2ef77_68 reached
  decide

/- 《青海省实行国家工作人员宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
原文节选
第十条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b031be392b9_10 (adopted day : Nat) := reached adopted day
theorem rule_5b031be392b9_10 (adopted d later : Nat) (h : check_5b031be392b9_10 adopted d) (le : d ≤ later) :
    check_5b031be392b9_10 adopted later := reached_later h le
example : ¬ check_5b031be392b9_10 20240229 20240228 := by
  unfold check_5b031be392b9_10 reached
  decide
example : check_5b031be392b9_10 20240229 20240229 ∧ check_5b031be392b9_10 20240229 20240301 := by
  unfold check_5b031be392b9_10 reached
  decide

end LocalLaw.Supplement
