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

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第五十条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51601a62dbff_50 := reached 20150501
theorem rule_51601a62dbff_50 (d : Nat) (h : check_51601a62dbff_50 d) (later : Nat) (le : d ≤ later) :
    check_51601a62dbff_50 later := reached_later h le
example : ¬ check_51601a62dbff_50 20150430 ∧ check_51601a62dbff_50 20150501 := by
  unfold check_51601a62dbff_50 reached
  decide

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第五十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65b7053ef4fc_50 := reached 20230101
theorem rule_65b7053ef4fc_50 (d : Nat) (h : check_65b7053ef4fc_50 d) (later : Nat) (le : d ≤ later) :
    check_65b7053ef4fc_50 later := reached_later h le
example : ¬ check_65b7053ef4fc_50 20221231 ∧ check_65b7053ef4fc_50 20230101 := by
  unfold check_65b7053ef4fc_50 reached
  decide

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第七十二条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3325c4dc336_72 := reached 20121001
theorem rule_a3325c4dc336_72 (d : Nat) (h : check_a3325c4dc336_72 d) (later : Nat) (le : d ≤ later) :
    check_a3325c4dc336_72 later := reached_later h le
example : ¬ check_a3325c4dc336_72 20120930 ∧ check_a3325c4dc336_72 20121001 := by
  unfold check_a3325c4dc336_72 reached
  decide

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第二十四条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2893ef6bba5b_24 := reached 20140301
theorem rule_2893ef6bba5b_24 (d : Nat) (h : check_2893ef6bba5b_24 d) (later : Nat) (le : d ≤ later) :
    check_2893ef6bba5b_24 later := reached_later h le
example : ¬ check_2893ef6bba5b_24 20140228 ∧ check_2893ef6bba5b_24 20140301 := by
  unfold check_2893ef6bba5b_24 reached
  decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第八十五条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_560d0390d2af_85 := reached 20230301
theorem rule_560d0390d2af_85 (d : Nat) (h : check_560d0390d2af_85 d) (later : Nat) (le : d ≤ later) :
    check_560d0390d2af_85 later := reached_later h le
example : ¬ check_560d0390d2af_85 20230228 ∧ check_560d0390d2af_85 20230301 := by
  unfold check_560d0390d2af_85 reached
  decide

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第三十一条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e7888ee4e7a_31 := reached 20161101
theorem rule_4e7888ee4e7a_31 (d : Nat) (h : check_4e7888ee4e7a_31 d) (later : Nat) (le : d ≤ later) :
    check_4e7888ee4e7a_31 later := reached_later h le
example : ¬ check_4e7888ee4e7a_31 20161031 ∧ check_4e7888ee4e7a_31 20161101 := by
  unfold check_4e7888ee4e7a_31 reached
  decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第三十八条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b19ec6605ac_38 := reached 20140101
theorem rule_2b19ec6605ac_38 (d : Nat) (h : check_2b19ec6605ac_38 d) (later : Nat) (le : d ≤ later) :
    check_2b19ec6605ac_38 later := reached_later h le
example : ¬ check_2b19ec6605ac_38 20131231 ∧ check_2b19ec6605ac_38 20140101 := by
  unfold check_2b19ec6605ac_38 reached
  decide

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第五十条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50fde4d989b9_50 := reached 20160101
theorem rule_50fde4d989b9_50 (d : Nat) (h : check_50fde4d989b9_50 d) (later : Nat) (le : d ≤ later) :
    check_50fde4d989b9_50 later := reached_later h le
example : ¬ check_50fde4d989b9_50 20151231 ∧ check_50fde4d989b9_50 20160101 := by
  unfold check_50fde4d989b9_50 reached
  decide

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第五十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e9648ee3ad4_50 (published day : Nat) := reached published day
theorem rule_8e9648ee3ad4_50 (published d later : Nat) (h : check_8e9648ee3ad4_50 published d) (le : d ≤ later) :
    check_8e9648ee3ad4_50 published later := reached_later h le
example : ¬ check_8e9648ee3ad4_50 20240229 20240228 := by
  unfold check_8e9648ee3ad4_50 reached
  decide
example : check_8e9648ee3ad4_50 20240229 20240229 ∧ check_8e9648ee3ad4_50 20240229 20240301 := by
  unfold check_8e9648ee3ad4_50 reached
  decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98c09cfc92aa_77 (published day : Nat) := reached published day
theorem rule_98c09cfc92aa_77 (published d later : Nat) (h : check_98c09cfc92aa_77 published d) (le : d ≤ later) :
    check_98c09cfc92aa_77 published later := reached_later h le
example : ¬ check_98c09cfc92aa_77 20240229 20240228 := by
  unfold check_98c09cfc92aa_77 reached
  decide
example : check_98c09cfc92aa_77 20240229 20240229 ∧ check_98c09cfc92aa_77 20240229 20240301 := by
  unfold check_98c09cfc92aa_77 reached
  decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第三十条（节选）　本条例自1999年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73200ebca73d_30 := reached 19991001
theorem rule_73200ebca73d_30 (d : Nat) (h : check_73200ebca73d_30 d) (later : Nat) (le : d ≤ later) :
    check_73200ebca73d_30 later := reached_later h le
example : ¬ check_73200ebca73d_30 19990930 ∧ check_73200ebca73d_30 19991001 := by
  unfold check_73200ebca73d_30 reached
  decide

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第三十一条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8eee5ecba6a4_31 := reached 20040301
theorem rule_8eee5ecba6a4_31 (d : Nat) (h : check_8eee5ecba6a4_31 d) (later : Nat) (le : d ≤ later) :
    check_8eee5ecba6a4_31 later := reached_later h le
example : ¬ check_8eee5ecba6a4_31 20040229 ∧ check_8eee5ecba6a4_31 20040301 := by
  unfold check_8eee5ecba6a4_31 reached
  decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第四十五条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b1ba96c0783_45 := reached 20150101
