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

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第五十三条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58ca21d3338a_53 := reached 20231001
theorem rule_58ca21d3338a_53 (d : Nat) (h : check_58ca21d3338a_53 d) (later : Nat) (le : d ≤ later) :
    check_58ca21d3338a_53 later := reached_later h le
example : ¬ check_58ca21d3338a_53 20230930 ∧ check_58ca21d3338a_53 20231001 := by
  unfold check_58ca21d3338a_53 reached
  decide

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第五十八条（节选）　本实施办法自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34ba5e16deec_58 := reached 20220701
theorem rule_34ba5e16deec_58 (d : Nat) (h : check_34ba5e16deec_58 d) (later : Nat) (le : d ≤ later) :
    check_34ba5e16deec_58 later := reached_later h le
example : ¬ check_34ba5e16deec_58 20220630 ∧ check_34ba5e16deec_58 20220701 := by
  unfold check_34ba5e16deec_58 reached
  decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第六十条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b47bed82cb9_60 (published day : Nat) := reached published day
theorem rule_2b47bed82cb9_60 (published d later : Nat) (h : check_2b47bed82cb9_60 published d) (le : d ≤ later) :
    check_2b47bed82cb9_60 published later := reached_later h le
example : ¬ check_2b47bed82cb9_60 20240229 20240228 := by
  unfold check_2b47bed82cb9_60 reached
  decide
example : check_2b47bed82cb9_60 20240229 20240229 ∧ check_2b47bed82cb9_60 20240229 20240301 := by
  unfold check_2b47bed82cb9_60 reached
  decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第六十一条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dd5f7b353fc_61 (published day : Nat) := reached published day
theorem rule_9dd5f7b353fc_61 (published d later : Nat) (h : check_9dd5f7b353fc_61 published d) (le : d ≤ later) :
    check_9dd5f7b353fc_61 published later := reached_later h le
example : ¬ check_9dd5f7b353fc_61 20240229 20240228 := by
  unfold check_9dd5f7b353fc_61 reached
  decide
example : check_9dd5f7b353fc_61 20240229 20240229 ∧ check_9dd5f7b353fc_61 20240229 20240301 := by
  unfold check_9dd5f7b353fc_61 reached
  decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第五十五条（节选）　本实施办法自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2767d51d3de0_55 := reached 20090101
theorem rule_2767d51d3de0_55 (d : Nat) (h : check_2767d51d3de0_55 d) (later : Nat) (le : d ≤ later) :
    check_2767d51d3de0_55 later := reached_later h le
example : ¬ check_2767d51d3de0_55 20081231 ∧ check_2767d51d3de0_55 20090101 := by
  unfold check_2767d51d3de0_55 reached
  decide

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第三十五条（节选）　本实施办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad07597c7608_35 := reached 20160101
theorem rule_ad07597c7608_35 (d : Nat) (h : check_ad07597c7608_35 d) (later : Nat) (le : d ≤ later) :
    check_ad07597c7608_35 later := reached_later h le
example : ¬ check_ad07597c7608_35 20151231 ∧ check_ad07597c7608_35 20160101 := by
  unfold check_ad07597c7608_35 reached
  decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第五十四条（节选）　本实施办法自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80fe59cdfa5f_54 := reached 20260101
theorem rule_80fe59cdfa5f_54 (d : Nat) (h : check_80fe59cdfa5f_54 d) (later : Nat) (le : d ≤ later) :
    check_80fe59cdfa5f_54 later := reached_later h le
example : ¬ check_80fe59cdfa5f_54 20251231 ∧ check_80fe59cdfa5f_54 20260101 := by
  unfold check_80fe59cdfa5f_54 reached
  decide

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第二十六条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_831bb188b522_26 (published day : Nat) := reached published day
theorem rule_831bb188b522_26 (published d later : Nat) (h : check_831bb188b522_26 published d) (le : d ≤ later) :
    check_831bb188b522_26 published later := reached_later h le
example : ¬ check_831bb188b522_26 20240229 20240228 := by
  unfold check_831bb188b522_26 reached
  decide
example : check_831bb188b522_26 20240229 20240229 ∧ check_831bb188b522_26 20240229 20240301 := by
  unfold check_831bb188b522_26 reached
  decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九十八条（节选）　本实施办法自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8f68368cb0a_98 := reached 20250901
theorem rule_c8f68368cb0a_98 (d : Nat) (h : check_c8f68368cb0a_98 d) (later : Nat) (le : d ≤ later) :
    check_c8f68368cb0a_98 later := reached_later h le
example : ¬ check_c8f68368cb0a_98 20250831 ∧ check_c8f68368cb0a_98 20250901 := by
  unfold check_c8f68368cb0a_98 reached
  decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第八十条（节选）　本实施办法自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_151546df6503_80 := reached 20230301
theorem rule_151546df6503_80 (d : Nat) (h : check_151546df6503_80 d) (later : Nat) (le : d ≤ later) :
    check_151546df6503_80 later := reached_later h le
example : ¬ check_151546df6503_80 20230228 ∧ check_151546df6503_80 20230301 := by
  unfold check_151546df6503_80 reached
  decide

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第三十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28a1b24ab163_34 (published day : Nat) := reached published day
theorem rule_28a1b24ab163_34 (published d later : Nat) (h : check_28a1b24ab163_34 published d) (le : d ≤ later) :
    check_28a1b24ab163_34 published later := reached_later h le
example : ¬ check_28a1b24ab163_34 20240229 20240228 := by
  unfold check_28a1b24ab163_34 reached
  decide
example : check_28a1b24ab163_34 20240229 20240229 ∧ check_28a1b24ab163_34 20240229 20240301 := by
  unfold check_28a1b24ab163_34 reached
  decide

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7a8eaecd83d_48 (published day : Nat) := reached published day
theorem rule_b7a8eaecd83d_48 (published d later : Nat) (h : check_b7a8eaecd83d_48 published d) (le : d ≤ later) :
    check_b7a8eaecd83d_48 published later := reached_later h le
example : ¬ check_b7a8eaecd83d_48 20240229 20240228 := by
  unfold check_b7a8eaecd83d_48 reached
  decide
