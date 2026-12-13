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

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第七十三条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4042fff46363_73 := reached 20230301
theorem rule_4042fff46363_73 (d : Nat) (h : check_4042fff46363_73 d) (later : Nat) (le : d ≤ later) :
    check_4042fff46363_73 later := reached_later h le
example : ¬ check_4042fff46363_73 20230228 ∧ check_4042fff46363_73 20230301 := by
  unfold check_4042fff46363_73 reached
  decide

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第四十五条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48a761f06ac4_45 := reached 20171101
theorem rule_48a761f06ac4_45 (d : Nat) (h : check_48a761f06ac4_45 d) (later : Nat) (le : d ≤ later) :
    check_48a761f06ac4_45 later := reached_later h le
example : ¬ check_48a761f06ac4_45 20171031 ∧ check_48a761f06ac4_45 20171101 := by
  unfold check_48a761f06ac4_45 reached
  decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第六十二条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a839ff582847_62 := reached 20160501
theorem rule_a839ff582847_62 (d : Nat) (h : check_a839ff582847_62 d) (later : Nat) (le : d ≤ later) :
    check_a839ff582847_62 later := reached_later h le
example : ¬ check_a839ff582847_62 20160430 ∧ check_a839ff582847_62 20160501 := by
  unfold check_a839ff582847_62 reached
  decide

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第四十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9af02c37e22_43 := reached 20210101
theorem rule_e9af02c37e22_43 (d : Nat) (h : check_e9af02c37e22_43 d) (later : Nat) (le : d ≤ later) :
    check_e9af02c37e22_43 later := reached_later h le
example : ¬ check_e9af02c37e22_43 20201231 ∧ check_e9af02c37e22_43 20210101 := by
  unfold check_e9af02c37e22_43 reached
  decide

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第六十三条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43f16a4da418_63 := reached 20201001
theorem rule_43f16a4da418_63 (d : Nat) (h : check_43f16a4da418_63 d) (later : Nat) (le : d ≤ later) :
    check_43f16a4da418_63 later := reached_later h le
example : ¬ check_43f16a4da418_63 20200930 ∧ check_43f16a4da418_63 20201001 := by
  unfold check_43f16a4da418_63 reached
  decide

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第三十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24b216551924_34 := reached 20200101
theorem rule_24b216551924_34 (d : Nat) (h : check_24b216551924_34 d) (later : Nat) (le : d ≤ later) :
    check_24b216551924_34 later := reached_later h le
example : ¬ check_24b216551924_34 20191231 ∧ check_24b216551924_34 20200101 := by
  unfold check_24b216551924_34 reached
  decide

end LocalLaw.Supplement
