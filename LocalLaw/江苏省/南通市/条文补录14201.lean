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

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第四十二条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc288d5eb02b_42 := reached 20180801
theorem rule_dc288d5eb02b_42 (d : Nat) (h : check_dc288d5eb02b_42 d) (later : Nat) (le : d ≤ later) :
    check_dc288d5eb02b_42 later := reached_later h le
example : ¬ check_dc288d5eb02b_42 20180731 ∧ check_dc288d5eb02b_42 20180801 := by
  unfold check_dc288d5eb02b_42 reached
  decide

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第二十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2046ba81427_24 (published day : Nat) := reached published day
theorem rule_c2046ba81427_24 (published d later : Nat) (h : check_c2046ba81427_24 published d) (le : d ≤ later) :
    check_c2046ba81427_24 published later := reached_later h le
example : ¬ check_c2046ba81427_24 20240229 20240228 := by
  unfold check_c2046ba81427_24 reached
  decide
example : check_c2046ba81427_24 20240229 20240229 ∧ check_c2046ba81427_24 20240229 20240301 := by
  unfold check_c2046ba81427_24 reached
  decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第六十一条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2af68e9d832a_61 := reached 20201001
theorem rule_2af68e9d832a_61 (d : Nat) (h : check_2af68e9d832a_61 d) (later : Nat) (le : d ≤ later) :
    check_2af68e9d832a_61 later := reached_later h le
example : ¬ check_2af68e9d832a_61 20200930 ∧ check_2af68e9d832a_61 20201001 := by
  unfold check_2af68e9d832a_61 reached
  decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十九条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87603b381bc0_69 := reached 20160501
theorem rule_87603b381bc0_69 (d : Nat) (h : check_87603b381bc0_69 d) (later : Nat) (le : d ≤ later) :
    check_87603b381bc0_69 later := reached_later h le
example : ¬ check_87603b381bc0_69 20160430 ∧ check_87603b381bc0_69 20160501 := by
  unfold check_87603b381bc0_69 reached
  decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第四十六条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3024b1473153_46 := reached 20261101
theorem rule_3024b1473153_46 (d : Nat) (h : check_3024b1473153_46 d) (later : Nat) (le : d ≤ later) :
    check_3024b1473153_46 later := reached_later h le
example : ¬ check_3024b1473153_46 20261031 ∧ check_3024b1473153_46 20261101 := by
  unfold check_3024b1473153_46 reached
  decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第三十一条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2a012d66b7d_31 := reached 20230301
theorem rule_e2a012d66b7d_31 (d : Nat) (h : check_e2a012d66b7d_31 d) (later : Nat) (le : d ≤ later) :
    check_e2a012d66b7d_31 later := reached_later h le
example : ¬ check_e2a012d66b7d_31 20230228 ∧ check_e2a012d66b7d_31 20230301 := by
  unfold check_e2a012d66b7d_31 reached
  decide

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第四十一条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1aff33edb91e_41 := reached 20220601
theorem rule_1aff33edb91e_41 (d : Nat) (h : check_1aff33edb91e_41 d) (later : Nat) (le : d ≤ later) :
    check_1aff33edb91e_41 later := reached_later h le
example : ¬ check_1aff33edb91e_41 20220531 ∧ check_1aff33edb91e_41 20220601 := by
  unfold check_1aff33edb91e_41 reached
  decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第六十八条（节选）　本条例自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce0b4a0c23b1_68 := reached 20230201
theorem rule_ce0b4a0c23b1_68 (d : Nat) (h : check_ce0b4a0c23b1_68 d) (later : Nat) (le : d ≤ later) :
    check_ce0b4a0c23b1_68 later := reached_later h le
example : ¬ check_ce0b4a0c23b1_68 20230131 ∧ check_ce0b4a0c23b1_68 20230201 := by
  unfold check_ce0b4a0c23b1_68 reached
  decide

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第三十五条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39f3af7ad3ce_35 := reached 20180301
theorem rule_39f3af7ad3ce_35 (d : Nat) (h : check_39f3af7ad3ce_35 d) (later : Nat) (le : d ≤ later) :
    check_39f3af7ad3ce_35 later := reached_later h le
example : ¬ check_39f3af7ad3ce_35 20180228 ∧ check_39f3af7ad3ce_35 20180301 := by
  unfold check_39f3af7ad3ce_35 reached
  decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第四十八条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3db6795d574_48 := reached 20161201
theorem rule_a3db6795d574_48 (d : Nat) (h : check_a3db6795d574_48 d) (later : Nat) (le : d ≤ later) :
    check_a3db6795d574_48 later := reached_later h le
example : ¬ check_a3db6795d574_48 20161130 ∧ check_a3db6795d574_48 20161201 := by
  unfold check_a3db6795d574_48 reached
  decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第十八条（节选）　本规定自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e454b7ad512_18 := reached 20250301
theorem rule_7e454b7ad512_18 (d : Nat) (h : check_7e454b7ad512_18 d) (later : Nat) (le : d ≤ later) :
    check_7e454b7ad512_18 later := reached_later h le
example : ¬ check_7e454b7ad512_18 20250228 ∧ check_7e454b7ad512_18 20250301 := by
  unfold check_7e454b7ad512_18 reached
  decide

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第十八条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4888f7058ec_18 := reached 20191001
theorem rule_e4888f7058ec_18 (d : Nat) (h : check_e4888f7058ec_18 d) (later : Nat) (le : d ≤ later) :
    check_e4888f7058ec_18 later := reached_later h le
example : ¬ check_e4888f7058ec_18 20190930 ∧ check_e4888f7058ec_18 20191001 := by
  unfold check_e4888f7058ec_18 reached
  decide

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十九条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e331550be6ae_39 := reached 20210901
theorem rule_e331550be6ae_39 (d : Nat) (h : check_e331550be6ae_39 d) (later : Nat) (le : d ≤ later) :
    check_e331550be6ae_39 later := reached_later h le
example : ¬ check_e331550be6ae_39 20210831 ∧ check_e331550be6ae_39 20210901 := by
  unfold check_e331550be6ae_39 reached
  decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第六十一条（节选）　本条例自2022年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_512384e65fdf_61 := reached 20220201
theorem rule_512384e65fdf_61 (d : Nat) (h : check_512384e65fdf_61 d) (later : Nat) (le : d ≤ later) :
    check_512384e65fdf_61 later := reached_later h le
example : ¬ check_512384e65fdf_61 20220131 ∧ check_512384e65fdf_61 20220201 := by
  unfold check_512384e65fdf_61 reached
  decide

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第二十五条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ff9306daebf_25 := reached 20210501
theorem rule_8ff9306daebf_25 (d : Nat) (h : check_8ff9306daebf_25 d) (later : Nat) (le : d ≤ later) :
    check_8ff9306daebf_25 later := reached_later h le
example : ¬ check_8ff9306daebf_25 20210430 ∧ check_8ff9306daebf_25 20210501 := by
  unfold check_8ff9306daebf_25 reached
  decide

end LocalLaw.Supplement
