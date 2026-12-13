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

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第二十三条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60f8bc77ca1d_23 := reached 20040101
theorem rule_60f8bc77ca1d_23 (d : Nat) (h : check_60f8bc77ca1d_23 d) (later : Nat) (le : d ≤ later) :
    check_60f8bc77ca1d_23 later := reached_later h le
example : ¬ check_60f8bc77ca1d_23 20031231 ∧ check_60f8bc77ca1d_23 20040101 := by
  unfold check_60f8bc77ca1d_23 reached
  decide

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_574836463789_33 (published day : Nat) := reached published day
theorem rule_574836463789_33 (published d later : Nat) (h : check_574836463789_33 published d) (le : d ≤ later) :
    check_574836463789_33 published later := reached_later h le
example : ¬ check_574836463789_33 20240229 20240228 := by
  unfold check_574836463789_33 reached
  decide
example : check_574836463789_33 20240229 20240229 ∧ check_574836463789_33 20240229 20240301 := by
  unfold check_574836463789_33 reached
  decide

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第四十一条（节选）　本条例自2026年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bdbe34b4f9a2_41 := reached 20261201
theorem rule_bdbe34b4f9a2_41 (d : Nat) (h : check_bdbe34b4f9a2_41 d) (later : Nat) (le : d ≤ later) :
    check_bdbe34b4f9a2_41 later := reached_later h le
example : ¬ check_bdbe34b4f9a2_41 20261130 ∧ check_bdbe34b4f9a2_41 20261201 := by
  unfold check_bdbe34b4f9a2_41 reached
  decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第四十四条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0296096f321_44 := reached 20181201
theorem rule_b0296096f321_44 (d : Nat) (h : check_b0296096f321_44 d) (later : Nat) (le : d ≤ later) :
    check_b0296096f321_44 later := reached_later h le
example : ¬ check_b0296096f321_44 20181130 ∧ check_b0296096f321_44 20181201 := by
  unfold check_b0296096f321_44 reached
  decide

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d0bac280339_37 (published day : Nat) := reached published day
theorem rule_7d0bac280339_37 (published d later : Nat) (h : check_7d0bac280339_37 published d) (le : d ≤ later) :
    check_7d0bac280339_37 published later := reached_later h le
example : ¬ check_7d0bac280339_37 20240229 20240228 := by
  unfold check_7d0bac280339_37 reached
  decide
example : check_7d0bac280339_37 20240229 20240229 ∧ check_7d0bac280339_37 20240229 20240301 := by
  unfold check_7d0bac280339_37 reached
  decide

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第三十一条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f01f6b2c7517_31 := reached 20030701
theorem rule_f01f6b2c7517_31 (d : Nat) (h : check_f01f6b2c7517_31 d) (later : Nat) (le : d ≤ later) :
    check_f01f6b2c7517_31 later := reached_later h le
example : ¬ check_f01f6b2c7517_31 20030630 ∧ check_f01f6b2c7517_31 20030701 := by
  unfold check_f01f6b2c7517_31 reached
  decide

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第六十一条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d20e77ef9e0b_61 := reached 20160501
theorem rule_d20e77ef9e0b_61 (d : Nat) (h : check_d20e77ef9e0b_61 d) (later : Nat) (le : d ≤ later) :
    check_d20e77ef9e0b_61 later := reached_later h le
example : ¬ check_d20e77ef9e0b_61 20160430 ∧ check_d20e77ef9e0b_61 20160501 := by
  unfold check_d20e77ef9e0b_61 reached
  decide

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第四十一条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aed8d7f8c4bc_41 := reached 20100601
theorem rule_aed8d7f8c4bc_41 (d : Nat) (h : check_aed8d7f8c4bc_41 d) (later : Nat) (le : d ≤ later) :
    check_aed8d7f8c4bc_41 later := reached_later h le
example : ¬ check_aed8d7f8c4bc_41 20100531 ∧ check_aed8d7f8c4bc_41 20100601 := by
  unfold check_aed8d7f8c4bc_41 reached
  decide

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第三十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_828c7e744b38_36 (published day : Nat) := reached published day
theorem rule_828c7e744b38_36 (published d later : Nat) (h : check_828c7e744b38_36 published d) (le : d ≤ later) :
    check_828c7e744b38_36 published later := reached_later h le
