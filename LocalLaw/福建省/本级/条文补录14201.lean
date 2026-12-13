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

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第十四条（节选）　本规定自1986年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b5ab6ebacc1_14 := reached 19860101
theorem rule_2b5ab6ebacc1_14 (d : Nat) (h : check_2b5ab6ebacc1_14 d) (later : Nat) (le : d ≤ later) :
    check_2b5ab6ebacc1_14 later := reached_later h le
example : ¬ check_2b5ab6ebacc1_14 19851231 ∧ check_2b5ab6ebacc1_14 19860101 := by
  unfold check_2b5ab6ebacc1_14 reached
  decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第六十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f566009be44a_63 (published day : Nat) := reached published day
theorem rule_f566009be44a_63 (published d later : Nat) (h : check_f566009be44a_63 published d) (le : d ≤ later) :
    check_f566009be44a_63 published later := reached_later h le
example : ¬ check_f566009be44a_63 20240229 20240228 := by
  unfold check_f566009be44a_63 reached
  decide
example : check_f566009be44a_63 20240229 20240229 ∧ check_f566009be44a_63 20240229 20240301 := by
  unfold check_f566009be44a_63 reached
  decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第三十二条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a48c0d79d73_32 := reached 20111201
theorem rule_1a48c0d79d73_32 (d : Nat) (h : check_1a48c0d79d73_32 d) (later : Nat) (le : d ≤ later) :
    check_1a48c0d79d73_32 later := reached_later h le
example : ¬ check_1a48c0d79d73_32 20111130 ∧ check_1a48c0d79d73_32 20111201 := by
  unfold check_1a48c0d79d73_32 reached
  decide

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第二十五条（节选）　本条例自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60835743f05b_25 := reached 19960101
theorem rule_60835743f05b_25 (d : Nat) (h : check_60835743f05b_25 d) (later : Nat) (le : d ≤ later) :
    check_60835743f05b_25 later := reached_later h le
example : ¬ check_60835743f05b_25 19951231 ∧ check_60835743f05b_25 19960101 := by
  unfold check_60835743f05b_25 reached
  decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第四十四条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb3d125c8f0f_44 := reached 20140101
theorem rule_cb3d125c8f0f_44 (d : Nat) (h : check_cb3d125c8f0f_44 d) (later : Nat) (le : d ≤ later) :
    check_cb3d125c8f0f_44 later := reached_later h le
example : ¬ check_cb3d125c8f0f_44 20131231 ∧ check_cb3d125c8f0f_44 20140101 := by
  unfold check_cb3d125c8f0f_44 reached
  decide

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第六十六条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d460a97e7f6_66 := reached 20160901
theorem rule_6d460a97e7f6_66 (d : Nat) (h : check_6d460a97e7f6_66 d) (later : Nat) (le : d ≤ later) :
    check_6d460a97e7f6_66 later := reached_later h le
example : ¬ check_6d460a97e7f6_66 20160831 ∧ check_6d460a97e7f6_66 20160901 := by
  unfold check_6d460a97e7f6_66 reached
  decide

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文节选
第十条（节选）　本规定自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69dc0f3d9009_10 := reached 20160601
theorem rule_69dc0f3d9009_10 (d : Nat) (h : check_69dc0f3d9009_10 d) (later : Nat) (le : d ≤ later) :
    check_69dc0f3d9009_10 later := reached_later h le
example : ¬ check_69dc0f3d9009_10 20160531 ∧ check_69dc0f3d9009_10 20160601 := by
  unfold check_69dc0f3d9009_10 reached
  decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第三十一条（节选）　本规定自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5182caef76ce_31 := reached 20060101
theorem rule_5182caef76ce_31 (d : Nat) (h : check_5182caef76ce_31 d) (later : Nat) (le : d ≤ later) :
    check_5182caef76ce_31 later := reached_later h le
example : ¬ check_5182caef76ce_31 20051231 ∧ check_5182caef76ce_31 20060101 := by
  unfold check_5182caef76ce_31 reached
  decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第五十九条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_863a85107256_59 := reached 20250301
theorem rule_863a85107256_59 (d : Nat) (h : check_863a85107256_59 d) (later : Nat) (le : d ≤ later) :
    check_863a85107256_59 later := reached_later h le
example : ¬ check_863a85107256_59 20250228 ∧ check_863a85107256_59 20250301 := by
  unfold check_863a85107256_59 reached
  decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99fcf72dac5d_39 (published day : Nat) := reached published day
theorem rule_99fcf72dac5d_39 (published d later : Nat) (h : check_99fcf72dac5d_39 published d) (le : d ≤ later) :
    check_99fcf72dac5d_39 published later := reached_later h le
example : ¬ check_99fcf72dac5d_39 20240229 20240228 := by
  unfold check_99fcf72dac5d_39 reached
  decide
example : check_99fcf72dac5d_39 20240229 20240229 ∧ check_99fcf72dac5d_39 20240229 20240301 := by
  unfold check_99fcf72dac5d_39 reached
  decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第六十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8dc95d80edd_65 (published day : Nat) := reached published day
theorem rule_a8dc95d80edd_65 (published d later : Nat) (h : check_a8dc95d80edd_65 published d) (le : d ≤ later) :
    check_a8dc95d80edd_65 published later := reached_later h le
example : ¬ check_a8dc95d80edd_65 20240229 20240228 := by
  unfold check_a8dc95d80edd_65 reached
  decide
example : check_a8dc95d80edd_65 20240229 20240229 ∧ check_a8dc95d80edd_65 20240229 20240301 := by
  unfold check_a8dc95d80edd_65 reached
  decide

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第十三条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08620a7be872_13 (published day : Nat) := reached published day
theorem rule_08620a7be872_13 (published d later : Nat) (h : check_08620a7be872_13 published d) (le : d ≤ later) :
    check_08620a7be872_13 published later := reached_later h le
example : ¬ check_08620a7be872_13 20240229 20240228 := by
  unfold check_08620a7be872_13 reached
  decide
example : check_08620a7be872_13 20240229 20240229 ∧ check_08620a7be872_13 20240229 20240301 := by
  unfold check_08620a7be872_13 reached
  decide

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第三十条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_810702b3ed5d_30 := reached 20021201
theorem rule_810702b3ed5d_30 (d : Nat) (h : check_810702b3ed5d_30 d) (later : Nat) (le : d ≤ later) :
    check_810702b3ed5d_30 later := reached_later h le
