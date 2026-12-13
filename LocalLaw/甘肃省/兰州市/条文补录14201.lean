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

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第三十五条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_452a65d7b3fd_35 := reached 20190301
theorem rule_452a65d7b3fd_35 (d : Nat) (h : check_452a65d7b3fd_35 d) (later : Nat) (le : d ≤ later) :
    check_452a65d7b3fd_35 later := reached_later h le
example : ¬ check_452a65d7b3fd_35 20190228 ∧ check_452a65d7b3fd_35 20190301 := by
  unfold check_452a65d7b3fd_35 reached
  decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第五十四条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_196f303b1151_54 := reached 20150501
theorem rule_196f303b1151_54 (d : Nat) (h : check_196f303b1151_54 d) (later : Nat) (le : d ≤ later) :
    check_196f303b1151_54 later := reached_later h le
example : ¬ check_196f303b1151_54 20150430 ∧ check_196f303b1151_54 20150501 := by
  unfold check_196f303b1151_54 reached
  decide

/- 《兰州市保护城市重点公共绿地的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
原文节选
第十一条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e67948b6bf9f_11 (published day : Nat) := reached published day
theorem rule_e67948b6bf9f_11 (published d later : Nat) (h : check_e67948b6bf9f_11 published d) (le : d ≤ later) :
    check_e67948b6bf9f_11 published later := reached_later h le
example : ¬ check_e67948b6bf9f_11 20240229 20240228 := by
  unfold check_e67948b6bf9f_11 reached
  decide
example : check_e67948b6bf9f_11 20240229 20240229 ∧ check_e67948b6bf9f_11 20240229 20240301 := by
  unfold check_e67948b6bf9f_11 reached
  decide

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第二十一条（节选）　本规定自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5bd880177c3_21 := reached 20031101
theorem rule_c5bd880177c3_21 (d : Nat) (h : check_c5bd880177c3_21 d) (later : Nat) (le : d ≤ later) :
    check_c5bd880177c3_21 later := reached_later h le
example : ¬ check_c5bd880177c3_21 20031031 ∧ check_c5bd880177c3_21 20031101 := by
  unfold check_c5bd880177c3_21 reached
  decide

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第二十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfee331216e8_20 (published day : Nat) := reached published day
theorem rule_dfee331216e8_20 (published d later : Nat) (h : check_dfee331216e8_20 published d) (le : d ≤ later) :
    check_dfee331216e8_20 published later := reached_later h le
example : ¬ check_dfee331216e8_20 20240229 20240228 := by
  unfold check_dfee331216e8_20 reached
  decide
example : check_dfee331216e8_20 20240229 20240229 ∧ check_dfee331216e8_20 20240229 20240301 := by
  unfold check_dfee331216e8_20 reached
  decide

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第二十九条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0910a5af7287_29 := reached 20140101
theorem rule_0910a5af7287_29 (d : Nat) (h : check_0910a5af7287_29 d) (later : Nat) (le : d ≤ later) :
    check_0910a5af7287_29 later := reached_later h le
example : ¬ check_0910a5af7287_29 20131231 ∧ check_0910a5af7287_29 20140101 := by
  unfold check_0910a5af7287_29 reached
  decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第五十三条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2baaa8d7e87_53 := reached 20170101
theorem rule_f2baaa8d7e87_53 (d : Nat) (h : check_f2baaa8d7e87_53 d) (later : Nat) (le : d ≤ later) :
    check_f2baaa8d7e87_53 later := reached_later h le
example : ¬ check_f2baaa8d7e87_53 20161231 ∧ check_f2baaa8d7e87_53 20170101 := by
  unfold check_f2baaa8d7e87_53 reached
  decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第四十七条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7b9dc5af577_47 := reached 20140901
theorem rule_c7b9dc5af577_47 (d : Nat) (h : check_c7b9dc5af577_47 d) (later : Nat) (le : d ≤ later) :
    check_c7b9dc5af577_47 later := reached_later h le
example : ¬ check_c7b9dc5af577_47 20140831 ∧ check_c7b9dc5af577_47 20140901 := by
  unfold check_c7b9dc5af577_47 reached
  decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e40e3e9871ba_68 (published day : Nat) := reached published day
theorem rule_e40e3e9871ba_68 (published d later : Nat) (h : check_e40e3e9871ba_68 published d) (le : d ≤ later) :
    check_e40e3e9871ba_68 published later := reached_later h le
example : ¬ check_e40e3e9871ba_68 20240229 20240228 := by
  unfold check_e40e3e9871ba_68 reached
  decide
