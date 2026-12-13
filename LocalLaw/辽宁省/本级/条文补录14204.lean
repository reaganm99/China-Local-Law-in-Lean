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

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第三十七条（节选）　本条例自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0021bdbda01c_37 := reached 20100701
theorem rule_0021bdbda01c_37 (d : Nat) (h : check_0021bdbda01c_37 d) (later : Nat) (le : d ≤ later) :
    check_0021bdbda01c_37 later := reached_later h le
example : ¬ check_0021bdbda01c_37 20100630 ∧ check_0021bdbda01c_37 20100701 := by
  unfold check_0021bdbda01c_37 reached
  decide

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第三十八条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c68baed0e66b_38 := reached 20140301
theorem rule_c68baed0e66b_38 (d : Nat) (h : check_c68baed0e66b_38 d) (later : Nat) (le : d ≤ later) :
    check_c68baed0e66b_38 later := reached_later h le
example : ¬ check_c68baed0e66b_38 20140228 ∧ check_c68baed0e66b_38 20140301 := by
  unfold check_c68baed0e66b_38 reached
  decide

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第三十九条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16a55e2d1ea0_39 := reached 20171201
theorem rule_16a55e2d1ea0_39 (d : Nat) (h : check_16a55e2d1ea0_39 d) (later : Nat) (le : d ≤ later) :
    check_16a55e2d1ea0_39 later := reached_later h le
example : ¬ check_16a55e2d1ea0_39 20171130 ∧ check_16a55e2d1ea0_39 20171201 := by
  unfold check_16a55e2d1ea0_39 reached
  decide

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第四十二条（节选）　本条例自2009年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97cce4475a5f_42 := reached 20090201
theorem rule_97cce4475a5f_42 (d : Nat) (h : check_97cce4475a5f_42 d) (later : Nat) (le : d ≤ later) :
    check_97cce4475a5f_42 later := reached_later h le
example : ¬ check_97cce4475a5f_42 20090131 ∧ check_97cce4475a5f_42 20090201 := by
  unfold check_97cce4475a5f_42 reached
  decide

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_645dd113abd4_33 (published day : Nat) := reached published day
theorem rule_645dd113abd4_33 (published d later : Nat) (h : check_645dd113abd4_33 published d) (le : d ≤ later) :
    check_645dd113abd4_33 published later := reached_later h le
example : ¬ check_645dd113abd4_33 20240229 20240228 := by
  unfold check_645dd113abd4_33 reached
  decide
example : check_645dd113abd4_33 20240229 20240229 ∧ check_645dd113abd4_33 20240229 20240301 := by
  unfold check_645dd113abd4_33 reached
  decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第四十八条（节选）　本条例自2025年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7dddee3249dd_48 := reached 20250201
theorem rule_7dddee3249dd_48 (d : Nat) (h : check_7dddee3249dd_48 d) (later : Nat) (le : d ≤ later) :
    check_7dddee3249dd_48 later := reached_later h le
example : ¬ check_7dddee3249dd_48 20250131 ∧ check_7dddee3249dd_48 20250201 := by
  unfold check_7dddee3249dd_48 reached
  decide

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第二十条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0b54798f6c9_20 := reached 20010301
theorem rule_a0b54798f6c9_20 (d : Nat) (h : check_a0b54798f6c9_20 d) (later : Nat) (le : d ≤ later) :
    check_a0b54798f6c9_20 later := reached_later h le
example : ¬ check_a0b54798f6c9_20 20010228 ∧ check_a0b54798f6c9_20 20010301 := by
  unfold check_a0b54798f6c9_20 reached
  decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第九十五条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98337048664b_95 := reached 20160301
theorem rule_98337048664b_95 (d : Nat) (h : check_98337048664b_95 d) (later : Nat) (le : d ≤ later) :
    check_98337048664b_95 later := reached_later h le
example : ¬ check_98337048664b_95 20160229 ∧ check_98337048664b_95 20160301 := by
  unfold check_98337048664b_95 reached
  decide

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第十六条（节选）　本规定自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0912efa70dc0_16 := reached 20101201
theorem rule_0912efa70dc0_16 (d : Nat) (h : check_0912efa70dc0_16 d) (later : Nat) (le : d ≤ later) :
    check_0912efa70dc0_16 later := reached_later h le
example : ¬ check_0912efa70dc0_16 20101130 ∧ check_0912efa70dc0_16 20101201 := by
  unfold check_0912efa70dc0_16 reached
  decide

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第五十四条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fce6857bffaa_54 (published day : Nat) := reached published day
theorem rule_fce6857bffaa_54 (published d later : Nat) (h : check_fce6857bffaa_54 published d) (le : d ≤ later) :
    check_fce6857bffaa_54 published later := reached_later h le
example : ¬ check_fce6857bffaa_54 20240229 20240228 := by
  unfold check_fce6857bffaa_54 reached
  decide
example : check_fce6857bffaa_54 20240229 20240229 ∧ check_fce6857bffaa_54 20240229 20240301 := by
  unfold check_fce6857bffaa_54 reached
  decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43e1d2b81e64_70 (published day : Nat) := reached published day
theorem rule_43e1d2b81e64_70 (published d later : Nat) (h : check_43e1d2b81e64_70 published d) (le : d ≤ later) :
    check_43e1d2b81e64_70 published later := reached_later h le
example : ¬ check_43e1d2b81e64_70 20240229 20240228 := by
  unfold check_43e1d2b81e64_70 reached
  decide
example : check_43e1d2b81e64_70 20240229 20240229 ∧ check_43e1d2b81e64_70 20240229 20240301 := by
  unfold check_43e1d2b81e64_70 reached
  decide

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74eb9f6ab263_24 (published day : Nat) := reached published day
theorem rule_74eb9f6ab263_24 (published d later : Nat) (h : check_74eb9f6ab263_24 published d) (le : d ≤ later) :
    check_74eb9f6ab263_24 published later := reached_later h le
example : ¬ check_74eb9f6ab263_24 20240229 20240228 := by
  unfold check_74eb9f6ab263_24 reached
  decide