example : check_b7a8eaecd83d_48 20240229 20240229 ∧ check_b7a8eaecd83d_48 20240229 20240301 := by
  unfold check_b7a8eaecd83d_48 reached
  decide

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第六十二条（节选）　本实施办法自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77dc3832dd4d_62 := reached 20021001
theorem rule_77dc3832dd4d_62 (d : Nat) (h : check_77dc3832dd4d_62 d) (later : Nat) (le : d ≤ later) :
    check_77dc3832dd4d_62 later := reached_later h le
example : ¬ check_77dc3832dd4d_62 20020930 ∧ check_77dc3832dd4d_62 20021001 := by
  unfold check_77dc3832dd4d_62 reached
  decide

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第二十二条（节选）　本实施办法自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_140b3322df49_22 := reached 20060101
theorem rule_140b3322df49_22 (d : Nat) (h : check_140b3322df49_22 d) (later : Nat) (le : d ≤ later) :
    check_140b3322df49_22 later := reached_later h le
example : ¬ check_140b3322df49_22 20051231 ∧ check_140b3322df49_22 20060101 := by
  unfold check_140b3322df49_22 reached
  decide

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十八条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76e25cb8a3bc_48 (published day : Nat) := reached published day
theorem rule_76e25cb8a3bc_48 (published d later : Nat) (h : check_76e25cb8a3bc_48 published d) (le : d ≤ later) :
    check_76e25cb8a3bc_48 published later := reached_later h le
example : ¬ check_76e25cb8a3bc_48 20240229 20240228 := by
  unfold check_76e25cb8a3bc_48 reached
  decide
example : check_76e25cb8a3bc_48 20240229 20240229 ∧ check_76e25cb8a3bc_48 20240229 20240301 := by
  unfold check_76e25cb8a3bc_48 reached
  decide

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第三十五条（节选）　本实施办法自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c5f79f45f1b_35 := reached 20060701
theorem rule_3c5f79f45f1b_35 (d : Nat) (h : check_3c5f79f45f1b_35 d) (later : Nat) (le : d ≤ later) :
    check_3c5f79f45f1b_35 later := reached_later h le
example : ¬ check_3c5f79f45f1b_35 20060630 ∧ check_3c5f79f45f1b_35 20060701 := by
  unfold check_3c5f79f45f1b_35 reached
  decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第四十四条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e485c6895669_44 (published day : Nat) := reached published day
theorem rule_e485c6895669_44 (published d later : Nat) (h : check_e485c6895669_44 published d) (le : d ≤ later) :
    check_e485c6895669_44 published later := reached_later h le
example : ¬ check_e485c6895669_44 20240229 20240228 := by
  unfold check_e485c6895669_44 reached
  decide
example : check_e485c6895669_44 20240229 20240229 ∧ check_e485c6895669_44 20240229 20240301 := by
  unfold check_e485c6895669_44 reached
  decide

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第五十二条（节选）　本实施办法自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37f5db8a9828_52 := reached 20120901
theorem rule_37f5db8a9828_52 (d : Nat) (h : check_37f5db8a9828_52 d) (later : Nat) (le : d ≤ later) :
    check_37f5db8a9828_52 later := reached_later h le
example : ¬ check_37f5db8a9828_52 20120831 ∧ check_37f5db8a9828_52 20120901 := by
  unfold check_37f5db8a9828_52 reached
  decide

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第四十七条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d360930a176_47 (published day : Nat) := reached published day
theorem rule_9d360930a176_47 (published d later : Nat) (h : check_9d360930a176_47 published d) (le : d ≤ later) :
    check_9d360930a176_47 published later := reached_later h le
example : ¬ check_9d360930a176_47 20240229 20240228 := by
  unfold check_9d360930a176_47 reached
  decide
example : check_9d360930a176_47 20240229 20240229 ∧ check_9d360930a176_47 20240229 20240301 := by
  unfold check_9d360930a176_47 reached
  decide

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第三十四条（节选）　本办法自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d6dc5288e99_34 := reached 20081001
theorem rule_2d6dc5288e99_34 (d : Nat) (h : check_2d6dc5288e99_34 d) (later : Nat) (le : d ≤ later) :
    check_2d6dc5288e99_34 later := reached_later h le
example : ¬ check_2d6dc5288e99_34 20080930 ∧ check_2d6dc5288e99_34 20081001 := by
  unfold check_2d6dc5288e99_34 reached
  decide

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第三十四条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d23a15aa40df_34 (published day : Nat) := reached published day
theorem rule_d23a15aa40df_34 (published d later : Nat) (h : check_d23a15aa40df_34 published d) (le : d ≤ later) :
    check_d23a15aa40df_34 published later := reached_later h le
example : ¬ check_d23a15aa40df_34 20240229 20240228 := by
  unfold check_d23a15aa40df_34 reached
  decide
example : check_d23a15aa40df_34 20240229 20240229 ∧ check_d23a15aa40df_34 20240229 20240301 := by
  unfold check_d23a15aa40df_34 reached
  decide

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第四十一条（节选）　本实施办法自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6442fbee8fb4_41 := reached 20121201
theorem rule_6442fbee8fb4_41 (d : Nat) (h : check_6442fbee8fb4_41 d) (later : Nat) (le : d ≤ later) :
    check_6442fbee8fb4_41 later := reached_later h le
example : ¬ check_6442fbee8fb4_41 20121130 ∧ check_6442fbee8fb4_41 20121201 := by
  unfold check_6442fbee8fb4_41 reached
  decide

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第四十八条（节选）　本办法自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86573cdf3649_48 := reached 20050701
theorem rule_86573cdf3649_48 (d : Nat) (h : check_86573cdf3649_48 d) (later : Nat) (le : d ≤ later) :
    check_86573cdf3649_48 later := reached_later h le
example : ¬ check_86573cdf3649_48 20050630 ∧ check_86573cdf3649_48 20050701 := by
  unfold check_86573cdf3649_48 reached
  decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第四十二条（节选）　本办法自2002年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fa4ccb2e777_42 := reached 20020501
theorem rule_9fa4ccb2e777_42 (d : Nat) (h : check_9fa4ccb2e777_42 d) (later : Nat) (le : d ≤ later) :
    check_9fa4ccb2e777_42 later := reached_later h le
