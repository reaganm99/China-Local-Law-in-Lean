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

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0adb6b0108b_68 (published day : Nat) := reached published day
theorem rule_c0adb6b0108b_68 (published d later : Nat) (h : check_c0adb6b0108b_68 published d) (le : d ≤ later) :
    check_c0adb6b0108b_68 published later := reached_later h le
example : ¬ check_c0adb6b0108b_68 20240229 20240228 := by
  unfold check_c0adb6b0108b_68 reached
  decide
example : check_c0adb6b0108b_68 20240229 20240229 ∧ check_c0adb6b0108b_68 20240229 20240301 := by
  unfold check_c0adb6b0108b_68 reached
  decide

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第五十四条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3caa8f7fb4e6_54 := reached 20210701
theorem rule_3caa8f7fb4e6_54 (d : Nat) (h : check_3caa8f7fb4e6_54 d) (later : Nat) (le : d ≤ later) :
    check_3caa8f7fb4e6_54 later := reached_later h le
example : ¬ check_3caa8f7fb4e6_54 20210630 ∧ check_3caa8f7fb4e6_54 20210701 := by
  unfold check_3caa8f7fb4e6_54 reached
  decide

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第四十六条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0725ff15442c_46 := reached 20220801
theorem rule_0725ff15442c_46 (d : Nat) (h : check_0725ff15442c_46 d) (later : Nat) (le : d ≤ later) :
    check_0725ff15442c_46 later := reached_later h le
example : ¬ check_0725ff15442c_46 20220731 ∧ check_0725ff15442c_46 20220801 := by
  unfold check_0725ff15442c_46 reached
  decide

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第四十条（节选）　本条例自2026年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4857007dc93b_40 := reached 20261201
theorem rule_4857007dc93b_40 (d : Nat) (h : check_4857007dc93b_40 d) (later : Nat) (le : d ≤ later) :
    check_4857007dc93b_40 later := reached_later h le
example : ¬ check_4857007dc93b_40 20261130 ∧ check_4857007dc93b_40 20261201 := by
  unfold check_4857007dc93b_40 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六十八条（节选）　本办法自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c72ecc48ed37_68 := reached 20230701
theorem rule_c72ecc48ed37_68 (d : Nat) (h : check_c72ecc48ed37_68 d) (later : Nat) (le : d ≤ later) :
    check_c72ecc48ed37_68 later := reached_later h le
example : ¬ check_c72ecc48ed37_68 20230630 ∧ check_c72ecc48ed37_68 20230701 := by
  unfold check_c72ecc48ed37_68 reached
  decide

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三十七条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a57812cb04a6_37 := reached 20150101
theorem rule_a57812cb04a6_37 (d : Nat) (h : check_a57812cb04a6_37 d) (later : Nat) (le : d ≤ later) :
    check_a57812cb04a6_37 later := reached_later h le
example : ¬ check_a57812cb04a6_37 20141231 ∧ check_a57812cb04a6_37 20150101 := by
  unfold check_a57812cb04a6_37 reached
  decide

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第四十三条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64d571494e35_43 := reached 20110101
theorem rule_64d571494e35_43 (d : Nat) (h : check_64d571494e35_43 d) (later : Nat) (le : d ≤ later) :
    check_64d571494e35_43 later := reached_later h le
example : ¬ check_64d571494e35_43 20101231 ∧ check_64d571494e35_43 20110101 := by
  unfold check_64d571494e35_43 reached
  decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第七十二条（节选）　本条例自2024年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc4f32a08667_72 := reached 20240801
theorem rule_fc4f32a08667_72 (d : Nat) (h : check_fc4f32a08667_72 d) (later : Nat) (le : d ≤ later) :
    check_fc4f32a08667_72 later := reached_later h le
example : ¬ check_fc4f32a08667_72 20240731 ∧ check_fc4f32a08667_72 20240801 := by
  unfold check_fc4f32a08667_72 reached
  decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb4dc76cee02_23 (published day : Nat) := reached published day
theorem rule_bb4dc76cee02_23 (published d later : Nat) (h : check_bb4dc76cee02_23 published d) (le : d ≤ later) :
    check_bb4dc76cee02_23 published later := reached_later h le
example : ¬ check_bb4dc76cee02_23 20240229 20240228 := by
  unfold check_bb4dc76cee02_23 reached
  decide
example : check_bb4dc76cee02_23 20240229 20240229 ∧ check_bb4dc76cee02_23 20240229 20240301 := by
  unfold check_bb4dc76cee02_23 reached
  decide

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三十七条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3235f4120e7_37 := reached 20170801
theorem rule_a3235f4120e7_37 (d : Nat) (h : check_a3235f4120e7_37 d) (later : Nat) (le : d ≤ later) :
    check_a3235f4120e7_37 later := reached_later h le
example : ¬ check_a3235f4120e7_37 20170731 ∧ check_a3235f4120e7_37 20170801 := by
  unfold check_a3235f4120e7_37 reached
  decide

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第三十四条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0b12360e673_34 := reached 20230701
theorem rule_f0b12360e673_34 (d : Nat) (h : check_f0b12360e673_34 d) (later : Nat) (le : d ≤ later) :
    check_f0b12360e673_34 later := reached_later h le
example : ¬ check_f0b12360e673_34 20230630 ∧ check_f0b12360e673_34 20230701 := by
  unfold check_f0b12360e673_34 reached
  decide

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十九条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f121466f2ac8_29 := reached 20110101
theorem rule_f121466f2ac8_29 (d : Nat) (h : check_f121466f2ac8_29 d) (later : Nat) (le : d ≤ later) :
    check_f121466f2ac8_29 later := reached_later h le
example : ¬ check_f121466f2ac8_29 20101231 ∧ check_f121466f2ac8_29 20110101 := by
  unfold check_f121466f2ac8_29 reached
  decide

end LocalLaw.Supplement