example : check_74eb9f6ab263_24 20240229 20240229 ∧ check_74eb9f6ab263_24 20240229 20240301 := by
  unfold check_74eb9f6ab263_24 reached
  decide

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第四十条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67cfe99e8bb9_40 := reached 20191001
theorem rule_67cfe99e8bb9_40 (d : Nat) (h : check_67cfe99e8bb9_40 d) (later : Nat) (le : d ≤ later) :
    check_67cfe99e8bb9_40 later := reached_later h le
example : ¬ check_67cfe99e8bb9_40 20190930 ∧ check_67cfe99e8bb9_40 20191001 := by
  unfold check_67cfe99e8bb9_40 reached
  decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第五十四条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_872e9c994410_54 := reached 20160101
theorem rule_872e9c994410_54 (d : Nat) (h : check_872e9c994410_54 d) (later : Nat) (le : d ≤ later) :
    check_872e9c994410_54 later := reached_later h le
example : ¬ check_872e9c994410_54 20151231 ∧ check_872e9c994410_54 20160101 := by
  unfold check_872e9c994410_54 reached
  decide

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第三十九条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53e4e1419acc_39 := reached 20200201
theorem rule_53e4e1419acc_39 (d : Nat) (h : check_53e4e1419acc_39 d) (later : Nat) (le : d ≤ later) :
    check_53e4e1419acc_39 later := reached_later h le
example : ¬ check_53e4e1419acc_39 20200131 ∧ check_53e4e1419acc_39 20200201 := by
  unfold check_53e4e1419acc_39 reached
  decide

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第六十五条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40647c718fb4_65 := reached 20191001
theorem rule_40647c718fb4_65 (d : Nat) (h : check_40647c718fb4_65 d) (later : Nat) (le : d ≤ later) :
    check_40647c718fb4_65 later := reached_later h le
example : ¬ check_40647c718fb4_65 20190930 ∧ check_40647c718fb4_65 20191001 := by
  unfold check_40647c718fb4_65 reached
  decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第三十七条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2252afcbf85_37 := reached 20101001
theorem rule_b2252afcbf85_37 (d : Nat) (h : check_b2252afcbf85_37 d) (later : Nat) (le : d ≤ later) :
    check_b2252afcbf85_37 later := reached_later h le
example : ¬ check_b2252afcbf85_37 20100930 ∧ check_b2252afcbf85_37 20101001 := by
  unfold check_b2252afcbf85_37 reached
  decide

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第四十一条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a38d5e67beb_41 := reached 20081201
theorem rule_4a38d5e67beb_41 (d : Nat) (h : check_4a38d5e67beb_41 d) (later : Nat) (le : d ≤ later) :
    check_4a38d5e67beb_41 later := reached_later h le
example : ¬ check_4a38d5e67beb_41 20081130 ∧ check_4a38d5e67beb_41 20081201 := by
  unfold check_4a38d5e67beb_41 reached
  decide

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第四十四条（节选）　本条例自2013年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8524f5f043c9_44 := reached 20130201
theorem rule_8524f5f043c9_44 (d : Nat) (h : check_8524f5f043c9_44 d) (later : Nat) (le : d ≤ later) :
    check_8524f5f043c9_44 later := reached_later h le
example : ¬ check_8524f5f043c9_44 20130131 ∧ check_8524f5f043c9_44 20130201 := by
  unfold check_8524f5f043c9_44 reached
  decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第五十条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd7c93069473_50 := reached 20061001
theorem rule_fd7c93069473_50 (d : Nat) (h : check_fd7c93069473_50 d) (later : Nat) (le : d ≤ later) :
    check_fd7c93069473_50 later := reached_later h le
example : ¬ check_fd7c93069473_50 20060930 ∧ check_fd7c93069473_50 20061001 := by
  unfold check_fd7c93069473_50 reached
  decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_766e483c27e4_31 (published day : Nat) := reached published day
theorem rule_766e483c27e4_31 (published d later : Nat) (h : check_766e483c27e4_31 published d) (le : d ≤ later) :
    check_766e483c27e4_31 published later := reached_later h le
example : ¬ check_766e483c27e4_31 20240229 20240228 := by
  unfold check_766e483c27e4_31 reached
  decide
example : check_766e483c27e4_31 20240229 20240229 ∧ check_766e483c27e4_31 20240229 20240301 := by
  unfold check_766e483c27e4_31 reached
  decide

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第三十六条（节选）　本规定自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_484b83c44705_36 := reached 20150101
theorem rule_484b83c44705_36 (d : Nat) (h : check_484b83c44705_36 d) (later : Nat) (le : d ≤ later) :
    check_484b83c44705_36 later := reached_later h le
example : ¬ check_484b83c44705_36 20141231 ∧ check_484b83c44705_36 20150101 := by
  unfold check_484b83c44705_36 reached
  decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第三十九条（节选）　本条例自2000年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd716b4fb974_39 := reached 20000301
theorem rule_dd716b4fb974_39 (d : Nat) (h : check_dd716b4fb974_39 d) (later : Nat) (le : d ≤ later) :
    check_dd716b4fb974_39 later := reached_later h le
example : ¬ check_dd716b4fb974_39 20000229 ∧ check_dd716b4fb974_39 20000301 := by
  unfold check_dd716b4fb974_39 reached
  decide

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第三十五条（节选）　本条例自2007年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe950581c609_35 := reached 20070601
theorem rule_fe950581c609_35 (d : Nat) (h : check_fe950581c609_35 d) (later : Nat) (le : d ≤ later) :
    check_fe950581c609_35 later := reached_later h le
example : ¬ check_fe950581c609_35 20070531 ∧ check_fe950581c609_35 20070601 := by
  unfold check_fe950581c609_35 reached
  decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第四十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77494c24e603_41 (published day : Nat) := reached published day
theorem rule_77494c24e603_41 (published d later : Nat) (h : check_77494c24e603_41 published d) (le : d ≤ later) :
    check_77494c24e603_41 published later := reached_later h le
example : ¬ check_77494c24e603_41 20240229 20240228 := by
  unfold check_77494c24e603_41 reached
  decide