example : ¬ check_9fa4ccb2e777_42 20020430 ∧ check_9fa4ccb2e777_42 20020501 := by
  unfold check_9fa4ccb2e777_42 reached
  decide

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第三十三条（节选）　本办法自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c96271d04ce1_33 := reached 19980301
theorem rule_c96271d04ce1_33 (d : Nat) (h : check_c96271d04ce1_33 d) (later : Nat) (le : d ≤ later) :
    check_c96271d04ce1_33 later := reached_later h le
example : ¬ check_c96271d04ce1_33 19980228 ∧ check_c96271d04ce1_33 19980301 := by
  unfold check_c96271d04ce1_33 reached
  decide

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第四十三条（节选）　本实施办法自2014年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_085d916a94dc_43 := reached 20140801
theorem rule_085d916a94dc_43 (d : Nat) (h : check_085d916a94dc_43 d) (later : Nat) (le : d ≤ later) :
    check_085d916a94dc_43 later := reached_later h le
example : ¬ check_085d916a94dc_43 20140731 ∧ check_085d916a94dc_43 20140801 := by
  unfold check_085d916a94dc_43 reached
  decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七十九条（节选）　本实施办法自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89eb25c392be_79 := reached 20130101
theorem rule_89eb25c392be_79 (d : Nat) (h : check_89eb25c392be_79 d) (later : Nat) (le : d ≤ later) :
    check_89eb25c392be_79 later := reached_later h le
example : ¬ check_89eb25c392be_79 20121231 ∧ check_89eb25c392be_79 20130101 := by
  unfold check_89eb25c392be_79 reached
  decide

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第二十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e2e798f30d7_23 (published day : Nat) := reached published day
theorem rule_0e2e798f30d7_23 (published d later : Nat) (h : check_0e2e798f30d7_23 published d) (le : d ≤ later) :
    check_0e2e798f30d7_23 published later := reached_later h le
example : ¬ check_0e2e798f30d7_23 20240229 20240228 := by
  unfold check_0e2e798f30d7_23 reached
  decide
example : check_0e2e798f30d7_23 20240229 20240229 ∧ check_0e2e798f30d7_23 20240229 20240301 := by
  unfold check_0e2e798f30d7_23 reached
  decide

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第二十条（节选）　本条例自2003年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0330694142d5_20 := reached 20030601
theorem rule_0330694142d5_20 (d : Nat) (h : check_0330694142d5_20 d) (later : Nat) (le : d ≤ later) :
    check_0330694142d5_20 later := reached_later h le
example : ¬ check_0330694142d5_20 20030531 ∧ check_0330694142d5_20 20030601 := by
  unfold check_0330694142d5_20 reached
  decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第五十三条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1f6318e690d_53 := reached 20120501
theorem rule_f1f6318e690d_53 (d : Nat) (h : check_f1f6318e690d_53 d) (later : Nat) (le : d ≤ later) :
    check_f1f6318e690d_53 later := reached_later h le
example : ¬ check_f1f6318e690d_53 20120430 ∧ check_f1f6318e690d_53 20120501 := by
  unfold check_f1f6318e690d_53 reached
  decide

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f551fca05c1d_13 (published day : Nat) := reached published day
theorem rule_f551fca05c1d_13 (published d later : Nat) (h : check_f551fca05c1d_13 published d) (le : d ≤ later) :
    check_f551fca05c1d_13 published later := reached_later h le
example : ¬ check_f551fca05c1d_13 20240229 20240228 := by
  unfold check_f551fca05c1d_13 reached
  decide
example : check_f551fca05c1d_13 20240229 20240229 ∧ check_f551fca05c1d_13 20240229 20240301 := by
  unfold check_f551fca05c1d_13 reached
  decide

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbb4cd943c9c_40 (published day : Nat) := reached published day
theorem rule_cbb4cd943c9c_40 (published d later : Nat) (h : check_cbb4cd943c9c_40 published d) (le : d ≤ later) :
    check_cbb4cd943c9c_40 published later := reached_later h le
example : ¬ check_cbb4cd943c9c_40 20240229 20240228 := by
  unfold check_cbb4cd943c9c_40 reached
  decide
example : check_cbb4cd943c9c_40 20240229 20240229 ∧ check_cbb4cd943c9c_40 20240229 20240301 := by
  unfold check_cbb4cd943c9c_40 reached
  decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd90b509d8b8_45 (published day : Nat) := reached published day
theorem rule_fd90b509d8b8_45 (published d later : Nat) (h : check_fd90b509d8b8_45 published d) (le : d ≤ later) :
    check_fd90b509d8b8_45 published later := reached_later h le
example : ¬ check_fd90b509d8b8_45 20240229 20240228 := by
  unfold check_fd90b509d8b8_45 reached
  decide
example : check_fd90b509d8b8_45 20240229 20240229 ∧ check_fd90b509d8b8_45 20240229 20240301 := by
  unfold check_fd90b509d8b8_45 reached
  decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第八十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1760ab9b4aa8_87 (published day : Nat) := reached published day
theorem rule_1760ab9b4aa8_87 (published d later : Nat) (h : check_1760ab9b4aa8_87 published d) (le : d ≤ later) :
    check_1760ab9b4aa8_87 published later := reached_later h le
example : ¬ check_1760ab9b4aa8_87 20240229 20240228 := by
  unfold check_1760ab9b4aa8_87 reached
  decide
example : check_1760ab9b4aa8_87 20240229 20240229 ∧ check_1760ab9b4aa8_87 20240229 20240301 := by
  unfold check_1760ab9b4aa8_87 reached
  decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18882679a19f_36 (published day : Nat) := reached published day
theorem rule_18882679a19f_36 (published d later : Nat) (h : check_18882679a19f_36 published d) (le : d ≤ later) :
    check_18882679a19f_36 published later := reached_later h le
example : ¬ check_18882679a19f_36 20240229 20240228 := by
  unfold check_18882679a19f_36 reached
  decide
example : check_18882679a19f_36 20240229 20240229 ∧ check_18882679a19f_36 20240229 20240301 := by
  unfold check_18882679a19f_36 reached
  decide

/- 《四川省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287e68bf38f9
原文节选
第四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2574f0c03cea_4 (published day : Nat) := reached published day
theorem rule_2574f0c03cea_4 (published d later : Nat) (h : check_2574f0c03cea_4 published d) (le : d ≤ later) :
    check_2574f0c03cea_4 published later := reached_later h le
