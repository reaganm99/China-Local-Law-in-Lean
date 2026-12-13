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

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第五十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_423e666bec29_54 := reached 20200101
theorem rule_423e666bec29_54 (d : Nat) (h : check_423e666bec29_54 d) (later : Nat) (le : d ≤ later) :
    check_423e666bec29_54 later := reached_later h le
example : ¬ check_423e666bec29_54 20191231 ∧ check_423e666bec29_54 20200101 := by
  unfold check_423e666bec29_54 reached
  decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第五十条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e181b4e11718_50 := reached 20100301
theorem rule_e181b4e11718_50 (d : Nat) (h : check_e181b4e11718_50 d) (later : Nat) (le : d ≤ later) :
    check_e181b4e11718_50 later := reached_later h le
example : ¬ check_e181b4e11718_50 20100228 ∧ check_e181b4e11718_50 20100301 := by
  unfold check_e181b4e11718_50 reached
  decide

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第二十七条（节选）　本条例自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdfd0380d46d_27 := reached 20010701
theorem rule_fdfd0380d46d_27 (d : Nat) (h : check_fdfd0380d46d_27 d) (later : Nat) (le : d ≤ later) :
    check_fdfd0380d46d_27 later := reached_later h le
example : ¬ check_fdfd0380d46d_27 20010630 ∧ check_fdfd0380d46d_27 20010701 := by
  unfold check_fdfd0380d46d_27 reached
  decide

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第四十三条（节选）　本条例自2004年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17f5b6d06518_43 := reached 20040501
theorem rule_17f5b6d06518_43 (d : Nat) (h : check_17f5b6d06518_43 d) (later : Nat) (le : d ≤ later) :
    check_17f5b6d06518_43 later := reached_later h le
example : ¬ check_17f5b6d06518_43 20040430 ∧ check_17f5b6d06518_43 20040501 := by
  unfold check_17f5b6d06518_43 reached
  decide

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五十九条（节选）　本办法自2001年2月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5f148387d01_59 := reached 20010220
theorem rule_e5f148387d01_59 (d : Nat) (h : check_e5f148387d01_59 d) (later : Nat) (le : d ≤ later) :
    check_e5f148387d01_59 later := reached_later h le
example : ¬ check_e5f148387d01_59 20010219 ∧ check_e5f148387d01_59 20010220 := by
  unfold check_e5f148387d01_59 reached
  decide

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第三十六条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eea03cf3f952_36 := reached 20231201
theorem rule_eea03cf3f952_36 (d : Nat) (h : check_eea03cf3f952_36 d) (later : Nat) (le : d ≤ later) :
    check_eea03cf3f952_36 later := reached_later h le
example : ¬ check_eea03cf3f952_36 20231130 ∧ check_eea03cf3f952_36 20231201 := by
  unfold check_eea03cf3f952_36 reached
  decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第六十三条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91bbf04d9f30_63 := reached 20211101
theorem rule_91bbf04d9f30_63 (d : Nat) (h : check_91bbf04d9f30_63 d) (later : Nat) (le : d ≤ later) :
    check_91bbf04d9f30_63 later := reached_later h le
example : ¬ check_91bbf04d9f30_63 20211031 ∧ check_91bbf04d9f30_63 20211101 := by
  unfold check_91bbf04d9f30_63 reached
  decide

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce65f8a77d3f_34 (published day : Nat) := reached published day
theorem rule_ce65f8a77d3f_34 (published d later : Nat) (h : check_ce65f8a77d3f_34 published d) (le : d ≤ later) :
    check_ce65f8a77d3f_34 published later := reached_later h le
example : ¬ check_ce65f8a77d3f_34 20240229 20240228 := by
  unfold check_ce65f8a77d3f_34 reached
  decide
example : check_ce65f8a77d3f_34 20240229 20240229 ∧ check_ce65f8a77d3f_34 20240229 20240301 := by
  unfold check_ce65f8a77d3f_34 reached
  decide

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三十九条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb68b8c52b37_39 := reached 20150601
theorem rule_bb68b8c52b37_39 (d : Nat) (h : check_bb68b8c52b37_39 d) (later : Nat) (le : d ≤ later) :
    check_bb68b8c52b37_39 later := reached_later h le
