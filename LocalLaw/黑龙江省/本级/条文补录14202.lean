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

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第四十五条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_745591c921d2_45 := reached 20240301
theorem rule_745591c921d2_45 (d : Nat) (h : check_745591c921d2_45 d) (later : Nat) (le : d ≤ later) :
    check_745591c921d2_45 later := reached_later h le
example : ¬ check_745591c921d2_45 20240229 ∧ check_745591c921d2_45 20240301 := by
  unfold check_745591c921d2_45 reached
  decide

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二十八条（节选）　本条例自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbb87c3a9025_28 := reached 19980301
theorem rule_dbb87c3a9025_28 (d : Nat) (h : check_dbb87c3a9025_28 d) (later : Nat) (le : d ≤ later) :
    check_dbb87c3a9025_28 later := reached_later h le
example : ¬ check_dbb87c3a9025_28 19980228 ∧ check_dbb87c3a9025_28 19980301 := by
  unfold check_dbb87c3a9025_28 reached
  decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百五十七条（节选）　本条例自2015年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3f68cd1e21b_157 := reached 20150401
theorem rule_d3f68cd1e21b_157 (d : Nat) (h : check_d3f68cd1e21b_157 d) (later : Nat) (le : d ≤ later) :
    check_d3f68cd1e21b_157 later := reached_later h le
example : ¬ check_d3f68cd1e21b_157 20150331 ∧ check_d3f68cd1e21b_157 20150401 := by
  unfold check_d3f68cd1e21b_157 reached
  decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第八十八条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12453068b92d_88 := reached 20161001
theorem rule_12453068b92d_88 (d : Nat) (h : check_12453068b92d_88 d) (later : Nat) (le : d ≤ later) :
    check_12453068b92d_88 later := reached_later h le
example : ¬ check_12453068b92d_88 20160930 ∧ check_12453068b92d_88 20161001 := by
  unfold check_12453068b92d_88 reached
  decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第五十四条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1189bf0ba1b8_54 := reached 20220101
theorem rule_1189bf0ba1b8_54 (d : Nat) (h : check_1189bf0ba1b8_54 d) (later : Nat) (le : d ≤ later) :
    check_1189bf0ba1b8_54 later := reached_later h le
example : ¬ check_1189bf0ba1b8_54 20211231 ∧ check_1189bf0ba1b8_54 20220101 := by
  unfold check_1189bf0ba1b8_54 reached
  decide

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第四十五条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f772b2d3d01d_45 := reached 20081201
theorem rule_f772b2d3d01d_45 (d : Nat) (h : check_f772b2d3d01d_45 d) (later : Nat) (le : d ≤ later) :
    check_f772b2d3d01d_45 later := reached_later h le
example : ¬ check_f772b2d3d01d_45 20081130 ∧ check_f772b2d3d01d_45 20081201 := by
  unfold check_f772b2d3d01d_45 reached
  decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第五十四条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8120980145dc_54 := reached 20120301
theorem rule_8120980145dc_54 (d : Nat) (h : check_8120980145dc_54 d) (later : Nat) (le : d ≤ later) :
    check_8120980145dc_54 later := reached_later h le
example : ¬ check_8120980145dc_54 20120229 ∧ check_8120980145dc_54 20120301 := by
  unfold check_8120980145dc_54 reached
  decide

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第四十三条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ca64c738f2d_43 := reached 20161001
theorem rule_6ca64c738f2d_43 (d : Nat) (h : check_6ca64c738f2d_43 d) (later : Nat) (le : d ≤ later) :
    check_6ca64c738f2d_43 later := reached_later h le
example : ¬ check_6ca64c738f2d_43 20160930 ∧ check_6ca64c738f2d_43 20161001 := by
  unfold check_6ca64c738f2d_43 reached
  decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第五十三条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cc466d56f62_53 := reached 20211001
theorem rule_8cc466d56f62_53 (d : Nat) (h : check_8cc466d56f62_53 d) (later : Nat) (le : d ≤ later) :
    check_8cc466d56f62_53 later := reached_later h le
example : ¬ check_8cc466d56f62_53 20210930 ∧ check_8cc466d56f62_53 20211001 := by
  unfold check_8cc466d56f62_53 reached
  decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第五十四条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41a05fc83c29_54 := reached 20140101
theorem rule_41a05fc83c29_54 (d : Nat) (h : check_41a05fc83c29_54 d) (later : Nat) (le : d ≤ later) :
    check_41a05fc83c29_54 later := reached_later h le
example : ¬ check_41a05fc83c29_54 20131231 ∧ check_41a05fc83c29_54 20140101 := by
  unfold check_41a05fc83c29_54 reached
  decide

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第十七条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_baa0f220def7_17 := reached 20150301
theorem rule_baa0f220def7_17 (d : Nat) (h : check_baa0f220def7_17 d) (later : Nat) (le : d ≤ later) :
    check_baa0f220def7_17 later := reached_later h le
example : ¬ check_baa0f220def7_17 20150228 ∧ check_baa0f220def7_17 20150301 := by
  unfold check_baa0f220def7_17 reached
  decide

end LocalLaw.Supplement