example : ¬ check_828c7e744b38_36 20240229 20240228 := by
  unfold check_828c7e744b38_36 reached
  decide
example : check_828c7e744b38_36 20240229 20240229 ∧ check_828c7e744b38_36 20240229 20240301 := by
  unfold check_828c7e744b38_36 reached
  decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第二十四条（节选）　本条例自2024年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e6a6128832ef_24 := reached 20240601
theorem rule_e6a6128832ef_24 (d : Nat) (h : check_e6a6128832ef_24 d) (later : Nat) (le : d ≤ later) :
    check_e6a6128832ef_24 later := reached_later h le
example : ¬ check_e6a6128832ef_24 20240531 ∧ check_e6a6128832ef_24 20240601 := by
  unfold check_e6a6128832ef_24 reached
  decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第五十三条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bf8b144e547_53 := reached 20190601
theorem rule_5bf8b144e547_53 (d : Nat) (h : check_5bf8b144e547_53 d) (later : Nat) (le : d ≤ later) :
    check_5bf8b144e547_53 later := reached_later h le
example : ¬ check_5bf8b144e547_53 20190531 ∧ check_5bf8b144e547_53 20190601 := by
  unfold check_5bf8b144e547_53 reached
  decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第六十三条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79cf5b887d7a_63 := reached 20101201
theorem rule_79cf5b887d7a_63 (d : Nat) (h : check_79cf5b887d7a_63 d) (later : Nat) (le : d ≤ later) :
    check_79cf5b887d7a_63 later := reached_later h le
example : ¬ check_79cf5b887d7a_63 20101130 ∧ check_79cf5b887d7a_63 20101201 := by
  unfold check_79cf5b887d7a_63 reached
  decide

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第五十七条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_208942c30fe6_57 := reached 20170101
theorem rule_208942c30fe6_57 (d : Nat) (h : check_208942c30fe6_57 d) (later : Nat) (le : d ≤ later) :
    check_208942c30fe6_57 later := reached_later h le
example : ¬ check_208942c30fe6_57 20161231 ∧ check_208942c30fe6_57 20170101 := by
  unfold check_208942c30fe6_57 reached
  decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第四十九条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85509be71e2d_49 := reached 20231101
theorem rule_85509be71e2d_49 (d : Nat) (h : check_85509be71e2d_49 d) (later : Nat) (le : d ≤ later) :
    check_85509be71e2d_49 later := reached_later h le
example : ¬ check_85509be71e2d_49 20231031 ∧ check_85509be71e2d_49 20231101 := by
  unfold check_85509be71e2d_49 reached
  decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四十九条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7e7571aa064_49 := reached 20030701
theorem rule_f7e7571aa064_49 (d : Nat) (h : check_f7e7571aa064_49 d) (later : Nat) (le : d ≤ later) :
    check_f7e7571aa064_49 later := reached_later h le
example : ¬ check_f7e7571aa064_49 20030630 ∧ check_f7e7571aa064_49 20030701 := by
  unfold check_f7e7571aa064_49 reached
  decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第三十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf93147cfd79_35 := reached 20210101
theorem rule_bf93147cfd79_35 (d : Nat) (h : check_bf93147cfd79_35 d) (later : Nat) (le : d ≤ later) :
    check_bf93147cfd79_35 later := reached_later h le
example : ¬ check_bf93147cfd79_35 20201231 ∧ check_bf93147cfd79_35 20210101 := by
  unfold check_bf93147cfd79_35 reached
  decide

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第三十一条（节选）　本规定自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2aea0b61f66b_31 := reached 20030701
theorem rule_2aea0b61f66b_31 (d : Nat) (h : check_2aea0b61f66b_31 d) (later : Nat) (le : d ≤ later) :
    check_2aea0b61f66b_31 later := reached_later h le
example : ¬ check_2aea0b61f66b_31 20030630 ∧ check_2aea0b61f66b_31 20030701 := by
  unfold check_2aea0b61f66b_31 reached
  decide

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十九条（节选）　本条例自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fee857051a3_29 := reached 20041101
theorem rule_3fee857051a3_29 (d : Nat) (h : check_3fee857051a3_29 d) (later : Nat) (le : d ≤ later) :
    check_3fee857051a3_29 later := reached_later h le