example : ¬ check_bb68b8c52b37_39 20150531 ∧ check_bb68b8c52b37_39 20150601 := by
  unfold check_bb68b8c52b37_39 reached
  decide

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第三十一条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_365204189779_31 := reached 20100101
theorem rule_365204189779_31 (d : Nat) (h : check_365204189779_31 d) (later : Nat) (le : d ≤ later) :
    check_365204189779_31 later := reached_later h le
example : ¬ check_365204189779_31 20091231 ∧ check_365204189779_31 20100101 := by
  unfold check_365204189779_31 reached
  decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第二十五条（节选）　本办法自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e964c7842c5b_25 := reached 20090101
theorem rule_e964c7842c5b_25 (d : Nat) (h : check_e964c7842c5b_25 d) (later : Nat) (le : d ≤ later) :
    check_e964c7842c5b_25 later := reached_later h le
example : ¬ check_e964c7842c5b_25 20081231 ∧ check_e964c7842c5b_25 20090101 := by
  unfold check_e964c7842c5b_25 reached
  decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第五十七条（节选）　本条例自2013年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8199ea501d2_57 := reached 20130201
theorem rule_a8199ea501d2_57 (d : Nat) (h : check_a8199ea501d2_57 d) (later : Nat) (le : d ≤ later) :
    check_a8199ea501d2_57 later := reached_later h le
example : ¬ check_a8199ea501d2_57 20130131 ∧ check_a8199ea501d2_57 20130201 := by
  unfold check_a8199ea501d2_57 reached
  decide

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二十九条（节选）　本条例自2004年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c600f3dcce7b_29 := reached 20040201
theorem rule_c600f3dcce7b_29 (d : Nat) (h : check_c600f3dcce7b_29 d) (later : Nat) (le : d ≤ later) :
    check_c600f3dcce7b_29 later := reached_later h le
example : ¬ check_c600f3dcce7b_29 20040131 ∧ check_c600f3dcce7b_29 20040201 := by
  unfold check_c600f3dcce7b_29 reached
  decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第五十四条（节选）　本条例自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1a445aef35f_54 := reached 20230201
theorem rule_e1a445aef35f_54 (d : Nat) (h : check_e1a445aef35f_54 d) (later : Nat) (le : d ≤ later) :
    check_e1a445aef35f_54 later := reached_later h le
example : ¬ check_e1a445aef35f_54 20230131 ∧ check_e1a445aef35f_54 20230201 := by
  unfold check_e1a445aef35f_54 reached
  decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第六十九条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_052e8e0f0cf3_69 := reached 20140701
theorem rule_052e8e0f0cf3_69 (d : Nat) (h : check_052e8e0f0cf3_69 d) (later : Nat) (le : d ≤ later) :
    check_052e8e0f0cf3_69 later := reached_later h le
example : ¬ check_052e8e0f0cf3_69 20140630 ∧ check_052e8e0f0cf3_69 20140701 := by
  unfold check_052e8e0f0cf3_69 reached
  decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第四十一条（节选）　本条例自2004年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1af9c50b099a_41 := reached 20040801
theorem rule_1af9c50b099a_41 (d : Nat) (h : check_1af9c50b099a_41 d) (later : Nat) (le : d ≤ later) :
    check_1af9c50b099a_41 later := reached_later h le
example : ¬ check_1af9c50b099a_41 20040731 ∧ check_1af9c50b099a_41 20040801 := by
  unfold check_1af9c50b099a_41 reached
  decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第四十三条（节选）　本条例自2010年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2312fd1bb6b7_43 := reached 20101101
theorem rule_2312fd1bb6b7_43 (d : Nat) (h : check_2312fd1bb6b7_43 d) (later : Nat) (le : d ≤ later) :
    check_2312fd1bb6b7_43 later := reached_later h le
example : ¬ check_2312fd1bb6b7_43 20101031 ∧ check_2312fd1bb6b7_43 20101101 := by
  unfold check_2312fd1bb6b7_43 reached
  decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第四十条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bfa5491c2b0_40 := reached 20170801
theorem rule_3bfa5491c2b0_40 (d : Nat) (h : check_3bfa5491c2b0_40 d) (later : Nat) (le : d ≤ later) :
    check_3bfa5491c2b0_40 later := reached_later h le