example : check_e40e3e9871ba_68 20240229 20240229 ∧ check_e40e3e9871ba_68 20240229 20240301 := by
  unfold check_e40e3e9871ba_68 reached
  decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第八十条（节选）　本条例自2020年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63e4f5ba690c_80 := reached 20200401
theorem rule_63e4f5ba690c_80 (d : Nat) (h : check_63e4f5ba690c_80 d) (later : Nat) (le : d ≤ later) :
    check_63e4f5ba690c_80 later := reached_later h le
example : ¬ check_63e4f5ba690c_80 20200331 ∧ check_63e4f5ba690c_80 20200401 := by
  unfold check_63e4f5ba690c_80 reached
  decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第五十一条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22902c37acd9_51 := reached 20171101
theorem rule_22902c37acd9_51 (d : Nat) (h : check_22902c37acd9_51 d) (later : Nat) (le : d ≤ later) :
    check_22902c37acd9_51 later := reached_later h le
example : ¬ check_22902c37acd9_51 20171031 ∧ check_22902c37acd9_51 20171101 := by
  unfold check_22902c37acd9_51 reached
  decide

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第二十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea376b4fdee0_27 (published day : Nat) := reached published day
theorem rule_ea376b4fdee0_27 (published d later : Nat) (h : check_ea376b4fdee0_27 published d) (le : d ≤ later) :
    check_ea376b4fdee0_27 published later := reached_later h le
example : ¬ check_ea376b4fdee0_27 20240229 20240228 := by
  unfold check_ea376b4fdee0_27 reached
  decide
example : check_ea376b4fdee0_27 20240229 20240229 ∧ check_ea376b4fdee0_27 20240229 20240301 := by
  unfold check_ea376b4fdee0_27 reached
  decide

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第二十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56c3efcd5cb8_24 (published day : Nat) := reached published day
theorem rule_56c3efcd5cb8_24 (published d later : Nat) (h : check_56c3efcd5cb8_24 published d) (le : d ≤ later) :
    check_56c3efcd5cb8_24 published later := reached_later h le
example : ¬ check_56c3efcd5cb8_24 20240229 20240228 := by
  unfold check_56c3efcd5cb8_24 reached
  decide
example : check_56c3efcd5cb8_24 20240229 20240229 ∧ check_56c3efcd5cb8_24 20240229 20240301 := by
  unfold check_56c3efcd5cb8_24 reached
  decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第六十九条（节选）　本条例自2020年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50618bb65177_69 := reached 20200401
theorem rule_50618bb65177_69 (d : Nat) (h : check_50618bb65177_69 d) (later : Nat) (le : d ≤ later) :
    check_50618bb65177_69 later := reached_later h le
example : ¬ check_50618bb65177_69 20200331 ∧ check_50618bb65177_69 20200401 := by
  unfold check_50618bb65177_69 reached
  decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第六十四条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5f79c8eeb78_64 := reached 20240301
theorem rule_b5f79c8eeb78_64 (d : Nat) (h : check_b5f79c8eeb78_64 d) (later : Nat) (le : d ≤ later) :
    check_b5f79c8eeb78_64 later := reached_later h le
example : ¬ check_b5f79c8eeb78_64 20240229 ∧ check_b5f79c8eeb78_64 20240301 := by
  unfold check_b5f79c8eeb78_64 reached
  decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第五十八条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d08586e9de8_58 := reached 20240301
theorem rule_2d08586e9de8_58 (d : Nat) (h : check_2d08586e9de8_58 d) (later : Nat) (le : d ≤ later) :
    check_2d08586e9de8_58 later := reached_later h le
example : ¬ check_2d08586e9de8_58 20240229 ∧ check_2d08586e9de8_58 20240301 := by
  unfold check_2d08586e9de8_58 reached
  decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第四十三条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_903d833d992e_43 := reached 20100101
theorem rule_903d833d992e_43 (d : Nat) (h : check_903d833d992e_43 d) (later : Nat) (le : d ≤ later) :
    check_903d833d992e_43 later := reached_later h le
example : ¬ check_903d833d992e_43 20091231 ∧ check_903d833d992e_43 20100101 := by
  unfold check_903d833d992e_43 reached
  decide

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第三十四条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb1297de6897_34 := reached 20181001
theorem rule_cb1297de6897_34 (d : Nat) (h : check_cb1297de6897_34 d) (later : Nat) (le : d ≤ later) :
    check_cb1297de6897_34 later := reached_later h le
example : ¬ check_cb1297de6897_34 20180930 ∧ check_cb1297de6897_34 20181001 := by
  unfold check_cb1297de6897_34 reached
  decide

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第二十九条（节选）　本办法自1998年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bbf353f357e_29 := reached 19980901
theorem rule_1bbf353f357e_29 (d : Nat) (h : check_1bbf353f357e_29 d) (later : Nat) (le : d ≤ later) :
    check_1bbf353f357e_29 later := reached_later h le