example : check_77494c24e603_41 20240229 20240229 ∧ check_77494c24e603_41 20240229 20240301 := by
  unfold check_77494c24e603_41 reached
  decide

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5695f3c00412_29 (published day : Nat) := reached published day
theorem rule_5695f3c00412_29 (published d later : Nat) (h : check_5695f3c00412_29 published d) (le : d ≤ later) :
    check_5695f3c00412_29 published later := reached_later h le
example : ¬ check_5695f3c00412_29 20240229 20240228 := by
  unfold check_5695f3c00412_29 reached
  decide
example : check_5695f3c00412_29 20240229 20240229 ∧ check_5695f3c00412_29 20240229 20240301 := by
  unfold check_5695f3c00412_29 reached
  decide

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第二十五条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_507fe8d4dca0_25 := reached 20021001
theorem rule_507fe8d4dca0_25 (d : Nat) (h : check_507fe8d4dca0_25 d) (later : Nat) (le : d ≤ later) :
    check_507fe8d4dca0_25 later := reached_later h le
example : ¬ check_507fe8d4dca0_25 20020930 ∧ check_507fe8d4dca0_25 20021001 := by
  unfold check_507fe8d4dca0_25 reached
  decide

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第二十五条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbac84cf4eac_25 := reached 20151001
theorem rule_cbac84cf4eac_25 (d : Nat) (h : check_cbac84cf4eac_25 d) (later : Nat) (le : d ≤ later) :
    check_cbac84cf4eac_25 later := reached_later h le
example : ¬ check_cbac84cf4eac_25 20150930 ∧ check_cbac84cf4eac_25 20151001 := by
  unfold check_cbac84cf4eac_25 reached
  decide

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第三十一条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21c4442da8a2_31 := reached 20210201
theorem rule_21c4442da8a2_31 (d : Nat) (h : check_21c4442da8a2_31 d) (later : Nat) (le : d ≤ later) :
    check_21c4442da8a2_31 later := reached_later h le
example : ¬ check_21c4442da8a2_31 20210131 ∧ check_21c4442da8a2_31 20210201 := by
  unfold check_21c4442da8a2_31 reached
  decide

/- 《辽宁省国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1
原文节选
第十二条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c526e742e3f_12 := reached 20160101
theorem rule_9c526e742e3f_12 (d : Nat) (h : check_9c526e742e3f_12 d) (later : Nat) (le : d ≤ later) :
    check_9c526e742e3f_12 later := reached_later h le
example : ¬ check_9c526e742e3f_12 20151231 ∧ check_9c526e742e3f_12 20160101 := by
  unfold check_9c526e742e3f_12 reached
  decide

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第三十三条（节选）　本条例自2003年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_696461d51eb4_33 := reached 20031001
theorem rule_696461d51eb4_33 (d : Nat) (h : check_696461d51eb4_33 d) (later : Nat) (le : d ≤ later) :
    check_696461d51eb4_33 later := reached_later h le
example : ¬ check_696461d51eb4_33 20030930 ∧ check_696461d51eb4_33 20031001 := by
  unfold check_696461d51eb4_33 reached
  decide

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第三十二条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30a7c90e68c7_32 := reached 19970101
theorem rule_30a7c90e68c7_32 (d : Nat) (h : check_30a7c90e68c7_32 d) (later : Nat) (le : d ≤ later) :
    check_30a7c90e68c7_32 later := reached_later h le
example : ¬ check_30a7c90e68c7_32 19961231 ∧ check_30a7c90e68c7_32 19970101 := by
  unfold check_30a7c90e68c7_32 reached
  decide

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第二十九条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf5fb2bd5728_29 := reached 20071201
theorem rule_cf5fb2bd5728_29 (d : Nat) (h : check_cf5fb2bd5728_29 d) (later : Nat) (le : d ≤ later) :
    check_cf5fb2bd5728_29 later := reached_later h le
example : ¬ check_cf5fb2bd5728_29 20071130 ∧ check_cf5fb2bd5728_29 20071201 := by
  unfold check_cf5fb2bd5728_29 reached
  decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第四十九条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0020b69fd860_49 := reached 20221101
theorem rule_0020b69fd860_49 (d : Nat) (h : check_0020b69fd860_49 d) (later : Nat) (le : d ≤ later) :
    check_0020b69fd860_49 later := reached_later h le
example : ¬ check_0020b69fd860_49 20221031 ∧ check_0020b69fd860_49 20221101 := by
  unfold check_0020b69fd860_49 reached
  decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第五十九条（节选）　本条例自2021年2月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94644be9d427_59 := reached 20210201
theorem rule_94644be9d427_59 (d : Nat) (h : check_94644be9d427_59 d) (later : Nat) (le : d ≤ later) :
    check_94644be9d427_59 later := reached_later h le
example : ¬ check_94644be9d427_59 20210131 ∧ check_94644be9d427_59 20210201 := by
  unfold check_94644be9d427_59 reached
  decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第四十八条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dc80aa549da_48 := reached 20120301
theorem rule_6dc80aa549da_48 (d : Nat) (h : check_6dc80aa549da_48 d) (later : Nat) (le : d ≤ later) :
    check_6dc80aa549da_48 later := reached_later h le
example : ¬ check_6dc80aa549da_48 20120229 ∧ check_6dc80aa549da_48 20120301 := by
  unfold check_6dc80aa549da_48 reached
  decide

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第三十五条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f03923fd2e64_35 := reached 20091101
theorem rule_f03923fd2e64_35 (d : Nat) (h : check_f03923fd2e64_35 d) (later : Nat) (le : d ≤ later) :
    check_f03923fd2e64_35 later := reached_later h le
example : ¬ check_f03923fd2e64_35 20091031 ∧ check_f03923fd2e64_35 20091101 := by
  unfold check_f03923fd2e64_35 reached
  decide

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第三十一条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d76753d5ac8_31 := reached 20141201
theorem rule_0d76753d5ac8_31 (d : Nat) (h : check_0d76753d5ac8_31 d) (later : Nat) (le : d ≤ later) :
    check_0d76753d5ac8_31 later := reached_later h le
example : ¬ check_0d76753d5ac8_31 20141130 ∧ check_0d76753d5ac8_31 20141201 := by
  unfold check_0d76753d5ac8_31 reached
  decide

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第六十七条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c35d5f74b45e_67 := reached 20170801
theorem rule_c35d5f74b45e_67 (d : Nat) (h : check_c35d5f74b45e_67 d) (later : Nat) (le : d ≤ later) :
    check_c35d5f74b45e_67 later := reached_later h le