example : ¬ check_2574f0c03cea_4 20240229 20240228 := by
  unfold check_2574f0c03cea_4 reached
  decide
example : check_2574f0c03cea_4 20240229 20240229 ∧ check_2574f0c03cea_4 20240229 20240301 := by
  unfold check_2574f0c03cea_4 reached
  decide

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第二十二条（节选）　本规定自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efa39aeb7dc5_22 := reached 20060701
theorem rule_efa39aeb7dc5_22 (d : Nat) (h : check_efa39aeb7dc5_22 d) (later : Nat) (le : d ≤ later) :
    check_efa39aeb7dc5_22 later := reached_later h le
example : ¬ check_efa39aeb7dc5_22 20060630 ∧ check_efa39aeb7dc5_22 20060701 := by
  unfold check_efa39aeb7dc5_22 reached
  decide

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第五十三条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccd1be703674_53 (published day : Nat) := reached published day
theorem rule_ccd1be703674_53 (published d later : Nat) (h : check_ccd1be703674_53 published d) (le : d ≤ later) :
    check_ccd1be703674_53 published later := reached_later h le
example : ¬ check_ccd1be703674_53 20240229 20240228 := by
  unfold check_ccd1be703674_53 reached
  decide
example : check_ccd1be703674_53 20240229 20240229 ∧ check_ccd1be703674_53 20240229 20240301 := by
  unfold check_ccd1be703674_53 reached
  decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第七十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e9f764b8b56_77 (published day : Nat) := reached published day
theorem rule_9e9f764b8b56_77 (published d later : Nat) (h : check_9e9f764b8b56_77 published d) (le : d ≤ later) :
    check_9e9f764b8b56_77 published later := reached_later h le
example : ¬ check_9e9f764b8b56_77 20240229 20240228 := by
  unfold check_9e9f764b8b56_77 reached
  decide
example : check_9e9f764b8b56_77 20240229 20240229 ∧ check_9e9f764b8b56_77 20240229 20240301 := by
  unfold check_9e9f764b8b56_77 reached
  decide

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第四十条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93e482a949c5_40 := reached 20090101
theorem rule_93e482a949c5_40 (d : Nat) (h : check_93e482a949c5_40 d) (later : Nat) (le : d ≤ later) :
    check_93e482a949c5_40 later := reached_later h le
example : ¬ check_93e482a949c5_40 20081231 ∧ check_93e482a949c5_40 20090101 := by
  unfold check_93e482a949c5_40 reached
  decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第五十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b18bf3acba7a_50 (published day : Nat) := reached published day
theorem rule_b18bf3acba7a_50 (published d later : Nat) (h : check_b18bf3acba7a_50 published d) (le : d ≤ later) :
    check_b18bf3acba7a_50 published later := reached_later h le
example : ¬ check_b18bf3acba7a_50 20240229 20240228 := by
  unfold check_b18bf3acba7a_50 reached
  decide
example : check_b18bf3acba7a_50 20240229 20240229 ∧ check_b18bf3acba7a_50 20240229 20240301 := by
  unfold check_b18bf3acba7a_50 reached
  decide

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十九条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6672fb9fa0a5_29 := reached 20050101
theorem rule_6672fb9fa0a5_29 (d : Nat) (h : check_6672fb9fa0a5_29 d) (later : Nat) (le : d ≤ later) :
    check_6672fb9fa0a5_29 later := reached_later h le
example : ¬ check_6672fb9fa0a5_29 20041231 ∧ check_6672fb9fa0a5_29 20050101 := by
  unfold check_6672fb9fa0a5_29 reached
  decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第五十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2faf9ab3acd2_50 := reached 20210301
theorem rule_2faf9ab3acd2_50 (d : Nat) (h : check_2faf9ab3acd2_50 d) (later : Nat) (le : d ≤ later) :
    check_2faf9ab3acd2_50 later := reached_later h le
example : ¬ check_2faf9ab3acd2_50 20210228 ∧ check_2faf9ab3acd2_50 20210301 := by
  unfold check_2faf9ab3acd2_50 reached
  decide

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第三十三条（节选）　本条例自2000年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4596a561c399_33 := reached 20001001
theorem rule_4596a561c399_33 (d : Nat) (h : check_4596a561c399_33 d) (later : Nat) (le : d ≤ later) :
    check_4596a561c399_33 later := reached_later h le
example : ¬ check_4596a561c399_33 20000930 ∧ check_4596a561c399_33 20001001 := by
  unfold check_4596a561c399_33 reached
  decide

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第四十四条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9927828a38e_44 := reached 20071001
theorem rule_b9927828a38e_44 (d : Nat) (h : check_b9927828a38e_44 d) (later : Nat) (le : d ≤ later) :
    check_b9927828a38e_44 later := reached_later h le
example : ¬ check_b9927828a38e_44 20070930 ∧ check_b9927828a38e_44 20071001 := by
  unfold check_b9927828a38e_44 reached
  decide

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第三十条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c5f20a953df_30 := reached 19980101
theorem rule_1c5f20a953df_30 (d : Nat) (h : check_1c5f20a953df_30 d) (later : Nat) (le : d ≤ later) :
    check_1c5f20a953df_30 later := reached_later h le
example : ¬ check_1c5f20a953df_30 19971231 ∧ check_1c5f20a953df_30 19980101 := by
  unfold check_1c5f20a953df_30 reached
  decide

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第十一条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5e5433c1ca5_11 (published day : Nat) := reached published day
theorem rule_b5e5433c1ca5_11 (published d later : Nat) (h : check_b5e5433c1ca5_11 published d) (le : d ≤ later) :
    check_b5e5433c1ca5_11 published later := reached_later h le
example : ¬ check_b5e5433c1ca5_11 20240229 20240228 := by
  unfold check_b5e5433c1ca5_11 reached
  decide
example : check_b5e5433c1ca5_11 20240229 20240229 ∧ check_b5e5433c1ca5_11 20240229 20240301 := by
  unfold check_b5e5433c1ca5_11 reached
  decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第二十八条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca6aba71fa52_28 := reached 19970101
theorem rule_ca6aba71fa52_28 (d : Nat) (h : check_ca6aba71fa52_28 d) (later : Nat) (le : d ≤ later) :
    check_ca6aba71fa52_28 later := reached_later h le