theorem rule_4b1ba96c0783_45 (d : Nat) (h : check_4b1ba96c0783_45 d) (later : Nat) (le : d ≤ later) :
    check_4b1ba96c0783_45 later := reached_later h le
example : ¬ check_4b1ba96c0783_45 20141231 ∧ check_4b1ba96c0783_45 20150101 := by
  unfold check_4b1ba96c0783_45 reached
  decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第三十四条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b718a41a3f5_34 := reached 20021001
theorem rule_6b718a41a3f5_34 (d : Nat) (h : check_6b718a41a3f5_34 d) (later : Nat) (le : d ≤ later) :
    check_6b718a41a3f5_34 later := reached_later h le
example : ¬ check_6b718a41a3f5_34 20020930 ∧ check_6b718a41a3f5_34 20021001 := by
  unfold check_6b718a41a3f5_34 reached
  decide

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第八十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfdc5c01499e_80 := reached 20220101
theorem rule_dfdc5c01499e_80 (d : Nat) (h : check_dfdc5c01499e_80 d) (later : Nat) (le : d ≤ later) :
    check_dfdc5c01499e_80 later := reached_later h le
example : ¬ check_dfdc5c01499e_80 20211231 ∧ check_dfdc5c01499e_80 20220101 := by
  unfold check_dfdc5c01499e_80 reached
  decide

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第五十三条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc7c48a1e45f_53 := reached 20171001
theorem rule_bc7c48a1e45f_53 (d : Nat) (h : check_bc7c48a1e45f_53 d) (later : Nat) (le : d ≤ later) :
    check_bc7c48a1e45f_53 later := reached_later h le
example : ¬ check_bc7c48a1e45f_53 20170930 ∧ check_bc7c48a1e45f_53 20171001 := by
  unfold check_bc7c48a1e45f_53 reached
  decide

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第三十八条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35fdb7b54d77_38 := reached 20150501
theorem rule_35fdb7b54d77_38 (d : Nat) (h : check_35fdb7b54d77_38 d) (later : Nat) (le : d ≤ later) :
    check_35fdb7b54d77_38 later := reached_later h le
example : ¬ check_35fdb7b54d77_38 20150430 ∧ check_35fdb7b54d77_38 20150501 := by
  unfold check_35fdb7b54d77_38 reached
  decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第五十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbe903034ad2_52 := reached 20180101
theorem rule_cbe903034ad2_52 (d : Nat) (h : check_cbe903034ad2_52 d) (later : Nat) (le : d ≤ later) :
    check_cbe903034ad2_52 later := reached_later h le
example : ¬ check_cbe903034ad2_52 20171231 ∧ check_cbe903034ad2_52 20180101 := by
  unfold check_cbe903034ad2_52 reached
  decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第三十四条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a61d605622df_34 := reached 20100501
theorem rule_a61d605622df_34 (d : Nat) (h : check_a61d605622df_34 d) (later : Nat) (le : d ≤ later) :
    check_a61d605622df_34 later := reached_later h le
example : ¬ check_a61d605622df_34 20100430 ∧ check_a61d605622df_34 20100501 := by
  unfold check_a61d605622df_34 reached
  decide

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第四十七条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad01ba2e01b0_47 := reached 20100501
theorem rule_ad01ba2e01b0_47 (d : Nat) (h : check_ad01ba2e01b0_47 d) (later : Nat) (le : d ≤ later) :
    check_ad01ba2e01b0_47 later := reached_later h le
example : ¬ check_ad01ba2e01b0_47 20100430 ∧ check_ad01ba2e01b0_47 20100501 := by
  unfold check_ad01ba2e01b0_47 reached
  decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第六十五条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe13ece2359a_65 := reached 20150701
theorem rule_fe13ece2359a_65 (d : Nat) (h : check_fe13ece2359a_65 d) (later : Nat) (le : d ≤ later) :
    check_fe13ece2359a_65 later := reached_later h le
example : ¬ check_fe13ece2359a_65 20150630 ∧ check_fe13ece2359a_65 20150701 := by
  unfold check_fe13ece2359a_65 reached
  decide

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84fb2e1917f4_34 (published day : Nat) := reached published day
theorem rule_84fb2e1917f4_34 (published d later : Nat) (h : check_84fb2e1917f4_34 published d) (le : d ≤ later) :
    check_84fb2e1917f4_34 published later := reached_later h le
example : ¬ check_84fb2e1917f4_34 20240229 20240228 := by
  unfold check_84fb2e1917f4_34 reached
  decide
example : check_84fb2e1917f4_34 20240229 20240229 ∧ check_84fb2e1917f4_34 20240229 20240301 := by
  unfold check_84fb2e1917f4_34 reached
  decide

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第三十六条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab3ae86e2ad9_36 := reached 19961001
theorem rule_ab3ae86e2ad9_36 (d : Nat) (h : check_ab3ae86e2ad9_36 d) (later : Nat) (le : d ≤ later) :
    check_ab3ae86e2ad9_36 later := reached_later h le
example : ¬ check_ab3ae86e2ad9_36 19960930 ∧ check_ab3ae86e2ad9_36 19961001 := by
  unfold check_ab3ae86e2ad9_36 reached
  decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第七十条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2202d0dd9e2_70 := reached 20230301
theorem rule_b2202d0dd9e2_70 (d : Nat) (h : check_b2202d0dd9e2_70 d) (later : Nat) (le : d ≤ later) :
    check_b2202d0dd9e2_70 later := reached_later h le
example : ¬ check_b2202d0dd9e2_70 20230228 ∧ check_b2202d0dd9e2_70 20230301 := by
  unfold check_b2202d0dd9e2_70 reached
  decide

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第二十五条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_003ff34e21d9_25 := reached 20160901
theorem rule_003ff34e21d9_25 (d : Nat) (h : check_003ff34e21d9_25 d) (later : Nat) (le : d ≤ later) :
    check_003ff34e21d9_25 later := reached_later h le
