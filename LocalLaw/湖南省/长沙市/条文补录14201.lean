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

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第三十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b07c18552faf_32 := reached 20070101
theorem rule_b07c18552faf_32 (d : Nat) (h : check_b07c18552faf_32 d) (later : Nat) (le : d ≤ later) :
    check_b07c18552faf_32 later := reached_later h le
example : ¬ check_b07c18552faf_32 20061231 ∧ check_b07c18552faf_32 20070101 := by
  unfold check_b07c18552faf_32 reached
  decide

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第三十条（节选）　本办法自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_159bd244cdb1_30 := reached 20090101
theorem rule_159bd244cdb1_30 (d : Nat) (h : check_159bd244cdb1_30 d) (later : Nat) (le : d ≤ later) :
    check_159bd244cdb1_30 later := reached_later h le
example : ¬ check_159bd244cdb1_30 20081231 ∧ check_159bd244cdb1_30 20090101 := by
  unfold check_159bd244cdb1_30 reached
  decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第五十五条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d3b17c1168b_55 := reached 20090701
theorem rule_1d3b17c1168b_55 (d : Nat) (h : check_1d3b17c1168b_55 d) (later : Nat) (le : d ≤ later) :
    check_1d3b17c1168b_55 later := reached_later h le
example : ¬ check_1d3b17c1168b_55 20090630 ∧ check_1d3b17c1168b_55 20090701 := by
  unfold check_1d3b17c1168b_55 reached
  decide

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第四十二条（节选）　本条例自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cd18d6a2722_42 := reached 20041101
theorem rule_8cd18d6a2722_42 (d : Nat) (h : check_8cd18d6a2722_42 d) (later : Nat) (le : d ≤ later) :
    check_8cd18d6a2722_42 later := reached_later h le
example : ¬ check_8cd18d6a2722_42 20041031 ∧ check_8cd18d6a2722_42 20041101 := by
  unfold check_8cd18d6a2722_42 reached
  decide

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第三十一条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9d79e449f34_31 := reached 20110101
theorem rule_f9d79e449f34_31 (d : Nat) (h : check_f9d79e449f34_31 d) (later : Nat) (le : d ≤ later) :
    check_f9d79e449f34_31 later := reached_later h le
example : ¬ check_f9d79e449f34_31 20101231 ∧ check_f9d79e449f34_31 20110101 := by
  unfold check_f9d79e449f34_31 reached
  decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第五十四条（节选）　本条例自2009年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d905177eea96_54 := reached 20090401
theorem rule_d905177eea96_54 (d : Nat) (h : check_d905177eea96_54 d) (later : Nat) (le : d ≤ later) :
    check_d905177eea96_54 later := reached_later h le
example : ¬ check_d905177eea96_54 20090331 ∧ check_d905177eea96_54 20090401 := by
  unfold check_d905177eea96_54 reached
  decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第五十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_526bc4b7236d_50 := reached 20170101
theorem rule_526bc4b7236d_50 (d : Nat) (h : check_526bc4b7236d_50 d) (later : Nat) (le : d ≤ later) :
    check_526bc4b7236d_50 later := reached_later h le
example : ¬ check_526bc4b7236d_50 20161231 ∧ check_526bc4b7236d_50 20170101 := by
  unfold check_526bc4b7236d_50 reached
  decide

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第四十七条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_936d43f730bf_47 := reached 20110601
theorem rule_936d43f730bf_47 (d : Nat) (h : check_936d43f730bf_47 d) (later : Nat) (le : d ≤ later) :
    check_936d43f730bf_47 later := reached_later h le
example : ¬ check_936d43f730bf_47 20110531 ∧ check_936d43f730bf_47 20110601 := by
  unfold check_936d43f730bf_47 reached
  decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第五十一条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1bb891ad64f_51 := reached 20181001
theorem rule_d1bb891ad64f_51 (d : Nat) (h : check_d1bb891ad64f_51 d) (later : Nat) (le : d ≤ later) :
    check_d1bb891ad64f_51 later := reached_later h le