example : ¬ check_810702b3ed5d_30 20021130 ∧ check_810702b3ed5d_30 20021201 := by
  unfold check_810702b3ed5d_30 reached
  decide

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第二十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7567bd1001b7_20 (published day : Nat) := reached published day
theorem rule_7567bd1001b7_20 (published d later : Nat) (h : check_7567bd1001b7_20 published d) (le : d ≤ later) :
    check_7567bd1001b7_20 published later := reached_later h le
example : ¬ check_7567bd1001b7_20 20240229 20240228 := by
  unfold check_7567bd1001b7_20 reached
  decide
example : check_7567bd1001b7_20 20240229 20240229 ∧ check_7567bd1001b7_20 20240229 20240301 := by
  unfold check_7567bd1001b7_20 reached
  decide

/- 《福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe8e7f3fba
原文节选
第八条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ebf55f3f669_8 (published day : Nat) := reached published day
theorem rule_9ebf55f3f669_8 (published d later : Nat) (h : check_9ebf55f3f669_8 published d) (le : d ≤ later) :
    check_9ebf55f3f669_8 published later := reached_later h le
example : ¬ check_9ebf55f3f669_8 20240229 20240228 := by
  unfold check_9ebf55f3f669_8 reached
  decide
example : check_9ebf55f3f669_8 20240229 20240229 ∧ check_9ebf55f3f669_8 20240229 20240301 := by
  unfold check_9ebf55f3f669_8 reached
  decide

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第五十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a0f2003a56d_56 (published day : Nat) := reached published day
theorem rule_4a0f2003a56d_56 (published d later : Nat) (h : check_4a0f2003a56d_56 published d) (le : d ≤ later) :
    check_4a0f2003a56d_56 published later := reached_later h le
example : ¬ check_4a0f2003a56d_56 20240229 20240228 := by
  unfold check_4a0f2003a56d_56 reached
  decide
example : check_4a0f2003a56d_56 20240229 20240229 ∧ check_4a0f2003a56d_56 20240229 20240301 := by
  unfold check_4a0f2003a56d_56 reached
  decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六十九条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c39907991c8_69 (published day : Nat) := reached published day
theorem rule_5c39907991c8_69 (published d later : Nat) (h : check_5c39907991c8_69 published d) (le : d ≤ later) :
    check_5c39907991c8_69 published later := reached_later h le
example : ¬ check_5c39907991c8_69 20240229 20240228 := by
  unfold check_5c39907991c8_69 reached
  decide
example : check_5c39907991c8_69 20240229 20240229 ∧ check_5c39907991c8_69 20240229 20240301 := by
  unfold check_5c39907991c8_69 reached
  decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第四十二条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2dcc2e042df1_42 := reached 20090301
theorem rule_2dcc2e042df1_42 (d : Nat) (h : check_2dcc2e042df1_42 d) (later : Nat) (le : d ≤ later) :
    check_2dcc2e042df1_42 later := reached_later h le
example : ¬ check_2dcc2e042df1_42 20090228 ∧ check_2dcc2e042df1_42 20090301 := by
  unfold check_2dcc2e042df1_42 reached
  decide

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第二十七条（节选）　本条例自1998年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_888be99381b8_27 := reached 19980501
theorem rule_888be99381b8_27 (d : Nat) (h : check_888be99381b8_27 d) (later : Nat) (le : d ≤ later) :
    check_888be99381b8_27 later := reached_later h le
example : ¬ check_888be99381b8_27 19980430 ∧ check_888be99381b8_27 19980501 := by
  unfold check_888be99381b8_27 reached
  decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第三十二条（节选）　本条例自1987年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb1dedc137d1_32 := reached 19870901
theorem rule_cb1dedc137d1_32 (d : Nat) (h : check_cb1dedc137d1_32 d) (later : Nat) (le : d ≤ later) :
    check_cb1dedc137d1_32 later := reached_later h le
example : ¬ check_cb1dedc137d1_32 19870831 ∧ check_cb1dedc137d1_32 19870901 := by
  unfold check_cb1dedc137d1_32 reached
  decide

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第四十条（节选）　本条例自2009年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88be323fca16_40 := reached 20090101
theorem rule_88be323fca16_40 (d : Nat) (h : check_88be323fca16_40 d) (later : Nat) (le : d ≤ later) :
    check_88be323fca16_40 later := reached_later h le
example : ¬ check_88be323fca16_40 20081231 ∧ check_88be323fca16_40 20090101 := by
  unfold check_88be323fca16_40 reached
  decide

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f623fb229e98_24 (published day : Nat) := reached published day
theorem rule_f623fb229e98_24 (published d later : Nat) (h : check_f623fb229e98_24 published d) (le : d ≤ later) :
    check_f623fb229e98_24 published later := reached_later h le
example : ¬ check_f623fb229e98_24 20240229 20240228 := by
  unfold check_f623fb229e98_24 reached
  decide
example : check_f623fb229e98_24 20240229 20240229 ∧ check_f623fb229e98_24 20240229 20240301 := by
  unfold check_f623fb229e98_24 reached
  decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第三十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f4d54f4ee91_35 := reached 20110101
theorem rule_4f4d54f4ee91_35 (d : Nat) (h : check_4f4d54f4ee91_35 d) (later : Nat) (le : d ≤ later) :
    check_4f4d54f4ee91_35 later := reached_later h le
example : ¬ check_4f4d54f4ee91_35 20101231 ∧ check_4f4d54f4ee91_35 20110101 := by
  unfold check_4f4d54f4ee91_35 reached
  decide

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第四十四条（节选）　本条例自2021年7月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_541ff0189d65_44 := reached 20210701
theorem rule_541ff0189d65_44 (d : Nat) (h : check_541ff0189d65_44 d) (later : Nat) (le : d ≤ later) :
    check_541ff0189d65_44 later := reached_later h le
example : ¬ check_541ff0189d65_44 20210630 ∧ check_541ff0189d65_44 20210701 := by
  unfold check_541ff0189d65_44 reached
  decide

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第二十四条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3a2749317dd_24 := reached 20061001
theorem rule_a3a2749317dd_24 (d : Nat) (h : check_a3a2749317dd_24 d) (later : Nat) (le : d ≤ later) :
    check_a3a2749317dd_24 later := reached_later h le