example : ¬ check_c35d5f74b45e_67 20170731 ∧ check_c35d5f74b45e_67 20170801 := by
  unfold check_c35d5f74b45e_67 reached
  decide

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第三十条（节选）　本条例自2000年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3aadb7c6210c_30 := reached 20000901
theorem rule_3aadb7c6210c_30 (d : Nat) (h : check_3aadb7c6210c_30 d) (later : Nat) (le : d ≤ later) :
    check_3aadb7c6210c_30 later := reached_later h le
example : ¬ check_3aadb7c6210c_30 20000831 ∧ check_3aadb7c6210c_30 20000901 := by
  unfold check_3aadb7c6210c_30 reached
  decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三十八条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d780a4c143d3_38 := reached 20131101
theorem rule_d780a4c143d3_38 (d : Nat) (h : check_d780a4c143d3_38 d) (later : Nat) (le : d ≤ later) :
    check_d780a4c143d3_38 later := reached_later h le
example : ¬ check_d780a4c143d3_38 20131031 ∧ check_d780a4c143d3_38 20131101 := by
  unfold check_d780a4c143d3_38 reached
  decide

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第四十五条（节选）　本条例自2006年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_343cf70ce6f5_45 := reached 20060801
theorem rule_343cf70ce6f5_45 (d : Nat) (h : check_343cf70ce6f5_45 d) (later : Nat) (le : d ≤ later) :
    check_343cf70ce6f5_45 later := reached_later h le
example : ¬ check_343cf70ce6f5_45 20060731 ∧ check_343cf70ce6f5_45 20060801 := by
  unfold check_343cf70ce6f5_45 reached
  decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第六十四条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc112a34703f_64 := reached 20170301
theorem rule_bc112a34703f_64 (d : Nat) (h : check_bc112a34703f_64 d) (later : Nat) (le : d ≤ later) :
    check_bc112a34703f_64 later := reached_later h le
example : ¬ check_bc112a34703f_64 20170228 ∧ check_bc112a34703f_64 20170301 := by
  unfold check_bc112a34703f_64 reached
  decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第二十六条（节选）　本办法自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20e410d2e192_26 := reached 19990101
theorem rule_20e410d2e192_26 (d : Nat) (h : check_20e410d2e192_26 d) (later : Nat) (le : d ≤ later) :
    check_20e410d2e192_26 later := reached_later h le
example : ¬ check_20e410d2e192_26 19981231 ∧ check_20e410d2e192_26 19990101 := by
  unfold check_20e410d2e192_26 reached
  decide

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第二十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b8f86fdb8d7_26 (published day : Nat) := reached published day
theorem rule_2b8f86fdb8d7_26 (published d later : Nat) (h : check_2b8f86fdb8d7_26 published d) (le : d ≤ later) :
    check_2b8f86fdb8d7_26 published later := reached_later h le
example : ¬ check_2b8f86fdb8d7_26 20240229 20240228 := by
  unfold check_2b8f86fdb8d7_26 reached
  decide
example : check_2b8f86fdb8d7_26 20240229 20240229 ∧ check_2b8f86fdb8d7_26 20240229 20240301 := by
  unfold check_2b8f86fdb8d7_26 reached
  decide

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第二十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41c39ffe8a20_26 (published day : Nat) := reached published day
theorem rule_41c39ffe8a20_26 (published d later : Nat) (h : check_41c39ffe8a20_26 published d) (le : d ≤ later) :
    check_41c39ffe8a20_26 published later := reached_later h le
example : ¬ check_41c39ffe8a20_26 20240229 20240228 := by
  unfold check_41c39ffe8a20_26 reached
  decide
example : check_41c39ffe8a20_26 20240229 20240229 ∧ check_41c39ffe8a20_26 20240229 20240301 := by
  unfold check_41c39ffe8a20_26 reached
  decide

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第三十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb49ccef8641_35 (published day : Nat) := reached published day
theorem rule_fb49ccef8641_35 (published d later : Nat) (h : check_fb49ccef8641_35 published d) (le : d ≤ later) :
    check_fb49ccef8641_35 published later := reached_later h le
example : ¬ check_fb49ccef8641_35 20240229 20240228 := by
  unfold check_fb49ccef8641_35 reached
  decide
example : check_fb49ccef8641_35 20240229 20240229 ∧ check_fb49ccef8641_35 20240229 20240301 := by
  unfold check_fb49ccef8641_35 reached
  decide

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32defba479e6_33 (published day : Nat) := reached published day
theorem rule_32defba479e6_33 (published d later : Nat) (h : check_32defba479e6_33 published d) (le : d ≤ later) :
    check_32defba479e6_33 published later := reached_later h le
example : ¬ check_32defba479e6_33 20240229 20240228 := by
  unfold check_32defba479e6_33 reached
  decide
example : check_32defba479e6_33 20240229 20240229 ∧ check_32defba479e6_33 20240229 20240301 := by
  unfold check_32defba479e6_33 reached
  decide

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第二十五条（节选）　本办法自2005年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06a8b8388e5b_25 := reached 20050401
theorem rule_06a8b8388e5b_25 (d : Nat) (h : check_06a8b8388e5b_25 d) (later : Nat) (le : d ≤ later) :
    check_06a8b8388e5b_25 later := reached_later h le
example : ¬ check_06a8b8388e5b_25 20050331 ∧ check_06a8b8388e5b_25 20050401 := by
  unfold check_06a8b8388e5b_25 reached
  decide

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第三十六条（节选）　本办法自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ce4974ab7a9_36 := reached 20100301
theorem rule_7ce4974ab7a9_36 (d : Nat) (h : check_7ce4974ab7a9_36 d) (later : Nat) (le : d ≤ later) :
    check_7ce4974ab7a9_36 later := reached_later h le
