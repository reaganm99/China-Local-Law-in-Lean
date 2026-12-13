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

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第四十一条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c4892e7d977_41 := reached 20030301
theorem rule_5c4892e7d977_41 (d : Nat) (h : check_5c4892e7d977_41 d) (later : Nat) (le : d ≤ later) :
    check_5c4892e7d977_41 later := reached_later h le
example : ¬ check_5c4892e7d977_41 20030228 ∧ check_5c4892e7d977_41 20030301 := by
  unfold check_5c4892e7d977_41 reached
  decide

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第十六条（节选）　本办法自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca15c11ff6fa_16 := reached 20200701
theorem rule_ca15c11ff6fa_16 (d : Nat) (h : check_ca15c11ff6fa_16 d) (later : Nat) (le : d ≤ later) :
    check_ca15c11ff6fa_16 later := reached_later h le
example : ¬ check_ca15c11ff6fa_16 20200630 ∧ check_ca15c11ff6fa_16 20200701 := by
  unfold check_ca15c11ff6fa_16 reached
  decide

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第二十五条（节选）　本规则自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a407cbedce81_25 := reached 20040701
theorem rule_a407cbedce81_25 (d : Nat) (h : check_a407cbedce81_25 d) (later : Nat) (le : d ≤ later) :
    check_a407cbedce81_25 later := reached_later h le
example : ¬ check_a407cbedce81_25 20040630 ∧ check_a407cbedce81_25 20040701 := by
  unfold check_a407cbedce81_25 reached
  decide

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
原文节选
第十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b167f1712d38_10 (published day : Nat) := reached published day
theorem rule_b167f1712d38_10 (published d later : Nat) (h : check_b167f1712d38_10 published d) (le : d ≤ later) :
    check_b167f1712d38_10 published later := reached_later h le
example : ¬ check_b167f1712d38_10 20240229 20240228 := by
  unfold check_b167f1712d38_10 reached
  decide
example : check_b167f1712d38_10 20240229 20240229 ∧ check_b167f1712d38_10 20240229 20240301 := by
  unfold check_b167f1712d38_10 reached
  decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第六十八条（节选）　本规则自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12b985e4e692_68 := reached 20220301
theorem rule_12b985e4e692_68 (d : Nat) (h : check_12b985e4e692_68 d) (later : Nat) (le : d ≤ later) :
    check_12b985e4e692_68 later := reached_later h le
example : ¬ check_12b985e4e692_68 20220228 ∧ check_12b985e4e692_68 20220301 := by
  unfold check_12b985e4e692_68 reached
  decide

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十九条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b231509666f4_29 := reached 20160601
theorem rule_b231509666f4_29 (d : Nat) (h : check_b231509666f4_29 d) (later : Nat) (le : d ≤ later) :
    check_b231509666f4_29 later := reached_later h le
example : ¬ check_b231509666f4_29 20160531 ∧ check_b231509666f4_29 20160601 := by
  unfold check_b231509666f4_29 reached
  decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第八十一条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85b302223cfa_81 := reached 20240101
theorem rule_85b302223cfa_81 (d : Nat) (h : check_85b302223cfa_81 d) (later : Nat) (le : d ≤ later) :
    check_85b302223cfa_81 later := reached_later h le
example : ¬ check_85b302223cfa_81 20231231 ∧ check_85b302223cfa_81 20240101 := by
  unfold check_85b302223cfa_81 reached
  decide

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第五十五条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2f1038df957_55 := reached 20170901
theorem rule_d2f1038df957_55 (d : Nat) (h : check_d2f1038df957_55 d) (later : Nat) (le : d ≤ later) :
    check_d2f1038df957_55 later := reached_later h le
example : ¬ check_d2f1038df957_55 20170831 ∧ check_d2f1038df957_55 20170901 := by
  unfold check_d2f1038df957_55 reached
  decide

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第三十六条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb350007d8fa_36 := reached 20211101
theorem rule_fb350007d8fa_36 (d : Nat) (h : check_fb350007d8fa_36 d) (later : Nat) (le : d ≤ later) :
    check_fb350007d8fa_36 later := reached_later h le
