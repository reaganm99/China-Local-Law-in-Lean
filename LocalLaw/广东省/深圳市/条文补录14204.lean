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

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第四十二条（节选）　本规定自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abd9cb42a643_42 := reached 20100101
theorem rule_abd9cb42a643_42 (d : Nat) (h : check_abd9cb42a643_42 d) (later : Nat) (le : d ≤ later) :
    check_abd9cb42a643_42 later := reached_later h le
example : ¬ check_abd9cb42a643_42 20091231 ∧ check_abd9cb42a643_42 20100101 := by
  unfold check_abd9cb42a643_42 reached
  decide

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第三十九条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c4d338f2d56_39 := reached 20020101
theorem rule_4c4d338f2d56_39 (d : Nat) (h : check_4c4d338f2d56_39 d) (later : Nat) (le : d ≤ later) :
    check_4c4d338f2d56_39 later := reached_later h le
example : ¬ check_4c4d338f2d56_39 20011231 ∧ check_4c4d338f2d56_39 20020101 := by
  unfold check_4c4d338f2d56_39 reached
  decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第六十一条（节选）　本条例自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7257f4aa1490_61 := reached 20100701
theorem rule_7257f4aa1490_61 (d : Nat) (h : check_7257f4aa1490_61 d) (later : Nat) (le : d ≤ later) :
    check_7257f4aa1490_61 later := reached_later h le
example : ¬ check_7257f4aa1490_61 20100630 ∧ check_7257f4aa1490_61 20100701 := by
  unfold check_7257f4aa1490_61 reached
  decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第五十六条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e77d893e5646_56 := reached 20040101
theorem rule_e77d893e5646_56 (d : Nat) (h : check_e77d893e5646_56 d) (later : Nat) (le : d ≤ later) :
    check_e77d893e5646_56 later := reached_later h le
example : ¬ check_e77d893e5646_56 20031231 ∧ check_e77d893e5646_56 20040101 := by
  unfold check_e77d893e5646_56 reached
  decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十九条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eed50226ea34_89 := reached 20160701
theorem rule_eed50226ea34_89 (d : Nat) (h : check_eed50226ea34_89 d) (later : Nat) (le : d ≤ later) :
    check_eed50226ea34_89 later := reached_later h le
example : ¬ check_eed50226ea34_89 20160630 ∧ check_eed50226ea34_89 20160701 := by
  unfold check_eed50226ea34_89 reached
  decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第六十五条（节选）　本条例自2005年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63f3a9233628_65 := reached 20050401
theorem rule_63f3a9233628_65 (d : Nat) (h : check_63f3a9233628_65 d) (later : Nat) (le : d ≤ later) :
    check_63f3a9233628_65 later := reached_later h le
example : ¬ check_63f3a9233628_65 20050331 ∧ check_63f3a9233628_65 20050401 := by
  unfold check_63f3a9233628_65 reached
  decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第六十四条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_622b7411ad0a_64 := reached 20090801
theorem rule_622b7411ad0a_64 (d : Nat) (h : check_622b7411ad0a_64 d) (later : Nat) (le : d ≤ later) :
    check_622b7411ad0a_64 later := reached_later h le
example : ¬ check_622b7411ad0a_64 20090731 ∧ check_622b7411ad0a_64 20090801 := by
  unfold check_622b7411ad0a_64 reached
  decide

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第二十三条（节选）　本办法自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_121760d8b423_23 := reached 20120501
theorem rule_121760d8b423_23 (d : Nat) (h : check_121760d8b423_23 d) (later : Nat) (le : d ≤ later) :
    check_121760d8b423_23 later := reached_later h le
example : ¬ check_121760d8b423_23 20120430 ∧ check_121760d8b423_23 20120501 := by
  unfold check_121760d8b423_23 reached
  decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第五十五条（节选）　本办法自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0607738a13c_55 := reached 20090801
theorem rule_e0607738a13c_55 (d : Nat) (h : check_e0607738a13c_55 d) (later : Nat) (le : d ≤ later) :
    check_e0607738a13c_55 later := reached_later h le
example : ¬ check_e0607738a13c_55 20090731 ∧ check_e0607738a13c_55 20090801 := by
  unfold check_e0607738a13c_55 reached
  decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第五十七条（节选）　本办法自2008年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e380eab44db_57 := reached 20080801
theorem rule_9e380eab44db_57 (d : Nat) (h : check_9e380eab44db_57 d) (later : Nat) (le : d ≤ later) :
    check_9e380eab44db_57 later := reached_later h le
example : ¬ check_9e380eab44db_57 20080731 ∧ check_9e380eab44db_57 20080801 := by
  unfold check_9e380eab44db_57 reached
  decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第三十二条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fc50242d53c_32 := reached 20090101
theorem rule_8fc50242d53c_32 (d : Nat) (h : check_8fc50242d53c_32 d) (later : Nat) (le : d ≤ later) :
    check_8fc50242d53c_32 later := reached_later h le