example : ¬ check_ca6aba71fa52_28 19961231 ∧ check_ca6aba71fa52_28 19970101 := by
  unfold check_ca6aba71fa52_28 reached
  decide

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第五十三条（节选）　本条例自2026年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd4995be051a_53 := reached 20260801
theorem rule_bd4995be051a_53 (d : Nat) (h : check_bd4995be051a_53 d) (later : Nat) (le : d ≤ later) :
    check_bd4995be051a_53 later := reached_later h le
example : ¬ check_bd4995be051a_53 20260731 ∧ check_bd4995be051a_53 20260801 := by
  unfold check_bd4995be051a_53 reached
  decide

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6471b7a2ca4_46 (published day : Nat) := reached published day
theorem rule_b6471b7a2ca4_46 (published d later : Nat) (h : check_b6471b7a2ca4_46 published d) (le : d ≤ later) :
    check_b6471b7a2ca4_46 published later := reached_later h le
example : ¬ check_b6471b7a2ca4_46 20240229 20240228 := by
  unfold check_b6471b7a2ca4_46 reached
  decide
example : check_b6471b7a2ca4_46 20240229 20240229 ∧ check_b6471b7a2ca4_46 20240229 20240301 := by
  unfold check_b6471b7a2ca4_46 reached
  decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第五十条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54a20cbc41e7_50 := reached 20211001
theorem rule_54a20cbc41e7_50 (d : Nat) (h : check_54a20cbc41e7_50 d) (later : Nat) (le : d ≤ later) :
    check_54a20cbc41e7_50 later := reached_later h le
example : ¬ check_54a20cbc41e7_50 20210930 ∧ check_54a20cbc41e7_50 20211001 := by
  unfold check_54a20cbc41e7_50 reached
  decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第二十八条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30f10677ce82_28 := reached 20020301
theorem rule_30f10677ce82_28 (d : Nat) (h : check_30f10677ce82_28 d) (later : Nat) (le : d ≤ later) :
    check_30f10677ce82_28 later := reached_later h le
example : ¬ check_30f10677ce82_28 20020228 ∧ check_30f10677ce82_28 20020301 := by
  unfold check_30f10677ce82_28 reached
  decide

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二十八条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98f9dab39c31_28 := reached 20021101
theorem rule_98f9dab39c31_28 (d : Nat) (h : check_98f9dab39c31_28 d) (later : Nat) (le : d ≤ later) :
    check_98f9dab39c31_28 later := reached_later h le
example : ¬ check_98f9dab39c31_28 20021031 ∧ check_98f9dab39c31_28 20021101 := by
  unfold check_98f9dab39c31_28 reached
  decide

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b792411e3e0_38 (published day : Nat) := reached published day
theorem rule_3b792411e3e0_38 (published d later : Nat) (h : check_3b792411e3e0_38 published d) (le : d ≤ later) :
    check_3b792411e3e0_38 published later := reached_later h le
example : ¬ check_3b792411e3e0_38 20240229 20240228 := by
  unfold check_3b792411e3e0_38 reached
  decide
example : check_3b792411e3e0_38 20240229 20240229 ∧ check_3b792411e3e0_38 20240229 20240301 := by
  unfold check_3b792411e3e0_38 reached
  decide

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第三十二条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b3d5bda42de_32 := reached 20220101
theorem rule_4b3d5bda42de_32 (d : Nat) (h : check_4b3d5bda42de_32 d) (later : Nat) (le : d ≤ later) :
    check_4b3d5bda42de_32 later := reached_later h le
example : ¬ check_4b3d5bda42de_32 20211231 ∧ check_4b3d5bda42de_32 20220101 := by
  unfold check_4b3d5bda42de_32 reached
  decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十八条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7268988f6dfc_58 := reached 20201001
theorem rule_7268988f6dfc_58 (d : Nat) (h : check_7268988f6dfc_58 d) (later : Nat) (le : d ≤ later) :
    check_7268988f6dfc_58 later := reached_later h le
example : ¬ check_7268988f6dfc_58 20200930 ∧ check_7268988f6dfc_58 20201001 := by
  unfold check_7268988f6dfc_58 reached
  decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第六十三条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7247cfc6f78e_63 := reached 20240901
theorem rule_7247cfc6f78e_63 (d : Nat) (h : check_7247cfc6f78e_63 d) (later : Nat) (le : d ≤ later) :
    check_7247cfc6f78e_63 later := reached_later h le
example : ¬ check_7247cfc6f78e_63 20240831 ∧ check_7247cfc6f78e_63 20240901 := by
  unfold check_7247cfc6f78e_63 reached
  decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第一百零七条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2776517efd7d_107 := reached 20220101
theorem rule_2776517efd7d_107 (d : Nat) (h : check_2776517efd7d_107 d) (later : Nat) (le : d ≤ later) :
    check_2776517efd7d_107 later := reached_later h le
example : ¬ check_2776517efd7d_107 20211231 ∧ check_2776517efd7d_107 20220101 := by
  unfold check_2776517efd7d_107 reached
  decide

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第五十四条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c3f3d7c25e8_54 := reached 20220901
theorem rule_4c3f3d7c25e8_54 (d : Nat) (h : check_4c3f3d7c25e8_54 d) (later : Nat) (le : d ≤ later) :
    check_4c3f3d7c25e8_54 later := reached_later h le
example : ¬ check_4c3f3d7c25e8_54 20220831 ∧ check_4c3f3d7c25e8_54 20220901 := by
  unfold check_4c3f3d7c25e8_54 reached
  decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第五十二条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14484e8f536d_52 := reached 20040101
theorem rule_14484e8f536d_52 (d : Nat) (h : check_14484e8f536d_52 d) (later : Nat) (le : d ≤ later) :
    check_14484e8f536d_52 later := reached_later h le
example : ¬ check_14484e8f536d_52 20031231 ∧ check_14484e8f536d_52 20040101 := by
  unfold check_14484e8f536d_52 reached
  decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第五十七条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22082081f069_57 := reached 20150101
theorem rule_22082081f069_57 (d : Nat) (h : check_22082081f069_57 d) (later : Nat) (le : d ≤ later) :
    check_22082081f069_57 later := reached_later h le