example : ¬ check_fb350007d8fa_36 20211031 ∧ check_fb350007d8fa_36 20211101 := by
  unfold check_fb350007d8fa_36 reached
  decide

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第三十七条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2af2d57af4c8_37 := reached 20260101
theorem rule_2af2d57af4c8_37 (d : Nat) (h : check_2af2d57af4c8_37 d) (later : Nat) (le : d ≤ later) :
    check_2af2d57af4c8_37 later := reached_later h le
example : ¬ check_2af2d57af4c8_37 20251231 ∧ check_2af2d57af4c8_37 20260101 := by
  unfold check_2af2d57af4c8_37 reached
  decide

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第四十二条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a8a1fd97796_42 := reached 20221101
theorem rule_8a8a1fd97796_42 (d : Nat) (h : check_8a8a1fd97796_42 d) (later : Nat) (le : d ≤ later) :
    check_8a8a1fd97796_42 later := reached_later h le
example : ¬ check_8a8a1fd97796_42 20221031 ∧ check_8a8a1fd97796_42 20221101 := by
  unfold check_8a8a1fd97796_42 reached
  decide

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第十六条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0ab8200a442_16 := reached 20080101
theorem rule_f0ab8200a442_16 (d : Nat) (h : check_f0ab8200a442_16 d) (later : Nat) (le : d ≤ later) :
    check_f0ab8200a442_16 later := reached_later h le
example : ¬ check_f0ab8200a442_16 20071231 ∧ check_f0ab8200a442_16 20080101 := by
  unfold check_f0ab8200a442_16 reached
  decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第六十四条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8449a05defa_64 := reached 20250101
theorem rule_d8449a05defa_64 (d : Nat) (h : check_d8449a05defa_64 d) (later : Nat) (le : d ≤ later) :
    check_d8449a05defa_64 later := reached_later h le
example : ¬ check_d8449a05defa_64 20241231 ∧ check_d8449a05defa_64 20250101 := by
  unfold check_d8449a05defa_64 reached
  decide

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_997b5354c23e_31 (published day : Nat) := reached published day
theorem rule_997b5354c23e_31 (published d later : Nat) (h : check_997b5354c23e_31 published d) (le : d ≤ later) :
    check_997b5354c23e_31 published later := reached_later h le
example : ¬ check_997b5354c23e_31 20240229 20240228 := by
  unfold check_997b5354c23e_31 reached
  decide
example : check_997b5354c23e_31 20240229 20240229 ∧ check_997b5354c23e_31 20240229 20240301 := by
  unfold check_997b5354c23e_31 reached
  decide

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第二十四条（节选）　本规定自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf53ef22d39b_24 := reached 20250101
theorem rule_cf53ef22d39b_24 (d : Nat) (h : check_cf53ef22d39b_24 d) (later : Nat) (le : d ≤ later) :
    check_cf53ef22d39b_24 later := reached_later h le
example : ¬ check_cf53ef22d39b_24 20241231 ∧ check_cf53ef22d39b_24 20250101 := by
  unfold check_cf53ef22d39b_24 reached
  decide

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十八条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_539e7d7ce588_18 := reached 20120101
theorem rule_539e7d7ce588_18 (d : Nat) (h : check_539e7d7ce588_18 d) (later : Nat) (le : d ≤ later) :
    check_539e7d7ce588_18 later := reached_later h le
example : ¬ check_539e7d7ce588_18 20111231 ∧ check_539e7d7ce588_18 20120101 := by
  unfold check_539e7d7ce588_18 reached
  decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七十八条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32091514bb1a_78 := reached 20200701
theorem rule_32091514bb1a_78 (d : Nat) (h : check_32091514bb1a_78 d) (later : Nat) (le : d ≤ later) :
    check_32091514bb1a_78 later := reached_later h le
example : ¬ check_32091514bb1a_78 20200630 ∧ check_32091514bb1a_78 20200701 := by
  unfold check_32091514bb1a_78 reached
  decide

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第二十九条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d934c067feff_29 := reached 20221101
theorem rule_d934c067feff_29 (d : Nat) (h : check_d934c067feff_29 d) (later : Nat) (le : d ≤ later) :
    check_d934c067feff_29 later := reached_later h le
example : ¬ check_d934c067feff_29 20221031 ∧ check_d934c067feff_29 20221101 := by
  unfold check_d934c067feff_29 reached
  decide

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第四十条（节选）　本条例自2025年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_572ccde5d809_40 := reached 20250801
theorem rule_572ccde5d809_40 (d : Nat) (h : check_572ccde5d809_40 d) (later : Nat) (le : d ≤ later) :
    check_572ccde5d809_40 later := reached_later h le