example : ¬ check_7ce4974ab7a9_36 20100228 ∧ check_7ce4974ab7a9_36 20100301 := by
  unfold check_7ce4974ab7a9_36 reached
  decide

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第十五条（节选）　本规定自2005年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0473f72108c5_15 := reached 20050801
theorem rule_0473f72108c5_15 (d : Nat) (h : check_0473f72108c5_15 d) (later : Nat) (le : d ≤ later) :
    check_0473f72108c5_15 later := reached_later h le
example : ¬ check_0473f72108c5_15 20050731 ∧ check_0473f72108c5_15 20050801 := by
  unfold check_0473f72108c5_15 reached
  decide

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二十九条（节选）　本办法自2022年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95eea9813571_29 := reached 20220201
theorem rule_95eea9813571_29 (d : Nat) (h : check_95eea9813571_29 d) (later : Nat) (le : d ≤ later) :
    check_95eea9813571_29 later := reached_later h le
example : ¬ check_95eea9813571_29 20220131 ∧ check_95eea9813571_29 20220201 := by
  unfold check_95eea9813571_29 reached
  decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第五十五条（节选）　本办法自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13dc0411ae5a_55 := reached 20100301
theorem rule_13dc0411ae5a_55 (d : Nat) (h : check_13dc0411ae5a_55 d) (later : Nat) (le : d ≤ later) :
    check_13dc0411ae5a_55 later := reached_later h le
example : ¬ check_13dc0411ae5a_55 20100228 ∧ check_13dc0411ae5a_55 20100301 := by
  unfold check_13dc0411ae5a_55 reached
  decide

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db8fea1af39f_28 (published day : Nat) := reached published day
theorem rule_db8fea1af39f_28 (published d later : Nat) (h : check_db8fea1af39f_28 published d) (le : d ≤ later) :
    check_db8fea1af39f_28 published later := reached_later h le
example : ¬ check_db8fea1af39f_28 20240229 20240228 := by
  unfold check_db8fea1af39f_28 reached
  decide
example : check_db8fea1af39f_28 20240229 20240229 ∧ check_db8fea1af39f_28 20240229 20240301 := by
  unfold check_db8fea1af39f_28 reached
  decide

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第四十二条（节选）　本规定自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d70e081f13f4_42 := reached 20030101
theorem rule_d70e081f13f4_42 (d : Nat) (h : check_d70e081f13f4_42 d) (later : Nat) (le : d ≤ later) :
    check_d70e081f13f4_42 later := reached_later h le
example : ¬ check_d70e081f13f4_42 20021231 ∧ check_d70e081f13f4_42 20030101 := by
  unfold check_d70e081f13f4_42 reached
  decide

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第二十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81124c499603_28 (published day : Nat) := reached published day
theorem rule_81124c499603_28 (published d later : Nat) (h : check_81124c499603_28 published d) (le : d ≤ later) :
    check_81124c499603_28 published later := reached_later h le
example : ¬ check_81124c499603_28 20240229 20240228 := by
  unfold check_81124c499603_28 reached
  decide
example : check_81124c499603_28 20240229 20240229 ∧ check_81124c499603_28 20240229 20240301 := by
  unfold check_81124c499603_28 reached
  decide

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f943f699e04_29 (published day : Nat) := reached published day
theorem rule_1f943f699e04_29 (published d later : Nat) (h : check_1f943f699e04_29 published d) (le : d ≤ later) :
    check_1f943f699e04_29 published later := reached_later h le
example : ¬ check_1f943f699e04_29 20240229 20240228 := by
  unfold check_1f943f699e04_29 reached
  decide
example : check_1f943f699e04_29 20240229 20240229 ∧ check_1f943f699e04_29 20240229 20240301 := by
  unfold check_1f943f699e04_29 reached
  decide

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第二十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c28e43681fd5_22 (published day : Nat) := reached published day
theorem rule_c28e43681fd5_22 (published d later : Nat) (h : check_c28e43681fd5_22 published d) (le : d ≤ later) :
    check_c28e43681fd5_22 published later := reached_later h le
example : ¬ check_c28e43681fd5_22 20240229 20240228 := by
  unfold check_c28e43681fd5_22 reached
  decide
example : check_c28e43681fd5_22 20240229 20240229 ∧ check_c28e43681fd5_22 20240229 20240301 := by
  unfold check_c28e43681fd5_22 reached
  decide

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第三十六条（节选）　本办法自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2bc7a145b9b5_36 := reached 20120201
theorem rule_2bc7a145b9b5_36 (d : Nat) (h : check_2bc7a145b9b5_36 d) (later : Nat) (le : d ≤ later) :
    check_2bc7a145b9b5_36 later := reached_later h le
example : ¬ check_2bc7a145b9b5_36 20120131 ∧ check_2bc7a145b9b5_36 20120201 := by
  unfold check_2bc7a145b9b5_36 reached
  decide

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第三十四条（节选）　本办法自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d8ffbd0de34_34 := reached 20090101
theorem rule_4d8ffbd0de34_34 (d : Nat) (h : check_4d8ffbd0de34_34 d) (later : Nat) (le : d ≤ later) :
    check_4d8ffbd0de34_34 later := reached_later h le
example : ¬ check_4d8ffbd0de34_34 20081231 ∧ check_4d8ffbd0de34_34 20090101 := by
  unfold check_4d8ffbd0de34_34 reached
  decide

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第二十三条（节选）　本办法自2002年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65e28550e7d9_23 := reached 20020401
theorem rule_65e28550e7d9_23 (d : Nat) (h : check_65e28550e7d9_23 d) (later : Nat) (le : d ≤ later) :
    check_65e28550e7d9_23 later := reached_later h le
example : ¬ check_65e28550e7d9_23 20020331 ∧ check_65e28550e7d9_23 20020401 := by
  unfold check_65e28550e7d9_23 reached
  decide

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第四十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f3523a4c652_41 (published day : Nat) := reached published day
theorem rule_4f3523a4c652_41 (published d later : Nat) (h : check_4f3523a4c652_41 published d) (le : d ≤ later) :
    check_4f3523a4c652_41 published later := reached_later h le
example : ¬ check_4f3523a4c652_41 20240229 20240228 := by
  unfold check_4f3523a4c652_41 reached
  decide