example : ¬ check_22082081f069_57 20141231 ∧ check_22082081f069_57 20150101 := by
  unfold check_22082081f069_57 reached
  decide

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第三十二条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_adafe324f6f5_32 := reached 20020101
theorem rule_adafe324f6f5_32 (d : Nat) (h : check_adafe324f6f5_32 d) (later : Nat) (le : d ≤ later) :
    check_adafe324f6f5_32 later := reached_later h le
example : ¬ check_adafe324f6f5_32 20011231 ∧ check_adafe324f6f5_32 20020101 := by
  unfold check_adafe324f6f5_32 reached
  decide

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第七十条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc2c28dcaf05_70 := reached 20230701
theorem rule_bc2c28dcaf05_70 (d : Nat) (h : check_bc2c28dcaf05_70 d) (later : Nat) (le : d ≤ later) :
    check_bc2c28dcaf05_70 later := reached_later h le
example : ¬ check_bc2c28dcaf05_70 20230630 ∧ check_bc2c28dcaf05_70 20230701 := by
  unfold check_bc2c28dcaf05_70 reached
  decide

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第二十六条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aae3b2e48026_26 := reached 20140101
theorem rule_aae3b2e48026_26 (d : Nat) (h : check_aae3b2e48026_26 d) (later : Nat) (le : d ≤ later) :
    check_aae3b2e48026_26 later := reached_later h le
example : ¬ check_aae3b2e48026_26 20131231 ∧ check_aae3b2e48026_26 20140101 := by
  unfold check_aae3b2e48026_26 reached
  decide

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_875e9e82cd67_39 (published day : Nat) := reached published day
theorem rule_875e9e82cd67_39 (published d later : Nat) (h : check_875e9e82cd67_39 published d) (le : d ≤ later) :
    check_875e9e82cd67_39 published later := reached_later h le
example : ¬ check_875e9e82cd67_39 20240229 20240228 := by
  unfold check_875e9e82cd67_39 reached
  decide
example : check_875e9e82cd67_39 20240229 20240229 ∧ check_875e9e82cd67_39 20240229 20240301 := by
  unfold check_875e9e82cd67_39 reached
  decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第七十二条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b3cf57934b0_72 := reached 20111001
theorem rule_3b3cf57934b0_72 (d : Nat) (h : check_3b3cf57934b0_72 d) (later : Nat) (le : d ≤ later) :
    check_3b3cf57934b0_72 later := reached_later h le
example : ¬ check_3b3cf57934b0_72 20110930 ∧ check_3b3cf57934b0_72 20111001 := by
  unfold check_3b3cf57934b0_72 reached
  decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第九十条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8797dac80494_90 := reached 20120101
theorem rule_8797dac80494_90 (d : Nat) (h : check_8797dac80494_90 d) (later : Nat) (le : d ≤ later) :
    check_8797dac80494_90 later := reached_later h le
example : ¬ check_8797dac80494_90 20111231 ∧ check_8797dac80494_90 20120101 := by
  unfold check_8797dac80494_90 reached
  decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第五十七条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9d1e62c7bd2_57 := reached 20110901
theorem rule_c9d1e62c7bd2_57 (d : Nat) (h : check_c9d1e62c7bd2_57 d) (later : Nat) (le : d ≤ later) :
    check_c9d1e62c7bd2_57 later := reached_later h le
example : ¬ check_c9d1e62c7bd2_57 20110831 ∧ check_c9d1e62c7bd2_57 20110901 := by
  unfold check_c9d1e62c7bd2_57 reached
  decide

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69c6da57150c_46 (published day : Nat) := reached published day
theorem rule_69c6da57150c_46 (published d later : Nat) (h : check_69c6da57150c_46 published d) (le : d ≤ later) :
    check_69c6da57150c_46 published later := reached_later h le
example : ¬ check_69c6da57150c_46 20240229 20240228 := by
  unfold check_69c6da57150c_46 reached
  decide
example : check_69c6da57150c_46 20240229 20240229 ∧ check_69c6da57150c_46 20240229 20240301 := by
  unfold check_69c6da57150c_46 reached
  decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第四十五条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e3d0b87b23a_45 := reached 20130101
theorem rule_4e3d0b87b23a_45 (d : Nat) (h : check_4e3d0b87b23a_45 d) (later : Nat) (le : d ≤ later) :
    check_4e3d0b87b23a_45 later := reached_later h le
example : ¬ check_4e3d0b87b23a_45 20121231 ∧ check_4e3d0b87b23a_45 20130101 := by
  unfold check_4e3d0b87b23a_45 reached
  decide

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第四十五条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54a1352e089c_45 := reached 20090601
theorem rule_54a1352e089c_45 (d : Nat) (h : check_54a1352e089c_45 d) (later : Nat) (le : d ≤ later) :
    check_54a1352e089c_45 later := reached_later h le
example : ¬ check_54a1352e089c_45 20090531 ∧ check_54a1352e089c_45 20090601 := by
  unfold check_54a1352e089c_45 reached
  decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第六十条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eec87d4dc73c_60 := reached 20160901
theorem rule_eec87d4dc73c_60 (d : Nat) (h : check_eec87d4dc73c_60 d) (later : Nat) (le : d ≤ later) :
    check_eec87d4dc73c_60 later := reached_later h le
example : ¬ check_eec87d4dc73c_60 20160831 ∧ check_eec87d4dc73c_60 20160901 := by
  unfold check_eec87d4dc73c_60 reached
  decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第八十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8489137bad8_81 := reached 20190101
theorem rule_f8489137bad8_81 (d : Nat) (h : check_f8489137bad8_81 d) (later : Nat) (le : d ≤ later) :
    check_f8489137bad8_81 later := reached_later h le
example : ¬ check_f8489137bad8_81 20181231 ∧ check_f8489137bad8_81 20190101 := by
  unfold check_f8489137bad8_81 reached
  decide

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b15e21c1158_45 (published day : Nat) := reached published day
theorem rule_0b15e21c1158_45 (published d later : Nat) (h : check_0b15e21c1158_45 published d) (le : d ≤ later) :
    check_0b15e21c1158_45 published later := reached_later h le
example : ¬ check_0b15e21c1158_45 20240229 20240228 := by
  unfold check_0b15e21c1158_45 reached
  decide
example : check_0b15e21c1158_45 20240229 20240229 ∧ check_0b15e21c1158_45 20240229 20240301 := by
  unfold check_0b15e21c1158_45 reached
  decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第四十二条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de1a15ab58c6_42 := reached 20011001