example : ¬ check_572ccde5d809_40 20250731 ∧ check_572ccde5d809_40 20250801 := by
  unfold check_572ccde5d809_40 reached
  decide

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ea3a0226edc_49 (published day : Nat) := reached published day
theorem rule_8ea3a0226edc_49 (published d later : Nat) (h : check_8ea3a0226edc_49 published d) (le : d ≤ later) :
    check_8ea3a0226edc_49 published later := reached_later h le
example : ¬ check_8ea3a0226edc_49 20240229 20240228 := by
  unfold check_8ea3a0226edc_49 reached
  decide
example : check_8ea3a0226edc_49 20240229 20240229 ∧ check_8ea3a0226edc_49 20240229 20240301 := by
  unfold check_8ea3a0226edc_49 reached
  decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第三十九条（节选）　本办法自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02d3bc83e797_39 := reached 20100901
theorem rule_02d3bc83e797_39 (d : Nat) (h : check_02d3bc83e797_39 d) (later : Nat) (le : d ≤ later) :
    check_02d3bc83e797_39 later := reached_later h le
example : ¬ check_02d3bc83e797_39 20100831 ∧ check_02d3bc83e797_39 20100901 := by
  unfold check_02d3bc83e797_39 reached
  decide

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第三十条（节选）　本办法自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bada2df6129_30 := reached 20090101
theorem rule_0bada2df6129_30 (d : Nat) (h : check_0bada2df6129_30 d) (later : Nat) (le : d ≤ later) :
    check_0bada2df6129_30 later := reached_later h le
example : ¬ check_0bada2df6129_30 20081231 ∧ check_0bada2df6129_30 20090101 := by
  unfold check_0bada2df6129_30 reached
  decide

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ffcf0a7a46a_25 (published day : Nat) := reached published day
theorem rule_3ffcf0a7a46a_25 (published d later : Nat) (h : check_3ffcf0a7a46a_25 published d) (le : d ≤ later) :
    check_3ffcf0a7a46a_25 published later := reached_later h le
example : ¬ check_3ffcf0a7a46a_25 20240229 20240228 := by
  unfold check_3ffcf0a7a46a_25 reached
  decide
example : check_3ffcf0a7a46a_25 20240229 20240229 ∧ check_3ffcf0a7a46a_25 20240229 20240301 := by
  unfold check_3ffcf0a7a46a_25 reached
  decide

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三十八条（节选）　本规定自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7db03e26753f_38 := reached 20060701
theorem rule_7db03e26753f_38 (d : Nat) (h : check_7db03e26753f_38 d) (later : Nat) (le : d ≤ later) :
    check_7db03e26753f_38 later := reached_later h le
example : ¬ check_7db03e26753f_38 20060630 ∧ check_7db03e26753f_38 20060701 := by
  unfold check_7db03e26753f_38 reached
  decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第六十二条（节选）　本办法自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c3c655e3f95_62 := reached 20200801
theorem rule_0c3c655e3f95_62 (d : Nat) (h : check_0c3c655e3f95_62 d) (later : Nat) (le : d ≤ later) :
    check_0c3c655e3f95_62 later := reached_later h le
example : ¬ check_0c3c655e3f95_62 20200731 ∧ check_0c3c655e3f95_62 20200801 := by
  unfold check_0c3c655e3f95_62 reached
  decide

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第二十七条（节选）　本办法自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_390c586843c6_27 := reached 20220501
theorem rule_390c586843c6_27 (d : Nat) (h : check_390c586843c6_27 d) (later : Nat) (le : d ≤ later) :
    check_390c586843c6_27 later := reached_later h le
example : ¬ check_390c586843c6_27 20220430 ∧ check_390c586843c6_27 20220501 := by
  unfold check_390c586843c6_27 reached
  decide

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第三十四条（节选）　本办法自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33c0bf768101_34 := reached 20260101
theorem rule_33c0bf768101_34 (d : Nat) (h : check_33c0bf768101_34 d) (later : Nat) (le : d ≤ later) :
    check_33c0bf768101_34 later := reached_later h le
