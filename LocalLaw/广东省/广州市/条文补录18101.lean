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

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第四十五条（节选）　本办法自2022年3月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7def60b050f4_45 := reached 20220301
theorem rule_7def60b050f4_45 (d : Nat) (h : check_7def60b050f4_45 d) (later : Nat) (le : d ≤ later) :
    check_7def60b050f4_45 later := reached_later h le
example : ¬ check_7def60b050f4_45 20220228 ∧ check_7def60b050f4_45 20220301 := by
  unfold check_7def60b050f4_45 reached
  decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第六十三条（节选）　本条例自2015年10月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f49e8eb3eca_63 := reached 20151001
theorem rule_7f49e8eb3eca_63 (d : Nat) (h : check_7f49e8eb3eca_63 d) (later : Nat) (le : d ≤ later) :
    check_7f49e8eb3eca_63 later := reached_later h le
example : ¬ check_7f49e8eb3eca_63 20150930 ∧ check_7f49e8eb3eca_63 20151001 := by
  unfold check_7f49e8eb3eca_63 reached
  decide

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第二十八条（节选）　本规定自2022年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bddd17f4d7f_28 := reached 20220101
theorem rule_0bddd17f4d7f_28 (d : Nat) (h : check_0bddd17f4d7f_28 d) (later : Nat) (le : d ≤ later) :
    check_0bddd17f4d7f_28 later := reached_later h le
example : ¬ check_0bddd17f4d7f_28 20211231 ∧ check_0bddd17f4d7f_28 20220101 := by
  unfold check_0bddd17f4d7f_28 reached
  decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第五十八条（节选）　本条例自2019年11月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78c65d315673_58 := reached 20191101
theorem rule_78c65d315673_58 (d : Nat) (h : check_78c65d315673_58 d) (later : Nat) (le : d ≤ later) :
    check_78c65d315673_58 later := reached_later h le
example : ¬ check_78c65d315673_58 20191031 ∧ check_78c65d315673_58 20191101 := by
  unfold check_78c65d315673_58 reached
  decide

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第六十四条（节选）　本规定自2007年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96bfb17d468d_64 := reached 20070101
theorem rule_96bfb17d468d_64 (d : Nat) (h : check_96bfb17d468d_64 d) (later : Nat) (le : d ≤ later) :
    check_96bfb17d468d_64 later := reached_later h le
example : ¬ check_96bfb17d468d_64 20061231 ∧ check_96bfb17d468d_64 20070101 := by
  unfold check_96bfb17d468d_64 reached
  decide

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第五十二条（节选）　本条例自2022年3月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_139a36455d9b_52 := reached 20220301
theorem rule_139a36455d9b_52 (d : Nat) (h : check_139a36455d9b_52 d) (later : Nat) (le : d ≤ later) :
    check_139a36455d9b_52 later := reached_later h le
example : ¬ check_139a36455d9b_52 20220228 ∧ check_139a36455d9b_52 20220301 := by
  unfold check_139a36455d9b_52 reached
  decide

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第三十九条（节选）　本条例自2021年9月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c057acaf272e_39 := reached 20210901
theorem rule_c057acaf272e_39 (d : Nat) (h : check_c057acaf272e_39 d) (later : Nat) (le : d ≤ later) :
    check_c057acaf272e_39 later := reached_later h le
example : ¬ check_c057acaf272e_39 20210831 ∧ check_c057acaf272e_39 20210901 := by
  unfold check_c057acaf272e_39 reached
  decide

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第六十条（节选）　本条例自2012年5月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec3525720597_60 := reached 20120501
theorem rule_ec3525720597_60 (d : Nat) (h : check_ec3525720597_60 d) (later : Nat) (le : d ≤ later) :
    check_ec3525720597_60 later := reached_later h le
example : ¬ check_ec3525720597_60 20120430 ∧ check_ec3525720597_60 20120501 := by
  unfold check_ec3525720597_60 reached
  decide

end LocalLaw.Supplement
