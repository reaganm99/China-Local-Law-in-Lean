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

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第五十二条（节选）　本条例自1991年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c2b09fcee1e_52 := reached 19910101
theorem rule_7c2b09fcee1e_52 (d : Nat) (h : check_7c2b09fcee1e_52 d) (later : Nat) (le : d ≤ later) :
    check_7c2b09fcee1e_52 later := reached_later h le
example : ¬ check_7c2b09fcee1e_52 19901231 ∧ check_7c2b09fcee1e_52 19910101 := by
  unfold check_7c2b09fcee1e_52 reached
  decide

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第三十八条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27b0267123e0_38 := reached 20030101
theorem rule_27b0267123e0_38 (d : Nat) (h : check_27b0267123e0_38 d) (later : Nat) (le : d ≤ later) :
    check_27b0267123e0_38 later := reached_later h le
example : ¬ check_27b0267123e0_38 20021231 ∧ check_27b0267123e0_38 20030101 := by
  unfold check_27b0267123e0_38 reached
  decide

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第六十六条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2fc163dd2369_66 := reached 20180901
theorem rule_2fc163dd2369_66 (d : Nat) (h : check_2fc163dd2369_66 d) (later : Nat) (le : d ≤ later) :
    check_2fc163dd2369_66 later := reached_later h le
example : ¬ check_2fc163dd2369_66 20180831 ∧ check_2fc163dd2369_66 20180901 := by
  unfold check_2fc163dd2369_66 reached
  decide

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第五十七条（节选）　本条例自2020年3月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35e914854612_57 := reached 20200322
theorem rule_35e914854612_57 (d : Nat) (h : check_35e914854612_57 d) (later : Nat) (le : d ≤ later) :
    check_35e914854612_57 later := reached_later h le
example : ¬ check_35e914854612_57 20200321 ∧ check_35e914854612_57 20200322 := by
  unfold check_35e914854612_57 reached
  decide

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第四十六条（节选）　本条例自2026年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_413d8c4abd9b_46 := reached 20261101
theorem rule_413d8c4abd9b_46 (d : Nat) (h : check_413d8c4abd9b_46 d) (later : Nat) (le : d ≤ later) :
    check_413d8c4abd9b_46 later := reached_later h le
example : ¬ check_413d8c4abd9b_46 20261031 ∧ check_413d8c4abd9b_46 20261101 := by
  unfold check_413d8c4abd9b_46 reached
  decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第五十六条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd176c1254da_56 := reached 20250301
theorem rule_cd176c1254da_56 (d : Nat) (h : check_cd176c1254da_56 d) (later : Nat) (le : d ≤ later) :
    check_cd176c1254da_56 later := reached_later h le
example : ¬ check_cd176c1254da_56 20250228 ∧ check_cd176c1254da_56 20250301 := by
  unfold check_cd176c1254da_56 reached
  decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第七十二条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e832468b6ebf_72 := reached 20171101
theorem rule_e832468b6ebf_72 (d : Nat) (h : check_e832468b6ebf_72 d) (later : Nat) (le : d ≤ later) :
    check_e832468b6ebf_72 later := reached_later h le
example : ¬ check_e832468b6ebf_72 20171031 ∧ check_e832468b6ebf_72 20171101 := by
  unfold check_e832468b6ebf_72 reached
  decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第三十六条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2ba1dbb9968_36 := reached 20241101
theorem rule_a2ba1dbb9968_36 (d : Nat) (h : check_a2ba1dbb9968_36 d) (later : Nat) (le : d ≤ later) :
    check_a2ba1dbb9968_36 later := reached_later h le
example : ¬ check_a2ba1dbb9968_36 20241031 ∧ check_a2ba1dbb9968_36 20241101 := by
  unfold check_a2ba1dbb9968_36 reached
  decide

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第二十三条（节选）　本条例自2000年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68f1d18be020_23 := reached 20000501
theorem rule_68f1d18be020_23 (d : Nat) (h : check_68f1d18be020_23 d) (later : Nat) (le : d ≤ later) :
    check_68f1d18be020_23 later := reached_later h le