example : check_4f3523a4c652_41 20240229 20240229 ∧ check_4f3523a4c652_41 20240229 20240301 := by
  unfold check_4f3523a4c652_41 reached
  decide

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第二十二条（节选）　本办法自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb6714bc0a13_22 := reached 20010101
theorem rule_cb6714bc0a13_22 (d : Nat) (h : check_cb6714bc0a13_22 d) (later : Nat) (le : d ≤ later) :
    check_cb6714bc0a13_22 later := reached_later h le
example : ¬ check_cb6714bc0a13_22 20001231 ∧ check_cb6714bc0a13_22 20010101 := by
  unfold check_cb6714bc0a13_22 reached
  decide

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第五十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b7aaf407bf8_59 (published day : Nat) := reached published day
theorem rule_8b7aaf407bf8_59 (published d later : Nat) (h : check_8b7aaf407bf8_59 published d) (le : d ≤ later) :
    check_8b7aaf407bf8_59 published later := reached_later h le
example : ¬ check_8b7aaf407bf8_59 20240229 20240228 := by
  unfold check_8b7aaf407bf8_59 reached
  decide
example : check_8b7aaf407bf8_59 20240229 20240229 ∧ check_8b7aaf407bf8_59 20240229 20240301 := by
  unfold check_8b7aaf407bf8_59 reached
  decide

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第五十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6624395082bc_56 (published day : Nat) := reached published day
theorem rule_6624395082bc_56 (published d later : Nat) (h : check_6624395082bc_56 published d) (le : d ≤ later) :
    check_6624395082bc_56 published later := reached_later h le
example : ¬ check_6624395082bc_56 20240229 20240228 := by
  unfold check_6624395082bc_56 reached
  decide
example : check_6624395082bc_56 20240229 20240229 ∧ check_6624395082bc_56 20240229 20240301 := by
  unfold check_6624395082bc_56 reached
  decide

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第二十一条（节选）　本办法自2001年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a986b50da23_21 := reached 20011101
theorem rule_1a986b50da23_21 (d : Nat) (h : check_1a986b50da23_21 d) (later : Nat) (le : d ≤ later) :
    check_1a986b50da23_21 later := reached_later h le
example : ¬ check_1a986b50da23_21 20011031 ∧ check_1a986b50da23_21 20011101 := by
  unfold check_1a986b50da23_21 reached
  decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第六十四条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88b55be550a7_64 := reached 20170301
theorem rule_88b55be550a7_64 (d : Nat) (h : check_88b55be550a7_64 d) (later : Nat) (le : d ≤ later) :
    check_88b55be550a7_64 later := reached_later h le
example : ¬ check_88b55be550a7_64 20170228 ∧ check_88b55be550a7_64 20170301 := by
  unfold check_88b55be550a7_64 reached
  decide

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第三十九条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_baf4a6cf44c1_39 := reached 20121201
theorem rule_baf4a6cf44c1_39 (d : Nat) (h : check_baf4a6cf44c1_39 d) (later : Nat) (le : d ≤ later) :
    check_baf4a6cf44c1_39 later := reached_later h le
example : ¬ check_baf4a6cf44c1_39 20121130 ∧ check_baf4a6cf44c1_39 20121201 := by
  unfold check_baf4a6cf44c1_39 reached
  decide

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第三十七条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08781e342b86_37 := reached 20110801
theorem rule_08781e342b86_37 (d : Nat) (h : check_08781e342b86_37 d) (later : Nat) (le : d ≤ later) :
    check_08781e342b86_37 later := reached_later h le
example : ¬ check_08781e342b86_37 20110731 ∧ check_08781e342b86_37 20110801 := by
  unfold check_08781e342b86_37 reached
  decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af4bfef039e4_42 (published day : Nat) := reached published day
theorem rule_af4bfef039e4_42 (published d later : Nat) (h : check_af4bfef039e4_42 published d) (le : d ≤ later) :
    check_af4bfef039e4_42 published later := reached_later h le
example : ¬ check_af4bfef039e4_42 20240229 20240228 := by
  unfold check_af4bfef039e4_42 reached
  decide
example : check_af4bfef039e4_42 20240229 20240229 ∧ check_af4bfef039e4_42 20240229 20240301 := by
  unfold check_af4bfef039e4_42 reached
  decide

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b8b0c46fd08_44 (published day : Nat) := reached published day
theorem rule_9b8b0c46fd08_44 (published d later : Nat) (h : check_9b8b0c46fd08_44 published d) (le : d ≤ later) :
    check_9b8b0c46fd08_44 published later := reached_later h le
example : ¬ check_9b8b0c46fd08_44 20240229 20240228 := by
  unfold check_9b8b0c46fd08_44 reached
  decide
example : check_9b8b0c46fd08_44 20240229 20240229 ∧ check_9b8b0c46fd08_44 20240229 20240301 := by
  unfold check_9b8b0c46fd08_44 reached
  decide

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第三十八条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_520b224087ac_38 := reached 20190101
theorem rule_520b224087ac_38 (d : Nat) (h : check_520b224087ac_38 d) (later : Nat) (le : d ≤ later) :
    check_520b224087ac_38 later := reached_later h le
example : ¬ check_520b224087ac_38 20181231 ∧ check_520b224087ac_38 20190101 := by
  unfold check_520b224087ac_38 reached
  decide

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十九条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64cbf5323ab4_39 := reached 20180201
theorem rule_64cbf5323ab4_39 (d : Nat) (h : check_64cbf5323ab4_39 d) (later : Nat) (le : d ≤ later) :
    check_64cbf5323ab4_39 later := reached_later h le
example : ¬ check_64cbf5323ab4_39 20180131 ∧ check_64cbf5323ab4_39 20180201 := by
  unfold check_64cbf5323ab4_39 reached
  decide

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第二十七条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7edd109c8392_27 := reached 19990101
theorem rule_7edd109c8392_27 (d : Nat) (h : check_7edd109c8392_27 d) (later : Nat) (le : d ≤ later) :
    check_7edd109c8392_27 later := reached_later h le
example : ¬ check_7edd109c8392_27 19981231 ∧ check_7edd109c8392_27 19990101 := by
  unfold check_7edd109c8392_27 reached
  decide

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第二十八条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c78eff26d9c_28 := reached 20041001
theorem rule_9c78eff26d9c_28 (d : Nat) (h : check_9c78eff26d9c_28 d) (later : Nat) (le : d ≤ later) :
    check_9c78eff26d9c_28 later := reached_later h le