example : ¬ check_3bfa5491c2b0_40 20170731 ∧ check_3bfa5491c2b0_40 20170801 := by
  unfold check_3bfa5491c2b0_40 reached
  decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第七十八条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3af3303b7a9b_78 := reached 20130301
theorem rule_3af3303b7a9b_78 (d : Nat) (h : check_3af3303b7a9b_78 d) (later : Nat) (le : d ≤ later) :
    check_3af3303b7a9b_78 later := reached_later h le
example : ¬ check_3af3303b7a9b_78 20130228 ∧ check_3af3303b7a9b_78 20130301 := by
  unfold check_3af3303b7a9b_78 reached
  decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第五十九条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_141d63126827_59 := reached 20140701
theorem rule_141d63126827_59 (d : Nat) (h : check_141d63126827_59 d) (later : Nat) (le : d ≤ later) :
    check_141d63126827_59 later := reached_later h le
example : ¬ check_141d63126827_59 20140630 ∧ check_141d63126827_59 20140701 := by
  unfold check_141d63126827_59 reached
  decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第三十六条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6282b8a740fe_36 := reached 20050301
theorem rule_6282b8a740fe_36 (d : Nat) (h : check_6282b8a740fe_36 d) (later : Nat) (le : d ≤ later) :
    check_6282b8a740fe_36 later := reached_later h le
example : ¬ check_6282b8a740fe_36 20050228 ∧ check_6282b8a740fe_36 20050301 := by
  unfold check_6282b8a740fe_36 reached
  decide

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四十九条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d0221cc7fc0_49 := reached 20161001
theorem rule_2d0221cc7fc0_49 (d : Nat) (h : check_2d0221cc7fc0_49 d) (later : Nat) (le : d ≤ later) :
    check_2d0221cc7fc0_49 later := reached_later h le
example : ¬ check_2d0221cc7fc0_49 20160930 ∧ check_2d0221cc7fc0_49 20161001 := by
  unfold check_2d0221cc7fc0_49 reached
  decide

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第五十三条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a15f76180be2_53 := reached 20190901
theorem rule_a15f76180be2_53 (d : Nat) (h : check_a15f76180be2_53 d) (later : Nat) (le : d ≤ later) :
    check_a15f76180be2_53 later := reached_later h le
example : ¬ check_a15f76180be2_53 20190831 ∧ check_a15f76180be2_53 20190901 := by
  unfold check_a15f76180be2_53 reached
  decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第四十一条（节选）　本条例自2008年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95f689ff31a6_41 := reached 20080601
theorem rule_95f689ff31a6_41 (d : Nat) (h : check_95f689ff31a6_41 d) (later : Nat) (le : d ≤ later) :
    check_95f689ff31a6_41 later := reached_later h le
example : ¬ check_95f689ff31a6_41 20080531 ∧ check_95f689ff31a6_41 20080601 := by
  unfold check_95f689ff31a6_41 reached
  decide

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二十九条（节选）　本办法自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c73a0e131120_29 := reached 20050501
theorem rule_c73a0e131120_29 (d : Nat) (h : check_c73a0e131120_29 d) (later : Nat) (le : d ≤ later) :
    check_c73a0e131120_29 later := reached_later h le
example : ¬ check_c73a0e131120_29 20050430 ∧ check_c73a0e131120_29 20050501 := by
  unfold check_c73a0e131120_29 reached
  decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第五十八条（节选）　本办法自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f13be06f7fe1_58 := reached 20140101
theorem rule_f13be06f7fe1_58 (d : Nat) (h : check_f13be06f7fe1_58 d) (later : Nat) (le : d ≤ later) :
    check_f13be06f7fe1_58 later := reached_later h le
example : ¬ check_f13be06f7fe1_58 20131231 ∧ check_f13be06f7fe1_58 20140101 := by
  unfold check_f13be06f7fe1_58 reached
  decide

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第四十五条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_088f7da97324_45 := reached 20110101
theorem rule_088f7da97324_45 (d : Nat) (h : check_088f7da97324_45 d) (later : Nat) (le : d ≤ later) :
    check_088f7da97324_45 later := reached_later h le
