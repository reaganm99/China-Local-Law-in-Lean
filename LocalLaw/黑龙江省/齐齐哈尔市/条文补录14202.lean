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

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第十八条（节选）　本条例自2005年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_926f2a0c6d85_18 := reached 20050201
theorem rule_926f2a0c6d85_18 (d : Nat) (h : check_926f2a0c6d85_18 d) (later : Nat) (le : d ≤ later) :
    check_926f2a0c6d85_18 later := reached_later h le
example : ¬ check_926f2a0c6d85_18 20050131 ∧ check_926f2a0c6d85_18 20050201 := by
  unfold check_926f2a0c6d85_18 reached
  decide

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第五十二条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10332f7df3b4_52 := reached 20180601
theorem rule_10332f7df3b4_52 (d : Nat) (h : check_10332f7df3b4_52 d) (later : Nat) (le : d ≤ later) :
    check_10332f7df3b4_52 later := reached_later h le
example : ¬ check_10332f7df3b4_52 20180531 ∧ check_10332f7df3b4_52 20180601 := by
  unfold check_10332f7df3b4_52 reached
  decide

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第三十七条（节选）　本规则自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d64eb3027bf_37 := reached 20230101
theorem rule_1d64eb3027bf_37 (d : Nat) (h : check_1d64eb3027bf_37 d) (later : Nat) (le : d ≤ later) :
    check_1d64eb3027bf_37 later := reached_later h le
example : ¬ check_1d64eb3027bf_37 20221231 ∧ check_1d64eb3027bf_37 20230101 := by
  unfold check_1d64eb3027bf_37 reached
  decide

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第三十四条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e06515dc428c_34 := reached 20111201
theorem rule_e06515dc428c_34 (d : Nat) (h : check_e06515dc428c_34 d) (later : Nat) (le : d ≤ later) :
    check_e06515dc428c_34 later := reached_later h le
example : ¬ check_e06515dc428c_34 20111130 ∧ check_e06515dc428c_34 20111201 := by
  unfold check_e06515dc428c_34 reached
  decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第五十三条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7677cf8e5ebb_53 := reached 20111201
theorem rule_7677cf8e5ebb_53 (d : Nat) (h : check_7677cf8e5ebb_53 d) (later : Nat) (le : d ≤ later) :
    check_7677cf8e5ebb_53 later := reached_later h le
example : ¬ check_7677cf8e5ebb_53 20111130 ∧ check_7677cf8e5ebb_53 20111201 := by
  unfold check_7677cf8e5ebb_53 reached
  decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第六十一条（节选）　本条例自2014年6月6日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50564963874a_61 := reached 20140606
theorem rule_50564963874a_61 (d : Nat) (h : check_50564963874a_61 d) (later : Nat) (le : d ≤ later) :
    check_50564963874a_61 later := reached_later h le
example : ¬ check_50564963874a_61 20140605 ∧ check_50564963874a_61 20140606 := by
  unfold check_50564963874a_61 reached
  decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第四十三条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1245f874bc44_43 := reached 20210201
theorem rule_1245f874bc44_43 (d : Nat) (h : check_1245f874bc44_43 d) (later : Nat) (le : d ≤ later) :
    check_1245f874bc44_43 later := reached_later h le
example : ¬ check_1245f874bc44_43 20210131 ∧ check_1245f874bc44_43 20210201 := by
  unfold check_1245f874bc44_43 reached
  decide

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第二十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f69590cdc44_24 (published day : Nat) := reached published day
theorem rule_8f69590cdc44_24 (published d later : Nat) (h : check_8f69590cdc44_24 published d) (le : d ≤ later) :
    check_8f69590cdc44_24 published later := reached_later h le
example : ¬ check_8f69590cdc44_24 20240229 20240228 := by
  unfold check_8f69590cdc44_24 reached
  decide
example : check_8f69590cdc44_24 20240229 20240229 ∧ check_8f69590cdc44_24 20240229 20240301 := by
  unfold check_8f69590cdc44_24 reached
  decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第四十二条（节选）　本条例自2004年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8236ae3b22d_42 := reached 20041201
theorem rule_a8236ae3b22d_42 (d : Nat) (h : check_a8236ae3b22d_42 d) (later : Nat) (le : d ≤ later) :
    check_a8236ae3b22d_42 later := reached_later h le
example : ¬ check_a8236ae3b22d_42 20041130 ∧ check_a8236ae3b22d_42 20041201 := by
  unfold check_a8236ae3b22d_42 reached
  decide

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第四十条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6677b34f8a8a_40 := reached 20221001
theorem rule_6677b34f8a8a_40 (d : Nat) (h : check_6677b34f8a8a_40 d) (later : Nat) (le : d ≤ later) :
    check_6677b34f8a8a_40 later := reached_later h le
example : ¬ check_6677b34f8a8a_40 20220930 ∧ check_6677b34f8a8a_40 20221001 := by
  unfold check_6677b34f8a8a_40 reached
  decide

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第二十五条（节选）　本条例自2004年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce9593fa4c29_25 := reached 20040601
theorem rule_ce9593fa4c29_25 (d : Nat) (h : check_ce9593fa4c29_25 d) (later : Nat) (le : d ≤ later) :
    check_ce9593fa4c29_25 later := reached_later h le
example : ¬ check_ce9593fa4c29_25 20040531 ∧ check_ce9593fa4c29_25 20040601 := by
  unfold check_ce9593fa4c29_25 reached
  decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第三十六条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a63113e4cea6_36 := reached 20060601
theorem rule_a63113e4cea6_36 (d : Nat) (h : check_a63113e4cea6_36 d) (later : Nat) (le : d ≤ later) :
    check_a63113e4cea6_36 later := reached_later h le
example : ¬ check_a63113e4cea6_36 20060531 ∧ check_a63113e4cea6_36 20060601 := by
  unfold check_a63113e4cea6_36 reached
  decide

end LocalLaw.Supplement
