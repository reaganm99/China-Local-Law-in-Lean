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

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第十九条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fca926bf7974_19 (published day : Nat) := reached published day
theorem rule_fca926bf7974_19 (published d later : Nat) (h : check_fca926bf7974_19 published d) (le : d ≤ later) :
    check_fca926bf7974_19 published later := reached_later h le
example : ¬ check_fca926bf7974_19 20240229 20240228 := by
  unfold check_fca926bf7974_19 reached
  decide
example : check_fca926bf7974_19 20240229 20240229 ∧ check_fca926bf7974_19 20240229 20240301 := by
  unfold check_fca926bf7974_19 reached
  decide

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第十三条（节选）　本规定自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e78ac9ad7a7_13 (promulgated day : Nat) := reached promulgated day
theorem rule_6e78ac9ad7a7_13 (promulgated d later : Nat) (h : check_6e78ac9ad7a7_13 promulgated d) (le : d ≤ later) :
    check_6e78ac9ad7a7_13 promulgated later := reached_later h le
example : ¬ check_6e78ac9ad7a7_13 20240229 20240228 := by
  unfold check_6e78ac9ad7a7_13 reached
  decide
example : check_6e78ac9ad7a7_13 20240229 20240229 ∧ check_6e78ac9ad7a7_13 20240229 20240301 := by
  unfold check_6e78ac9ad7a7_13 reached
  decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第六十条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27c48bbf3fdd_60 (published day : Nat) := reached published day
theorem rule_27c48bbf3fdd_60 (published d later : Nat) (h : check_27c48bbf3fdd_60 published d) (le : d ≤ later) :
    check_27c48bbf3fdd_60 published later := reached_later h le
example : ¬ check_27c48bbf3fdd_60 20240229 20240228 := by
  unfold check_27c48bbf3fdd_60 reached
  decide
example : check_27c48bbf3fdd_60 20240229 20240229 ∧ check_27c48bbf3fdd_60 20240229 20240301 := by
  unfold check_27c48bbf3fdd_60 reached
  decide

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十八条（节选）　本实施办法自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f0192212018_28 (promulgated day : Nat) := reached promulgated day
theorem rule_1f0192212018_28 (promulgated d later : Nat) (h : check_1f0192212018_28 promulgated d) (le : d ≤ later) :
    check_1f0192212018_28 promulgated later := reached_later h le
example : ¬ check_1f0192212018_28 20240229 20240228 := by
  unfold check_1f0192212018_28 reached
  decide
example : check_1f0192212018_28 20240229 20240229 ∧ check_1f0192212018_28 20240229 20240301 := by
  unfold check_1f0192212018_28 reached
  decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第六十七条（节选）　本条例自2016年9月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50df47bf24e8_67 := reached 20160901
theorem rule_50df47bf24e8_67 (d : Nat) (h : check_50df47bf24e8_67 d) (later : Nat) (le : d ≤ later) :
    check_50df47bf24e8_67 later := reached_later h le
example : ¬ check_50df47bf24e8_67 20160831 ∧ check_50df47bf24e8_67 20160901 := by
  unfold check_50df47bf24e8_67 reached
  decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第五十条（节选）　本条例自2014年7月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b2492101078_50 := reached 20140701
theorem rule_2b2492101078_50 (d : Nat) (h : check_2b2492101078_50 d) (later : Nat) (le : d ≤ later) :
    check_2b2492101078_50 later := reached_later h le
example : ¬ check_2b2492101078_50 20140630 ∧ check_2b2492101078_50 20140701 := by
  unfold check_2b2492101078_50 reached
  decide

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第四十六条（节选）　本条例自2017年10月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2cd644869775_46 := reached 20171001
theorem rule_2cd644869775_46 (d : Nat) (h : check_2cd644869775_46 d) (later : Nat) (le : d ≤ later) :
    check_2cd644869775_46 later := reached_later h le
example : ¬ check_2cd644869775_46 20170930 ∧ check_2cd644869775_46 20171001 := by
  unfold check_2cd644869775_46 reached
  decide

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第三十一条（节选）　本条例自2021年7月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dadd7591e1dd_31 := reached 20210701
theorem rule_dadd7591e1dd_31 (d : Nat) (h : check_dadd7591e1dd_31 d) (later : Nat) (le : d ≤ later) :
    check_dadd7591e1dd_31 later := reached_later h le
example : ¬ check_dadd7591e1dd_31 20210630 ∧ check_dadd7591e1dd_31 20210701 := by
  unfold check_dadd7591e1dd_31 reached
  decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第八十九条（节选）　本条例自2019年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52156570acf2_89 := reached 20190101
theorem rule_52156570acf2_89 (d : Nat) (h : check_52156570acf2_89 d) (later : Nat) (le : d ≤ later) :
    check_52156570acf2_89 later := reached_later h le
example : ¬ check_52156570acf2_89 20181231 ∧ check_52156570acf2_89 20190101 := by
  unfold check_52156570acf2_89 reached
  decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第五十五条（节选）　本条例自2021年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8bdf4ba8a836_55 := reached 20210101
theorem rule_8bdf4ba8a836_55 (d : Nat) (h : check_8bdf4ba8a836_55 d) (later : Nat) (le : d ≤ later) :
    check_8bdf4ba8a836_55 later := reached_later h le
example : ¬ check_8bdf4ba8a836_55 20201231 ∧ check_8bdf4ba8a836_55 20210101 := by
  unfold check_8bdf4ba8a836_55 reached
  decide

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第十三条（节选）　本守则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8230a356aaac_13 (adopted day : Nat) := reached adopted day
theorem rule_8230a356aaac_13 (adopted d later : Nat) (h : check_8230a356aaac_13 adopted d) (le : d ≤ later) :
    check_8230a356aaac_13 adopted later := reached_later h le
example : ¬ check_8230a356aaac_13 20240229 20240228 := by
  unfold check_8230a356aaac_13 reached
  decide
example : check_8230a356aaac_13 20240229 20240229 ∧ check_8230a356aaac_13 20240229 20240301 := by
  unfold check_8230a356aaac_13 reached
  decide

end LocalLaw.Supplement
