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

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第十五条（节选）　本规定自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3f05af6d4be_15 := reached 20200501
theorem rule_a3f05af6d4be_15 (d : Nat) (h : check_a3f05af6d4be_15 d) (later : Nat) (le : d ≤ later) :
    check_a3f05af6d4be_15 later := reached_later h le
example : ¬ check_a3f05af6d4be_15 20200430 ∧ check_a3f05af6d4be_15 20200501 := by
  unfold check_a3f05af6d4be_15 reached
  decide

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第三十条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c10fbd45c80_30 := reached 20221001
theorem rule_5c10fbd45c80_30 (d : Nat) (h : check_5c10fbd45c80_30 d) (later : Nat) (le : d ≤ later) :
    check_5c10fbd45c80_30 later := reached_later h le
example : ¬ check_5c10fbd45c80_30 20220930 ∧ check_5c10fbd45c80_30 20221001 := by
  unfold check_5c10fbd45c80_30 reached
  decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第七十五条（节选）　本条例自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1483ca679844_75 := reached 20100401
theorem rule_1483ca679844_75 (d : Nat) (h : check_1483ca679844_75 d) (later : Nat) (le : d ≤ later) :
    check_1483ca679844_75 later := reached_later h le
example : ¬ check_1483ca679844_75 20100331 ∧ check_1483ca679844_75 20100401 := by
  unfold check_1483ca679844_75 reached
  decide

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第二十九条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_807c81afc841_29 := reached 20090301
theorem rule_807c81afc841_29 (d : Nat) (h : check_807c81afc841_29 d) (later : Nat) (le : d ≤ later) :
    check_807c81afc841_29 later := reached_later h le
example : ¬ check_807c81afc841_29 20090228 ∧ check_807c81afc841_29 20090301 := by
  unfold check_807c81afc841_29 reached
  decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第五十一条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd6c3d1270a5_51 := reached 20061201
theorem rule_cd6c3d1270a5_51 (d : Nat) (h : check_cd6c3d1270a5_51 d) (later : Nat) (le : d ≤ later) :
    check_cd6c3d1270a5_51 later := reached_later h le
example : ¬ check_cd6c3d1270a5_51 20061130 ∧ check_cd6c3d1270a5_51 20061201 := by
  unfold check_cd6c3d1270a5_51 reached
  decide

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二十七条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80080adb45c9_27 := reached 20110201
theorem rule_80080adb45c9_27 (d : Nat) (h : check_80080adb45c9_27 d) (later : Nat) (le : d ≤ later) :
    check_80080adb45c9_27 later := reached_later h le
example : ¬ check_80080adb45c9_27 20110131 ∧ check_80080adb45c9_27 20110201 := by
  unfold check_80080adb45c9_27 reached
  decide

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第三十二条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41ed45dc8920_32 := reached 20230301
theorem rule_41ed45dc8920_32 (d : Nat) (h : check_41ed45dc8920_32 d) (later : Nat) (le : d ≤ later) :
    check_41ed45dc8920_32 later := reached_later h le
example : ¬ check_41ed45dc8920_32 20230228 ∧ check_41ed45dc8920_32 20230301 := by
  unfold check_41ed45dc8920_32 reached
  decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第六十九条（节选）　本条例自2001年4月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93fd6904b1ab_69 := reached 20010415
theorem rule_93fd6904b1ab_69 (d : Nat) (h : check_93fd6904b1ab_69 d) (later : Nat) (le : d ≤ later) :
    check_93fd6904b1ab_69 later := reached_later h le
example : ¬ check_93fd6904b1ab_69 20010414 ∧ check_93fd6904b1ab_69 20010415 := by
  unfold check_93fd6904b1ab_69 reached
  decide

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第五十一条（节选）　本条例自2025年6月18日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a86ba00de2b_51 := reached 20250618
theorem rule_1a86ba00de2b_51 (d : Nat) (h : check_1a86ba00de2b_51 d) (later : Nat) (le : d ≤ later) :
    check_1a86ba00de2b_51 later := reached_later h le
example : ¬ check_1a86ba00de2b_51 20250617 ∧ check_1a86ba00de2b_51 20250618 := by
  unfold check_1a86ba00de2b_51 reached
  decide

/- 《汕头市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
原文节选
第十一条（节选）　本办法自2001年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86be86dab0b2_11 := reached 20011201
theorem rule_86be86dab0b2_11 (d : Nat) (h : check_86be86dab0b2_11 d) (later : Nat) (le : d ≤ later) :
    check_86be86dab0b2_11 later := reached_later h le
example : ¬ check_86be86dab0b2_11 20011130 ∧ check_86be86dab0b2_11 20011201 := by
  unfold check_86be86dab0b2_11 reached
  decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第四十条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b08768e9fe3f_40 := reached 20081001
theorem rule_b08768e9fe3f_40 (d : Nat) (h : check_b08768e9fe3f_40 d) (later : Nat) (le : d ≤ later) :
    check_b08768e9fe3f_40 later := reached_later h le
example : ¬ check_b08768e9fe3f_40 20080930 ∧ check_b08768e9fe3f_40 20081001 := by
  unfold check_b08768e9fe3f_40 reached
  decide

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第四十一条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c67d4ab7ea2_41 := reached 20100901
theorem rule_5c67d4ab7ea2_41 (d : Nat) (h : check_5c67d4ab7ea2_41 d) (later : Nat) (le : d ≤ later) :
    check_5c67d4ab7ea2_41 later := reached_later h le
example : ¬ check_5c67d4ab7ea2_41 20100831 ∧ check_5c67d4ab7ea2_41 20100901 := by
  unfold check_5c67d4ab7ea2_41 reached
  decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第三十四条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2babab9d3f5_34 := reached 20061201
theorem rule_a2babab9d3f5_34 (d : Nat) (h : check_a2babab9d3f5_34 d) (later : Nat) (le : d ≤ later) :
    check_a2babab9d3f5_34 later := reached_later h le
example : ¬ check_a2babab9d3f5_34 20061130 ∧ check_a2babab9d3f5_34 20061201 := by
  unfold check_a2babab9d3f5_34 reached
  decide

end LocalLaw.Supplement
