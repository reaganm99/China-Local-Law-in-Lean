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

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第六十五条（节选）　本条例自2016年4月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e412f7978218_65 := reached 20160415
theorem rule_e412f7978218_65 (d : Nat) (h : check_e412f7978218_65 d) (later : Nat) (le : d ≤ later) :
    check_e412f7978218_65 later := reached_later h le
example : ¬ check_e412f7978218_65 20160414 ∧ check_e412f7978218_65 20160415 := by
  unfold check_e412f7978218_65 reached
  decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第二十八条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e6147f04e90_28 := reached 20190301
theorem rule_2e6147f04e90_28 (d : Nat) (h : check_2e6147f04e90_28 d) (later : Nat) (le : d ≤ later) :
    check_2e6147f04e90_28 later := reached_later h le
example : ¬ check_2e6147f04e90_28 20190228 ∧ check_2e6147f04e90_28 20190301 := by
  unfold check_2e6147f04e90_28 reached
  decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第三十九条（节选）　本规定自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_839a5fcdf7d8_39 := reached 20201101
theorem rule_839a5fcdf7d8_39 (d : Nat) (h : check_839a5fcdf7d8_39 d) (later : Nat) (le : d ≤ later) :
    check_839a5fcdf7d8_39 later := reached_later h le
example : ¬ check_839a5fcdf7d8_39 20201031 ∧ check_839a5fcdf7d8_39 20201101 := by
  unfold check_839a5fcdf7d8_39 reached
  decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第三十八条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a584eab4605a_38 := reached 20170301
theorem rule_a584eab4605a_38 (d : Nat) (h : check_a584eab4605a_38 d) (later : Nat) (le : d ≤ later) :
    check_a584eab4605a_38 later := reached_later h le
example : ¬ check_a584eab4605a_38 20170228 ∧ check_a584eab4605a_38 20170301 := by
  unfold check_a584eab4605a_38 reached
  decide

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第三十二条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81adc6cd3826_32 := reached 20200301
theorem rule_81adc6cd3826_32 (d : Nat) (h : check_81adc6cd3826_32 d) (later : Nat) (le : d ≤ later) :
    check_81adc6cd3826_32 later := reached_later h le
example : ¬ check_81adc6cd3826_32 20200229 ∧ check_81adc6cd3826_32 20200301 := by
  unfold check_81adc6cd3826_32 reached
  decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文节选
第二十二条（节选）　本规定自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dcc52cd1a220_22 := reached 20220301
theorem rule_dcc52cd1a220_22 (d : Nat) (h : check_dcc52cd1a220_22 d) (later : Nat) (le : d ≤ later) :
    check_dcc52cd1a220_22 later := reached_later h le
example : ¬ check_dcc52cd1a220_22 20220228 ∧ check_dcc52cd1a220_22 20220301 := by
  unfold check_dcc52cd1a220_22 reached
  decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第六十一条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_515ba591fc22_61 := reached 20190701
theorem rule_515ba591fc22_61 (d : Nat) (h : check_515ba591fc22_61 d) (later : Nat) (le : d ≤ later) :
    check_515ba591fc22_61 later := reached_later h le
example : ¬ check_515ba591fc22_61 20190630 ∧ check_515ba591fc22_61 20190701 := by
  unfold check_515ba591fc22_61 reached
  decide

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第三十三条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e73df4ca2105_33 := reached 20180301
theorem rule_e73df4ca2105_33 (d : Nat) (h : check_e73df4ca2105_33 d) (later : Nat) (le : d ≤ later) :
    check_e73df4ca2105_33 later := reached_later h le
example : ¬ check_e73df4ca2105_33 20180228 ∧ check_e73df4ca2105_33 20180301 := by
  unfold check_e73df4ca2105_33 reached
  decide

end LocalLaw.Supplement