example : ¬ check_68f1d18be020_23 20000430 ∧ check_68f1d18be020_23 20000501 := by
  unfold check_68f1d18be020_23 reached
  decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第六十一条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02a90266dee8_61 := reached 20080101
theorem rule_02a90266dee8_61 (d : Nat) (h : check_02a90266dee8_61 d) (later : Nat) (le : d ≤ later) :
    check_02a90266dee8_61 later := reached_later h le
example : ¬ check_02a90266dee8_61 20071231 ∧ check_02a90266dee8_61 20080101 := by
  unfold check_02a90266dee8_61 reached
  decide

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第五十五条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abfd3a490c9c_55 := reached 20221001
theorem rule_abfd3a490c9c_55 (d : Nat) (h : check_abfd3a490c9c_55 d) (later : Nat) (le : d ≤ later) :
    check_abfd3a490c9c_55 later := reached_later h le
example : ¬ check_abfd3a490c9c_55 20220930 ∧ check_abfd3a490c9c_55 20221001 := by
  unfold check_abfd3a490c9c_55 reached
  decide

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第五十六条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1e3bca57542_56 := reached 20251001
theorem rule_a1e3bca57542_56 (d : Nat) (h : check_a1e3bca57542_56 d) (later : Nat) (le : d ≤ later) :
    check_a1e3bca57542_56 later := reached_later h le
example : ¬ check_a1e3bca57542_56 20250930 ∧ check_a1e3bca57542_56 20251001 := by
  unfold check_a1e3bca57542_56 reached
  decide

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b40629d06a8d_36 (published day : Nat) := reached published day
theorem rule_b40629d06a8d_36 (published d later : Nat) (h : check_b40629d06a8d_36 published d) (le : d ≤ later) :
    check_b40629d06a8d_36 published later := reached_later h le
example : ¬ check_b40629d06a8d_36 20240229 20240228 := by
  unfold check_b40629d06a8d_36 reached
  decide
example : check_b40629d06a8d_36 20240229 20240229 ∧ check_b40629d06a8d_36 20240229 20240301 := by
  unfold check_b40629d06a8d_36 reached
  decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第四十七条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f605177db084_47 := reached 20231001
theorem rule_f605177db084_47 (d : Nat) (h : check_f605177db084_47 d) (later : Nat) (le : d ≤ later) :
    check_f605177db084_47 later := reached_later h le
example : ¬ check_f605177db084_47 20230930 ∧ check_f605177db084_47 20231001 := by
  unfold check_f605177db084_47 reached
  decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第八十一条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11bc839b1335_81 := reached 20200701
theorem rule_11bc839b1335_81 (d : Nat) (h : check_11bc839b1335_81 d) (later : Nat) (le : d ≤ later) :
    check_11bc839b1335_81 later := reached_later h le
example : ¬ check_11bc839b1335_81 20200630 ∧ check_11bc839b1335_81 20200701 := by
  unfold check_11bc839b1335_81 reached
  decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第三十六条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9ba5b68939c_36 := reached 20151201
theorem rule_a9ba5b68939c_36 (d : Nat) (h : check_a9ba5b68939c_36 d) (later : Nat) (le : d ≤ later) :
    check_a9ba5b68939c_36 later := reached_later h le
example : ¬ check_a9ba5b68939c_36 20151130 ∧ check_a9ba5b68939c_36 20151201 := by
  unfold check_a9ba5b68939c_36 reached
  decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第六十五条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cba8fe9d43a_65 := reached 20240501
theorem rule_7cba8fe9d43a_65 (d : Nat) (h : check_7cba8fe9d43a_65 d) (later : Nat) (le : d ≤ later) :
    check_7cba8fe9d43a_65 later := reached_later h le
example : ¬ check_7cba8fe9d43a_65 20240430 ∧ check_7cba8fe9d43a_65 20240501 := by
  unfold check_7cba8fe9d43a_65 reached
  decide

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第五十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5e7776a47e1_54 (published day : Nat) := reached published day
theorem rule_b5e7776a47e1_54 (published d later : Nat) (h : check_b5e7776a47e1_54 published d) (le : d ≤ later) :
    check_b5e7776a47e1_54 published later := reached_later h le