example : ¬ check_33c0bf768101_34 20251231 ∧ check_33c0bf768101_34 20260101 := by
  unfold check_33c0bf768101_34 reached
  decide

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第三十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_921601252106_31 (published day : Nat) := reached published day
theorem rule_921601252106_31 (published d later : Nat) (h : check_921601252106_31 published d) (le : d ≤ later) :
    check_921601252106_31 published later := reached_later h le
example : ¬ check_921601252106_31 20240229 20240228 := by
  unfold check_921601252106_31 reached
  decide
example : check_921601252106_31 20240229 20240229 ∧ check_921601252106_31 20240229 20240301 := by
  unfold check_921601252106_31 reached
  decide

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第四十六条（节选）　本办法自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d2631f4608e_46 := reached 20120101
theorem rule_3d2631f4608e_46 (d : Nat) (h : check_3d2631f4608e_46 d) (later : Nat) (le : d ≤ later) :
    check_3d2631f4608e_46 later := reached_later h le
example : ¬ check_3d2631f4608e_46 20111231 ∧ check_3d2631f4608e_46 20120101 := by
  unfold check_3d2631f4608e_46 reached
  decide

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2076942d25df_25 (published day : Nat) := reached published day
theorem rule_2076942d25df_25 (published d later : Nat) (h : check_2076942d25df_25 published d) (le : d ≤ later) :
    check_2076942d25df_25 published later := reached_later h le
example : ¬ check_2076942d25df_25 20240229 20240228 := by
  unfold check_2076942d25df_25 reached
  decide
example : check_2076942d25df_25 20240229 20240229 ∧ check_2076942d25df_25 20240229 20240301 := by
  unfold check_2076942d25df_25 reached
  decide

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第七十一条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_977271dc10d2_71 := reached 20231201
theorem rule_977271dc10d2_71 (d : Nat) (h : check_977271dc10d2_71 d) (later : Nat) (le : d ≤ later) :
    check_977271dc10d2_71 later := reached_later h le
example : ¬ check_977271dc10d2_71 20231130 ∧ check_977271dc10d2_71 20231201 := by
  unfold check_977271dc10d2_71 reached
  decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第四十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78669e779933_41 := reached 20190101
theorem rule_78669e779933_41 (d : Nat) (h : check_78669e779933_41 d) (later : Nat) (le : d ≤ later) :
    check_78669e779933_41 later := reached_later h le
example : ¬ check_78669e779933_41 20181231 ∧ check_78669e779933_41 20190101 := by
  unfold check_78669e779933_41 reached
  decide

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第三十九条（节选）　本条例自2007年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2d1f22e0c42_39 := reached 20070801
theorem rule_f2d1f22e0c42_39 (d : Nat) (h : check_f2d1f22e0c42_39 d) (later : Nat) (le : d ≤ later) :
    check_f2d1f22e0c42_39 later := reached_later h le
example : ¬ check_f2d1f22e0c42_39 20070731 ∧ check_f2d1f22e0c42_39 20070801 := by
  unfold check_f2d1f22e0c42_39 reached
  decide

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第二十三条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca489e241d4b_23 := reached 20210501
theorem rule_ca489e241d4b_23 (d : Nat) (h : check_ca489e241d4b_23 d) (later : Nat) (le : d ≤ later) :
    check_ca489e241d4b_23 later := reached_later h le
example : ¬ check_ca489e241d4b_23 20210430 ∧ check_ca489e241d4b_23 20210501 := by
  unfold check_ca489e241d4b_23 reached
  decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第四十一条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbe0c75b8c95_41 := reached 20171101
theorem rule_bbe0c75b8c95_41 (d : Nat) (h : check_bbe0c75b8c95_41 d) (later : Nat) (le : d ≤ later) :
    check_bbe0c75b8c95_41 later := reached_later h le
example : ¬ check_bbe0c75b8c95_41 20171031 ∧ check_bbe0c75b8c95_41 20171101 := by
  unfold check_bbe0c75b8c95_41 reached
  decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第五十条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b990d1ddba2_50 := reached 20200601
theorem rule_7b990d1ddba2_50 (d : Nat) (h : check_7b990d1ddba2_50 d) (later : Nat) (le : d ≤ later) :
    check_7b990d1ddba2_50 later := reached_later h le