example : ¬ check_a3a2749317dd_24 20060930 ∧ check_a3a2749317dd_24 20061001 := by
  unfold check_a3a2749317dd_24 reached
  decide

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第五十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26a4d8af53d9_51 (published day : Nat) := reached published day
theorem rule_26a4d8af53d9_51 (published d later : Nat) (h : check_26a4d8af53d9_51 published d) (le : d ≤ later) :
    check_26a4d8af53d9_51 published later := reached_later h le
example : ¬ check_26a4d8af53d9_51 20240229 20240228 := by
  unfold check_26a4d8af53d9_51 reached
  decide
example : check_26a4d8af53d9_51 20240229 20240229 ∧ check_26a4d8af53d9_51 20240229 20240301 := by
  unfold check_26a4d8af53d9_51 reached
  decide

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第四十五条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_189e56389d61_45 := reached 20241201
theorem rule_189e56389d61_45 (d : Nat) (h : check_189e56389d61_45 d) (later : Nat) (le : d ≤ later) :
    check_189e56389d61_45 later := reached_later h le
example : ¬ check_189e56389d61_45 20241130 ∧ check_189e56389d61_45 20241201 := by
  unfold check_189e56389d61_45 reached
  decide

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第二十八条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c40d9fef15ef_28 := reached 20100101
theorem rule_c40d9fef15ef_28 (d : Nat) (h : check_c40d9fef15ef_28 d) (later : Nat) (le : d ≤ later) :
    check_c40d9fef15ef_28 later := reached_later h le
example : ¬ check_c40d9fef15ef_28 20091231 ∧ check_c40d9fef15ef_28 20100101 := by
  unfold check_c40d9fef15ef_28 reached
  decide

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第二十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63bd457f2811_25 := reached 20110101
theorem rule_63bd457f2811_25 (d : Nat) (h : check_63bd457f2811_25 d) (later : Nat) (le : d ≤ later) :
    check_63bd457f2811_25 later := reached_later h le
example : ¬ check_63bd457f2811_25 20101231 ∧ check_63bd457f2811_25 20110101 := by
  unfold check_63bd457f2811_25 reached
  decide

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第五十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36b1793e431f_55 := reached 20180101
theorem rule_36b1793e431f_55 (d : Nat) (h : check_36b1793e431f_55 d) (later : Nat) (le : d ≤ later) :
    check_36b1793e431f_55 later := reached_later h le
example : ¬ check_36b1793e431f_55 20171231 ∧ check_36b1793e431f_55 20180101 := by
  unfold check_36b1793e431f_55 reached
  decide

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第三十七条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3dcf22360fa_37 := reached 20120601
theorem rule_f3dcf22360fa_37 (d : Nat) (h : check_f3dcf22360fa_37 d) (later : Nat) (le : d ≤ later) :
    check_f3dcf22360fa_37 later := reached_later h le
example : ¬ check_f3dcf22360fa_37 20120531 ∧ check_f3dcf22360fa_37 20120601 := by
  unfold check_f3dcf22360fa_37 reached
  decide

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef0f175013c2_37 (published day : Nat) := reached published day
theorem rule_ef0f175013c2_37 (published d later : Nat) (h : check_ef0f175013c2_37 published d) (le : d ≤ later) :
    check_ef0f175013c2_37 published later := reached_later h le
example : ¬ check_ef0f175013c2_37 20240229 20240228 := by
  unfold check_ef0f175013c2_37 reached
  decide
example : check_ef0f175013c2_37 20240229 20240229 ∧ check_ef0f175013c2_37 20240229 20240301 := by
  unfold check_ef0f175013c2_37 reached
  decide

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第二十五条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52a10519b3e4_25 := reached 20151201
theorem rule_52a10519b3e4_25 (d : Nat) (h : check_52a10519b3e4_25 d) (later : Nat) (le : d ≤ later) :
    check_52a10519b3e4_25 later := reached_later h le
example : ¬ check_52a10519b3e4_25 20151130 ∧ check_52a10519b3e4_25 20151201 := by
  unfold check_52a10519b3e4_25 reached
  decide

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第二十七条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2f246ebaae2_27 := reached 20121201
theorem rule_c2f246ebaae2_27 (d : Nat) (h : check_c2f246ebaae2_27 d) (later : Nat) (le : d ≤ later) :
    check_c2f246ebaae2_27 later := reached_later h le
example : ¬ check_c2f246ebaae2_27 20121130 ∧ check_c2f246ebaae2_27 20121201 := by
  unfold check_c2f246ebaae2_27 reached
  decide

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00e72ec6a4c3_19 (published day : Nat) := reached published day
theorem rule_00e72ec6a4c3_19 (published d later : Nat) (h : check_00e72ec6a4c3_19 published d) (le : d ≤ later) :
    check_00e72ec6a4c3_19 published later := reached_later h le
example : ¬ check_00e72ec6a4c3_19 20240229 20240228 := by
  unfold check_00e72ec6a4c3_19 reached
  decide
example : check_00e72ec6a4c3_19 20240229 20240229 ∧ check_00e72ec6a4c3_19 20240229 20240301 := by
  unfold check_00e72ec6a4c3_19 reached
  decide

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2adbb8a66a25_12 (published day : Nat) := reached published day
theorem rule_2adbb8a66a25_12 (published d later : Nat) (h : check_2adbb8a66a25_12 published d) (le : d ≤ later) :
    check_2adbb8a66a25_12 published later := reached_later h le
example : ¬ check_2adbb8a66a25_12 20240229 20240228 := by
  unfold check_2adbb8a66a25_12 reached
  decide
example : check_2adbb8a66a25_12 20240229 20240229 ∧ check_2adbb8a66a25_12 20240229 20240301 := by
  unfold check_2adbb8a66a25_12 reached
  decide

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第五十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c63d7728e3c_54 (published day : Nat) := reached published day
theorem rule_5c63d7728e3c_54 (published d later : Nat) (h : check_5c63d7728e3c_54 published d) (le : d ≤ later) :
    check_5c63d7728e3c_54 published later := reached_later h le
example : ¬ check_5c63d7728e3c_54 20240229 20240228 := by
  unfold check_5c63d7728e3c_54 reached
  decide