example : ¬ check_b5e7776a47e1_54 20240229 20240228 := by
  unfold check_b5e7776a47e1_54 reached
  decide
example : check_b5e7776a47e1_54 20240229 20240229 ∧ check_b5e7776a47e1_54 20240229 20240301 := by
  unfold check_b5e7776a47e1_54 reached
  decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第五十四条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c80fa973b298_54 := reached 20180101
theorem rule_c80fa973b298_54 (d : Nat) (h : check_c80fa973b298_54 d) (later : Nat) (le : d ≤ later) :
    check_c80fa973b298_54 later := reached_later h le
example : ¬ check_c80fa973b298_54 20171231 ∧ check_c80fa973b298_54 20180101 := by
  unfold check_c80fa973b298_54 reached
  decide

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_993d59fb52a0_27 (published day : Nat) := reached published day
theorem rule_993d59fb52a0_27 (published d later : Nat) (h : check_993d59fb52a0_27 published d) (le : d ≤ later) :
    check_993d59fb52a0_27 published later := reached_later h le
example : ¬ check_993d59fb52a0_27 20240229 20240228 := by
  unfold check_993d59fb52a0_27 reached
  decide
example : check_993d59fb52a0_27 20240229 20240229 ∧ check_993d59fb52a0_27 20240229 20240301 := by
  unfold check_993d59fb52a0_27 reached
  decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第八十七条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_072129e34398_87 := reached 20260901
theorem rule_072129e34398_87 (d : Nat) (h : check_072129e34398_87 d) (later : Nat) (le : d ≤ later) :
    check_072129e34398_87 later := reached_later h le
example : ¬ check_072129e34398_87 20260831 ∧ check_072129e34398_87 20260901 := by
  unfold check_072129e34398_87 reached
  decide

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a84fe293e96d_43 (published day : Nat) := reached published day
theorem rule_a84fe293e96d_43 (published d later : Nat) (h : check_a84fe293e96d_43 published d) (le : d ≤ later) :
    check_a84fe293e96d_43 published later := reached_later h le
example : ¬ check_a84fe293e96d_43 20240229 20240228 := by
  unfold check_a84fe293e96d_43 reached
  decide
example : check_a84fe293e96d_43 20240229 20240229 ∧ check_a84fe293e96d_43 20240229 20240301 := by
  unfold check_a84fe293e96d_43 reached
  decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第四十九条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1479882e7e1d_49 := reached 20130701
theorem rule_1479882e7e1d_49 (d : Nat) (h : check_1479882e7e1d_49 d) (later : Nat) (le : d ≤ later) :
    check_1479882e7e1d_49 later := reached_later h le
example : ¬ check_1479882e7e1d_49 20130630 ∧ check_1479882e7e1d_49 20130701 := by
  unfold check_1479882e7e1d_49 reached
  decide

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第四十条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b439d67e303_40 := reached 20140701
theorem rule_1b439d67e303_40 (d : Nat) (h : check_1b439d67e303_40 d) (later : Nat) (le : d ≤ later) :
    check_1b439d67e303_40 later := reached_later h le
example : ¬ check_1b439d67e303_40 20140630 ∧ check_1b439d67e303_40 20140701 := by
  unfold check_1b439d67e303_40 reached
  decide

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第四十八条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_874a5b5acecb_48 := reached 20190501
theorem rule_874a5b5acecb_48 (d : Nat) (h : check_874a5b5acecb_48 d) (later : Nat) (le : d ≤ later) :
    check_874a5b5acecb_48 later := reached_later h le
example : ¬ check_874a5b5acecb_48 20190430 ∧ check_874a5b5acecb_48 20190501 := by
  unfold check_874a5b5acecb_48 reached
  decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第七十五条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9227b2ae6c0c_75 := reached 20170901
theorem rule_9227b2ae6c0c_75 (d : Nat) (h : check_9227b2ae6c0c_75 d) (later : Nat) (le : d ≤ later) :
    check_9227b2ae6c0c_75 later := reached_later h le
