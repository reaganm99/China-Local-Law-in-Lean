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

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_235a1e614333_27 (published day : Nat) := reached published day
theorem rule_235a1e614333_27 (published d later : Nat) (h : check_235a1e614333_27 published d) (le : d ≤ later) :
    check_235a1e614333_27 published later := reached_later h le
example : ¬ check_235a1e614333_27 20240229 20240228 := by
  unfold check_235a1e614333_27 reached
  decide
example : check_235a1e614333_27 20240229 20240229 ∧ check_235a1e614333_27 20240229 20240301 := by
  unfold check_235a1e614333_27 reached
  decide

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf5276af94bf_35 (published day : Nat) := reached published day
theorem rule_bf5276af94bf_35 (published d later : Nat) (h : check_bf5276af94bf_35 published d) (le : d ≤ later) :
    check_bf5276af94bf_35 published later := reached_later h le
example : ¬ check_bf5276af94bf_35 20240229 20240228 := by
  unfold check_bf5276af94bf_35 reached
  decide
example : check_bf5276af94bf_35 20240229 20240229 ∧ check_bf5276af94bf_35 20240229 20240301 := by
  unfold check_bf5276af94bf_35 reached
  decide

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第四十九条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53f650789672_49 (published day : Nat) := reached published day
theorem rule_53f650789672_49 (published d later : Nat) (h : check_53f650789672_49 published d) (le : d ≤ later) :
    check_53f650789672_49 published later := reached_later h le
example : ¬ check_53f650789672_49 20240229 20240228 := by
  unfold check_53f650789672_49 reached
  decide
example : check_53f650789672_49 20240229 20240229 ∧ check_53f650789672_49 20240229 20240301 := by
  unfold check_53f650789672_49 reached
  decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第五十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ebd26707a46a_57 (published day : Nat) := reached published day
theorem rule_ebd26707a46a_57 (published d later : Nat) (h : check_ebd26707a46a_57 published d) (le : d ≤ later) :
    check_ebd26707a46a_57 published later := reached_later h le
example : ¬ check_ebd26707a46a_57 20240229 20240228 := by
  unfold check_ebd26707a46a_57 reached
  decide
example : check_ebd26707a46a_57 20240229 20240229 ∧ check_ebd26707a46a_57 20240229 20240301 := by
  unfold check_ebd26707a46a_57 reached
  decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第七十一条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44fe35306cd6_71 := reached 20180601
theorem rule_44fe35306cd6_71 (d : Nat) (h : check_44fe35306cd6_71 d) (later : Nat) (le : d ≤ later) :
    check_44fe35306cd6_71 later := reached_later h le
example : ¬ check_44fe35306cd6_71 20180531 ∧ check_44fe35306cd6_71 20180601 := by
  unfold check_44fe35306cd6_71 reached
  decide

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a6084630615_22 (published day : Nat) := reached published day
theorem rule_3a6084630615_22 (published d later : Nat) (h : check_3a6084630615_22 published d) (le : d ≤ later) :
    check_3a6084630615_22 published later := reached_later h le
example : ¬ check_3a6084630615_22 20240229 20240228 := by
  unfold check_3a6084630615_22 reached
  decide
example : check_3a6084630615_22 20240229 20240229 ∧ check_3a6084630615_22 20240229 20240301 := by
  unfold check_3a6084630615_22 reached
  decide

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第三十四条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_726544264685_34 := reached 20160601
theorem rule_726544264685_34 (d : Nat) (h : check_726544264685_34 d) (later : Nat) (le : d ≤ later) :
    check_726544264685_34 later := reached_later h le
example : ¬ check_726544264685_34 20160531 ∧ check_726544264685_34 20160601 := by
  unfold check_726544264685_34 reached
  decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第七十八条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7117aa80d4e_78 := reached 20020101
theorem rule_e7117aa80d4e_78 (d : Nat) (h : check_e7117aa80d4e_78 d) (later : Nat) (le : d ≤ later) :
    check_e7117aa80d4e_78 later := reached_later h le