example : ¬ check_088f7da97324_45 20101231 ∧ check_088f7da97324_45 20110101 := by
  unfold check_088f7da97324_45 reached
  decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第八十条（节选）　本办法自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0d85bf6baa2_80 := reached 20140901
theorem rule_d0d85bf6baa2_80 (d : Nat) (h : check_d0d85bf6baa2_80 d) (later : Nat) (le : d ≤ later) :
    check_d0d85bf6baa2_80 later := reached_later h le
example : ¬ check_d0d85bf6baa2_80 20140831 ∧ check_d0d85bf6baa2_80 20140901 := by
  unfold check_d0d85bf6baa2_80 reached
  decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第六十五条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4def67cc9945_65 := reached 20190101
theorem rule_4def67cc9945_65 (d : Nat) (h : check_4def67cc9945_65 d) (later : Nat) (le : d ≤ later) :
    check_4def67cc9945_65 later := reached_later h le
example : ¬ check_4def67cc9945_65 20181231 ∧ check_4def67cc9945_65 20190101 := by
  unfold check_4def67cc9945_65 reached
  decide

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99f506cd5744_36 (published day : Nat) := reached published day
theorem rule_99f506cd5744_36 (published d later : Nat) (h : check_99f506cd5744_36 published d) (le : d ≤ later) :
    check_99f506cd5744_36 published later := reached_later h le
example : ¬ check_99f506cd5744_36 20240229 20240228 := by
  unfold check_99f506cd5744_36 reached
  decide
example : check_99f506cd5744_36 20240229 20240229 ∧ check_99f506cd5744_36 20240229 20240301 := by
  unfold check_99f506cd5744_36 reached
  decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第四十八条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6bac84f89d1_48 := reached 20120201
theorem rule_c6bac84f89d1_48 (d : Nat) (h : check_c6bac84f89d1_48 d) (later : Nat) (le : d ≤ later) :
    check_c6bac84f89d1_48 later := reached_later h le
example : ¬ check_c6bac84f89d1_48 20120131 ∧ check_c6bac84f89d1_48 20120201 := by
  unfold check_c6bac84f89d1_48 reached
  decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第四十五条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_045fd4103b9f_45 := reached 20050301
theorem rule_045fd4103b9f_45 (d : Nat) (h : check_045fd4103b9f_45 d) (later : Nat) (le : d ≤ later) :
    check_045fd4103b9f_45 later := reached_later h le
example : ¬ check_045fd4103b9f_45 20050228 ∧ check_045fd4103b9f_45 20050301 := by
  unfold check_045fd4103b9f_45 reached
  decide

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十八条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ac0f760eb03_58 := reached 20120601
theorem rule_9ac0f760eb03_58 (d : Nat) (h : check_9ac0f760eb03_58 d) (later : Nat) (le : d ≤ later) :
    check_9ac0f760eb03_58 later := reached_later h le
example : ¬ check_9ac0f760eb03_58 20120531 ∧ check_9ac0f760eb03_58 20120601 := by
  unfold check_9ac0f760eb03_58 reached
  decide

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第三十八条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72b048b017f6_38 := reached 20061001
theorem rule_72b048b017f6_38 (d : Nat) (h : check_72b048b017f6_38 d) (later : Nat) (le : d ≤ later) :
    check_72b048b017f6_38 later := reached_later h le
example : ¬ check_72b048b017f6_38 20060930 ∧ check_72b048b017f6_38 20061001 := by
  unfold check_72b048b017f6_38 reached
  decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第五十条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_365b5dc7a592_50 := reached 20160701
theorem rule_365b5dc7a592_50 (d : Nat) (h : check_365b5dc7a592_50 d) (later : Nat) (le : d ≤ later) :
    check_365b5dc7a592_50 later := reached_later h le
example : ¬ check_365b5dc7a592_50 20160630 ∧ check_365b5dc7a592_50 20160701 := by
  unfold check_365b5dc7a592_50 reached
  decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第六十一条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de65460be91e_61 := reached 20140101
theorem rule_de65460be91e_61 (d : Nat) (h : check_de65460be91e_61 d) (later : Nat) (le : d ≤ later) :
    check_de65460be91e_61 later := reached_later h le
