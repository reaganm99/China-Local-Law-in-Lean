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

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第五十条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_771c48d5516c_50 := reached 20200901
theorem rule_771c48d5516c_50 (d : Nat) (h : check_771c48d5516c_50 d) (later : Nat) (le : d ≤ later) :
    check_771c48d5516c_50 later := reached_later h le
example : ¬ check_771c48d5516c_50 20200831 ∧ check_771c48d5516c_50 20200901 := by
  unfold check_771c48d5516c_50 reached
  decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第六十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f406f8e72cc4_63 (published day : Nat) := reached published day
theorem rule_f406f8e72cc4_63 (published d later : Nat) (h : check_f406f8e72cc4_63 published d) (le : d ≤ later) :
    check_f406f8e72cc4_63 published later := reached_later h le
example : ¬ check_f406f8e72cc4_63 20240229 20240228 := by
  unfold check_f406f8e72cc4_63 reached
  decide
example : check_f406f8e72cc4_63 20240229 20240229 ∧ check_f406f8e72cc4_63 20240229 20240301 := by
  unfold check_f406f8e72cc4_63 reached
  decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第四十六条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ea69aa23dd1_46 := reached 20170301
theorem rule_8ea69aa23dd1_46 (d : Nat) (h : check_8ea69aa23dd1_46 d) (later : Nat) (le : d ≤ later) :
    check_8ea69aa23dd1_46 later := reached_later h le
example : ¬ check_8ea69aa23dd1_46 20170228 ∧ check_8ea69aa23dd1_46 20170301 := by
  unfold check_8ea69aa23dd1_46 reached
  decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第四十三条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4dc3e24eb88_43 := reached 20180701
theorem rule_c4dc3e24eb88_43 (d : Nat) (h : check_c4dc3e24eb88_43 d) (later : Nat) (le : d ≤ later) :
    check_c4dc3e24eb88_43 later := reached_later h le
example : ¬ check_c4dc3e24eb88_43 20180630 ∧ check_c4dc3e24eb88_43 20180701 := by
  unfold check_c4dc3e24eb88_43 reached
  decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第四十一条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93f0a4f444e3_41 := reached 20180301
theorem rule_93f0a4f444e3_41 (d : Nat) (h : check_93f0a4f444e3_41 d) (later : Nat) (le : d ≤ later) :
    check_93f0a4f444e3_41 later := reached_later h le
example : ¬ check_93f0a4f444e3_41 20180228 ∧ check_93f0a4f444e3_41 20180301 := by
  unfold check_93f0a4f444e3_41 reached
  decide

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第四十三条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9b5e131215f_43 := reached 20230101
theorem rule_c9b5e131215f_43 (d : Nat) (h : check_c9b5e131215f_43 d) (later : Nat) (le : d ≤ later) :
    check_c9b5e131215f_43 later := reached_later h le
example : ¬ check_c9b5e131215f_43 20221231 ∧ check_c9b5e131215f_43 20230101 := by
  unfold check_c9b5e131215f_43 reached
  decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第六十九条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74c4a0b62f43_69 := reached 20190901
theorem rule_74c4a0b62f43_69 (d : Nat) (h : check_74c4a0b62f43_69 d) (later : Nat) (le : d ≤ later) :
    check_74c4a0b62f43_69 later := reached_later h le
example : ¬ check_74c4a0b62f43_69 20190831 ∧ check_74c4a0b62f43_69 20190901 := by
  unfold check_74c4a0b62f43_69 reached
  decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第二十七条（节选）　本规定自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d280b65c46e7_27 := reached 20241101
theorem rule_d280b65c46e7_27 (d : Nat) (h : check_d280b65c46e7_27 d) (later : Nat) (le : d ≤ later) :
    check_d280b65c46e7_27 later := reached_later h le
example : ¬ check_d280b65c46e7_27 20241031 ∧ check_d280b65c46e7_27 20241101 := by
  unfold check_d280b65c46e7_27 reached
  decide

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第四十六条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17ccaf099dbb_46 := reached 20230701
theorem rule_17ccaf099dbb_46 (d : Nat) (h : check_17ccaf099dbb_46 d) (later : Nat) (le : d ≤ later) :
    check_17ccaf099dbb_46 later := reached_later h le
example : ¬ check_17ccaf099dbb_46 20230630 ∧ check_17ccaf099dbb_46 20230701 := by
  unfold check_17ccaf099dbb_46 reached
  decide

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文节选
第十三条（节选）　本规定自2025年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_46095584ded9_13 := reached 20250801
theorem rule_46095584ded9_13 (d : Nat) (h : check_46095584ded9_13 d) (later : Nat) (le : d ≤ later) :
    check_46095584ded9_13 later := reached_later h le
example : ¬ check_46095584ded9_13 20250731 ∧ check_46095584ded9_13 20250801 := by
  unfold check_46095584ded9_13 reached
  decide

end LocalLaw.Supplement