example : ¬ check_7b990d1ddba2_50 20200531 ∧ check_7b990d1ddba2_50 20200601 := by
  unfold check_7b990d1ddba2_50 reached
  decide

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第二十四条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bcf33b333e4e_24 := reached 20190101
theorem rule_bcf33b333e4e_24 (d : Nat) (h : check_bcf33b333e4e_24 d) (later : Nat) (le : d ≤ later) :
    check_bcf33b333e4e_24 later := reached_later h le
example : ¬ check_bcf33b333e4e_24 20181231 ∧ check_bcf33b333e4e_24 20190101 := by
  unfold check_bcf33b333e4e_24 reached
  decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第四十九条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42a50e4b00ba_49 := reached 20141001
theorem rule_42a50e4b00ba_49 (d : Nat) (h : check_42a50e4b00ba_49 d) (later : Nat) (le : d ≤ later) :
    check_42a50e4b00ba_49 later := reached_later h le
example : ¬ check_42a50e4b00ba_49 20140930 ∧ check_42a50e4b00ba_49 20141001 := by
  unfold check_42a50e4b00ba_49 reached
  decide

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第四十三条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf5fd5d5fa35_43 := reached 20231201
theorem rule_bf5fd5d5fa35_43 (d : Nat) (h : check_bf5fd5d5fa35_43 d) (later : Nat) (le : d ≤ later) :
    check_bf5fd5d5fa35_43 later := reached_later h le
example : ¬ check_bf5fd5d5fa35_43 20231130 ∧ check_bf5fd5d5fa35_43 20231201 := by
  unfold check_bf5fd5d5fa35_43 reached
  decide

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第四十二条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2029201b2bb_42 := reached 20211001
theorem rule_e2029201b2bb_42 (d : Nat) (h : check_e2029201b2bb_42 d) (later : Nat) (le : d ≤ later) :
    check_e2029201b2bb_42 later := reached_later h le
example : ¬ check_e2029201b2bb_42 20210930 ∧ check_e2029201b2bb_42 20211001 := by
  unfold check_e2029201b2bb_42 reached
  decide

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第二十九条（节选）　本规定自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c35e2814077_29 := reached 20261101
theorem rule_6c35e2814077_29 (d : Nat) (h : check_6c35e2814077_29 d) (later : Nat) (le : d ≤ later) :
    check_6c35e2814077_29 later := reached_later h le
example : ¬ check_6c35e2814077_29 20261031 ∧ check_6c35e2814077_29 20261101 := by
  unfold check_6c35e2814077_29 reached
  decide

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第十九条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_feaacc421ac2_19 := reached 20030301
theorem rule_feaacc421ac2_19 (d : Nat) (h : check_feaacc421ac2_19 d) (later : Nat) (le : d ≤ later) :
    check_feaacc421ac2_19 later := reached_later h le
example : ¬ check_feaacc421ac2_19 20030228 ∧ check_feaacc421ac2_19 20030301 := by
  unfold check_feaacc421ac2_19 reached
  decide

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十九条（节选）　本条例自2023年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae6cbba6408a_39 := reached 20230801
theorem rule_ae6cbba6408a_39 (d : Nat) (h : check_ae6cbba6408a_39 d) (later : Nat) (le : d ≤ later) :
    check_ae6cbba6408a_39 later := reached_later h le
example : ¬ check_ae6cbba6408a_39 20230731 ∧ check_ae6cbba6408a_39 20230801 := by
  unfold check_ae6cbba6408a_39 reached
  decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第七十三条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_341d47226214_73 := reached 20151001
theorem rule_341d47226214_73 (d : Nat) (h : check_341d47226214_73 d) (later : Nat) (le : d ≤ later) :
    check_341d47226214_73 later := reached_later h le
example : ¬ check_341d47226214_73 20150930 ∧ check_341d47226214_73 20151001 := by
  unfold check_341d47226214_73 reached
  decide

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第二十二条（节选）　本规定自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53e39423bf9b_22 := reached 20090101
theorem rule_53e39423bf9b_22 (d : Nat) (h : check_53e39423bf9b_22 d) (later : Nat) (le : d ≤ later) :
    check_53e39423bf9b_22 later := reached_later h le
example : ¬ check_53e39423bf9b_22 20081231 ∧ check_53e39423bf9b_22 20090101 := by
  unfold check_53e39423bf9b_22 reached
  decide

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第二十四条（节选）　本条例自2000年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_084502eb7457_24 := reached 20000701
theorem rule_084502eb7457_24 (d : Nat) (h : check_084502eb7457_24 d) (later : Nat) (le : d ≤ later) :
    check_084502eb7457_24 later := reached_later h le