example : ¬ check_003ff34e21d9_25 20160831 ∧ check_003ff34e21d9_25 20160901 := by
  unfold check_003ff34e21d9_25 reached
  decide

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第二十八条（节选）　本条例自2023年10月28日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_023d3308a771_28 := reached 20231028
theorem rule_023d3308a771_28 (d : Nat) (h : check_023d3308a771_28 d) (later : Nat) (le : d ≤ later) :
    check_023d3308a771_28 later := reached_later h le
example : ¬ check_023d3308a771_28 20231027 ∧ check_023d3308a771_28 20231028 := by
  unfold check_023d3308a771_28 reached
  decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五十七条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5d95655f0a8_57 := reached 20050901
theorem rule_e5d95655f0a8_57 (d : Nat) (h : check_e5d95655f0a8_57 d) (later : Nat) (le : d ≤ later) :
    check_e5d95655f0a8_57 later := reached_later h le
example : ¬ check_e5d95655f0a8_57 20050831 ∧ check_e5d95655f0a8_57 20050901 := by
  unfold check_e5d95655f0a8_57 reached
  decide

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9cd7689d1c35_29 (published day : Nat) := reached published day
theorem rule_9cd7689d1c35_29 (published d later : Nat) (h : check_9cd7689d1c35_29 published d) (le : d ≤ later) :
    check_9cd7689d1c35_29 published later := reached_later h le
example : ¬ check_9cd7689d1c35_29 20240229 20240228 := by
  unfold check_9cd7689d1c35_29 reached
  decide
example : check_9cd7689d1c35_29 20240229 20240229 ∧ check_9cd7689d1c35_29 20240229 20240301 := by
  unfold check_9cd7689d1c35_29 reached
  decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第六十一条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b581e6e7ef0b_61 := reached 20180101
theorem rule_b581e6e7ef0b_61 (d : Nat) (h : check_b581e6e7ef0b_61 d) (later : Nat) (le : d ≤ later) :
    check_b581e6e7ef0b_61 later := reached_later h le
example : ¬ check_b581e6e7ef0b_61 20171231 ∧ check_b581e6e7ef0b_61 20180101 := by
  unfold check_b581e6e7ef0b_61 reached
  decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第六十二条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8be41f09ca4b_62 := reached 20210501
theorem rule_8be41f09ca4b_62 (d : Nat) (h : check_8be41f09ca4b_62 d) (later : Nat) (le : d ≤ later) :
    check_8be41f09ca4b_62 later := reached_later h le
example : ¬ check_8be41f09ca4b_62 20210430 ∧ check_8be41f09ca4b_62 20210501 := by
  unfold check_8be41f09ca4b_62 reached
  decide

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第十七条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16e2b46b2076_17 := reached 20070701
theorem rule_16e2b46b2076_17 (d : Nat) (h : check_16e2b46b2076_17 d) (later : Nat) (le : d ≤ later) :
    check_16e2b46b2076_17 later := reached_later h le
example : ¬ check_16e2b46b2076_17 20070630 ∧ check_16e2b46b2076_17 20070701 := by
  unfold check_16e2b46b2076_17 reached
  decide

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第三十六条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02ae5f3ccc9d_36 := reached 20110301
theorem rule_02ae5f3ccc9d_36 (d : Nat) (h : check_02ae5f3ccc9d_36 d) (later : Nat) (le : d ≤ later) :
    check_02ae5f3ccc9d_36 later := reached_later h le
example : ¬ check_02ae5f3ccc9d_36 20110228 ∧ check_02ae5f3ccc9d_36 20110301 := by
  unfold check_02ae5f3ccc9d_36 reached
  decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第六十三条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fb18be3bb51_63 := reached 20230301
theorem rule_8fb18be3bb51_63 (d : Nat) (h : check_8fb18be3bb51_63 d) (later : Nat) (le : d ≤ later) :
    check_8fb18be3bb51_63 later := reached_later h le
example : ¬ check_8fb18be3bb51_63 20230228 ∧ check_8fb18be3bb51_63 20230301 := by
  unfold check_8fb18be3bb51_63 reached
  decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第七十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f94a88eb82f_72 (published day : Nat) := reached published day
theorem rule_3f94a88eb82f_72 (published d later : Nat) (h : check_3f94a88eb82f_72 published d) (le : d ≤ later) :
    check_3f94a88eb82f_72 published later := reached_later h le
example : ¬ check_3f94a88eb82f_72 20240229 20240228 := by
  unfold check_3f94a88eb82f_72 reached
  decide
example : check_3f94a88eb82f_72 20240229 20240229 ∧ check_3f94a88eb82f_72 20240229 20240301 := by
  unfold check_3f94a88eb82f_72 reached
  decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第五十七条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92bb440979f4_57 := reached 20100101
theorem rule_92bb440979f4_57 (d : Nat) (h : check_92bb440979f4_57 d) (later : Nat) (le : d ≤ later) :
    check_92bb440979f4_57 later := reached_later h le
example : ¬ check_92bb440979f4_57 20091231 ∧ check_92bb440979f4_57 20100101 := by
  unfold check_92bb440979f4_57 reached
  decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第六十三条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92abd2f60118_63 := reached 20130301
theorem rule_92abd2f60118_63 (d : Nat) (h : check_92abd2f60118_63 d) (later : Nat) (le : d ≤ later) :
    check_92abd2f60118_63 later := reached_later h le
example : ¬ check_92abd2f60118_63 20130228 ∧ check_92abd2f60118_63 20130301 := by
  unfold check_92abd2f60118_63 reached
  decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第四十七条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e072db017af_47 := reached 20050301
theorem rule_6e072db017af_47 (d : Nat) (h : check_6e072db017af_47 d) (later : Nat) (le : d ≤ later) :
    check_6e072db017af_47 later := reached_later h le
example : ¬ check_6e072db017af_47 20050228 ∧ check_6e072db017af_47 20050301 := by
  unfold check_6e072db017af_47 reached
  decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第四十九条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd9490a6d090_49 := reached 20200101