example : check_5c63d7728e3c_54 20240229 20240229 ∧ check_5c63d7728e3c_54 20240229 20240301 := by
  unfold check_5c63d7728e3c_54 reached
  decide

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第三十四条（节选）　本条例自2001年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aafcd7199ffd_34 := reached 20010901
theorem rule_aafcd7199ffd_34 (d : Nat) (h : check_aafcd7199ffd_34 d) (later : Nat) (le : d ≤ later) :
    check_aafcd7199ffd_34 later := reached_later h le
example : ¬ check_aafcd7199ffd_34 20010831 ∧ check_aafcd7199ffd_34 20010901 := by
  unfold check_aafcd7199ffd_34 reached
  decide

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9c95c2d7e41_34 (published day : Nat) := reached published day
theorem rule_f9c95c2d7e41_34 (published d later : Nat) (h : check_f9c95c2d7e41_34 published d) (le : d ≤ later) :
    check_f9c95c2d7e41_34 published later := reached_later h le
example : ¬ check_f9c95c2d7e41_34 20240229 20240228 := by
  unfold check_f9c95c2d7e41_34 reached
  decide
example : check_f9c95c2d7e41_34 20240229 20240229 ∧ check_f9c95c2d7e41_34 20240229 20240301 := by
  unfold check_f9c95c2d7e41_34 reached
  decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第三十六条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_258f51bbffcd_36 := reached 20051201
theorem rule_258f51bbffcd_36 (d : Nat) (h : check_258f51bbffcd_36 d) (later : Nat) (le : d ≤ later) :
    check_258f51bbffcd_36 later := reached_later h le
example : ¬ check_258f51bbffcd_36 20051130 ∧ check_258f51bbffcd_36 20051201 := by
  unfold check_258f51bbffcd_36 reached
  decide

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第三十五条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c793095b1b84_35 := reached 20021001
theorem rule_c793095b1b84_35 (d : Nat) (h : check_c793095b1b84_35 d) (later : Nat) (le : d ≤ later) :
    check_c793095b1b84_35 later := reached_later h le
example : ¬ check_c793095b1b84_35 20020930 ∧ check_c793095b1b84_35 20021001 := by
  unfold check_c793095b1b84_35 reached
  decide

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三十七条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8884e08eb54_37 := reached 20150601
theorem rule_a8884e08eb54_37 (d : Nat) (h : check_a8884e08eb54_37 d) (later : Nat) (le : d ≤ later) :
    check_a8884e08eb54_37 later := reached_later h le
example : ¬ check_a8884e08eb54_37 20150531 ∧ check_a8884e08eb54_37 20150601 := by
  unfold check_a8884e08eb54_37 reached
  decide

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e82387f850e_30 (published day : Nat) := reached published day
theorem rule_0e82387f850e_30 (published d later : Nat) (h : check_0e82387f850e_30 published d) (le : d ≤ later) :
    check_0e82387f850e_30 published later := reached_later h le
example : ¬ check_0e82387f850e_30 20240229 20240228 := by
  unfold check_0e82387f850e_30 reached
  decide
example : check_0e82387f850e_30 20240229 20240229 ∧ check_0e82387f850e_30 20240229 20240301 := by
  unfold check_0e82387f850e_30 reached
  decide

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_476a402fd75c_21 (published day : Nat) := reached published day
theorem rule_476a402fd75c_21 (published d later : Nat) (h : check_476a402fd75c_21 published d) (le : d ≤ later) :
    check_476a402fd75c_21 published later := reached_later h le
example : ¬ check_476a402fd75c_21 20240229 20240228 := by
  unfold check_476a402fd75c_21 reached
  decide
example : check_476a402fd75c_21 20240229 20240229 ∧ check_476a402fd75c_21 20240229 20240301 := by
  unfold check_476a402fd75c_21 reached
  decide

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第三十四条（节选）　本条例自1990年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6549541c9c36_34 := reached 19901001
theorem rule_6549541c9c36_34 (d : Nat) (h : check_6549541c9c36_34 d) (later : Nat) (le : d ≤ later) :
    check_6549541c9c36_34 later := reached_later h le
example : ¬ check_6549541c9c36_34 19900930 ∧ check_6549541c9c36_34 19901001 := by
  unfold check_6549541c9c36_34 reached
  decide

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第三十四条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_adcfa1acd905_34 := reached 20160901
theorem rule_adcfa1acd905_34 (d : Nat) (h : check_adcfa1acd905_34 d) (later : Nat) (le : d ≤ later) :
    check_adcfa1acd905_34 later := reached_later h le
example : ¬ check_adcfa1acd905_34 20160831 ∧ check_adcfa1acd905_34 20160901 := by
  unfold check_adcfa1acd905_34 reached
  decide

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第二十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc1610477d42_20 (published day : Nat) := reached published day
theorem rule_bc1610477d42_20 (published d later : Nat) (h : check_bc1610477d42_20 published d) (le : d ≤ later) :
    check_bc1610477d42_20 published later := reached_later h le
example : ¬ check_bc1610477d42_20 20240229 20240228 := by
  unfold check_bc1610477d42_20 reached
  decide
example : check_bc1610477d42_20 20240229 20240229 ∧ check_bc1610477d42_20 20240229 20240301 := by
  unfold check_bc1610477d42_20 reached
  decide

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第四十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74d45ed4ac3e_40 := reached 20210101
theorem rule_74d45ed4ac3e_40 (d : Nat) (h : check_74d45ed4ac3e_40 d) (later : Nat) (le : d ≤ later) :
    check_74d45ed4ac3e_40 later := reached_later h le
example : ¬ check_74d45ed4ac3e_40 20201231 ∧ check_74d45ed4ac3e_40 20210101 := by
  unfold check_74d45ed4ac3e_40 reached
  decide

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第二十一条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08c489470381_21 (published day : Nat) := reached published day
theorem rule_08c489470381_21 (published d later : Nat) (h : check_08c489470381_21 published d) (le : d ≤ later) :
    check_08c489470381_21 published later := reached_later h le
example : ¬ check_08c489470381_21 20240229 20240228 := by
  unfold check_08c489470381_21 reached
  decide
example : check_08c489470381_21 20240229 20240229 ∧ check_08c489470381_21 20240229 20240301 := by
  unfold check_08c489470381_21 reached
  decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第六十六条（节选）　本条例自2024年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ab292aad60d_66 := reached 20240601