example : ¬ check_e7117aa80d4e_78 20011231 ∧ check_e7117aa80d4e_78 20020101 := by
  unfold check_e7117aa80d4e_78 reached
  decide

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d1ca9f2a705_24 (published day : Nat) := reached published day
theorem rule_2d1ca9f2a705_24 (published d later : Nat) (h : check_2d1ca9f2a705_24 published d) (le : d ≤ later) :
    check_2d1ca9f2a705_24 published later := reached_later h le
example : ¬ check_2d1ca9f2a705_24 20240229 20240228 := by
  unfold check_2d1ca9f2a705_24 reached
  decide
example : check_2d1ca9f2a705_24 20240229 20240229 ∧ check_2d1ca9f2a705_24 20240229 20240301 := by
  unfold check_2d1ca9f2a705_24 reached
  decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第七十四条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd5b83cfad63_74 := reached 20111201
theorem rule_bd5b83cfad63_74 (d : Nat) (h : check_bd5b83cfad63_74 d) (later : Nat) (le : d ≤ later) :
    check_bd5b83cfad63_74 later := reached_later h le
example : ¬ check_bd5b83cfad63_74 20111130 ∧ check_bd5b83cfad63_74 20111201 := by
  unfold check_bd5b83cfad63_74 reached
  decide

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十九条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_debea8418514_19 := reached 20190101
theorem rule_debea8418514_19 (d : Nat) (h : check_debea8418514_19 d) (later : Nat) (le : d ≤ later) :
    check_debea8418514_19 later := reached_later h le
example : ¬ check_debea8418514_19 20181231 ∧ check_debea8418514_19 20190101 := by
  unfold check_debea8418514_19 reached
  decide

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第四十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b75d8a82e50c_43 := reached 20190101
theorem rule_b75d8a82e50c_43 (d : Nat) (h : check_b75d8a82e50c_43 d) (later : Nat) (le : d ≤ later) :
    check_b75d8a82e50c_43 later := reached_later h le
example : ¬ check_b75d8a82e50c_43 20181231 ∧ check_b75d8a82e50c_43 20190101 := by
  unfold check_b75d8a82e50c_43 reached
  decide

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三十九条（节选）　本条例自2000年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6f1d07f3e52_39 := reached 20000701
theorem rule_f6f1d07f3e52_39 (d : Nat) (h : check_f6f1d07f3e52_39 d) (later : Nat) (le : d ≤ later) :
    check_f6f1d07f3e52_39 later := reached_later h le
example : ¬ check_f6f1d07f3e52_39 20000630 ∧ check_f6f1d07f3e52_39 20000701 := by
  unfold check_f6f1d07f3e52_39 reached
  decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第三十三条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3f1b09438f5_33 := reached 20110901
theorem rule_d3f1b09438f5_33 (d : Nat) (h : check_d3f1b09438f5_33 d) (later : Nat) (le : d ≤ later) :
    check_d3f1b09438f5_33 later := reached_later h le
example : ¬ check_d3f1b09438f5_33 20110831 ∧ check_d3f1b09438f5_33 20110901 := by
  unfold check_d3f1b09438f5_33 reached
  decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4e2300e5ea0_47 (published day : Nat) := reached published day
theorem rule_e4e2300e5ea0_47 (published d later : Nat) (h : check_e4e2300e5ea0_47 published d) (le : d ≤ later) :
    check_e4e2300e5ea0_47 published later := reached_later h le
example : ¬ check_e4e2300e5ea0_47 20240229 20240228 := by
  unfold check_e4e2300e5ea0_47 reached
  decide
example : check_e4e2300e5ea0_47 20240229 20240229 ∧ check_e4e2300e5ea0_47 20240229 20240301 := by
  unfold check_e4e2300e5ea0_47 reached
  decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第四十一条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f03be32c6508_41 := reached 20131001
theorem rule_f03be32c6508_41 (d : Nat) (h : check_f03be32c6508_41 d) (later : Nat) (le : d ≤ later) :
    check_f03be32c6508_41 later := reached_later h le
example : ¬ check_f03be32c6508_41 20130930 ∧ check_f03be32c6508_41 20131001 := by
  unfold check_f03be32c6508_41 reached
  decide

end LocalLaw.Supplement