example : ¬ check_084502eb7457_24 20000630 ∧ check_084502eb7457_24 20000701 := by
  unfold check_084502eb7457_24 reached
  decide

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三十八条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2745e50a0608_38 := reached 20110101
theorem rule_2745e50a0608_38 (d : Nat) (h : check_2745e50a0608_38 d) (later : Nat) (le : d ≤ later) :
    check_2745e50a0608_38 later := reached_later h le
example : ¬ check_2745e50a0608_38 20101231 ∧ check_2745e50a0608_38 20110101 := by
  unfold check_2745e50a0608_38 reached
  decide

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第三十条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_306315bf40c7_30 := reached 20161101
theorem rule_306315bf40c7_30 (d : Nat) (h : check_306315bf40c7_30 d) (later : Nat) (le : d ≤ later) :
    check_306315bf40c7_30 later := reached_later h le
example : ¬ check_306315bf40c7_30 20161031 ∧ check_306315bf40c7_30 20161101 := by
  unfold check_306315bf40c7_30 reached
  decide

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第三十五条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fd4b000f950_35 := reached 20210701
theorem rule_1fd4b000f950_35 (d : Nat) (h : check_1fd4b000f950_35 d) (later : Nat) (le : d ≤ later) :
    check_1fd4b000f950_35 later := reached_later h le
example : ¬ check_1fd4b000f950_35 20210630 ∧ check_1fd4b000f950_35 20210701 := by
  unfold check_1fd4b000f950_35 reached
  decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第四十六条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2072d20e77dd_46 := reached 20190701
theorem rule_2072d20e77dd_46 (d : Nat) (h : check_2072d20e77dd_46 d) (later : Nat) (le : d ≤ later) :
    check_2072d20e77dd_46 later := reached_later h le
example : ¬ check_2072d20e77dd_46 20190630 ∧ check_2072d20e77dd_46 20190701 := by
  unfold check_2072d20e77dd_46 reached
  decide

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第三十五条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19d7ba6ff740_35 := reached 20091001
theorem rule_19d7ba6ff740_35 (d : Nat) (h : check_19d7ba6ff740_35 d) (later : Nat) (le : d ≤ later) :
    check_19d7ba6ff740_35 later := reached_later h le
example : ¬ check_19d7ba6ff740_35 20090930 ∧ check_19d7ba6ff740_35 20091001 := by
  unfold check_19d7ba6ff740_35 reached
  decide

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第三十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a20a495ffee9_30 := reached 20190101
theorem rule_a20a495ffee9_30 (d : Nat) (h : check_a20a495ffee9_30 d) (later : Nat) (le : d ≤ later) :
    check_a20a495ffee9_30 later := reached_later h le
example : ¬ check_a20a495ffee9_30 20181231 ∧ check_a20a495ffee9_30 20190101 := by
  unfold check_a20a495ffee9_30 reached
  decide

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第三十五条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_458f84237c09_35 := reached 20160601
theorem rule_458f84237c09_35 (d : Nat) (h : check_458f84237c09_35 d) (later : Nat) (le : d ≤ later) :
    check_458f84237c09_35 later := reached_later h le
example : ¬ check_458f84237c09_35 20160531 ∧ check_458f84237c09_35 20160601 := by
  unfold check_458f84237c09_35 reached
  decide

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第四十三条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b8b8f54d7cc_43 := reached 20220501
theorem rule_5b8b8f54d7cc_43 (d : Nat) (h : check_5b8b8f54d7cc_43 d) (later : Nat) (le : d ≤ later) :
    check_5b8b8f54d7cc_43 later := reached_later h le
example : ¬ check_5b8b8f54d7cc_43 20220430 ∧ check_5b8b8f54d7cc_43 20220501 := by
  unfold check_5b8b8f54d7cc_43 reached
  decide

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第二十八条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36cd3de60d74_28 := reached 20091001
theorem rule_36cd3de60d74_28 (d : Nat) (h : check_36cd3de60d74_28 d) (later : Nat) (le : d ≤ later) :
    check_36cd3de60d74_28 later := reached_later h le
example : ¬ check_36cd3de60d74_28 20090930 ∧ check_36cd3de60d74_28 20091001 := by
  unfold check_36cd3de60d74_28 reached
  decide