example : ¬ check_3fee857051a3_29 20041031 ∧ check_3fee857051a3_29 20041101 := by
  unfold check_3fee857051a3_29 reached
  decide

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二十八条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dc403572e10_28 := reached 20261101
theorem rule_1dc403572e10_28 (d : Nat) (h : check_1dc403572e10_28 d) (later : Nat) (le : d ≤ later) :
    check_1dc403572e10_28 later := reached_later h le
example : ¬ check_1dc403572e10_28 20261031 ∧ check_1dc403572e10_28 20261101 := by
  unfold check_1dc403572e10_28 reached
  decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第三十一条（节选）　本条例自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7724ec948d2_31 := reached 20031101
theorem rule_b7724ec948d2_31 (d : Nat) (h : check_b7724ec948d2_31 d) (later : Nat) (le : d ≤ later) :
    check_b7724ec948d2_31 later := reached_later h le
example : ¬ check_b7724ec948d2_31 20031031 ∧ check_b7724ec948d2_31 20031101 := by
  unfold check_b7724ec948d2_31 reached
  decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第九十五条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_219ff7648ca9_95 := reached 20190901
theorem rule_219ff7648ca9_95 (d : Nat) (h : check_219ff7648ca9_95 d) (later : Nat) (le : d ≤ later) :
    check_219ff7648ca9_95 later := reached_later h le
example : ¬ check_219ff7648ca9_95 20190831 ∧ check_219ff7648ca9_95 20190901 := by
  unfold check_219ff7648ca9_95 reached
  decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第六十一条（节选）　本条例自2007年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_116a26f32e0c_61 := reached 20070101
theorem rule_116a26f32e0c_61 (d : Nat) (h : check_116a26f32e0c_61 d) (later : Nat) (le : d ≤ later) :
    check_116a26f32e0c_61 later := reached_later h le
example : ¬ check_116a26f32e0c_61 20061231 ∧ check_116a26f32e0c_61 20070101 := by
  unfold check_116a26f32e0c_61 reached
  decide

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7f3355d82a7_48 (published day : Nat) := reached published day
theorem rule_b7f3355d82a7_48 (published d later : Nat) (h : check_b7f3355d82a7_48 published d) (le : d ≤ later) :
    check_b7f3355d82a7_48 published later := reached_later h le
example : ¬ check_b7f3355d82a7_48 20240229 20240228 := by
  unfold check_b7f3355d82a7_48 reached
  decide
example : check_b7f3355d82a7_48 20240229 20240229 ∧ check_b7f3355d82a7_48 20240229 20240301 := by
  unfold check_b7f3355d82a7_48 reached
  decide

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第五十九条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d817a16367d_59 := reached 20131201
theorem rule_2d817a16367d_59 (d : Nat) (h : check_2d817a16367d_59 d) (later : Nat) (le : d ≤ later) :
    check_2d817a16367d_59 later := reached_later h le
example : ¬ check_2d817a16367d_59 20131130 ∧ check_2d817a16367d_59 20131201 := by
  unfold check_2d817a16367d_59 reached
  decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第六十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18f635aab24a_65 (published day : Nat) := reached published day
theorem rule_18f635aab24a_65 (published d later : Nat) (h : check_18f635aab24a_65 published d) (le : d ≤ later) :
    check_18f635aab24a_65 published later := reached_later h le
example : ¬ check_18f635aab24a_65 20240229 20240228 := by
  unfold check_18f635aab24a_65 reached
  decide
example : check_18f635aab24a_65 20240229 20240229 ∧ check_18f635aab24a_65 20240229 20240301 := by
  unfold check_18f635aab24a_65 reached
  decide

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第二十七条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8459f33416d3_27 := reached 20131201
theorem rule_8459f33416d3_27 (d : Nat) (h : check_8459f33416d3_27 d) (later : Nat) (le : d ≤ later) :
    check_8459f33416d3_27 later := reached_later h le
example : ¬ check_8459f33416d3_27 20131130 ∧ check_8459f33416d3_27 20131201 := by
  unfold check_8459f33416d3_27 reached
  decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第五十五条（节选）　本条例自2022年3月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ca79ad0afe8_55 := reached 20220315
theorem rule_3ca79ad0afe8_55 (d : Nat) (h : check_3ca79ad0afe8_55 d) (later : Nat) (le : d ≤ later) :
    check_3ca79ad0afe8_55 later := reached_later h le