example : ¬ check_8fc50242d53c_32 20081231 ∧ check_8fc50242d53c_32 20090101 := by
  unfold check_8fc50242d53c_32 reached
  decide

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第十三条（节选）　本规定自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74ddd4c36ca9_13 := reached 20070901
theorem rule_74ddd4c36ca9_13 (d : Nat) (h : check_74ddd4c36ca9_13 d) (later : Nat) (le : d ≤ later) :
    check_74ddd4c36ca9_13 later := reached_later h le
example : ¬ check_74ddd4c36ca9_13 20070831 ∧ check_74ddd4c36ca9_13 20070901 := by
  unfold check_74ddd4c36ca9_13 reached
  decide

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第四十条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_520bbccb31f3_40 := reached 20091001
theorem rule_520bbccb31f3_40 (d : Nat) (h : check_520bbccb31f3_40 d) (later : Nat) (le : d ≤ later) :
    check_520bbccb31f3_40 later := reached_later h le
example : ¬ check_520bbccb31f3_40 20090930 ∧ check_520bbccb31f3_40 20091001 := by
  unfold check_520bbccb31f3_40 reached
  decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十九条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5ff2b8418a7_59 := reached 20090501
theorem rule_f5ff2b8418a7_59 (d : Nat) (h : check_f5ff2b8418a7_59 d) (later : Nat) (le : d ≤ later) :
    check_f5ff2b8418a7_59 later := reached_later h le
example : ¬ check_f5ff2b8418a7_59 20090430 ∧ check_f5ff2b8418a7_59 20090501 := by
  unfold check_f5ff2b8418a7_59 reached
  decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第七十一条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_160e86615b3c_71 := reached 20050901
theorem rule_160e86615b3c_71 (d : Nat) (h : check_160e86615b3c_71 d) (later : Nat) (le : d ≤ later) :
    check_160e86615b3c_71 later := reached_later h le
example : ¬ check_160e86615b3c_71 20050831 ∧ check_160e86615b3c_71 20050901 := by
  unfold check_160e86615b3c_71 reached
  decide

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第三十九条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea2de79a9e9e_39 := reached 20021001
theorem rule_ea2de79a9e9e_39 (d : Nat) (h : check_ea2de79a9e9e_39 d) (later : Nat) (le : d ≤ later) :
    check_ea2de79a9e9e_39 later := reached_later h le
example : ¬ check_ea2de79a9e9e_39 20020930 ∧ check_ea2de79a9e9e_39 20021001 := by
  unfold check_ea2de79a9e9e_39 reached
  decide

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十九条（节选）　本规定自2008年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfaa6934c8e3_19 := reached 20080801
theorem rule_dfaa6934c8e3_19 (d : Nat) (h : check_dfaa6934c8e3_19 d) (later : Nat) (le : d ≤ later) :
    check_dfaa6934c8e3_19 later := reached_later h le
example : ¬ check_dfaa6934c8e3_19 20080731 ∧ check_dfaa6934c8e3_19 20080801 := by
  unfold check_dfaa6934c8e3_19 reached
  decide

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第四十条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7dfff63d680e_40 := reached 20030701
theorem rule_7dfff63d680e_40 (d : Nat) (h : check_7dfff63d680e_40 d) (later : Nat) (le : d ≤ later) :
    check_7dfff63d680e_40 later := reached_later h le
example : ¬ check_7dfff63d680e_40 20030630 ∧ check_7dfff63d680e_40 20030701 := by
  unfold check_7dfff63d680e_40 reached
  decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第五十二条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbe905faf8ac_52 := reached 20050301
theorem rule_cbe905faf8ac_52 (d : Nat) (h : check_cbe905faf8ac_52 d) (later : Nat) (le : d ≤ later) :
    check_cbe905faf8ac_52 later := reached_later h le
example : ¬ check_cbe905faf8ac_52 20050228 ∧ check_cbe905faf8ac_52 20050301 := by
  unfold check_cbe905faf8ac_52 reached
  decide

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第五十七条（节选）　本条例自2003年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8df6aa54308_57 := reached 20030801
theorem rule_b8df6aa54308_57 (d : Nat) (h : check_b8df6aa54308_57 d) (later : Nat) (le : d ≤ later) :
    check_b8df6aa54308_57 later := reached_later h le
example : ¬ check_b8df6aa54308_57 20030731 ∧ check_b8df6aa54308_57 20030801 := by
  unfold check_b8df6aa54308_57 reached
  decide

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第三十三条（节选）　本条例自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cff8faa8eba1_33 := reached 20070501
theorem rule_cff8faa8eba1_33 (d : Nat) (h : check_cff8faa8eba1_33 d) (later : Nat) (le : d ≤ later) :
    check_cff8faa8eba1_33 later := reached_later h le
example : ¬ check_cff8faa8eba1_33 20070430 ∧ check_cff8faa8eba1_33 20070501 := by
  unfold check_cff8faa8eba1_33 reached
  decide

end LocalLaw.Supplement