/- 《甘肃省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163052aaefd3d39
原文节选
第四条（节选）　本规定自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8978a3b73ff_4 := reached 20180501
theorem rule_c8978a3b73ff_4 (d : Nat) (h : check_c8978a3b73ff_4 d) (later : Nat) (le : d ≤ later) :
    check_c8978a3b73ff_4 later := reached_later h le
example : ¬ check_c8978a3b73ff_4 20180430 ∧ check_c8978a3b73ff_4 20180501 := by
  unfold check_c8978a3b73ff_4 reached
  decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第三十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45366ff3a45e_30 := reached 20210101
theorem rule_45366ff3a45e_30 (d : Nat) (h : check_45366ff3a45e_30 d) (later : Nat) (le : d ≤ later) :
    check_45366ff3a45e_30 later := reached_later h le
example : ¬ check_45366ff3a45e_30 20201231 ∧ check_45366ff3a45e_30 20210101 := by
  unfold check_45366ff3a45e_30 reached
  decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第五十三条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b260650b176f_53 := reached 20111001
theorem rule_b260650b176f_53 (d : Nat) (h : check_b260650b176f_53 d) (later : Nat) (le : d ≤ later) :
    check_b260650b176f_53 later := reached_later h le
example : ¬ check_b260650b176f_53 20110930 ∧ check_b260650b176f_53 20111001 := by
  unfold check_b260650b176f_53 reached
  decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第六十四条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82d8b8c1f167_64 := reached 20230101
theorem rule_82d8b8c1f167_64 (d : Nat) (h : check_82d8b8c1f167_64 d) (later : Nat) (le : d ≤ later) :
    check_82d8b8c1f167_64 later := reached_later h le
example : ¬ check_82d8b8c1f167_64 20221231 ∧ check_82d8b8c1f167_64 20230101 := by
  unfold check_82d8b8c1f167_64 reached
  decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第四十五条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32153ea0e1b6_45 := reached 20180901
theorem rule_32153ea0e1b6_45 (d : Nat) (h : check_32153ea0e1b6_45 d) (later : Nat) (le : d ≤ later) :
    check_32153ea0e1b6_45 later := reached_later h le
example : ¬ check_32153ea0e1b6_45 20180831 ∧ check_32153ea0e1b6_45 20180901 := by
  unfold check_32153ea0e1b6_45 reached
  decide

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第四十三条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49d6357abb60_43 := reached 20240501
theorem rule_49d6357abb60_43 (d : Nat) (h : check_49d6357abb60_43 d) (later : Nat) (le : d ≤ later) :
    check_49d6357abb60_43 later := reached_later h le
example : ¬ check_49d6357abb60_43 20240430 ∧ check_49d6357abb60_43 20240501 := by
  unfold check_49d6357abb60_43 reached
  decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第四十一条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d24f97614274_41 := reached 20181201
theorem rule_d24f97614274_41 (d : Nat) (h : check_d24f97614274_41 d) (later : Nat) (le : d ≤ later) :
    check_d24f97614274_41 later := reached_later h le
example : ¬ check_d24f97614274_41 20181130 ∧ check_d24f97614274_41 20181201 := by
  unfold check_d24f97614274_41 reached
  decide

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第九十六条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_480693c61ae8_96 := reached 20231001
theorem rule_480693c61ae8_96 (d : Nat) (h : check_480693c61ae8_96 d) (later : Nat) (le : d ≤ later) :
    check_480693c61ae8_96 later := reached_later h le
example : ¬ check_480693c61ae8_96 20230930 ∧ check_480693c61ae8_96 20231001 := by
  unfold check_480693c61ae8_96 reached
  decide

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e1f4e18ed9e_34 (published day : Nat) := reached published day
theorem rule_1e1f4e18ed9e_34 (published d later : Nat) (h : check_1e1f4e18ed9e_34 published d) (le : d ≤ later) :
    check_1e1f4e18ed9e_34 published later := reached_later h le
example : ¬ check_1e1f4e18ed9e_34 20240229 20240228 := by
  unfold check_1e1f4e18ed9e_34 reached
  decide
example : check_1e1f4e18ed9e_34 20240229 20240229 ∧ check_1e1f4e18ed9e_34 20240229 20240301 := by
  unfold check_1e1f4e18ed9e_34 reached
  decide

end LocalLaw.Supplement