example : ¬ check_1bbf353f357e_29 19980831 ∧ check_1bbf353f357e_29 19980901 := by
  unfold check_1bbf353f357e_29 reached
  decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第五十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e104a6dae02_50 (published day : Nat) := reached published day
theorem rule_5e104a6dae02_50 (published d later : Nat) (h : check_5e104a6dae02_50 published d) (le : d ≤ later) :
    check_5e104a6dae02_50 published later := reached_later h le
example : ¬ check_5e104a6dae02_50 20240229 20240228 := by
  unfold check_5e104a6dae02_50 reached
  decide
example : check_5e104a6dae02_50 20240229 20240229 ∧ check_5e104a6dae02_50 20240229 20240301 := by
  unfold check_5e104a6dae02_50 reached
  decide

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第五十条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8633607682b5_50 := reached 20150301
theorem rule_8633607682b5_50 (d : Nat) (h : check_8633607682b5_50 d) (later : Nat) (le : d ≤ later) :
    check_8633607682b5_50 later := reached_later h le
example : ¬ check_8633607682b5_50 20150228 ∧ check_8633607682b5_50 20150301 := by
  unfold check_8633607682b5_50 reached
  decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第八十四条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1688784fbd3c_84 := reached 20210301
theorem rule_1688784fbd3c_84 (d : Nat) (h : check_1688784fbd3c_84 d) (later : Nat) (le : d ≤ later) :
    check_1688784fbd3c_84 later := reached_later h le
example : ¬ check_1688784fbd3c_84 20210228 ∧ check_1688784fbd3c_84 20210301 := by
  unfold check_1688784fbd3c_84 reached
  decide

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第五十五条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e245bdd920b_55 := reached 20160101
theorem rule_7e245bdd920b_55 (d : Nat) (h : check_7e245bdd920b_55 d) (later : Nat) (le : d ≤ later) :
    check_7e245bdd920b_55 later := reached_later h le
example : ¬ check_7e245bdd920b_55 20151231 ∧ check_7e245bdd920b_55 20160101 := by
  unfold check_7e245bdd920b_55 reached
  decide

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第三十一条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f5ac9f18c67_31 := reached 20140101
theorem rule_4f5ac9f18c67_31 (d : Nat) (h : check_4f5ac9f18c67_31 d) (later : Nat) (le : d ≤ later) :
    check_4f5ac9f18c67_31 later := reached_later h le
example : ¬ check_4f5ac9f18c67_31 20131231 ∧ check_4f5ac9f18c67_31 20140101 := by
  unfold check_4f5ac9f18c67_31 reached
  decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第六十七条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2472ad7ec116_67 := reached 20220501
theorem rule_2472ad7ec116_67 (d : Nat) (h : check_2472ad7ec116_67 d) (later : Nat) (le : d ≤ later) :
    check_2472ad7ec116_67 later := reached_later h le
example : ¬ check_2472ad7ec116_67 20220430 ∧ check_2472ad7ec116_67 20220501 := by
  unfold check_2472ad7ec116_67 reached
  decide

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第二十八条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0d80e4bd7f5_28 := reached 20100101
theorem rule_b0d80e4bd7f5_28 (d : Nat) (h : check_b0d80e4bd7f5_28 d) (later : Nat) (le : d ≤ later) :
    check_b0d80e4bd7f5_28 later := reached_later h le
example : ¬ check_b0d80e4bd7f5_28 20091231 ∧ check_b0d80e4bd7f5_28 20100101 := by
  unfold check_b0d80e4bd7f5_28 reached
  decide

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第三十四条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_946244cafcce_34 := reached 20060101
theorem rule_946244cafcce_34 (d : Nat) (h : check_946244cafcce_34 d) (later : Nat) (le : d ≤ later) :
    check_946244cafcce_34 later := reached_later h le
example : ¬ check_946244cafcce_34 20051231 ∧ check_946244cafcce_34 20060101 := by
  unfold check_946244cafcce_34 reached
  decide

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第二十七条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f0b676b9184_27 := reached 20110301
theorem rule_0f0b676b9184_27 (d : Nat) (h : check_0f0b676b9184_27 d) (later : Nat) (le : d ≤ later) :
    check_0f0b676b9184_27 later := reached_later h le
example : ¬ check_0f0b676b9184_27 20110228 ∧ check_0f0b676b9184_27 20110301 := by
  unfold check_0f0b676b9184_27 reached
  decide

end LocalLaw.Supplement