theorem rule_fd9490a6d090_49 (d : Nat) (h : check_fd9490a6d090_49 d) (later : Nat) (le : d ≤ later) :
    check_fd9490a6d090_49 later := reached_later h le
example : ¬ check_fd9490a6d090_49 20191231 ∧ check_fd9490a6d090_49 20200101 := by
  unfold check_fd9490a6d090_49 reached
  decide

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第三十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5f4787c5811_32 (published day : Nat) := reached published day
theorem rule_a5f4787c5811_32 (published d later : Nat) (h : check_a5f4787c5811_32 published d) (le : d ≤ later) :
    check_a5f4787c5811_32 published later := reached_later h le
example : ¬ check_a5f4787c5811_32 20240229 20240228 := by
  unfold check_a5f4787c5811_32 reached
  decide
example : check_a5f4787c5811_32 20240229 20240229 ∧ check_a5f4787c5811_32 20240229 20240301 := by
  unfold check_a5f4787c5811_32 reached
  decide

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第九十二条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbfe4831ebdb_92 := reached 20161101
theorem rule_fbfe4831ebdb_92 (d : Nat) (h : check_fbfe4831ebdb_92 d) (later : Nat) (le : d ≤ later) :
    check_fbfe4831ebdb_92 later := reached_later h le
example : ¬ check_fbfe4831ebdb_92 20161031 ∧ check_fbfe4831ebdb_92 20161101 := by
  unfold check_fbfe4831ebdb_92 reached
  decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第七十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_440172a91365_75 := reached 20180101
theorem rule_440172a91365_75 (d : Nat) (h : check_440172a91365_75 d) (later : Nat) (le : d ≤ later) :
    check_440172a91365_75 later := reached_later h le
example : ¬ check_440172a91365_75 20171231 ∧ check_440172a91365_75 20180101 := by
  unfold check_440172a91365_75 reached
  decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第六十四条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ca8e990f689_64 := reached 20191101
theorem rule_5ca8e990f689_64 (d : Nat) (h : check_5ca8e990f689_64 d) (later : Nat) (le : d ≤ later) :
    check_5ca8e990f689_64 later := reached_later h le
example : ¬ check_5ca8e990f689_64 20191031 ∧ check_5ca8e990f689_64 20191101 := by
  unfold check_5ca8e990f689_64 reached
  decide

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第五十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e614d2d8eabb_53 (published day : Nat) := reached published day
theorem rule_e614d2d8eabb_53 (published d later : Nat) (h : check_e614d2d8eabb_53 published d) (le : d ≤ later) :
    check_e614d2d8eabb_53 published later := reached_later h le
example : ¬ check_e614d2d8eabb_53 20240229 20240228 := by
  unfold check_e614d2d8eabb_53 reached
  decide
example : check_e614d2d8eabb_53 20240229 20240229 ∧ check_e614d2d8eabb_53 20240229 20240301 := by
  unfold check_e614d2d8eabb_53 reached
  decide

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十八条（节选）　本办法自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0ab15c35129_28 := reached 20050501
theorem rule_a0ab15c35129_28 (d : Nat) (h : check_a0ab15c35129_28 d) (later : Nat) (le : d ≤ later) :
    check_a0ab15c35129_28 later := reached_later h le
example : ¬ check_a0ab15c35129_28 20050430 ∧ check_a0ab15c35129_28 20050501 := by
  unfold check_a0ab15c35129_28 reached
  decide

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第四十四条（节选）　本规定自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c5c2a096c79_44 := reached 20051101
theorem rule_3c5c2a096c79_44 (d : Nat) (h : check_3c5c2a096c79_44 d) (later : Nat) (le : d ≤ later) :
    check_3c5c2a096c79_44 later := reached_later h le
example : ¬ check_3c5c2a096c79_44 20051031 ∧ check_3c5c2a096c79_44 20051101 := by
  unfold check_3c5c2a096c79_44 reached
  decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第三十五条（节选）　本办法自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76fa98a93921_35 := reached 20051101
theorem rule_76fa98a93921_35 (d : Nat) (h : check_76fa98a93921_35 d) (later : Nat) (le : d ≤ later) :
    check_76fa98a93921_35 later := reached_later h le
example : ¬ check_76fa98a93921_35 20051031 ∧ check_76fa98a93921_35 20051101 := by
  unfold check_76fa98a93921_35 reached
  decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e270f298d61e_29 (published day : Nat) := reached published day
theorem rule_e270f298d61e_29 (published d later : Nat) (h : check_e270f298d61e_29 published d) (le : d ≤ later) :
    check_e270f298d61e_29 published later := reached_later h le
example : ¬ check_e270f298d61e_29 20240229 20240228 := by
  unfold check_e270f298d61e_29 reached
  decide
example : check_e270f298d61e_29 20240229 20240229 ∧ check_e270f298d61e_29 20240229 20240301 := by
  unfold check_e270f298d61e_29 reached
  decide

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第三十三条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4517c8e3a9c4_33 := reached 20100101
theorem rule_4517c8e3a9c4_33 (d : Nat) (h : check_4517c8e3a9c4_33 d) (later : Nat) (le : d ≤ later) :
    check_4517c8e3a9c4_33 later := reached_later h le
example : ¬ check_4517c8e3a9c4_33 20091231 ∧ check_4517c8e3a9c4_33 20100101 := by
  unfold check_4517c8e3a9c4_33 reached
  decide

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第三十二条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7494040a8b7c_32 := reached 20120301
theorem rule_7494040a8b7c_32 (d : Nat) (h : check_7494040a8b7c_32 d) (later : Nat) (le : d ≤ later) :
    check_7494040a8b7c_32 later := reached_later h le
example : ¬ check_7494040a8b7c_32 20120229 ∧ check_7494040a8b7c_32 20120301 := by
  unfold check_7494040a8b7c_32 reached
  decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第四十条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68dfe638cb55_40 := reached 20080101
