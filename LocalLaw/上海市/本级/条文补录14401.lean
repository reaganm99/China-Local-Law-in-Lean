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

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十八条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_081afdb5775d_58 := reached 20210501
theorem rule_081afdb5775d_58 (d : Nat) (h : check_081afdb5775d_58 d) (later : Nat) (le : d ≤ later) :
    check_081afdb5775d_58 later := reached_later h le
example : ¬ check_081afdb5775d_58 20210430 ∧ check_081afdb5775d_58 20210501 := by
  unfold check_081afdb5775d_58 reached
  decide

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第二十六条（节选）　本条例自2001年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_911c981b2ee7_26 := reached 20010901
theorem rule_911c981b2ee7_26 (d : Nat) (h : check_911c981b2ee7_26 d) (later : Nat) (le : d ≤ later) :
    check_911c981b2ee7_26 later := reached_later h le
example : ¬ check_911c981b2ee7_26 20010831 ∧ check_911c981b2ee7_26 20010901 := by
  unfold check_911c981b2ee7_26 reached
  decide

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第八十五条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ebc060a6c84f_85 := reached 20201101
theorem rule_ebc060a6c84f_85 (d : Nat) (h : check_ebc060a6c84f_85 d) (later : Nat) (le : d ≤ later) :
    check_ebc060a6c84f_85 later := reached_later h le
example : ¬ check_ebc060a6c84f_85 20201031 ∧ check_ebc060a6c84f_85 20201101 := by
  unfold check_ebc060a6c84f_85 reached
  decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第一百零九条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cf39f0bccc5_109 := reached 20141001
theorem rule_8cf39f0bccc5_109 (d : Nat) (h : check_8cf39f0bccc5_109 d) (later : Nat) (le : d ≤ later) :
    check_8cf39f0bccc5_109 later := reached_later h le
example : ¬ check_8cf39f0bccc5_109 20140930 ∧ check_8cf39f0bccc5_109 20141001 := by
  unfold check_8cf39f0bccc5_109 reached
  decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第六十六条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28c4a859cadc_66 := reached 20161101
theorem rule_28c4a859cadc_66 (d : Nat) (h : check_28c4a859cadc_66 d) (later : Nat) (le : d ≤ later) :
    check_28c4a859cadc_66 later := reached_later h le
example : ¬ check_28c4a859cadc_66 20161031 ∧ check_28c4a859cadc_66 20161101 := by
  unfold check_28c4a859cadc_66 reached
  decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第四十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7efc45a17005_48 := reached 20170101
theorem rule_7efc45a17005_48 (d : Nat) (h : check_7efc45a17005_48 d) (later : Nat) (le : d ≤ later) :
    check_7efc45a17005_48 later := reached_later h le
example : ¬ check_7efc45a17005_48 20161231 ∧ check_7efc45a17005_48 20170101 := by
  unfold check_7efc45a17005_48 reached
  decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第七十八条（节选）　本条例自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fa2c991aff9_78 := reached 20100401
theorem rule_7fa2c991aff9_78 (d : Nat) (h : check_7fa2c991aff9_78 d) (later : Nat) (le : d ≤ later) :
    check_7fa2c991aff9_78 later := reached_later h le
example : ¬ check_7fa2c991aff9_78 20100331 ∧ check_7fa2c991aff9_78 20100401 := by
  unfold check_7fa2c991aff9_78 reached
  decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第三十三条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ff6f9b14ffd_33 := reached 20160101
theorem rule_0ff6f9b14ffd_33 (d : Nat) (h : check_0ff6f9b14ffd_33 d) (later : Nat) (le : d ≤ later) :
    check_0ff6f9b14ffd_33 later := reached_later h le
example : ¬ check_0ff6f9b14ffd_33 20151231 ∧ check_0ff6f9b14ffd_33 20160101 := by
  unfold check_0ff6f9b14ffd_33 reached
  decide

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第四十条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b665fd80fd95_40 := reached 20110301
theorem rule_b665fd80fd95_40 (d : Nat) (h : check_b665fd80fd95_40 d) (later : Nat) (le : d ≤ later) :
    check_b665fd80fd95_40 later := reached_later h le
example : ¬ check_b665fd80fd95_40 20110228 ∧ check_b665fd80fd95_40 20110301 := by
  unfold check_b665fd80fd95_40 reached
  decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第六十条（节选）　本条例自2016年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65323869b786_60 := reached 20160401
theorem rule_65323869b786_60 (d : Nat) (h : check_65323869b786_60 d) (later : Nat) (le : d ≤ later) :
    check_65323869b786_60 later := reached_later h le
example : ¬ check_65323869b786_60 20160331 ∧ check_65323869b786_60 20160401 := by
  unfold check_65323869b786_60 reached
  decide

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第五十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cfdad18b2283_55 := reached 20220301
theorem rule_cfdad18b2283_55 (d : Nat) (h : check_cfdad18b2283_55 d) (later : Nat) (le : d ≤ later) :
    check_cfdad18b2283_55 later := reached_later h le
example : ¬ check_cfdad18b2283_55 20220228 ∧ check_cfdad18b2283_55 20220301 := by
  unfold check_cfdad18b2283_55 reached
  decide

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十九条（节选）　本条例自2025年9月29日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61edc11408c6_69 := reached 20250929
theorem rule_61edc11408c6_69 (d : Nat) (h : check_61edc11408c6_69 d) (later : Nat) (le : d ≤ later) :
    check_61edc11408c6_69 later := reached_later h le
example : ¬ check_61edc11408c6_69 20250928 ∧ check_61edc11408c6_69 20250929 := by
  unfold check_61edc11408c6_69 reached
  decide

end LocalLaw.Supplement