example : ¬ check_9227b2ae6c0c_75 20170831 ∧ check_9227b2ae6c0c_75 20170901 := by
  unfold check_9227b2ae6c0c_75 reached
  decide

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第六十条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_278e2a2c3dd0_60 := reached 20181201
theorem rule_278e2a2c3dd0_60 (d : Nat) (h : check_278e2a2c3dd0_60 d) (later : Nat) (le : d ≤ later) :
    check_278e2a2c3dd0_60 later := reached_later h le
example : ¬ check_278e2a2c3dd0_60 20181130 ∧ check_278e2a2c3dd0_60 20181201 := by
  unfold check_278e2a2c3dd0_60 reached
  decide

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第七十六条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_353a25516855_76 := reached 20210701
theorem rule_353a25516855_76 (d : Nat) (h : check_353a25516855_76 d) (later : Nat) (le : d ≤ later) :
    check_353a25516855_76 later := reached_later h le
example : ¬ check_353a25516855_76 20210630 ∧ check_353a25516855_76 20210701 := by
  unfold check_353a25516855_76 reached
  decide

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第六十条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c37fd95da13_60 := reached 20170501
theorem rule_4c37fd95da13_60 (d : Nat) (h : check_4c37fd95da13_60 d) (later : Nat) (le : d ≤ later) :
    check_4c37fd95da13_60 later := reached_later h le
example : ¬ check_4c37fd95da13_60 20170430 ∧ check_4c37fd95da13_60 20170501 := by
  unfold check_4c37fd95da13_60 reached
  decide

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第三十四条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2575c7f92102_34 := reached 20150101
theorem rule_2575c7f92102_34 (d : Nat) (h : check_2575c7f92102_34 d) (later : Nat) (le : d ≤ later) :
    check_2575c7f92102_34 later := reached_later h le
example : ¬ check_2575c7f92102_34 20141231 ∧ check_2575c7f92102_34 20150101 := by
  unfold check_2575c7f92102_34 reached
  decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第四十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e319d6a5d829_49 (published day : Nat) := reached published day
theorem rule_e319d6a5d829_49 (published d later : Nat) (h : check_e319d6a5d829_49 published d) (le : d ≤ later) :
    check_e319d6a5d829_49 published later := reached_later h le
example : ¬ check_e319d6a5d829_49 20240229 20240228 := by
  unfold check_e319d6a5d829_49 reached
  decide
example : check_e319d6a5d829_49 20240229 20240229 ∧ check_e319d6a5d829_49 20240229 20240301 := by
  unfold check_e319d6a5d829_49 reached
  decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第七十一条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58bf283e4050_71 := reached 20171101
theorem rule_58bf283e4050_71 (d : Nat) (h : check_58bf283e4050_71 d) (later : Nat) (le : d ≤ later) :
    check_58bf283e4050_71 later := reached_later h le
example : ¬ check_58bf283e4050_71 20171031 ∧ check_58bf283e4050_71 20171101 := by
  unfold check_58bf283e4050_71 reached
  decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第五十九条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65ee4754b1f2_59 := reached 20120701
theorem rule_65ee4754b1f2_59 (d : Nat) (h : check_65ee4754b1f2_59 d) (later : Nat) (le : d ≤ later) :
    check_65ee4754b1f2_59 later := reached_later h le
example : ¬ check_65ee4754b1f2_59 20120630 ∧ check_65ee4754b1f2_59 20120701 := by
  unfold check_65ee4754b1f2_59 reached
  decide

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第二十八条（节选）　本条例自2003年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0af615bae36_28 := reached 20030101
theorem rule_a0af615bae36_28 (d : Nat) (h : check_a0af615bae36_28 d) (later : Nat) (le : d ≤ later) :
    check_a0af615bae36_28 later := reached_later h le
example : ¬ check_a0af615bae36_28 20021231 ∧ check_a0af615bae36_28 20030101 := by
  unfold check_a0af615bae36_28 reached
  decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf68aa3299a4_35 (published day : Nat) := reached published day
theorem rule_cf68aa3299a4_35 (published d later : Nat) (h : check_cf68aa3299a4_35 published d) (le : d ≤ later) :
    check_cf68aa3299a4_35 published later := reached_later h le
example : ¬ check_cf68aa3299a4_35 20240229 20240228 := by
  unfold check_cf68aa3299a4_35 reached
  decide