theorem rule_68dfe638cb55_40 (d : Nat) (h : check_68dfe638cb55_40 d) (later : Nat) (le : d ≤ later) :
    check_68dfe638cb55_40 later := reached_later h le
example : ¬ check_68dfe638cb55_40 20071231 ∧ check_68dfe638cb55_40 20080101 := by
  unfold check_68dfe638cb55_40 reached
  decide

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_375899f30040_40 (published day : Nat) := reached published day
theorem rule_375899f30040_40 (published d later : Nat) (h : check_375899f30040_40 published d) (le : d ≤ later) :
    check_375899f30040_40 published later := reached_later h le
example : ¬ check_375899f30040_40 20240229 20240228 := by
  unfold check_375899f30040_40 reached
  decide
example : check_375899f30040_40 20240229 20240229 ∧ check_375899f30040_40 20240229 20240301 := by
  unfold check_375899f30040_40 reached
  decide

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第四十条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a3fa4418af9_40 := reached 20120701
theorem rule_0a3fa4418af9_40 (d : Nat) (h : check_0a3fa4418af9_40 d) (later : Nat) (le : d ≤ later) :
    check_0a3fa4418af9_40 later := reached_later h le
example : ¬ check_0a3fa4418af9_40 20120630 ∧ check_0a3fa4418af9_40 20120701 := by
  unfold check_0a3fa4418af9_40 reached
  decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第五十六条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3c80488bb5b_56 := reached 20160501
theorem rule_f3c80488bb5b_56 (d : Nat) (h : check_f3c80488bb5b_56 d) (later : Nat) (le : d ≤ later) :
    check_f3c80488bb5b_56 later := reached_later h le
example : ¬ check_f3c80488bb5b_56 20160430 ∧ check_f3c80488bb5b_56 20160501 := by
  unfold check_f3c80488bb5b_56 reached
  decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第三十条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75e862d2e613_30 := reached 20051101
theorem rule_75e862d2e613_30 (d : Nat) (h : check_75e862d2e613_30 d) (later : Nat) (le : d ≤ later) :
    check_75e862d2e613_30 later := reached_later h le
example : ¬ check_75e862d2e613_30 20051031 ∧ check_75e862d2e613_30 20051101 := by
  unfold check_75e862d2e613_30 reached
  decide

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第二十六条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a6f1fae5f98_26 := reached 20140501
theorem rule_4a6f1fae5f98_26 (d : Nat) (h : check_4a6f1fae5f98_26 d) (later : Nat) (le : d ≤ later) :
    check_4a6f1fae5f98_26 later := reached_later h le
example : ¬ check_4a6f1fae5f98_26 20140430 ∧ check_4a6f1fae5f98_26 20140501 := by
  unfold check_4a6f1fae5f98_26 reached
  decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第八十八条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89d8fa268aac_88 := reached 20210901
theorem rule_89d8fa268aac_88 (d : Nat) (h : check_89d8fa268aac_88 d) (later : Nat) (le : d ≤ later) :
    check_89d8fa268aac_88 later := reached_later h le
example : ¬ check_89d8fa268aac_88 20210831 ∧ check_89d8fa268aac_88 20210901 := by
  unfold check_89d8fa268aac_88 reached
  decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第五十一条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf9b91065aed_51 := reached 20181001
theorem rule_bf9b91065aed_51 (d : Nat) (h : check_bf9b91065aed_51 d) (later : Nat) (le : d ≤ later) :
    check_bf9b91065aed_51 later := reached_later h le
example : ¬ check_bf9b91065aed_51 20180930 ∧ check_bf9b91065aed_51 20181001 := by
  unfold check_bf9b91065aed_51 reached
  decide

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2061f3dfb25_28 (published day : Nat) := reached published day
theorem rule_b2061f3dfb25_28 (published d later : Nat) (h : check_b2061f3dfb25_28 published d) (le : d ≤ later) :
    check_b2061f3dfb25_28 published later := reached_later h le
example : ¬ check_b2061f3dfb25_28 20240229 20240228 := by
  unfold check_b2061f3dfb25_28 reached
  decide
example : check_b2061f3dfb25_28 20240229 20240229 ∧ check_b2061f3dfb25_28 20240229 20240301 := by
  unfold check_b2061f3dfb25_28 reached
  decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第三十一条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99079c04de67_31 := reached 20101001
theorem rule_99079c04de67_31 (d : Nat) (h : check_99079c04de67_31 d) (later : Nat) (le : d ≤ later) :
    check_99079c04de67_31 later := reached_later h le
example : ¬ check_99079c04de67_31 20100930 ∧ check_99079c04de67_31 20101001 := by
  unfold check_99079c04de67_31 reached
  decide

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第五十四条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cb752a9e8f6_54 := reached 20140701
theorem rule_0cb752a9e8f6_54 (d : Nat) (h : check_0cb752a9e8f6_54 d) (later : Nat) (le : d ≤ later) :
    check_0cb752a9e8f6_54 later := reached_later h le
example : ¬ check_0cb752a9e8f6_54 20140630 ∧ check_0cb752a9e8f6_54 20140701 := by
  unfold check_0cb752a9e8f6_54 reached
  decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第二十一条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1eca703cd1d_21 := reached 20010101
theorem rule_c1eca703cd1d_21 (d : Nat) (h : check_c1eca703cd1d_21 d) (later : Nat) (le : d ≤ later) :
    check_c1eca703cd1d_21 later := reached_later h le
example : ¬ check_c1eca703cd1d_21 20001231 ∧ check_c1eca703cd1d_21 20010101 := by
  unfold check_c1eca703cd1d_21 reached
  decide

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第二十七条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eaf112ff735c_27 := reached 20060101
theorem rule_eaf112ff735c_27 (d : Nat) (h : check_eaf112ff735c_27 d) (later : Nat) (le : d ≤ later) :
    check_eaf112ff735c_27 later := reached_later h le