theorem rule_6ab292aad60d_66 (d : Nat) (h : check_6ab292aad60d_66 d) (later : Nat) (le : d ≤ later) :
    check_6ab292aad60d_66 later := reached_later h le
example : ¬ check_6ab292aad60d_66 20240531 ∧ check_6ab292aad60d_66 20240601 := by
  unfold check_6ab292aad60d_66 reached
  decide

/- 《福建省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
原文节选
第十条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dceb38df6b9_10 := reached 20160101
theorem rule_9dceb38df6b9_10 (d : Nat) (h : check_9dceb38df6b9_10 d) (later : Nat) (le : d ≤ later) :
    check_9dceb38df6b9_10 later := reached_later h le
example : ¬ check_9dceb38df6b9_10 20151231 ∧ check_9dceb38df6b9_10 20160101 := by
  unfold check_9dceb38df6b9_10 reached
  decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e799d3fb3980_28 (published day : Nat) := reached published day
theorem rule_e799d3fb3980_28 (published d later : Nat) (h : check_e799d3fb3980_28 published d) (le : d ≤ later) :
    check_e799d3fb3980_28 published later := reached_later h le
example : ¬ check_e799d3fb3980_28 20240229 20240228 := by
  unfold check_e799d3fb3980_28 reached
  decide
example : check_e799d3fb3980_28 20240229 20240229 ∧ check_e799d3fb3980_28 20240229 20240301 := by
  unfold check_e799d3fb3980_28 reached
  decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e6325da2d62_46 (published day : Nat) := reached published day
theorem rule_2e6325da2d62_46 (published d later : Nat) (h : check_2e6325da2d62_46 published d) (le : d ≤ later) :
    check_2e6325da2d62_46 published later := reached_later h le
example : ¬ check_2e6325da2d62_46 20240229 20240228 := by
  unfold check_2e6325da2d62_46 reached
  decide
example : check_2e6325da2d62_46 20240229 20240229 ∧ check_2e6325da2d62_46 20240229 20240301 := by
  unfold check_2e6325da2d62_46 reached
  decide

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_358088361cfc_34 (published day : Nat) := reached published day
theorem rule_358088361cfc_34 (published d later : Nat) (h : check_358088361cfc_34 published d) (le : d ≤ later) :
    check_358088361cfc_34 published later := reached_later h le
example : ¬ check_358088361cfc_34 20240229 20240228 := by
  unfold check_358088361cfc_34 reached
  decide
example : check_358088361cfc_34 20240229 20240229 ∧ check_358088361cfc_34 20240229 20240301 := by
  unfold check_358088361cfc_34 reached
  decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第六十二条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6764ba02342_62 := reached 20220701
theorem rule_a6764ba02342_62 (d : Nat) (h : check_a6764ba02342_62 d) (later : Nat) (le : d ≤ later) :
    check_a6764ba02342_62 later := reached_later h le
example : ¬ check_a6764ba02342_62 20220630 ∧ check_a6764ba02342_62 20220701 := by
  unfold check_a6764ba02342_62 reached
  decide

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第五十条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6460a94dc013_50 := reached 20220901
theorem rule_6460a94dc013_50 (d : Nat) (h : check_6460a94dc013_50 d) (later : Nat) (le : d ≤ later) :
    check_6460a94dc013_50 later := reached_later h le
example : ¬ check_6460a94dc013_50 20220831 ∧ check_6460a94dc013_50 20220901 := by
  unfold check_6460a94dc013_50 reached
  decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第七十一条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0188c5294eeb_71 := reached 20171001
theorem rule_0188c5294eeb_71 (d : Nat) (h : check_0188c5294eeb_71 d) (later : Nat) (le : d ≤ later) :
    check_0188c5294eeb_71 later := reached_later h le
example : ¬ check_0188c5294eeb_71 20170930 ∧ check_0188c5294eeb_71 20171001 := by
  unfold check_0188c5294eeb_71 reached
  decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第七十三条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d29a035b8004_73 := reached 20200101
theorem rule_d29a035b8004_73 (d : Nat) (h : check_d29a035b8004_73 d) (later : Nat) (le : d ≤ later) :
    check_d29a035b8004_73 later := reached_later h le
example : ¬ check_d29a035b8004_73 20191231 ∧ check_d29a035b8004_73 20200101 := by
  unfold check_d29a035b8004_73 reached
  decide

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第三十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_437065f75dd8_32 (published day : Nat) := reached published day
theorem rule_437065f75dd8_32 (published d later : Nat) (h : check_437065f75dd8_32 published d) (le : d ≤ later) :
    check_437065f75dd8_32 published later := reached_later h le
example : ¬ check_437065f75dd8_32 20240229 20240228 := by
  unfold check_437065f75dd8_32 reached
  decide
example : check_437065f75dd8_32 20240229 20240229 ∧ check_437065f75dd8_32 20240229 20240301 := by
  unfold check_437065f75dd8_32 reached
  decide

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第三十六条（节选）　本办法自1994年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a67a2579b4a4_36 := reached 19940901
theorem rule_a67a2579b4a4_36 (d : Nat) (h : check_a67a2579b4a4_36 d) (later : Nat) (le : d ≤ later) :
    check_a67a2579b4a4_36 later := reached_later h le
example : ¬ check_a67a2579b4a4_36 19940831 ∧ check_a67a2579b4a4_36 19940901 := by
  unfold check_a67a2579b4a4_36 reached
  decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第三十九条（节选）　本条例自1999年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce545c71258e_39 := reached 19990301
theorem rule_ce545c71258e_39 (d : Nat) (h : check_ce545c71258e_39 d) (later : Nat) (le : d ≤ later) :
    check_ce545c71258e_39 later := reached_later h le
example : ¬ check_ce545c71258e_39 19990228 ∧ check_ce545c71258e_39 19990301 := by
  unfold check_ce545c71258e_39 reached
  decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十九条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba140424a521_49 := reached 19980101
theorem rule_ba140424a521_49 (d : Nat) (h : check_ba140424a521_49 d) (later : Nat) (le : d ≤ later) :
    check_ba140424a521_49 later := reached_later h le