example : ¬ check_3ca79ad0afe8_55 20220314 ∧ check_3ca79ad0afe8_55 20220315 := by
  unfold check_3ca79ad0afe8_55 reached
  decide

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第三十七条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c29aecaf7aab_37 := reached 20070301
theorem rule_c29aecaf7aab_37 (d : Nat) (h : check_c29aecaf7aab_37 d) (later : Nat) (le : d ≤ later) :
    check_c29aecaf7aab_37 later := reached_later h le
example : ¬ check_c29aecaf7aab_37 20070228 ∧ check_c29aecaf7aab_37 20070301 := by
  unfold check_c29aecaf7aab_37 reached
  decide

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第四十一条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37f9f0266aea_41 := reached 20091001
theorem rule_37f9f0266aea_41 (d : Nat) (h : check_37f9f0266aea_41 d) (later : Nat) (le : d ≤ later) :
    check_37f9f0266aea_41 later := reached_later h le
example : ¬ check_37f9f0266aea_41 20090930 ∧ check_37f9f0266aea_41 20091001 := by
  unfold check_37f9f0266aea_41 reached
  decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第四十八条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7611b55c640_48 := reached 20050701
theorem rule_b7611b55c640_48 (d : Nat) (h : check_b7611b55c640_48 d) (later : Nat) (le : d ≤ later) :
    check_b7611b55c640_48 later := reached_later h le
example : ¬ check_b7611b55c640_48 20050630 ∧ check_b7611b55c640_48 20050701 := by
  unfold check_b7611b55c640_48 reached
  decide

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第六十三条（节选）　本条例自2023年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39b7b0810824_63 := reached 20230401
theorem rule_39b7b0810824_63 (d : Nat) (h : check_39b7b0810824_63 d) (later : Nat) (le : d ≤ later) :
    check_39b7b0810824_63 later := reached_later h le
example : ¬ check_39b7b0810824_63 20230331 ∧ check_39b7b0810824_63 20230401 := by
  unfold check_39b7b0810824_63 reached
  decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第五十一条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c86af92abd7_51 := reached 20191001
theorem rule_9c86af92abd7_51 (d : Nat) (h : check_9c86af92abd7_51 d) (later : Nat) (le : d ≤ later) :
    check_9c86af92abd7_51 later := reached_later h le
example : ¬ check_9c86af92abd7_51 20190930 ∧ check_9c86af92abd7_51 20191001 := by
  unfold check_9c86af92abd7_51 reached
  decide

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f28983519d0_23 (published day : Nat) := reached published day
theorem rule_5f28983519d0_23 (published d later : Nat) (h : check_5f28983519d0_23 published d) (le : d ≤ later) :
    check_5f28983519d0_23 published later := reached_later h le
example : ¬ check_5f28983519d0_23 20240229 20240228 := by
  unfold check_5f28983519d0_23 reached
  decide
example : check_5f28983519d0_23 20240229 20240229 ∧ check_5f28983519d0_23 20240229 20240301 := by
  unfold check_5f28983519d0_23 reached
  decide

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第二十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c55ebd8bb030_24 (published day : Nat) := reached published day
theorem rule_c55ebd8bb030_24 (published d later : Nat) (h : check_c55ebd8bb030_24 published d) (le : d ≤ later) :
    check_c55ebd8bb030_24 published later := reached_later h le
example : ¬ check_c55ebd8bb030_24 20240229 20240228 := by
  unfold check_c55ebd8bb030_24 reached
  decide
example : check_c55ebd8bb030_24 20240229 20240229 ∧ check_c55ebd8bb030_24 20240229 20240301 := by
  unfold check_c55ebd8bb030_24 reached
  decide

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5cb5a7048bcc_28 (published day : Nat) := reached published day
theorem rule_5cb5a7048bcc_28 (published d later : Nat) (h : check_5cb5a7048bcc_28 published d) (le : d ≤ later) :
    check_5cb5a7048bcc_28 published later := reached_later h le
example : ¬ check_5cb5a7048bcc_28 20240229 20240228 := by
  unfold check_5cb5a7048bcc_28 reached
  decide
example : check_5cb5a7048bcc_28 20240229 20240229 ∧ check_5cb5a7048bcc_28 20240229 20240301 := by
  unfold check_5cb5a7048bcc_28 reached
  decide

end LocalLaw.Supplement