example : ¬ check_de65460be91e_61 20131231 ∧ check_de65460be91e_61 20140101 := by
  unfold check_de65460be91e_61 reached
  decide

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第三十五条（节选）　本条例自2005年7月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95c40482375e_35 := reached 20050715
theorem rule_95c40482375e_35 (d : Nat) (h : check_95c40482375e_35 d) (later : Nat) (le : d ≤ later) :
    check_95c40482375e_35 later := reached_later h le
example : ¬ check_95c40482375e_35 20050714 ∧ check_95c40482375e_35 20050715 := by
  unfold check_95c40482375e_35 reached
  decide

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第二十七条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6ecd238b10b_27 := reached 20060601
theorem rule_d6ecd238b10b_27 (d : Nat) (h : check_d6ecd238b10b_27 d) (later : Nat) (le : d ≤ later) :
    check_d6ecd238b10b_27 later := reached_later h le
example : ¬ check_d6ecd238b10b_27 20060531 ∧ check_d6ecd238b10b_27 20060601 := by
  unfold check_d6ecd238b10b_27 reached
  decide

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第三十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ec5836c191b_34 (published day : Nat) := reached published day
theorem rule_1ec5836c191b_34 (published d later : Nat) (h : check_1ec5836c191b_34 published d) (le : d ≤ later) :
    check_1ec5836c191b_34 published later := reached_later h le
example : ¬ check_1ec5836c191b_34 20240229 20240228 := by
  unfold check_1ec5836c191b_34 reached
  decide
example : check_1ec5836c191b_34 20240229 20240229 ∧ check_1ec5836c191b_34 20240229 20240301 := by
  unfold check_1ec5836c191b_34 reached
  decide

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第四十八条（节选）　本条例自2016年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d0326d43d71_48 := reached 20160201
theorem rule_5d0326d43d71_48 (d : Nat) (h : check_5d0326d43d71_48 d) (later : Nat) (le : d ≤ later) :
    check_5d0326d43d71_48 later := reached_later h le
example : ¬ check_5d0326d43d71_48 20160131 ∧ check_5d0326d43d71_48 20160201 := by
  unfold check_5d0326d43d71_48 reached
  decide

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第二十四条（节选）　本规定自2008年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11341d9b6433_24 := reached 20080201
theorem rule_11341d9b6433_24 (d : Nat) (h : check_11341d9b6433_24 d) (later : Nat) (le : d ≤ later) :
    check_11341d9b6433_24 later := reached_later h le
example : ¬ check_11341d9b6433_24 20080131 ∧ check_11341d9b6433_24 20080201 := by
  unfold check_11341d9b6433_24 reached
  decide

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第六十一条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ae7d6606ffe_61 := reached 20160701
theorem rule_8ae7d6606ffe_61 (d : Nat) (h : check_8ae7d6606ffe_61 d) (later : Nat) (le : d ≤ later) :
    check_8ae7d6606ffe_61 later := reached_later h le
example : ¬ check_8ae7d6606ffe_61 20160630 ∧ check_8ae7d6606ffe_61 20160701 := by
  unfold check_8ae7d6606ffe_61 reached
  decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第七十条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_486b456528a5_70 := reached 20180201
theorem rule_486b456528a5_70 (d : Nat) (h : check_486b456528a5_70 d) (later : Nat) (le : d ≤ later) :
    check_486b456528a5_70 later := reached_later h le
example : ¬ check_486b456528a5_70 20180131 ∧ check_486b456528a5_70 20180201 := by
  unfold check_486b456528a5_70 reached
  decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第四十三条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e1c0df76e8c_43 := reached 20200901
theorem rule_3e1c0df76e8c_43 (d : Nat) (h : check_3e1c0df76e8c_43 d) (later : Nat) (le : d ≤ later) :
    check_3e1c0df76e8c_43 later := reached_later h le
example : ¬ check_3e1c0df76e8c_43 20200831 ∧ check_3e1c0df76e8c_43 20200901 := by
  unfold check_3e1c0df76e8c_43 reached
  decide

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b7db9dc2ddb_27 (published day : Nat) := reached published day
theorem rule_2b7db9dc2ddb_27 (published d later : Nat) (h : check_2b7db9dc2ddb_27 published d) (le : d ≤ later) :
    check_2b7db9dc2ddb_27 published later := reached_later h le
example : ¬ check_2b7db9dc2ddb_27 20240229 20240228 := by
  unfold check_2b7db9dc2ddb_27 reached
  decide