example : ¬ check_9c78eff26d9c_28 20040930 ∧ check_9c78eff26d9c_28 20041001 := by
  unfold check_9c78eff26d9c_28 reached
  decide

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第二十八条（节选）　本条例自1997年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_808fd3eea8c1_28 := reached 19971201
theorem rule_808fd3eea8c1_28 (d : Nat) (h : check_808fd3eea8c1_28 d) (later : Nat) (le : d ≤ later) :
    check_808fd3eea8c1_28 later := reached_later h le
example : ¬ check_808fd3eea8c1_28 19971130 ∧ check_808fd3eea8c1_28 19971201 := by
  unfold check_808fd3eea8c1_28 reached
  decide

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第五十五条（节选）　本条例自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_590508e1bd80_55 := reached 20150801
theorem rule_590508e1bd80_55 (d : Nat) (h : check_590508e1bd80_55 d) (later : Nat) (le : d ≤ later) :
    check_590508e1bd80_55 later := reached_later h le
example : ¬ check_590508e1bd80_55 20150731 ∧ check_590508e1bd80_55 20150801 := by
  unfold check_590508e1bd80_55 reached
  decide

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第三十二条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d77b392756f_32 := reached 20131201
theorem rule_0d77b392756f_32 (d : Nat) (h : check_0d77b392756f_32 d) (later : Nat) (le : d ≤ later) :
    check_0d77b392756f_32 later := reached_later h le
example : ¬ check_0d77b392756f_32 20131130 ∧ check_0d77b392756f_32 20131201 := by
  unfold check_0d77b392756f_32 reached
  decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第四十三条（节选）　本办法自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_444f7ceef8f3_43 := reached 20010101
theorem rule_444f7ceef8f3_43 (d : Nat) (h : check_444f7ceef8f3_43 d) (later : Nat) (le : d ≤ later) :
    check_444f7ceef8f3_43 later := reached_later h le
example : ¬ check_444f7ceef8f3_43 20001231 ∧ check_444f7ceef8f3_43 20010101 := by
  unfold check_444f7ceef8f3_43 reached
  decide

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第三十条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad0f5e45c51b_30 := reached 20041001
theorem rule_ad0f5e45c51b_30 (d : Nat) (h : check_ad0f5e45c51b_30 d) (later : Nat) (le : d ≤ later) :
    check_ad0f5e45c51b_30 later := reached_later h le
example : ¬ check_ad0f5e45c51b_30 20040930 ∧ check_ad0f5e45c51b_30 20041001 := by
  unfold check_ad0f5e45c51b_30 reached
  decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4c371b8f299_49 (published day : Nat) := reached published day
theorem rule_e4c371b8f299_49 (published d later : Nat) (h : check_e4c371b8f299_49 published d) (le : d ≤ later) :
    check_e4c371b8f299_49 published later := reached_later h le
example : ¬ check_e4c371b8f299_49 20240229 20240228 := by
  unfold check_e4c371b8f299_49 reached
  decide
example : check_e4c371b8f299_49 20240229 20240229 ∧ check_e4c371b8f299_49 20240229 20240301 := by
  unfold check_e4c371b8f299_49 reached
  decide

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第三十四条（节选）　本条例自2007年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91b213a26f54_34 := reached 20070201
theorem rule_91b213a26f54_34 (d : Nat) (h : check_91b213a26f54_34 d) (later : Nat) (le : d ≤ later) :
    check_91b213a26f54_34 later := reached_later h le
example : ¬ check_91b213a26f54_34 20070131 ∧ check_91b213a26f54_34 20070201 := by
  unfold check_91b213a26f54_34 reached
  decide

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第二十七条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24cfc3f36006_27 := reached 20060101
theorem rule_24cfc3f36006_27 (d : Nat) (h : check_24cfc3f36006_27 d) (later : Nat) (le : d ≤ later) :
    check_24cfc3f36006_27 later := reached_later h le
example : ¬ check_24cfc3f36006_27 20051231 ∧ check_24cfc3f36006_27 20060101 := by
  unfold check_24cfc3f36006_27 reached
  decide

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第四十六条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7223c0aa50d_46 := reached 20141201
theorem rule_f7223c0aa50d_46 (d : Nat) (h : check_f7223c0aa50d_46 d) (later : Nat) (le : d ≤ later) :
    check_f7223c0aa50d_46 later := reached_later h le
example : ¬ check_f7223c0aa50d_46 20141130 ∧ check_f7223c0aa50d_46 20141201 := by
  unfold check_f7223c0aa50d_46 reached
  decide

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第三十一条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5448d1d67fce_31 := reached 20111001
theorem rule_5448d1d67fce_31 (d : Nat) (h : check_5448d1d67fce_31 d) (later : Nat) (le : d ≤ later) :
    check_5448d1d67fce_31 later := reached_later h le
example : ¬ check_5448d1d67fce_31 20110930 ∧ check_5448d1d67fce_31 20111001 := by
  unfold check_5448d1d67fce_31 reached
  decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第五十二条（节选）　本条例自2019年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_759fe2726129_52 := reached 20190201
theorem rule_759fe2726129_52 (d : Nat) (h : check_759fe2726129_52 d) (later : Nat) (le : d ≤ later) :
    check_759fe2726129_52 later := reached_later h le
example : ¬ check_759fe2726129_52 20190131 ∧ check_759fe2726129_52 20190201 := by
  unfold check_759fe2726129_52 reached
  decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第四十一条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d78b7c20544_41 := reached 20170301
theorem rule_0d78b7c20544_41 (d : Nat) (h : check_0d78b7c20544_41 d) (later : Nat) (le : d ≤ later) :
    check_0d78b7c20544_41 later := reached_later h le
example : ¬ check_0d78b7c20544_41 20170228 ∧ check_0d78b7c20544_41 20170301 := by
  unfold check_0d78b7c20544_41 reached
  decide

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第三十五条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5723ff26baf8_35 := reached 20200701
theorem rule_5723ff26baf8_35 (d : Nat) (h : check_5723ff26baf8_35 d) (later : Nat) (le : d ≤ later) :
    check_5723ff26baf8_35 later := reached_later h le
