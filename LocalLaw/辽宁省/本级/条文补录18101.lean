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

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第二十八条（节选）　本条例自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9a340d2d2fb_28 (adopted day : Nat) := reached adopted day
theorem rule_e9a340d2d2fb_28 (adopted d later : Nat) (h : check_e9a340d2d2fb_28 adopted d) (le : d ≤ later) :
    check_e9a340d2d2fb_28 adopted later := reached_later h le
example : ¬ check_e9a340d2d2fb_28 20240229 20240228 := by
  unfold check_e9a340d2d2fb_28 reached
  decide
example : check_e9a340d2d2fb_28 20240229 20240229 ∧ check_e9a340d2d2fb_28 20240229 20240301 := by
  unfold check_e9a340d2d2fb_28 reached
  decide

/- 《辽宁省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6
原文节选
第十二条（节选）　本守则自2013年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bcef060551eb_12 := reached 20130601
theorem rule_bcef060551eb_12 (d : Nat) (h : check_bcef060551eb_12 d) (later : Nat) (le : d ≤ later) :
    check_bcef060551eb_12 later := reached_later h le
example : ¬ check_bcef060551eb_12 20130531 ∧ check_bcef060551eb_12 20130601 := by
  unfold check_bcef060551eb_12 reached
  decide

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第三十七条（节选）　本条例自发布之日起实施。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fab2807a45f4_37 (released day : Nat) := reached released day
theorem rule_fab2807a45f4_37 (released d later : Nat) (h : check_fab2807a45f4_37 released d) (le : d ≤ later) :
    check_fab2807a45f4_37 released later := reached_later h le
example : ¬ check_fab2807a45f4_37 20240229 20240228 := by
  unfold check_fab2807a45f4_37 reached
  decide
example : check_fab2807a45f4_37 20240229 20240229 ∧ check_fab2807a45f4_37 20240229 20240301 := by
  unfold check_fab2807a45f4_37 reached
  decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第二十六条（节选）　本条例自2005年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_936531c486b1_26 := reached 20050801
theorem rule_936531c486b1_26 (d : Nat) (h : check_936531c486b1_26 d) (later : Nat) (le : d ≤ later) :
    check_936531c486b1_26 later := reached_later h le
example : ¬ check_936531c486b1_26 20050731 ∧ check_936531c486b1_26 20050801 := by
  unfold check_936531c486b1_26 reached
  decide

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十九条（节选）　本条例自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_444a3ba97230_19 (promulgated day : Nat) := reached promulgated day
theorem rule_444a3ba97230_19 (promulgated d later : Nat) (h : check_444a3ba97230_19 promulgated d) (le : d ≤ later) :
    check_444a3ba97230_19 promulgated later := reached_later h le
example : ¬ check_444a3ba97230_19 20240229 20240228 := by
  unfold check_444a3ba97230_19 reached
  decide
example : check_444a3ba97230_19 20240229 20240229 ∧ check_444a3ba97230_19 20240229 20240301 := by
  unfold check_444a3ba97230_19 reached
  decide

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第二十四条（节选）　本规定自2009年6月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41c4ef9adeeb_24 := reached 20090601
theorem rule_41c4ef9adeeb_24 (d : Nat) (h : check_41c4ef9adeeb_24 d) (later : Nat) (le : d ≤ later) :
    check_41c4ef9adeeb_24 later := reached_later h le
example : ¬ check_41c4ef9adeeb_24 20090531 ∧ check_41c4ef9adeeb_24 20090601 := by
  unfold check_41c4ef9adeeb_24 reached
  decide

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第三十五条（节选）　本规定自2010年2月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af323d6bc0c2_35 := reached 20100201
theorem rule_af323d6bc0c2_35 (d : Nat) (h : check_af323d6bc0c2_35 d) (later : Nat) (le : d ≤ later) :
    check_af323d6bc0c2_35 later := reached_later h le
example : ¬ check_af323d6bc0c2_35 20100131 ∧ check_af323d6bc0c2_35 20100201 := by
  unfold check_af323d6bc0c2_35 reached
  decide

/- 《辽宁省实施资源税法授权事项的方案》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50
原文节选
第十条（节选）　本办法自2020年9月1日起执行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2a3ffcb0c1a_10 := reached 20200901
theorem rule_b2a3ffcb0c1a_10 (d : Nat) (h : check_b2a3ffcb0c1a_10 d) (later : Nat) (le : d ≤ later) :
    check_b2a3ffcb0c1a_10 later := reached_later h le
example : ¬ check_b2a3ffcb0c1a_10 20200831 ∧ check_b2a3ffcb0c1a_10 20200901 := by
  unfold check_b2a3ffcb0c1a_10 reached
  decide

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第二十七条（节选）　本条例自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6749f98a0a72_27 (promulgated day : Nat) := reached promulgated day
theorem rule_6749f98a0a72_27 (promulgated d later : Nat) (h : check_6749f98a0a72_27 promulgated d) (le : d ≤ later) :
    check_6749f98a0a72_27 promulgated later := reached_later h le
example : ¬ check_6749f98a0a72_27 20240229 20240228 := by
  unfold check_6749f98a0a72_27 reached
  decide
example : check_6749f98a0a72_27 20240229 20240229 ∧ check_6749f98a0a72_27 20240229 20240301 := by
  unfold check_6749f98a0a72_27 reached
  decide

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第五十四条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b4d8eff6f11_54 (released day : Nat) := reached released day
theorem rule_4b4d8eff6f11_54 (released d later : Nat) (h : check_4b4d8eff6f11_54 released d) (le : d ≤ later) :
    check_4b4d8eff6f11_54 released later := reached_later h le
example : ¬ check_4b4d8eff6f11_54 20240229 20240228 := by
  unfold check_4b4d8eff6f11_54 reached
  decide
example : check_4b4d8eff6f11_54 20240229 20240229 ∧ check_4b4d8eff6f11_54 20240229 20240301 := by
  unfold check_4b4d8eff6f11_54 reached
  decide

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第五十条（节选）　本条例自1998年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d35f96b8c0c_50 := reached 19980101
theorem rule_4d35f96b8c0c_50 (d : Nat) (h : check_4d35f96b8c0c_50 d) (later : Nat) (le : d ≤ later) :
    check_4d35f96b8c0c_50 later := reached_later h le
example : ¬ check_4d35f96b8c0c_50 19971231 ∧ check_4d35f96b8c0c_50 19980101 := by
  unfold check_4d35f96b8c0c_50 reached
  decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第三十九条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f1a263e830b_39 (released day : Nat) := reached released day
theorem rule_8f1a263e830b_39 (released d later : Nat) (h : check_8f1a263e830b_39 released d) (le : d ≤ later) :
    check_8f1a263e830b_39 released later := reached_later h le
example : ¬ check_8f1a263e830b_39 20240229 20240228 := by
  unfold check_8f1a263e830b_39 reached
  decide
example : check_8f1a263e830b_39 20240229 20240229 ∧ check_8f1a263e830b_39 20240229 20240301 := by
  unfold check_8f1a263e830b_39 reached
  decide

end LocalLaw.Supplement