example : ¬ check_ba140424a521_49 19971231 ∧ check_ba140424a521_49 19980101 := by
  unfold check_ba140424a521_49 reached
  decide

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd5961d96c6d_30 (published day : Nat) := reached published day
theorem rule_bd5961d96c6d_30 (published d later : Nat) (h : check_bd5961d96c6d_30 published d) (le : d ≤ later) :
    check_bd5961d96c6d_30 published later := reached_later h le
example : ¬ check_bd5961d96c6d_30 20240229 20240228 := by
  unfold check_bd5961d96c6d_30 reached
  decide
example : check_bd5961d96c6d_30 20240229 20240229 ∧ check_bd5961d96c6d_30 20240229 20240301 := by
  unfold check_bd5961d96c6d_30 reached
  decide

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_397580c0f0a6_21 (published day : Nat) := reached published day
theorem rule_397580c0f0a6_21 (published d later : Nat) (h : check_397580c0f0a6_21 published d) (le : d ≤ later) :
    check_397580c0f0a6_21 published later := reached_later h le
example : ¬ check_397580c0f0a6_21 20240229 20240228 := by
  unfold check_397580c0f0a6_21 reached
  decide
example : check_397580c0f0a6_21 20240229 20240229 ∧ check_397580c0f0a6_21 20240229 20240301 := by
  unfold check_397580c0f0a6_21 reached
  decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第八十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_451fcd34a361_83 := reached 20190101
theorem rule_451fcd34a361_83 (d : Nat) (h : check_451fcd34a361_83 d) (later : Nat) (le : d ≤ later) :
    check_451fcd34a361_83 later := reached_later h le
example : ¬ check_451fcd34a361_83 20181231 ∧ check_451fcd34a361_83 20190101 := by
  unfold check_451fcd34a361_83 reached
  decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第三十九条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bf2f3cfdc27_39 := reached 20060901
theorem rule_0bf2f3cfdc27_39 (d : Nat) (h : check_0bf2f3cfdc27_39 d) (later : Nat) (le : d ≤ later) :
    check_0bf2f3cfdc27_39 later := reached_later h le
example : ¬ check_0bf2f3cfdc27_39 20060831 ∧ check_0bf2f3cfdc27_39 20060901 := by
  unfold check_0bf2f3cfdc27_39 reached
  decide

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十八条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f8ef197873c_38 := reached 20110901
theorem rule_0f8ef197873c_38 (d : Nat) (h : check_0f8ef197873c_38 d) (later : Nat) (le : d ≤ later) :
    check_0f8ef197873c_38 later := reached_later h le
example : ¬ check_0f8ef197873c_38 20110831 ∧ check_0f8ef197873c_38 20110901 := by
  unfold check_0f8ef197873c_38 reached
  decide

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第二十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c1afcf18f76_26 := reached 20200501
theorem rule_6c1afcf18f76_26 (d : Nat) (h : check_6c1afcf18f76_26 d) (later : Nat) (le : d ≤ later) :
    check_6c1afcf18f76_26 later := reached_later h le
example : ¬ check_6c1afcf18f76_26 20200430 ∧ check_6c1afcf18f76_26 20200501 := by
  unfold check_6c1afcf18f76_26 reached
  decide

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第六十条（节选）　本条例自2024年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b6067f62677_60 := reached 20240601
theorem rule_6b6067f62677_60 (d : Nat) (h : check_6b6067f62677_60 d) (later : Nat) (le : d ≤ later) :
    check_6b6067f62677_60 later := reached_later h le
example : ¬ check_6b6067f62677_60 20240531 ∧ check_6b6067f62677_60 20240601 := by
  unfold check_6b6067f62677_60 reached
  decide

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第三十二条（节选）　本办法自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f07590512103_32 := reached 20071001
theorem rule_f07590512103_32 (d : Nat) (h : check_f07590512103_32 d) (later : Nat) (le : d ≤ later) :
    check_f07590512103_32 later := reached_later h le
example : ¬ check_f07590512103_32 20070930 ∧ check_f07590512103_32 20071001 := by
  unfold check_f07590512103_32 reached
  decide

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第二十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80597f834cfb_22 (published day : Nat) := reached published day
theorem rule_80597f834cfb_22 (published d later : Nat) (h : check_80597f834cfb_22 published d) (le : d ≤ later) :
    check_80597f834cfb_22 published later := reached_later h le
example : ¬ check_80597f834cfb_22 20240229 20240228 := by
  unfold check_80597f834cfb_22 reached
  decide
example : check_80597f834cfb_22 20240229 20240229 ∧ check_80597f834cfb_22 20240229 20240301 := by
  unfold check_80597f834cfb_22 reached
  decide

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第十三条（节选）　本规定自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7391ba17d580_13 := reached 20051101
theorem rule_7391ba17d580_13 (d : Nat) (h : check_7391ba17d580_13 d) (later : Nat) (le : d ≤ later) :
    check_7391ba17d580_13 later := reached_later h le
example : ¬ check_7391ba17d580_13 20051031 ∧ check_7391ba17d580_13 20051101 := by
  unfold check_7391ba17d580_13 reached
  decide

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第三十一条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c72ec35c080a_31 := reached 20110101
theorem rule_c72ec35c080a_31 (d : Nat) (h : check_c72ec35c080a_31 d) (later : Nat) (le : d ≤ later) :
    check_c72ec35c080a_31 later := reached_later h le
example : ¬ check_c72ec35c080a_31 20101231 ∧ check_c72ec35c080a_31 20110101 := by
  unfold check_c72ec35c080a_31 reached
  decide

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第二十一条（节选）　本办法自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c0a4edf3beb_21 := reached 20060701
theorem rule_7c0a4edf3beb_21 (d : Nat) (h : check_7c0a4edf3beb_21 d) (later : Nat) (le : d ≤ later) :
    check_7c0a4edf3beb_21 later := reached_later h le
example : ¬ check_7c0a4edf3beb_21 20060630 ∧ check_7c0a4edf3beb_21 20060701 := by
  unfold check_7c0a4edf3beb_21 reached
  decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第七十条（节选）　本办法自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8bb9819fece5_70 := reached 20110501
theorem rule_8bb9819fece5_70 (d : Nat) (h : check_8bb9819fece5_70 d) (later : Nat) (le : d ≤ later) :
    check_8bb9819fece5_70 later := reached_later h le