example : ¬ check_d1bb891ad64f_51 20180930 ∧ check_d1bb891ad64f_51 20181001 := by
  unfold check_d1bb891ad64f_51 reached
  decide

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第二十五条（节选）　本规定自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35bf5e19674b_25 := reached 20090501
theorem rule_35bf5e19674b_25 (d : Nat) (h : check_35bf5e19674b_25 d) (later : Nat) (le : d ≤ later) :
    check_35bf5e19674b_25 later := reached_later h le
example : ¬ check_35bf5e19674b_25 20090430 ∧ check_35bf5e19674b_25 20090501 := by
  unfold check_35bf5e19674b_25 reached
  decide

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第五十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23dc8af0ed94_55 := reached 20180101
theorem rule_23dc8af0ed94_55 (d : Nat) (h : check_23dc8af0ed94_55 d) (later : Nat) (le : d ≤ later) :
    check_23dc8af0ed94_55 later := reached_later h le
example : ¬ check_23dc8af0ed94_55 20171231 ∧ check_23dc8af0ed94_55 20180101 := by
  unfold check_23dc8af0ed94_55 reached
  decide

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第十五条（节选）　本规定自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5d8a3f74220_15 := reached 20260101
theorem rule_c5d8a3f74220_15 (d : Nat) (h : check_c5d8a3f74220_15 d) (later : Nat) (le : d ≤ later) :
    check_c5d8a3f74220_15 later := reached_later h le
example : ¬ check_c5d8a3f74220_15 20251231 ∧ check_c5d8a3f74220_15 20260101 := by
  unfold check_c5d8a3f74220_15 reached
  decide

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二十八条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34afc8529bbb_28 := reached 20120901
theorem rule_34afc8529bbb_28 (d : Nat) (h : check_34afc8529bbb_28 d) (later : Nat) (le : d ≤ later) :
    check_34afc8529bbb_28 later := reached_later h le
example : ¬ check_34afc8529bbb_28 20120831 ∧ check_34afc8529bbb_28 20120901 := by
  unfold check_34afc8529bbb_28 reached
  decide

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第四十一条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e183ce488332_41 := reached 20190501
theorem rule_e183ce488332_41 (d : Nat) (h : check_e183ce488332_41 d) (later : Nat) (le : d ≤ later) :
    check_e183ce488332_41 later := reached_later h le
example : ¬ check_e183ce488332_41 20190430 ∧ check_e183ce488332_41 20190501 := by
  unfold check_e183ce488332_41 reached
  decide

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第三十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_007f4facfc71_35 := reached 20220101
theorem rule_007f4facfc71_35 (d : Nat) (h : check_007f4facfc71_35 d) (later : Nat) (le : d ≤ later) :
    check_007f4facfc71_35 later := reached_later h le
example : ¬ check_007f4facfc71_35 20211231 ∧ check_007f4facfc71_35 20220101 := by
  unfold check_007f4facfc71_35 reached
  decide

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十九条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d35091af297d_29 := reached 20060501
theorem rule_d35091af297d_29 (d : Nat) (h : check_d35091af297d_29 d) (later : Nat) (le : d ≤ later) :
    check_d35091af297d_29 later := reached_later h le
example : ¬ check_d35091af297d_29 20060430 ∧ check_d35091af297d_29 20060501 := by
  unfold check_d35091af297d_29 reached
  decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第四十七条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93c037c72ffe_47 := reached 20120101
theorem rule_93c037c72ffe_47 (d : Nat) (h : check_93c037c72ffe_47 d) (later : Nat) (le : d ≤ later) :
    check_93c037c72ffe_47 later := reached_later h le
example : ¬ check_93c037c72ffe_47 20111231 ∧ check_93c037c72ffe_47 20120101 := by
  unfold check_93c037c72ffe_47 reached
  decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第四十三条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_169b04385274_43 := reached 20171001