example : check_cf68aa3299a4_35 20240229 20240229 ∧ check_cf68aa3299a4_35 20240229 20240301 := by
  unfold check_cf68aa3299a4_35 reached
  decide

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_959df57371de_36 (published day : Nat) := reached published day
theorem rule_959df57371de_36 (published d later : Nat) (h : check_959df57371de_36 published d) (le : d ≤ later) :
    check_959df57371de_36 published later := reached_later h le
example : ¬ check_959df57371de_36 20240229 20240228 := by
  unfold check_959df57371de_36 reached
  decide
example : check_959df57371de_36 20240229 20240229 ∧ check_959df57371de_36 20240229 20240301 := by
  unfold check_959df57371de_36 reached
  decide

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第五十四条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61f683a2d737_54 := reached 20130701
theorem rule_61f683a2d737_54 (d : Nat) (h : check_61f683a2d737_54 d) (later : Nat) (le : d ≤ later) :
    check_61f683a2d737_54 later := reached_later h le
example : ¬ check_61f683a2d737_54 20130630 ∧ check_61f683a2d737_54 20130701 := by
  unfold check_61f683a2d737_54 reached
  decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第五十六条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7508e01623e8_56 := reached 20201001
theorem rule_7508e01623e8_56 (d : Nat) (h : check_7508e01623e8_56 d) (later : Nat) (le : d ≤ later) :
    check_7508e01623e8_56 later := reached_later h le
example : ¬ check_7508e01623e8_56 20200930 ∧ check_7508e01623e8_56 20201001 := by
  unfold check_7508e01623e8_56 reached
  decide

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第四十一条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0930f9e5febf_41 := reached 20140601
theorem rule_0930f9e5febf_41 (d : Nat) (h : check_0930f9e5febf_41 d) (later : Nat) (le : d ≤ later) :
    check_0930f9e5febf_41 later := reached_later h le
example : ¬ check_0930f9e5febf_41 20140531 ∧ check_0930f9e5febf_41 20140601 := by
  unfold check_0930f9e5febf_41 reached
  decide

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第四十二条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f177ee929501_42 := reached 20150101
theorem rule_f177ee929501_42 (d : Nat) (h : check_f177ee929501_42 d) (later : Nat) (le : d ≤ later) :
    check_f177ee929501_42 later := reached_later h le
example : ¬ check_f177ee929501_42 20141231 ∧ check_f177ee929501_42 20150101 := by
  unfold check_f177ee929501_42 reached
  decide

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47ccbc2a936c_27 (published day : Nat) := reached published day
theorem rule_47ccbc2a936c_27 (published d later : Nat) (h : check_47ccbc2a936c_27 published d) (le : d ≤ later) :
    check_47ccbc2a936c_27 published later := reached_later h le
example : ¬ check_47ccbc2a936c_27 20240229 20240228 := by
  unfold check_47ccbc2a936c_27 reached
  decide
example : check_47ccbc2a936c_27 20240229 20240229 ∧ check_47ccbc2a936c_27 20240229 20240301 := by
  unfold check_47ccbc2a936c_27 reached
  decide

/- 《河北省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0
原文节选
第九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cadbf7215281_9 (published day : Nat) := reached published day
theorem rule_cadbf7215281_9 (published d later : Nat) (h : check_cadbf7215281_9 published d) (le : d ≤ later) :
    check_cadbf7215281_9 published later := reached_later h le
example : ¬ check_cadbf7215281_9 20240229 20240228 := by
  unfold check_cadbf7215281_9 reached
  decide
example : check_cadbf7215281_9 20240229 20240229 ∧ check_cadbf7215281_9 20240229 20240301 := by
  unfold check_cadbf7215281_9 reached
  decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第六十七条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98953e5f8e97_67 := reached 20220101
theorem rule_98953e5f8e97_67 (d : Nat) (h : check_98953e5f8e97_67 d) (later : Nat) (le : d ≤ later) :
    check_98953e5f8e97_67 later := reached_later h le
example : ¬ check_98953e5f8e97_67 20211231 ∧ check_98953e5f8e97_67 20220101 := by
  unfold check_98953e5f8e97_67 reached
  decide

end LocalLaw.Supplement