example : ¬ check_8bb9819fece5_70 20110430 ∧ check_8bb9819fece5_70 20110501 := by
  unfold check_8bb9819fece5_70 reached
  decide

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第三十二条（节选）　本实施办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d876f5b6e0a_32 := reached 20070101
theorem rule_1d876f5b6e0a_32 (d : Nat) (h : check_1d876f5b6e0a_32 d) (later : Nat) (le : d ≤ later) :
    check_1d876f5b6e0a_32 later := reached_later h le
example : ¬ check_1d876f5b6e0a_32 20061231 ∧ check_1d876f5b6e0a_32 20070101 := by
  unfold check_1d876f5b6e0a_32 reached
  decide

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第三十条（节选）　本办法自1996年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cff8c7c62e58_30 := reached 19960301
theorem rule_cff8c7c62e58_30 (d : Nat) (h : check_cff8c7c62e58_30 d) (later : Nat) (le : d ≤ later) :
    check_cff8c7c62e58_30 later := reached_later h le
example : ¬ check_cff8c7c62e58_30 19960229 ∧ check_cff8c7c62e58_30 19960301 := by
  unfold check_cff8c7c62e58_30 reached
  decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第三十七条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e013f4ca8f2e_37 (published day : Nat) := reached published day
theorem rule_e013f4ca8f2e_37 (published d later : Nat) (h : check_e013f4ca8f2e_37 published d) (le : d ≤ later) :
    check_e013f4ca8f2e_37 published later := reached_later h le
example : ¬ check_e013f4ca8f2e_37 20240229 20240228 := by
  unfold check_e013f4ca8f2e_37 reached
  decide
example : check_e013f4ca8f2e_37 20240229 20240229 ∧ check_e013f4ca8f2e_37 20240229 20240301 := by
  unfold check_e013f4ca8f2e_37 reached
  decide

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第四十七条（节选）　本办法自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b7ae0a399a8_47 := reached 20120201
theorem rule_1b7ae0a399a8_47 (d : Nat) (h : check_1b7ae0a399a8_47 d) (later : Nat) (le : d ≤ later) :
    check_1b7ae0a399a8_47 later := reached_later h le
example : ¬ check_1b7ae0a399a8_47 20120131 ∧ check_1b7ae0a399a8_47 20120201 := by
  unfold check_1b7ae0a399a8_47 reached
  decide

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第二十六条（节选）　本办法自1999年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66e0ce365311_26 := reached 19990601
theorem rule_66e0ce365311_26 (d : Nat) (h : check_66e0ce365311_26 d) (later : Nat) (le : d ≤ later) :
    check_66e0ce365311_26 later := reached_later h le
example : ¬ check_66e0ce365311_26 19990531 ∧ check_66e0ce365311_26 19990601 := by
  unfold check_66e0ce365311_26 reached
  decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第六十五条（节选）　本办法自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_daa5c4dc28a9_65 := reached 20050901
theorem rule_daa5c4dc28a9_65 (d : Nat) (h : check_daa5c4dc28a9_65 d) (later : Nat) (le : d ≤ later) :
    check_daa5c4dc28a9_65 later := reached_later h le
example : ¬ check_daa5c4dc28a9_65 20050831 ∧ check_daa5c4dc28a9_65 20050901 := by
  unfold check_daa5c4dc28a9_65 reached
  decide

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第六十一条（节选）　本办法自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8324ad2d5752_61 := reached 20070501
theorem rule_8324ad2d5752_61 (d : Nat) (h : check_8324ad2d5752_61 d) (later : Nat) (le : d ≤ later) :
    check_8324ad2d5752_61 later := reached_later h le
example : ¬ check_8324ad2d5752_61 20070430 ∧ check_8324ad2d5752_61 20070501 := by
  unfold check_8324ad2d5752_61 reached
  decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_536d3066d874_39 (published day : Nat) := reached published day
theorem rule_536d3066d874_39 (published d later : Nat) (h : check_536d3066d874_39 published d) (le : d ≤ later) :
    check_536d3066d874_39 published later := reached_later h le
example : ¬ check_536d3066d874_39 20240229 20240228 := by
  unfold check_536d3066d874_39 reached
  decide
example : check_536d3066d874_39 20240229 20240229 ∧ check_536d3066d874_39 20240229 20240301 := by
  unfold check_536d3066d874_39 reached
  decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第八十二条（节选）　本办法自2008年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cfc84faa2a5f_82 := reached 20080501
theorem rule_cfc84faa2a5f_82 (d : Nat) (h : check_cfc84faa2a5f_82 d) (later : Nat) (le : d ≤ later) :
    check_cfc84faa2a5f_82 later := reached_later h le
example : ¬ check_cfc84faa2a5f_82 20080430 ∧ check_cfc84faa2a5f_82 20080501 := by
  unfold check_cfc84faa2a5f_82 reached
  decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第四十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e1c11fbaba7_42 (published day : Nat) := reached published day
theorem rule_0e1c11fbaba7_42 (published d later : Nat) (h : check_0e1c11fbaba7_42 published d) (le : d ≤ later) :
    check_0e1c11fbaba7_42 published later := reached_later h le
example : ¬ check_0e1c11fbaba7_42 20240229 20240228 := by
  unfold check_0e1c11fbaba7_42 reached
  decide
example : check_0e1c11fbaba7_42 20240229 20240229 ∧ check_0e1c11fbaba7_42 20240229 20240301 := by
  unfold check_0e1c11fbaba7_42 reached
  decide

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第五十三条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55dd285e32aa_53 := reached 20250901
theorem rule_55dd285e32aa_53 (d : Nat) (h : check_55dd285e32aa_53 d) (later : Nat) (le : d ≤ later) :
    check_55dd285e32aa_53 later := reached_later h le
example : ¬ check_55dd285e32aa_53 20250831 ∧ check_55dd285e32aa_53 20250901 := by
  unfold check_55dd285e32aa_53 reached
  decide

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第二十三条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_568a48b678f6_23 := reached 20110801
theorem rule_568a48b678f6_23 (d : Nat) (h : check_568a48b678f6_23 d) (later : Nat) (le : d ≤ later) :
    check_568a48b678f6_23 later := reached_later h le
example : ¬ check_568a48b678f6_23 20110731 ∧ check_568a48b678f6_23 20110801 := by
  unfold check_568a48b678f6_23 reached
  decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第六十一条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9cdd2da3691_61 := reached 20021001