example : check_2b7db9dc2ddb_27 20240229 20240229 ∧ check_2b7db9dc2ddb_27 20240229 20240301 := by
  unfold check_2b7db9dc2ddb_27 reached
  decide

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第四十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5119c85ef7da_42 (published day : Nat) := reached published day
theorem rule_5119c85ef7da_42 (published d later : Nat) (h : check_5119c85ef7da_42 published d) (le : d ≤ later) :
    check_5119c85ef7da_42 published later := reached_later h le
example : ¬ check_5119c85ef7da_42 20240229 20240228 := by
  unfold check_5119c85ef7da_42 reached
  decide
example : check_5119c85ef7da_42 20240229 20240229 ∧ check_5119c85ef7da_42 20240229 20240301 := by
  unfold check_5119c85ef7da_42 reached
  decide

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第三十八条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_319b0441d5e1_38 := reached 20180801
theorem rule_319b0441d5e1_38 (d : Nat) (h : check_319b0441d5e1_38 d) (later : Nat) (le : d ≤ later) :
    check_319b0441d5e1_38 later := reached_later h le
example : ¬ check_319b0441d5e1_38 20180731 ∧ check_319b0441d5e1_38 20180801 := by
  unfold check_319b0441d5e1_38 reached
  decide

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第三十二条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e86d94a9dbed_32 := reached 20090601
theorem rule_e86d94a9dbed_32 (d : Nat) (h : check_e86d94a9dbed_32 d) (later : Nat) (le : d ≤ later) :
    check_e86d94a9dbed_32 later := reached_later h le
example : ¬ check_e86d94a9dbed_32 20090531 ∧ check_e86d94a9dbed_32 20090601 := by
  unfold check_e86d94a9dbed_32 reached
  decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第五十五条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41e768e84e07_55 := reached 20110801
theorem rule_41e768e84e07_55 (d : Nat) (h : check_41e768e84e07_55 d) (later : Nat) (le : d ≤ later) :
    check_41e768e84e07_55 later := reached_later h le
example : ¬ check_41e768e84e07_55 20110731 ∧ check_41e768e84e07_55 20110801 := by
  unfold check_41e768e84e07_55 reached
  decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第三十七条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f08b8d734dc0_37 := reached 20150601
theorem rule_f08b8d734dc0_37 (d : Nat) (h : check_f08b8d734dc0_37 d) (later : Nat) (le : d ≤ later) :
    check_f08b8d734dc0_37 later := reached_later h le
example : ¬ check_f08b8d734dc0_37 20150531 ∧ check_f08b8d734dc0_37 20150601 := by
  unfold check_f08b8d734dc0_37 reached
  decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第五十二条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b34aa2023799_52 := reached 20120201
theorem rule_b34aa2023799_52 (d : Nat) (h : check_b34aa2023799_52 d) (later : Nat) (le : d ≤ later) :
    check_b34aa2023799_52 later := reached_later h le
example : ¬ check_b34aa2023799_52 20120131 ∧ check_b34aa2023799_52 20120201 := by
  unfold check_b34aa2023799_52 reached
  decide

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第三十八条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f86a9b1f830_38 := reached 20150601
theorem rule_5f86a9b1f830_38 (d : Nat) (h : check_5f86a9b1f830_38 d) (later : Nat) (le : d ≤ later) :
    check_5f86a9b1f830_38 later := reached_later h le
example : ¬ check_5f86a9b1f830_38 20150531 ∧ check_5f86a9b1f830_38 20150601 := by
  unfold check_5f86a9b1f830_38 reached
  decide

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第五十三条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7255433f243b_53 := reached 20120601
theorem rule_7255433f243b_53 (d : Nat) (h : check_7255433f243b_53 d) (later : Nat) (le : d ≤ later) :
    check_7255433f243b_53 later := reached_later h le
example : ¬ check_7255433f243b_53 20120531 ∧ check_7255433f243b_53 20120601 := by
  unfold check_7255433f243b_53 reached
  decide

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第五十一条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61745e5b11f8_51 := reached 20100901
theorem rule_61745e5b11f8_51 (d : Nat) (h : check_61745e5b11f8_51 d) (later : Nat) (le : d ≤ later) :
    check_61745e5b11f8_51 later := reached_later h le
