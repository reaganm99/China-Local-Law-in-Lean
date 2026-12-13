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

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第三十二条（节选）　本规定自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a743fc9b5b9e_32 := reached 20170501
theorem rule_a743fc9b5b9e_32 (d : Nat) (h : check_a743fc9b5b9e_32 d) (later : Nat) (le : d ≤ later) :
    check_a743fc9b5b9e_32 later := reached_later h le
example : ¬ check_a743fc9b5b9e_32 20170430 ∧ check_a743fc9b5b9e_32 20170501 := by
  unfold check_a743fc9b5b9e_32 reached
  decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第四十五条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad63e44c3c02_45 := reached 20200101
theorem rule_ad63e44c3c02_45 (d : Nat) (h : check_ad63e44c3c02_45 d) (later : Nat) (le : d ≤ later) :
    check_ad63e44c3c02_45 later := reached_later h le
example : ¬ check_ad63e44c3c02_45 20191231 ∧ check_ad63e44c3c02_45 20200101 := by
  unfold check_ad63e44c3c02_45 reached
  decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第三十八条（节选）　本条例自2017年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_224267fe70b0_38 := reached 20170401
theorem rule_224267fe70b0_38 (d : Nat) (h : check_224267fe70b0_38 d) (later : Nat) (le : d ≤ later) :
    check_224267fe70b0_38 later := reached_later h le
example : ¬ check_224267fe70b0_38 20170331 ∧ check_224267fe70b0_38 20170401 := by
  unfold check_224267fe70b0_38 reached
  decide

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第三十条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a359bb679691_30 := reached 20201101
theorem rule_a359bb679691_30 (d : Nat) (h : check_a359bb679691_30 d) (later : Nat) (le : d ≤ later) :
    check_a359bb679691_30 later := reached_later h le
example : ¬ check_a359bb679691_30 20201031 ∧ check_a359bb679691_30 20201101 := by
  unfold check_a359bb679691_30 reached
  decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第四十一条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f22c159645e_41 := reached 20160301
theorem rule_1f22c159645e_41 (d : Nat) (h : check_1f22c159645e_41 d) (later : Nat) (le : d ≤ later) :
    check_1f22c159645e_41 later := reached_later h le
example : ¬ check_1f22c159645e_41 20160229 ∧ check_1f22c159645e_41 20160301 := by
  unfold check_1f22c159645e_41 reached
  decide

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第四十四条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14f988fc7124_44 := reached 20170301
theorem rule_14f988fc7124_44 (d : Nat) (h : check_14f988fc7124_44 d) (later : Nat) (le : d ≤ later) :
    check_14f988fc7124_44 later := reached_later h le
example : ¬ check_14f988fc7124_44 20170228 ∧ check_14f988fc7124_44 20170301 := by
  unfold check_14f988fc7124_44 reached
  decide

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第四十四条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_144c768c5c3d_44 := reached 20200801
theorem rule_144c768c5c3d_44 (d : Nat) (h : check_144c768c5c3d_44 d) (later : Nat) (le : d ≤ later) :
    check_144c768c5c3d_44 later := reached_later h le
example : ¬ check_144c768c5c3d_44 20200731 ∧ check_144c768c5c3d_44 20200801 := by
  unfold check_144c768c5c3d_44 reached
  decide

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第二十四条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c8d379578ef_24 := reached 20171101
theorem rule_5c8d379578ef_24 (d : Nat) (h : check_5c8d379578ef_24 d) (later : Nat) (le : d ≤ later) :
    check_5c8d379578ef_24 later := reached_later h le
example : ¬ check_5c8d379578ef_24 20171031 ∧ check_5c8d379578ef_24 20171101 := by
  unfold check_5c8d379578ef_24 reached
  decide

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第十七条（节选）　本规定自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84a1fb93c52a_17 := reached 20211201
theorem rule_84a1fb93c52a_17 (d : Nat) (h : check_84a1fb93c52a_17 d) (later : Nat) (le : d ≤ later) :
    check_84a1fb93c52a_17 later := reached_later h le
example : ¬ check_84a1fb93c52a_17 20211130 ∧ check_84a1fb93c52a_17 20211201 := by
  unfold check_84a1fb93c52a_17 reached
  decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第四十四条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3287b0b949c7_44 := reached 20190101
theorem rule_3287b0b949c7_44 (d : Nat) (h : check_3287b0b949c7_44 d) (later : Nat) (le : d ≤ later) :
    check_3287b0b949c7_44 later := reached_later h le
example : ¬ check_3287b0b949c7_44 20181231 ∧ check_3287b0b949c7_44 20190101 := by
  unfold check_3287b0b949c7_44 reached
  decide

end LocalLaw.Supplement