theorem rule_de1a15ab58c6_42 (d : Nat) (h : check_de1a15ab58c6_42 d) (later : Nat) (le : d ≤ later) :
    check_de1a15ab58c6_42 later := reached_later h le
example : ¬ check_de1a15ab58c6_42 20010930 ∧ check_de1a15ab58c6_42 20011001 := by
  unfold check_de1a15ab58c6_42 reached
  decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第八十五条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57de30009e03_85 := reached 20070101
theorem rule_57de30009e03_85 (d : Nat) (h : check_57de30009e03_85 d) (later : Nat) (le : d ≤ later) :
    check_57de30009e03_85 later := reached_later h le
example : ¬ check_57de30009e03_85 20061231 ∧ check_57de30009e03_85 20070101 := by
  unfold check_57de30009e03_85 reached
  decide

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第十七条（节选）　本实施办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26a56d2cdbd4_17 := reached 20160101
theorem rule_26a56d2cdbd4_17 (d : Nat) (h : check_26a56d2cdbd4_17 d) (later : Nat) (le : d ≤ later) :
    check_26a56d2cdbd4_17 later := reached_later h le
example : ¬ check_26a56d2cdbd4_17 20151231 ∧ check_26a56d2cdbd4_17 20160101 := by
  unfold check_26a56d2cdbd4_17 reached
  decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第四十九条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b3ea3538ae3_49 := reached 20200901
theorem rule_0b3ea3538ae3_49 (d : Nat) (h : check_0b3ea3538ae3_49 d) (later : Nat) (le : d ≤ later) :
    check_0b3ea3538ae3_49 later := reached_later h le
example : ¬ check_0b3ea3538ae3_49 20200831 ∧ check_0b3ea3538ae3_49 20200901 := by
  unfold check_0b3ea3538ae3_49 reached
  decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e334d9eded5e_43 (published day : Nat) := reached published day
theorem rule_e334d9eded5e_43 (published d later : Nat) (h : check_e334d9eded5e_43 published d) (le : d ≤ later) :
    check_e334d9eded5e_43 published later := reached_later h le
example : ¬ check_e334d9eded5e_43 20240229 20240228 := by
  unfold check_e334d9eded5e_43 reached
  decide
example : check_e334d9eded5e_43 20240229 20240229 ∧ check_e334d9eded5e_43 20240229 20240301 := by
  unfold check_e334d9eded5e_43 reached
  decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第五十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7d575a98049_55 (published day : Nat) := reached published day
theorem rule_c7d575a98049_55 (published d later : Nat) (h : check_c7d575a98049_55 published d) (le : d ≤ later) :
    check_c7d575a98049_55 published later := reached_later h le
example : ¬ check_c7d575a98049_55 20240229 20240228 := by
  unfold check_c7d575a98049_55 reached
  decide
example : check_c7d575a98049_55 20240229 20240229 ∧ check_c7d575a98049_55 20240229 20240301 := by
  unfold check_c7d575a98049_55 reached
  decide

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第四十一条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1daca8618902_41 := reached 20091201
theorem rule_1daca8618902_41 (d : Nat) (h : check_1daca8618902_41 d) (later : Nat) (le : d ≤ later) :
    check_1daca8618902_41 later := reached_later h le
example : ¬ check_1daca8618902_41 20091130 ∧ check_1daca8618902_41 20091201 := by
  unfold check_1daca8618902_41 reached
  decide

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第二十二条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa9f1e9728de_22 := reached 20050701
theorem rule_fa9f1e9728de_22 (d : Nat) (h : check_fa9f1e9728de_22 d) (later : Nat) (le : d ≤ later) :
    check_fa9f1e9728de_22 later := reached_later h le
example : ¬ check_fa9f1e9728de_22 20050630 ∧ check_fa9f1e9728de_22 20050701 := by
  unfold check_fa9f1e9728de_22 reached
  decide

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第三十五条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf9894ad5548_35 := reached 20140601
theorem rule_cf9894ad5548_35 (d : Nat) (h : check_cf9894ad5548_35 d) (later : Nat) (le : d ≤ later) :
    check_cf9894ad5548_35 later := reached_later h le
example : ¬ check_cf9894ad5548_35 20140531 ∧ check_cf9894ad5548_35 20140601 := by
  unfold check_cf9894ad5548_35 reached
  decide

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第六十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95d83ec817d1_60 := reached 20230101
theorem rule_95d83ec817d1_60 (d : Nat) (h : check_95d83ec817d1_60 d) (later : Nat) (le : d ≤ later) :
    check_95d83ec817d1_60 later := reached_later h le
example : ¬ check_95d83ec817d1_60 20221231 ∧ check_95d83ec817d1_60 20230101 := by
  unfold check_95d83ec817d1_60 reached
  decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第五十五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bf635de57c3_55 := reached 20140101
theorem rule_1bf635de57c3_55 (d : Nat) (h : check_1bf635de57c3_55 d) (later : Nat) (le : d ≤ later) :
    check_1bf635de57c3_55 later := reached_later h le
example : ¬ check_1bf635de57c3_55 20131231 ∧ check_1bf635de57c3_55 20140101 := by
  unfold check_1bf635de57c3_55 reached
  decide

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第五十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ae89507143a_54 (published day : Nat) := reached published day
theorem rule_2ae89507143a_54 (published d later : Nat) (h : check_2ae89507143a_54 published d) (le : d ≤ later) :
    check_2ae89507143a_54 published later := reached_later h le
example : ¬ check_2ae89507143a_54 20240229 20240228 := by
  unfold check_2ae89507143a_54 reached
  decide
example : check_2ae89507143a_54 20240229 20240229 ∧ check_2ae89507143a_54 20240229 20240301 := by
  unfold check_2ae89507143a_54 reached
  decide

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第三十二条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87c33af3c91a_32 := reached 20260101
theorem rule_87c33af3c91a_32 (d : Nat) (h : check_87c33af3c91a_32 d) (later : Nat) (le : d ≤ later) :
    check_87c33af3c91a_32 later := reached_later h le
example : ¬ check_87c33af3c91a_32 20251231 ∧ check_87c33af3c91a_32 20260101 := by
  unfold check_87c33af3c91a_32 reached
  decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第三十一条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69bcf05b0150_31 := reached 20060301