example : ¬ check_5723ff26baf8_35 20200630 ∧ check_5723ff26baf8_35 20200701 := by
  unfold check_5723ff26baf8_35 reached
  decide

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3c01b660b25_22 (published day : Nat) := reached published day
theorem rule_b3c01b660b25_22 (published d later : Nat) (h : check_b3c01b660b25_22 published d) (le : d ≤ later) :
    check_b3c01b660b25_22 published later := reached_later h le
example : ¬ check_b3c01b660b25_22 20240229 20240228 := by
  unfold check_b3c01b660b25_22 reached
  decide
example : check_b3c01b660b25_22 20240229 20240229 ∧ check_b3c01b660b25_22 20240229 20240301 := by
  unfold check_b3c01b660b25_22 reached
  decide

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第四十条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa85c2912a87_40 := reached 20201201
theorem rule_fa85c2912a87_40 (d : Nat) (h : check_fa85c2912a87_40 d) (later : Nat) (le : d ≤ later) :
    check_fa85c2912a87_40 later := reached_later h le
example : ¬ check_fa85c2912a87_40 20201130 ∧ check_fa85c2912a87_40 20201201 := by
  unfold check_fa85c2912a87_40 reached
  decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第三十五条（节选）　本条例自2026年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b40b9fb44f8_35 := reached 20261001
theorem rule_5b40b9fb44f8_35 (d : Nat) (h : check_5b40b9fb44f8_35 d) (later : Nat) (le : d ≤ later) :
    check_5b40b9fb44f8_35 later := reached_later h le
example : ¬ check_5b40b9fb44f8_35 20260930 ∧ check_5b40b9fb44f8_35 20261001 := by
  unfold check_5b40b9fb44f8_35 reached
  decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十九条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a9adcfda7c8_59 := reached 20160601
theorem rule_7a9adcfda7c8_59 (d : Nat) (h : check_7a9adcfda7c8_59 d) (later : Nat) (le : d ≤ later) :
    check_7a9adcfda7c8_59 later := reached_later h le
example : ¬ check_7a9adcfda7c8_59 20160531 ∧ check_7a9adcfda7c8_59 20160601 := by
  unfold check_7a9adcfda7c8_59 reached
  decide

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a171c15d6162_24 (published day : Nat) := reached published day
theorem rule_a171c15d6162_24 (published d later : Nat) (h : check_a171c15d6162_24 published d) (le : d ≤ later) :
    check_a171c15d6162_24 published later := reached_later h le
example : ¬ check_a171c15d6162_24 20240229 20240228 := by
  unfold check_a171c15d6162_24 reached
  decide
example : check_a171c15d6162_24 20240229 20240229 ∧ check_a171c15d6162_24 20240229 20240301 := by
  unfold check_a171c15d6162_24 reached
  decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第二十八条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fad915e71b0_28 := reached 20121201
theorem rule_1fad915e71b0_28 (d : Nat) (h : check_1fad915e71b0_28 d) (later : Nat) (le : d ≤ later) :
    check_1fad915e71b0_28 later := reached_later h le
example : ¬ check_1fad915e71b0_28 20121130 ∧ check_1fad915e71b0_28 20121201 := by
  unfold check_1fad915e71b0_28 reached
  decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第四十条（节选）　本条例自2012年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80cae21d12f7_40 := reached 20120201
theorem rule_80cae21d12f7_40 (d : Nat) (h : check_80cae21d12f7_40 d) (later : Nat) (le : d ≤ later) :
    check_80cae21d12f7_40 later := reached_later h le
example : ¬ check_80cae21d12f7_40 20120131 ∧ check_80cae21d12f7_40 20120201 := by
  unfold check_80cae21d12f7_40 reached
  decide

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第二十九条（节选）　本条例自1999年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e67428e3329d_29 := reached 19990901
theorem rule_e67428e3329d_29 (d : Nat) (h : check_e67428e3329d_29 d) (later : Nat) (le : d ≤ later) :
    check_e67428e3329d_29 later := reached_later h le
example : ¬ check_e67428e3329d_29 19990831 ∧ check_e67428e3329d_29 19990901 := by
  unfold check_e67428e3329d_29 reached
  decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第八十八条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c717c743a0b1_88 := reached 20180201
theorem rule_c717c743a0b1_88 (d : Nat) (h : check_c717c743a0b1_88 d) (later : Nat) (le : d ≤ later) :
    check_c717c743a0b1_88 later := reached_later h le
example : ¬ check_c717c743a0b1_88 20180131 ∧ check_c717c743a0b1_88 20180201 := by
  unfold check_c717c743a0b1_88 reached
  decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第五十二条（节选）　本条例自2002年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7c453eee350_52 := reached 20020201
theorem rule_d7c453eee350_52 (d : Nat) (h : check_d7c453eee350_52 d) (later : Nat) (le : d ≤ later) :
    check_d7c453eee350_52 later := reached_later h le
example : ¬ check_d7c453eee350_52 20020131 ∧ check_d7c453eee350_52 20020201 := by
  unfold check_d7c453eee350_52 reached
  decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第四十一条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28c7987d7db7_41 := reached 20170201
theorem rule_28c7987d7db7_41 (d : Nat) (h : check_28c7987d7db7_41 d) (later : Nat) (le : d ≤ later) :
    check_28c7987d7db7_41 later := reached_later h le
example : ¬ check_28c7987d7db7_41 20170131 ∧ check_28c7987d7db7_41 20170201 := by
  unfold check_28c7987d7db7_41 reached
  decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第四十五条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95a90ad40c50_45 := reached 20140301
theorem rule_95a90ad40c50_45 (d : Nat) (h : check_95a90ad40c50_45 d) (later : Nat) (le : d ≤ later) :
    check_95a90ad40c50_45 later := reached_later h le
example : ¬ check_95a90ad40c50_45 20140228 ∧ check_95a90ad40c50_45 20140301 := by
  unfold check_95a90ad40c50_45 reached
  decide

end LocalLaw.Supplement