example : ¬ check_eaf112ff735c_27 20051231 ∧ check_eaf112ff735c_27 20060101 := by
  unfold check_eaf112ff735c_27 reached
  decide

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第五十四条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0149c14be79d_54 := reached 20151001
theorem rule_0149c14be79d_54 (d : Nat) (h : check_0149c14be79d_54 d) (later : Nat) (le : d ≤ later) :
    check_0149c14be79d_54 later := reached_later h le
example : ¬ check_0149c14be79d_54 20150930 ∧ check_0149c14be79d_54 20151001 := by
  unfold check_0149c14be79d_54 reached
  decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五十七条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c16980c9bd82_57 := reached 20140701
theorem rule_c16980c9bd82_57 (d : Nat) (h : check_c16980c9bd82_57 d) (later : Nat) (le : d ≤ later) :
    check_c16980c9bd82_57 later := reached_later h le
example : ¬ check_c16980c9bd82_57 20140630 ∧ check_c16980c9bd82_57 20140701 := by
  unfold check_c16980c9bd82_57 reached
  decide

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第二十六条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d084b077a4f8_26 := reached 20130101
theorem rule_d084b077a4f8_26 (d : Nat) (h : check_d084b077a4f8_26 d) (later : Nat) (le : d ≤ later) :
    check_d084b077a4f8_26 later := reached_later h le
example : ¬ check_d084b077a4f8_26 20121231 ∧ check_d084b077a4f8_26 20130101 := by
  unfold check_d084b077a4f8_26 reached
  decide

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第三十五条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f284913e1242_35 := reached 20100101
theorem rule_f284913e1242_35 (d : Nat) (h : check_f284913e1242_35 d) (later : Nat) (le : d ≤ later) :
    check_f284913e1242_35 later := reached_later h le
example : ¬ check_f284913e1242_35 20091231 ∧ check_f284913e1242_35 20100101 := by
  unfold check_f284913e1242_35 reached
  decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第三十三条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a1225cc6167_33 := reached 20160501
theorem rule_7a1225cc6167_33 (d : Nat) (h : check_7a1225cc6167_33 d) (later : Nat) (le : d ≤ later) :
    check_7a1225cc6167_33 later := reached_later h le
example : ¬ check_7a1225cc6167_33 20160430 ∧ check_7a1225cc6167_33 20160501 := by
  unfold check_7a1225cc6167_33 reached
  decide

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第四十六条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fbbf88a4ed3_46 := reached 20130301
theorem rule_3fbbf88a4ed3_46 (d : Nat) (h : check_3fbbf88a4ed3_46 d) (later : Nat) (le : d ≤ later) :
    check_3fbbf88a4ed3_46 later := reached_later h le
example : ¬ check_3fbbf88a4ed3_46 20130228 ∧ check_3fbbf88a4ed3_46 20130301 := by
  unfold check_3fbbf88a4ed3_46 reached
  decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第五十四条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b4121f8d584_54 := reached 20250701
theorem rule_0b4121f8d584_54 (d : Nat) (h : check_0b4121f8d584_54 d) (later : Nat) (le : d ≤ later) :
    check_0b4121f8d584_54 later := reached_later h le
example : ¬ check_0b4121f8d584_54 20250630 ∧ check_0b4121f8d584_54 20250701 := by
  unfold check_0b4121f8d584_54 reached
  decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第五十二条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e26f067e61cc_52 := reached 20190501
theorem rule_e26f067e61cc_52 (d : Nat) (h : check_e26f067e61cc_52 d) (later : Nat) (le : d ≤ later) :
    check_e26f067e61cc_52 later := reached_later h le
example : ¬ check_e26f067e61cc_52 20190430 ∧ check_e26f067e61cc_52 20190501 := by
  unfold check_e26f067e61cc_52 reached
  decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第三十一条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1f26de35566_31 := reached 20060101
theorem rule_b1f26de35566_31 (d : Nat) (h : check_b1f26de35566_31 d) (later : Nat) (le : d ≤ later) :
    check_b1f26de35566_31 later := reached_later h le
example : ¬ check_b1f26de35566_31 20051231 ∧ check_b1f26de35566_31 20060101 := by
  unfold check_b1f26de35566_31 reached
  decide

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75633743746a_27 (published day : Nat) := reached published day
theorem rule_75633743746a_27 (published d later : Nat) (h : check_75633743746a_27 published d) (le : d ≤ later) :
    check_75633743746a_27 published later := reached_later h le
example : ¬ check_75633743746a_27 20240229 20240228 := by
  unfold check_75633743746a_27 reached
  decide
example : check_75633743746a_27 20240229 20240229 ∧ check_75633743746a_27 20240229 20240301 := by
  unfold check_75633743746a_27 reached
  decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第六十七条（节选）　本条例自2019年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99ecb89ee271_67 := reached 20190801
theorem rule_99ecb89ee271_67 (d : Nat) (h : check_99ecb89ee271_67 d) (later : Nat) (le : d ≤ later) :
    check_99ecb89ee271_67 later := reached_later h le
example : ¬ check_99ecb89ee271_67 20190731 ∧ check_99ecb89ee271_67 20190801 := by
  unfold check_99ecb89ee271_67 reached
  decide

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第二十八条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_801b24a25628_28 := reached 20070901
theorem rule_801b24a25628_28 (d : Nat) (h : check_801b24a25628_28 d) (later : Nat) (le : d ≤ later) :
    check_801b24a25628_28 later := reached_later h le
example : ¬ check_801b24a25628_28 20070831 ∧ check_801b24a25628_28 20070901 := by
  unfold check_801b24a25628_28 reached
  decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第七十七条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66b9ba44518c_77 := reached 20200101
theorem rule_66b9ba44518c_77 (d : Nat) (h : check_66b9ba44518c_77 d) (later : Nat) (le : d ≤ later) :
    check_66b9ba44518c_77 later := reached_later h le
