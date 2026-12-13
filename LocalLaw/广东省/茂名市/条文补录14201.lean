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

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第七十六条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef6133525b40_76 := reached 20170501
theorem rule_ef6133525b40_76 (d : Nat) (h : check_ef6133525b40_76 d) (later : Nat) (le : d ≤ later) :
    check_ef6133525b40_76 later := reached_later h le
example : ¬ check_ef6133525b40_76 20170430 ∧ check_ef6133525b40_76 20170501 := by
  unfold check_ef6133525b40_76 reached
  decide

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第五十二条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b07f33457eb2_52 := reached 20240501
theorem rule_b07f33457eb2_52 (d : Nat) (h : check_b07f33457eb2_52 d) (later : Nat) (le : d ≤ later) :
    check_b07f33457eb2_52 later := reached_later h le
example : ¬ check_b07f33457eb2_52 20240430 ∧ check_b07f33457eb2_52 20240501 := by
  unfold check_b07f33457eb2_52 reached
  decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第四十五条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d84363101a41_45 := reached 20250101
theorem rule_d84363101a41_45 (d : Nat) (h : check_d84363101a41_45 d) (later : Nat) (le : d ≤ later) :
    check_d84363101a41_45 later := reached_later h le
example : ¬ check_d84363101a41_45 20241231 ∧ check_d84363101a41_45 20250101 := by
  unfold check_d84363101a41_45 reached
  decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第八十二条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b314c82ae9d_82 := reached 20190301
theorem rule_7b314c82ae9d_82 (d : Nat) (h : check_7b314c82ae9d_82 d) (later : Nat) (le : d ≤ later) :
    check_7b314c82ae9d_82 later := reached_later h le
example : ¬ check_7b314c82ae9d_82 20190228 ∧ check_7b314c82ae9d_82 20190301 := by
  unfold check_7b314c82ae9d_82 reached
  decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第五十五条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_666a5303770d_55 := reached 20210301
theorem rule_666a5303770d_55 (d : Nat) (h : check_666a5303770d_55 d) (later : Nat) (le : d ≤ later) :
    check_666a5303770d_55 later := reached_later h le
example : ¬ check_666a5303770d_55 20210228 ∧ check_666a5303770d_55 20210301 := by
  unfold check_666a5303770d_55 reached
  decide

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第二十二条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b644322a57e_22 := reached 20211001
theorem rule_5b644322a57e_22 (d : Nat) (h : check_5b644322a57e_22 d) (later : Nat) (le : d ≤ later) :
    check_5b644322a57e_22 later := reached_later h le
example : ¬ check_5b644322a57e_22 20210930 ∧ check_5b644322a57e_22 20211001 := by
  unfold check_5b644322a57e_22 reached
  decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第三十九条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7d9b1925f80_39 := reached 20220101
theorem rule_c7d9b1925f80_39 (d : Nat) (h : check_c7d9b1925f80_39 d) (later : Nat) (le : d ≤ later) :
    check_c7d9b1925f80_39 later := reached_later h le
example : ¬ check_c7d9b1925f80_39 20211231 ∧ check_c7d9b1925f80_39 20220101 := by
  unfold check_c7d9b1925f80_39 reached
  decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第四十六条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f70fd66c3ac_46 := reached 20190501
theorem rule_4f70fd66c3ac_46 (d : Nat) (h : check_4f70fd66c3ac_46 d) (later : Nat) (le : d ≤ later) :
    check_4f70fd66c3ac_46 later := reached_later h le
example : ¬ check_4f70fd66c3ac_46 20190430 ∧ check_4f70fd66c3ac_46 20190501 := by
  unfold check_4f70fd66c3ac_46 reached
  decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第五十四条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bec510dfbeb_54 := reached 20180901
theorem rule_1bec510dfbeb_54 (d : Nat) (h : check_1bec510dfbeb_54 d) (later : Nat) (le : d ≤ later) :
    check_1bec510dfbeb_54 later := reached_later h le
example : ¬ check_1bec510dfbeb_54 20180831 ∧ check_1bec510dfbeb_54 20180901 := by
  unfold check_1bec510dfbeb_54 reached
  decide

end LocalLaw.Supplement