theorem rule_169b04385274_43 (d : Nat) (h : check_169b04385274_43 d) (later : Nat) (le : d ≤ later) :
    check_169b04385274_43 later := reached_later h le
example : ¬ check_169b04385274_43 20170930 ∧ check_169b04385274_43 20171001 := by
  unfold check_169b04385274_43 reached
  decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第四十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f541893adba_46 := reached 20170101
theorem rule_4f541893adba_46 (d : Nat) (h : check_4f541893adba_46 d) (later : Nat) (le : d ≤ later) :
    check_4f541893adba_46 later := reached_later h le
example : ¬ check_4f541893adba_46 20161231 ∧ check_4f541893adba_46 20170101 := by
  unfold check_4f541893adba_46 reached
  decide

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第三十六条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e79316bbad8_36 := reached 20101001
theorem rule_6e79316bbad8_36 (d : Nat) (h : check_6e79316bbad8_36 d) (later : Nat) (le : d ≤ later) :
    check_6e79316bbad8_36 later := reached_later h le
example : ¬ check_6e79316bbad8_36 20100930 ∧ check_6e79316bbad8_36 20101001 := by
  unfold check_6e79316bbad8_36 reached
  decide

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第三十九条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe561022b93d_39 := reached 20131001
theorem rule_fe561022b93d_39 (d : Nat) (h : check_fe561022b93d_39 d) (later : Nat) (le : d ≤ later) :
    check_fe561022b93d_39 later := reached_later h le
example : ¬ check_fe561022b93d_39 20130930 ∧ check_fe561022b93d_39 20131001 := by
  unfold check_fe561022b93d_39 reached
  decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第六十四条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a13eacbc090_64 := reached 20201001
theorem rule_9a13eacbc090_64 (d : Nat) (h : check_9a13eacbc090_64 d) (later : Nat) (le : d ≤ later) :
    check_9a13eacbc090_64 later := reached_later h le
example : ¬ check_9a13eacbc090_64 20200930 ∧ check_9a13eacbc090_64 20201001 := by
  unfold check_9a13eacbc090_64 reached
  decide

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第三十一条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3da03c6a3dc5_31 := reached 20120101
theorem rule_3da03c6a3dc5_31 (d : Nat) (h : check_3da03c6a3dc5_31 d) (later : Nat) (le : d ≤ later) :
    check_3da03c6a3dc5_31 later := reached_later h le
example : ¬ check_3da03c6a3dc5_31 20111231 ∧ check_3da03c6a3dc5_31 20120101 := by
  unfold check_3da03c6a3dc5_31 reached
  decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第七十七条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22e2bec29548_77 := reached 20230501
theorem rule_22e2bec29548_77 (d : Nat) (h : check_22e2bec29548_77 d) (later : Nat) (le : d ≤ later) :
    check_22e2bec29548_77 later := reached_later h le
example : ¬ check_22e2bec29548_77 20230430 ∧ check_22e2bec29548_77 20230501 := by
  unfold check_22e2bec29548_77 reached
  decide

/- 《长沙市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
原文节选
第十一条（节选）　本规定自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50fd231f0d79_11 := reached 20240101
theorem rule_50fd231f0d79_11 (d : Nat) (h : check_50fd231f0d79_11 d) (later : Nat) (le : d ≤ later) :
    check_50fd231f0d79_11 later := reached_later h le
example : ¬ check_50fd231f0d79_11 20231231 ∧ check_50fd231f0d79_11 20240101 := by
  unfold check_50fd231f0d79_11 reached
  decide

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第三十六条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccf8c61819f7_36 := reached 20110101
theorem rule_ccf8c61819f7_36 (d : Nat) (h : check_ccf8c61819f7_36 d) (later : Nat) (le : d ≤ later) :
    check_ccf8c61819f7_36 later := reached_later h le
example : ¬ check_ccf8c61819f7_36 20101231 ∧ check_ccf8c61819f7_36 20110101 := by
  unfold check_ccf8c61819f7_36 reached
  decide

end LocalLaw.Supplement