example : ¬ check_66b9ba44518c_77 20191231 ∧ check_66b9ba44518c_77 20200101 := by
  unfold check_66b9ba44518c_77 reached
  decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第四十九条（节选）　本条例自2023年10月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a05095de9da9_49 := reached 20231031
theorem rule_a05095de9da9_49 (d : Nat) (h : check_a05095de9da9_49 d) (later : Nat) (le : d ≤ later) :
    check_a05095de9da9_49 later := reached_later h le
example : ¬ check_a05095de9da9_49 20231030 ∧ check_a05095de9da9_49 20231031 := by
  unfold check_a05095de9da9_49 reached
  decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第五十八条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d8b127ab40a_58 := reached 20250701
theorem rule_7d8b127ab40a_58 (d : Nat) (h : check_7d8b127ab40a_58 d) (later : Nat) (le : d ≤ later) :
    check_7d8b127ab40a_58 later := reached_later h le
example : ¬ check_7d8b127ab40a_58 20250630 ∧ check_7d8b127ab40a_58 20250701 := by
  unfold check_7d8b127ab40a_58 reached
  decide

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第三十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd5939e331e1_30 := reached 20230101
theorem rule_bd5939e331e1_30 (d : Nat) (h : check_bd5939e331e1_30 d) (later : Nat) (le : d ≤ later) :
    check_bd5939e331e1_30 later := reached_later h le
example : ¬ check_bd5939e331e1_30 20221231 ∧ check_bd5939e331e1_30 20230101 := by
  unfold check_bd5939e331e1_30 reached
  decide

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第二十三条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f23b75b7416_23 := reached 20040701
theorem rule_3f23b75b7416_23 (d : Nat) (h : check_3f23b75b7416_23 d) (later : Nat) (le : d ≤ later) :
    check_3f23b75b7416_23 later := reached_later h le
example : ¬ check_3f23b75b7416_23 20040630 ∧ check_3f23b75b7416_23 20040701 := by
  unfold check_3f23b75b7416_23 reached
  decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第三十九条（节选）　本条例自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc8208665eda_39 := reached 20100701
theorem rule_cc8208665eda_39 (d : Nat) (h : check_cc8208665eda_39 d) (later : Nat) (le : d ≤ later) :
    check_cc8208665eda_39 later := reached_later h le
example : ¬ check_cc8208665eda_39 20100630 ∧ check_cc8208665eda_39 20100701 := by
  unfold check_cc8208665eda_39 reached
  decide

/- 《贵州省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502
原文节选
第十条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35c3f41f8056_10 := reached 20160101
theorem rule_35c3f41f8056_10 (d : Nat) (h : check_35c3f41f8056_10 d) (later : Nat) (le : d ≤ later) :
    check_35c3f41f8056_10 later := reached_later h le
example : ¬ check_35c3f41f8056_10 20151231 ∧ check_35c3f41f8056_10 20160101 := by
  unfold check_35c3f41f8056_10 reached
  decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第四十六条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5cb2b48239ab_46 := reached 20170501
theorem rule_5cb2b48239ab_46 (d : Nat) (h : check_5cb2b48239ab_46 d) (later : Nat) (le : d ≤ later) :
    check_5cb2b48239ab_46 later := reached_later h le
example : ¬ check_5cb2b48239ab_46 20170430 ∧ check_5cb2b48239ab_46 20170501 := by
  unfold check_5cb2b48239ab_46 reached
  decide

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9f8a6ff89a5_37 (published day : Nat) := reached published day
theorem rule_e9f8a6ff89a5_37 (published d later : Nat) (h : check_e9f8a6ff89a5_37 published d) (le : d ≤ later) :
    check_e9f8a6ff89a5_37 published later := reached_later h le
example : ¬ check_e9f8a6ff89a5_37 20240229 20240228 := by
  unfold check_e9f8a6ff89a5_37 reached
  decide
example : check_e9f8a6ff89a5_37 20240229 20240229 ∧ check_e9f8a6ff89a5_37 20240229 20240301 := by
  unfold check_e9f8a6ff89a5_37 reached
  decide

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第四十二条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf0eaed83d48_42 := reached 20170101
theorem rule_cf0eaed83d48_42 (d : Nat) (h : check_cf0eaed83d48_42 d) (later : Nat) (le : d ≤ later) :
    check_cf0eaed83d48_42 later := reached_later h le
example : ¬ check_cf0eaed83d48_42 20161231 ∧ check_cf0eaed83d48_42 20170101 := by
  unfold check_cf0eaed83d48_42 reached
  decide

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第四十二条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee156d4894e9_42 := reached 20200901
theorem rule_ee156d4894e9_42 (d : Nat) (h : check_ee156d4894e9_42 d) (later : Nat) (le : d ≤ later) :
    check_ee156d4894e9_42 later := reached_later h le
example : ¬ check_ee156d4894e9_42 20200831 ∧ check_ee156d4894e9_42 20200901 := by
  unfold check_ee156d4894e9_42 reached
  decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第六十条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff441e9bcb99_60 := reached 20131101
theorem rule_ff441e9bcb99_60 (d : Nat) (h : check_ff441e9bcb99_60 d) (later : Nat) (le : d ≤ later) :
    check_ff441e9bcb99_60 later := reached_later h le
example : ¬ check_ff441e9bcb99_60 20131031 ∧ check_ff441e9bcb99_60 20131101 := by
  unfold check_ff441e9bcb99_60 reached
  decide

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第六十条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d625032bfb3_60 := reached 20210201
theorem rule_4d625032bfb3_60 (d : Nat) (h : check_4d625032bfb3_60 d) (later : Nat) (le : d ≤ later) :
    check_4d625032bfb3_60 later := reached_later h le