example : ¬ check_61745e5b11f8_51 20100831 ∧ check_61745e5b11f8_51 20100901 := by
  unfold check_61745e5b11f8_51 reached
  decide

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三十九条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1de8a7f27c28_39 := reached 20160101
theorem rule_1de8a7f27c28_39 (d : Nat) (h : check_1de8a7f27c28_39 d) (later : Nat) (le : d ≤ later) :
    check_1de8a7f27c28_39 later := reached_later h le
example : ¬ check_1de8a7f27c28_39 20151231 ∧ check_1de8a7f27c28_39 20160101 := by
  unfold check_1de8a7f27c28_39 reached
  decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第七十二条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_172e9ad8f38b_72 := reached 20201001
theorem rule_172e9ad8f38b_72 (d : Nat) (h : check_172e9ad8f38b_72 d) (later : Nat) (le : d ≤ later) :
    check_172e9ad8f38b_72 later := reached_later h le
example : ¬ check_172e9ad8f38b_72 20200930 ∧ check_172e9ad8f38b_72 20201001 := by
  unfold check_172e9ad8f38b_72 reached
  decide

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第二十三条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40e4c52f193b_23 := reached 20100301
theorem rule_40e4c52f193b_23 (d : Nat) (h : check_40e4c52f193b_23 d) (later : Nat) (le : d ≤ later) :
    check_40e4c52f193b_23 later := reached_later h le
example : ¬ check_40e4c52f193b_23 20100228 ∧ check_40e4c52f193b_23 20100301 := by
  unfold check_40e4c52f193b_23 reached
  decide

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第二十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c2158b685c1_24 (published day : Nat) := reached published day
theorem rule_2c2158b685c1_24 (published d later : Nat) (h : check_2c2158b685c1_24 published d) (le : d ≤ later) :
    check_2c2158b685c1_24 published later := reached_later h le
example : ¬ check_2c2158b685c1_24 20240229 20240228 := by
  unfold check_2c2158b685c1_24 reached
  decide
example : check_2c2158b685c1_24 20240229 20240229 ∧ check_2c2158b685c1_24 20240229 20240301 := by
  unfold check_2c2158b685c1_24 reached
  decide

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第四十二条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d444733aee1_42 := reached 20161101
theorem rule_4d444733aee1_42 (d : Nat) (h : check_4d444733aee1_42 d) (later : Nat) (le : d ≤ later) :
    check_4d444733aee1_42 later := reached_later h le
example : ¬ check_4d444733aee1_42 20161031 ∧ check_4d444733aee1_42 20161101 := by
  unfold check_4d444733aee1_42 reached
  decide

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第二十二条（节选）　本条例自2004年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2017ff9a155f_22 := reached 20040201
theorem rule_2017ff9a155f_22 (d : Nat) (h : check_2017ff9a155f_22 d) (later : Nat) (le : d ≤ later) :
    check_2017ff9a155f_22 later := reached_later h le
example : ¬ check_2017ff9a155f_22 20040131 ∧ check_2017ff9a155f_22 20040201 := by
  unfold check_2017ff9a155f_22 reached
  decide

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第三十八条（节选）　本办法自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22888001b60e_38 := reached 20110801
theorem rule_22888001b60e_38 (d : Nat) (h : check_22888001b60e_38 d) (later : Nat) (le : d ≤ later) :
    check_22888001b60e_38 later := reached_later h le
example : ¬ check_22888001b60e_38 20110731 ∧ check_22888001b60e_38 20110801 := by
  unfold check_22888001b60e_38 reached
  decide

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_159c8e3f5e67_41 (published day : Nat) := reached published day
theorem rule_159c8e3f5e67_41 (published d later : Nat) (h : check_159c8e3f5e67_41 published d) (le : d ≤ later) :
    check_159c8e3f5e67_41 published later := reached_later h le
example : ¬ check_159c8e3f5e67_41 20240229 20240228 := by
  unfold check_159c8e3f5e67_41 reached
  decide
example : check_159c8e3f5e67_41 20240229 20240229 ∧ check_159c8e3f5e67_41 20240229 20240301 := by
  unfold check_159c8e3f5e67_41 reached
  decide

end LocalLaw.Supplement