theorem rule_e9cdd2da3691_61 (d : Nat) (h : check_e9cdd2da3691_61 d) (later : Nat) (le : d ≤ later) :
    check_e9cdd2da3691_61 later := reached_later h le
example : ¬ check_e9cdd2da3691_61 20020930 ∧ check_e9cdd2da3691_61 20021001 := by
  unfold check_e9cdd2da3691_61 reached
  decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第三十八条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39a786f2b6fd_38 := reached 20100601
theorem rule_39a786f2b6fd_38 (d : Nat) (h : check_39a786f2b6fd_38 d) (later : Nat) (le : d ≤ later) :
    check_39a786f2b6fd_38 later := reached_later h le
example : ¬ check_39a786f2b6fd_38 20100531 ∧ check_39a786f2b6fd_38 20100601 := by
  unfold check_39a786f2b6fd_38 reached
  decide

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第四十四条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a930fcade2b_44 := reached 20210701
theorem rule_6a930fcade2b_44 (d : Nat) (h : check_6a930fcade2b_44 d) (later : Nat) (le : d ≤ later) :
    check_6a930fcade2b_44 later := reached_later h le
example : ¬ check_6a930fcade2b_44 20210630 ∧ check_6a930fcade2b_44 20210701 := by
  unfold check_6a930fcade2b_44 reached
  decide

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第二十一条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63ac0f9702a5_21 := reached 20010101
theorem rule_63ac0f9702a5_21 (d : Nat) (h : check_63ac0f9702a5_21 d) (later : Nat) (le : d ≤ later) :
    check_63ac0f9702a5_21 later := reached_later h le
example : ¬ check_63ac0f9702a5_21 20001231 ∧ check_63ac0f9702a5_21 20010101 := by
  unfold check_63ac0f9702a5_21 reached
  decide

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7db38cd1d778_16 (published day : Nat) := reached published day
theorem rule_7db38cd1d778_16 (published d later : Nat) (h : check_7db38cd1d778_16 published d) (le : d ≤ later) :
    check_7db38cd1d778_16 published later := reached_later h le
example : ¬ check_7db38cd1d778_16 20240229 20240228 := by
  unfold check_7db38cd1d778_16 reached
  decide
example : check_7db38cd1d778_16 20240229 20240229 ∧ check_7db38cd1d778_16 20240229 20240301 := by
  unfold check_7db38cd1d778_16 reached
  decide

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51b8f05c8d4d_16 (published day : Nat) := reached published day
theorem rule_51b8f05c8d4d_16 (published d later : Nat) (h : check_51b8f05c8d4d_16 published d) (le : d ≤ later) :
    check_51b8f05c8d4d_16 published later := reached_later h le
example : ¬ check_51b8f05c8d4d_16 20240229 20240228 := by
  unfold check_51b8f05c8d4d_16 reached
  decide
example : check_51b8f05c8d4d_16 20240229 20240229 ∧ check_51b8f05c8d4d_16 20240229 20240301 := by
  unfold check_51b8f05c8d4d_16 reached
  decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第五十八条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0463a945a8f_58 := reached 20091001
theorem rule_a0463a945a8f_58 (d : Nat) (h : check_a0463a945a8f_58 d) (later : Nat) (le : d ≤ later) :
    check_a0463a945a8f_58 later := reached_later h le
example : ¬ check_a0463a945a8f_58 20090930 ∧ check_a0463a945a8f_58 20091001 := by
  unfold check_a0463a945a8f_58 reached
  decide

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第二十八条（节选）　本条例自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e46d7b36361b_28 := reached 19981001
theorem rule_e46d7b36361b_28 (d : Nat) (h : check_e46d7b36361b_28 d) (later : Nat) (le : d ≤ later) :
    check_e46d7b36361b_28 later := reached_later h le
example : ¬ check_e46d7b36361b_28 19980930 ∧ check_e46d7b36361b_28 19981001 := by
  unfold check_e46d7b36361b_28 reached
  decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第七十四条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db4030f7699c_74 := reached 20260101
theorem rule_db4030f7699c_74 (d : Nat) (h : check_db4030f7699c_74 d) (later : Nat) (le : d ≤ later) :
    check_db4030f7699c_74 later := reached_later h le
example : ¬ check_db4030f7699c_74 20251231 ∧ check_db4030f7699c_74 20260101 := by
  unfold check_db4030f7699c_74 reached
  decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第四十五条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4e5b9f52cc8_45 := reached 20010301
theorem rule_a4e5b9f52cc8_45 (d : Nat) (h : check_a4e5b9f52cc8_45 d) (later : Nat) (le : d ≤ later) :
    check_a4e5b9f52cc8_45 later := reached_later h le
example : ¬ check_a4e5b9f52cc8_45 20010228 ∧ check_a4e5b9f52cc8_45 20010301 := by
  unfold check_a4e5b9f52cc8_45 reached
  decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第三十七条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d05489d519a_37 := reached 20081001
theorem rule_4d05489d519a_37 (d : Nat) (h : check_4d05489d519a_37 d) (later : Nat) (le : d ≤ later) :
    check_4d05489d519a_37 later := reached_later h le
example : ¬ check_4d05489d519a_37 20080930 ∧ check_4d05489d519a_37 20081001 := by
  unfold check_4d05489d519a_37 reached
  decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第三十六条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1c0ba6a5e92_36 := reached 20100301
theorem rule_b1c0ba6a5e92_36 (d : Nat) (h : check_b1c0ba6a5e92_36 d) (later : Nat) (le : d ≤ later) :
    check_b1c0ba6a5e92_36 later := reached_later h le
example : ¬ check_b1c0ba6a5e92_36 20100228 ∧ check_b1c0ba6a5e92_36 20100301 := by
  unfold check_b1c0ba6a5e92_36 reached
  decide

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第五十条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16e65e9f344c_50 := reached 20020101
theorem rule_16e65e9f344c_50 (d : Nat) (h : check_16e65e9f344c_50 d) (later : Nat) (le : d ≤ later) :
    check_16e65e9f344c_50 later := reached_later h le
example : ¬ check_16e65e9f344c_50 20011231 ∧ check_16e65e9f344c_50 20020101 := by
  unfold check_16e65e9f344c_50 reached
  decide

end LocalLaw.Supplement