example : ¬ check_4d625032bfb3_60 20210131 ∧ check_4d625032bfb3_60 20210201 := by
  unfold check_4d625032bfb3_60 reached
  decide

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第四十五条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd11b7e61055_45 := reached 20140601
theorem rule_fd11b7e61055_45 (d : Nat) (h : check_fd11b7e61055_45 d) (later : Nat) (le : d ≤ later) :
    check_fd11b7e61055_45 later := reached_later h le
example : ¬ check_fd11b7e61055_45 20140531 ∧ check_fd11b7e61055_45 20140601 := by
  unfold check_fd11b7e61055_45 reached
  decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第八十六条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_346715be7abf_86 := reached 20210701
theorem rule_346715be7abf_86 (d : Nat) (h : check_346715be7abf_86 d) (later : Nat) (le : d ≤ later) :
    check_346715be7abf_86 later := reached_later h le
example : ¬ check_346715be7abf_86 20210630 ∧ check_346715be7abf_86 20210701 := by
  unfold check_346715be7abf_86 reached
  decide

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第五十一条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d2333d41077_51 := reached 20230301
theorem rule_8d2333d41077_51 (d : Nat) (h : check_8d2333d41077_51 d) (later : Nat) (le : d ≤ later) :
    check_8d2333d41077_51 later := reached_later h le
example : ¬ check_8d2333d41077_51 20230228 ∧ check_8d2333d41077_51 20230301 := by
  unfold check_8d2333d41077_51 reached
  decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第三十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7470114e96e0_35 (published day : Nat) := reached published day
theorem rule_7470114e96e0_35 (published d later : Nat) (h : check_7470114e96e0_35 published d) (le : d ≤ later) :
    check_7470114e96e0_35 published later := reached_later h le
example : ¬ check_7470114e96e0_35 20240229 20240228 := by
  unfold check_7470114e96e0_35 reached
  decide
example : check_7470114e96e0_35 20240229 20240229 ∧ check_7470114e96e0_35 20240229 20240301 := by
  unfold check_7470114e96e0_35 reached
  decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第六十条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af7c70afe5e8_60 := reached 20090601
theorem rule_af7c70afe5e8_60 (d : Nat) (h : check_af7c70afe5e8_60 d) (later : Nat) (le : d ≤ later) :
    check_af7c70afe5e8_60 later := reached_later h le
example : ¬ check_af7c70afe5e8_60 20090531 ∧ check_af7c70afe5e8_60 20090601 := by
  unfold check_af7c70afe5e8_60 reached
  decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第五十六条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f258ebe6e1e_56 := reached 20110301
theorem rule_9f258ebe6e1e_56 (d : Nat) (h : check_9f258ebe6e1e_56 d) (later : Nat) (le : d ≤ later) :
    check_9f258ebe6e1e_56 later := reached_later h le
example : ¬ check_9f258ebe6e1e_56 20110228 ∧ check_9f258ebe6e1e_56 20110301 := by
  unfold check_9f258ebe6e1e_56 reached
  decide

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第三十八条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1002372d816_38 := reached 20111201
theorem rule_b1002372d816_38 (d : Nat) (h : check_b1002372d816_38 d) (later : Nat) (le : d ≤ later) :
    check_b1002372d816_38 later := reached_later h le
example : ¬ check_b1002372d816_38 20111130 ∧ check_b1002372d816_38 20111201 := by
  unfold check_b1002372d816_38 reached
  decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第五十四条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fb59c48724e_54 := reached 20120501
theorem rule_7fb59c48724e_54 (d : Nat) (h : check_7fb59c48724e_54 d) (later : Nat) (le : d ≤ later) :
    check_7fb59c48724e_54 later := reached_later h le
example : ¬ check_7fb59c48724e_54 20120430 ∧ check_7fb59c48724e_54 20120501 := by
  unfold check_7fb59c48724e_54 reached
  decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第四十九条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_143ab9313683_49 := reached 20170701
theorem rule_143ab9313683_49 (d : Nat) (h : check_143ab9313683_49 d) (later : Nat) (le : d ≤ later) :
    check_143ab9313683_49 later := reached_later h le
example : ¬ check_143ab9313683_49 20170630 ∧ check_143ab9313683_49 20170701 := by
  unfold check_143ab9313683_49 reached
  decide

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第三十一条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6cdc7d1cd61b_31 := reached 20211201
theorem rule_6cdc7d1cd61b_31 (d : Nat) (h : check_6cdc7d1cd61b_31 d) (later : Nat) (le : d ≤ later) :
    check_6cdc7d1cd61b_31 later := reached_later h le
example : ¬ check_6cdc7d1cd61b_31 20211130 ∧ check_6cdc7d1cd61b_31 20211201 := by
  unfold check_6cdc7d1cd61b_31 reached
  decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第六十一条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5398ec2875e1_61 := reached 20071201
theorem rule_5398ec2875e1_61 (d : Nat) (h : check_5398ec2875e1_61 d) (later : Nat) (le : d ≤ later) :
    check_5398ec2875e1_61 later := reached_later h le
example : ¬ check_5398ec2875e1_61 20071130 ∧ check_5398ec2875e1_61 20071201 := by
  unfold check_5398ec2875e1_61 reached
  decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第三十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_573fc46674df_33 := reached 20200301
theorem rule_573fc46674df_33 (d : Nat) (h : check_573fc46674df_33 d) (later : Nat) (le : d ≤ later) :
    check_573fc46674df_33 later := reached_later h le
example : ¬ check_573fc46674df_33 20200229 ∧ check_573fc46674df_33 20200301 := by
  unfold check_573fc46674df_33 reached
  decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第六十六条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_286b61528f3a_66 := reached 20120701
theorem rule_286b61528f3a_66 (d : Nat) (h : check_286b61528f3a_66 d) (later : Nat) (le : d ≤ later) :
    check_286b61528f3a_66 later := reached_later h le
example : ¬ check_286b61528f3a_66 20120630 ∧ check_286b61528f3a_66 20120701 := by
  unfold check_286b61528f3a_66 reached
  decide

end LocalLaw.Supplement