theorem rule_69bcf05b0150_31 (d : Nat) (h : check_69bcf05b0150_31 d) (later : Nat) (le : d ≤ later) :
    check_69bcf05b0150_31 later := reached_later h le
example : ¬ check_69bcf05b0150_31 20060228 ∧ check_69bcf05b0150_31 20060301 := by
  unfold check_69bcf05b0150_31 reached
  decide

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十九条（节选）　本条例自2026年6月9日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0228fd29d47e_49 := reached 20260609
theorem rule_0228fd29d47e_49 (d : Nat) (h : check_0228fd29d47e_49 d) (later : Nat) (le : d ≤ later) :
    check_0228fd29d47e_49 later := reached_later h le
example : ¬ check_0228fd29d47e_49 20260608 ∧ check_0228fd29d47e_49 20260609 := by
  unfold check_0228fd29d47e_49 reached
  decide

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第二十六条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff6dbec764d2_26 := reached 20010101
theorem rule_ff6dbec764d2_26 (d : Nat) (h : check_ff6dbec764d2_26 d) (later : Nat) (le : d ≤ later) :
    check_ff6dbec764d2_26 later := reached_later h le
example : ¬ check_ff6dbec764d2_26 20001231 ∧ check_ff6dbec764d2_26 20010101 := by
  unfold check_ff6dbec764d2_26 reached
  decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第四十八条（节选）　本条例自2014年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b96fa3783d71_48 := reached 20140101
theorem rule_b96fa3783d71_48 (d : Nat) (h : check_b96fa3783d71_48 d) (later : Nat) (le : d ≤ later) :
    check_b96fa3783d71_48 later := reached_later h le
example : ¬ check_b96fa3783d71_48 20131231 ∧ check_b96fa3783d71_48 20140101 := by
  unfold check_b96fa3783d71_48 reached
  decide

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第四十二条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ebfc8ee6000_42 := reached 19970101
theorem rule_9ebfc8ee6000_42 (d : Nat) (h : check_9ebfc8ee6000_42 d) (later : Nat) (le : d ≤ later) :
    check_9ebfc8ee6000_42 later := reached_later h le
example : ¬ check_9ebfc8ee6000_42 19961231 ∧ check_9ebfc8ee6000_42 19970101 := by
  unfold check_9ebfc8ee6000_42 reached
  decide

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第十五条（节选）　本规定自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b079fe003397_15 := reached 20090501
theorem rule_b079fe003397_15 (d : Nat) (h : check_b079fe003397_15 d) (later : Nat) (le : d ≤ later) :
    check_b079fe003397_15 later := reached_later h le
example : ¬ check_b079fe003397_15 20090430 ∧ check_b079fe003397_15 20090501 := by
  unfold check_b079fe003397_15 reached
  decide

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1547c0c6a78f_29 (published day : Nat) := reached published day
theorem rule_1547c0c6a78f_29 (published d later : Nat) (h : check_1547c0c6a78f_29 published d) (le : d ≤ later) :
    check_1547c0c6a78f_29 published later := reached_later h le
example : ¬ check_1547c0c6a78f_29 20240229 20240228 := by
  unfold check_1547c0c6a78f_29 reached
  decide
example : check_1547c0c6a78f_29 20240229 20240229 ∧ check_1547c0c6a78f_29 20240229 20240301 := by
  unfold check_1547c0c6a78f_29 reached
  decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第六十七条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_034771c40f9d_67 := reached 20080101
theorem rule_034771c40f9d_67 (d : Nat) (h : check_034771c40f9d_67 d) (later : Nat) (le : d ≤ later) :
    check_034771c40f9d_67 later := reached_later h le
example : ¬ check_034771c40f9d_67 20071231 ∧ check_034771c40f9d_67 20080101 := by
  unfold check_034771c40f9d_67 reached
  decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第六十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ef748246169_60 (published day : Nat) := reached published day
theorem rule_1ef748246169_60 (published d later : Nat) (h : check_1ef748246169_60 published d) (le : d ≤ later) :
    check_1ef748246169_60 published later := reached_later h le
example : ¬ check_1ef748246169_60 20240229 20240228 := by
  unfold check_1ef748246169_60 reached
  decide
example : check_1ef748246169_60 20240229 20240229 ∧ check_1ef748246169_60 20240229 20240301 := by
  unfold check_1ef748246169_60 reached
  decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第五十八条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f870708159c4_58 := reached 20220701
theorem rule_f870708159c4_58 (d : Nat) (h : check_f870708159c4_58 d) (later : Nat) (le : d ≤ later) :
    check_f870708159c4_58 later := reached_later h le
example : ¬ check_f870708159c4_58 20220630 ∧ check_f870708159c4_58 20220701 := by
  unfold check_f870708159c4_58 reached
  decide

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第五十二条（节选）　本条例自1998年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5395ba9b949f_52 := reached 19980801
theorem rule_5395ba9b949f_52 (d : Nat) (h : check_5395ba9b949f_52 d) (later : Nat) (le : d ≤ later) :
    check_5395ba9b949f_52 later := reached_later h le
example : ¬ check_5395ba9b949f_52 19980731 ∧ check_5395ba9b949f_52 19980801 := by
  unfold check_5395ba9b949f_52 reached
  decide

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第六十二条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_faf4e3e98b56_62 := reached 20190901
theorem rule_faf4e3e98b56_62 (d : Nat) (h : check_faf4e3e98b56_62 d) (later : Nat) (le : d ≤ later) :
    check_faf4e3e98b56_62 later := reached_later h le
example : ¬ check_faf4e3e98b56_62 20190831 ∧ check_faf4e3e98b56_62 20190901 := by
  unfold check_faf4e3e98b56_62 reached
  decide

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第四十三条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f73a5d331b4b_43 := reached 20220301
theorem rule_f73a5d331b4b_43 (d : Nat) (h : check_f73a5d331b4b_43 d) (later : Nat) (le : d ≤ later) :
    check_f73a5d331b4b_43 later := reached_later h le
example : ¬ check_f73a5d331b4b_43 20220228 ∧ check_f73a5d331b4b_43 20220301 := by
  unfold check_f73a5d331b4b_43 reached
  decide

end LocalLaw.Supplement
