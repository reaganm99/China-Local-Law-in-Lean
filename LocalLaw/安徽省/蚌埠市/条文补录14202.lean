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

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第三十三条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee42c72bc1f9_33 := reached 20220501
theorem rule_ee42c72bc1f9_33 (d : Nat) (h : check_ee42c72bc1f9_33 d) (later : Nat) (le : d ≤ later) :
    check_ee42c72bc1f9_33 later := reached_later h le
example : ¬ check_ee42c72bc1f9_33 20220430 ∧ check_ee42c72bc1f9_33 20220501 := by
  unfold check_ee42c72bc1f9_33 reached
  decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第三十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43cdc5e12ee2_36 := reached 20200501
theorem rule_43cdc5e12ee2_36 (d : Nat) (h : check_43cdc5e12ee2_36 d) (later : Nat) (le : d ≤ later) :
    check_43cdc5e12ee2_36 later := reached_later h le
example : ¬ check_43cdc5e12ee2_36 20200430 ∧ check_43cdc5e12ee2_36 20200501 := by
  unfold check_43cdc5e12ee2_36 reached
  decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第四十六条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3ef94b8b963_46 := reached 20200701
theorem rule_d3ef94b8b963_46 (d : Nat) (h : check_d3ef94b8b963_46 d) (later : Nat) (le : d ≤ later) :
    check_d3ef94b8b963_46 later := reached_later h le
example : ¬ check_d3ef94b8b963_46 20200630 ∧ check_d3ef94b8b963_46 20200701 := by
  unfold check_d3ef94b8b963_46 reached
  decide

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第三十二条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f39c0c07268_32 := reached 20180301
theorem rule_4f39c0c07268_32 (d : Nat) (h : check_4f39c0c07268_32 d) (later : Nat) (le : d ≤ later) :
    check_4f39c0c07268_32 later := reached_later h le
example : ¬ check_4f39c0c07268_32 20180228 ∧ check_4f39c0c07268_32 20180301 := by
  unfold check_4f39c0c07268_32 reached
  decide

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第二十七条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d5f6a366d15_27 := reached 20210901
theorem rule_6d5f6a366d15_27 (d : Nat) (h : check_6d5f6a366d15_27 d) (later : Nat) (le : d ≤ later) :
    check_6d5f6a366d15_27 later := reached_later h le
example : ¬ check_6d5f6a366d15_27 20210831 ∧ check_6d5f6a366d15_27 20210901 := by
  unfold check_6d5f6a366d15_27 reached
  decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第四十条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21fdee3ac3dc_40 := reached 20200801
theorem rule_21fdee3ac3dc_40 (d : Nat) (h : check_21fdee3ac3dc_40 d) (later : Nat) (le : d ≤ later) :
    check_21fdee3ac3dc_40 later := reached_later h le
example : ¬ check_21fdee3ac3dc_40 20200731 ∧ check_21fdee3ac3dc_40 20200801 := by
  unfold check_21fdee3ac3dc_40 reached
  decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第四十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71a5902281b4_43 := reached 20200501
theorem rule_71a5902281b4_43 (d : Nat) (h : check_71a5902281b4_43 d) (later : Nat) (le : d ≤ later) :
    check_71a5902281b4_43 later := reached_later h le
example : ¬ check_71a5902281b4_43 20200430 ∧ check_71a5902281b4_43 20200501 := by
  unfold check_71a5902281b4_43 reached
  decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第三十六条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec22b26bd359_36 := reached 20210301
theorem rule_ec22b26bd359_36 (d : Nat) (h : check_ec22b26bd359_36 d) (later : Nat) (le : d ≤ later) :
    check_ec22b26bd359_36 later := reached_later h le
example : ¬ check_ec22b26bd359_36 20210228 ∧ check_ec22b26bd359_36 20210301 := by
  unfold check_ec22b26bd359_36 reached
  decide

end LocalLaw.Supplement
