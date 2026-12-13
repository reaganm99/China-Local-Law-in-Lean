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

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第四十一条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71aceb39468a_41 := reached 20161101
theorem rule_71aceb39468a_41 (d : Nat) (h : check_71aceb39468a_41 d) (later : Nat) (le : d ≤ later) :
    check_71aceb39468a_41 later := reached_later h le
example : ¬ check_71aceb39468a_41 20161031 ∧ check_71aceb39468a_41 20161101 := by
  unfold check_71aceb39468a_41 reached
  decide

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第二十条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97bf0be8645e_20 := reached 20260101
theorem rule_97bf0be8645e_20 (d : Nat) (h : check_97bf0be8645e_20 d) (later : Nat) (le : d ≤ later) :
    check_97bf0be8645e_20 later := reached_later h le
example : ¬ check_97bf0be8645e_20 20251231 ∧ check_97bf0be8645e_20 20260101 := by
  unfold check_97bf0be8645e_20 reached
  decide

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第二十五条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57e0f1838940_25 := reached 20090101
theorem rule_57e0f1838940_25 (d : Nat) (h : check_57e0f1838940_25 d) (later : Nat) (le : d ≤ later) :
    check_57e0f1838940_25 later := reached_later h le
example : ¬ check_57e0f1838940_25 20081231 ∧ check_57e0f1838940_25 20090101 := by
  unfold check_57e0f1838940_25 reached
  decide

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第四十六条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eed0a35e25bf_46 := reached 20121201
theorem rule_eed0a35e25bf_46 (d : Nat) (h : check_eed0a35e25bf_46 d) (later : Nat) (le : d ≤ later) :
    check_eed0a35e25bf_46 later := reached_later h le
example : ¬ check_eed0a35e25bf_46 20121130 ∧ check_eed0a35e25bf_46 20121201 := by
  unfold check_eed0a35e25bf_46 reached
  decide

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6407868738d0_47 := reached 20210101
theorem rule_6407868738d0_47 (d : Nat) (h : check_6407868738d0_47 d) (later : Nat) (le : d ≤ later) :
    check_6407868738d0_47 later := reached_later h le
example : ¬ check_6407868738d0_47 20201231 ∧ check_6407868738d0_47 20210101 := by
  unfold check_6407868738d0_47 reached
  decide

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cdc854803cc_35 (published day : Nat) := reached published day
theorem rule_8cdc854803cc_35 (published d later : Nat) (h : check_8cdc854803cc_35 published d) (le : d ≤ later) :
    check_8cdc854803cc_35 published later := reached_later h le
example : ¬ check_8cdc854803cc_35 20240229 20240228 := by
  unfold check_8cdc854803cc_35 reached
  decide
example : check_8cdc854803cc_35 20240229 20240229 ∧ check_8cdc854803cc_35 20240229 20240301 := by
  unfold check_8cdc854803cc_35 reached
  decide

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十八条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f7eb99c2b52_28 (published day : Nat) := reached published day
theorem rule_2f7eb99c2b52_28 (published d later : Nat) (h : check_2f7eb99c2b52_28 published d) (le : d ≤ later) :
    check_2f7eb99c2b52_28 published later := reached_later h le
example : ¬ check_2f7eb99c2b52_28 20240229 20240228 := by
  unfold check_2f7eb99c2b52_28 reached
  decide
example : check_2f7eb99c2b52_28 20240229 20240229 ∧ check_2f7eb99c2b52_28 20240229 20240301 := by
  unfold check_2f7eb99c2b52_28 reached
  decide

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第二十一条（节选）　本办法自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f47d77c3759_21 := reached 20190101
theorem rule_3f47d77c3759_21 (d : Nat) (h : check_3f47d77c3759_21 d) (later : Nat) (le : d ≤ later) :
    check_3f47d77c3759_21 later := reached_later h le
example : ¬ check_3f47d77c3759_21 20181231 ∧ check_3f47d77c3759_21 20190101 := by
  unfold check_3f47d77c3759_21 reached
  decide

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第七十八条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a43a4efdddf9_78 := reached 20030301
theorem rule_a43a4efdddf9_78 (d : Nat) (h : check_a43a4efdddf9_78 d) (later : Nat) (le : d ≤ later) :
    check_a43a4efdddf9_78 later := reached_later h le
example : ¬ check_a43a4efdddf9_78 20030228 ∧ check_a43a4efdddf9_78 20030301 := by
  unfold check_a43a4efdddf9_78 reached
  decide

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a61a79d654c_39 (published day : Nat) := reached published day
theorem rule_0a61a79d654c_39 (published d later : Nat) (h : check_0a61a79d654c_39 published d) (le : d ≤ later) :
    check_0a61a79d654c_39 published later := reached_later h le
example : ¬ check_0a61a79d654c_39 20240229 20240228 := by
  unfold check_0a61a79d654c_39 reached
  decide
example : check_0a61a79d654c_39 20240229 20240229 ∧ check_0a61a79d654c_39 20240229 20240301 := by
  unfold check_0a61a79d654c_39 reached
  decide

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_949dfec127d7_11 (published day : Nat) := reached published day
theorem rule_949dfec127d7_11 (published d later : Nat) (h : check_949dfec127d7_11 published d) (le : d ≤ later) :
    check_949dfec127d7_11 published later := reached_later h le
example : ¬ check_949dfec127d7_11 20240229 20240228 := by
  unfold check_949dfec127d7_11 reached
  decide
example : check_949dfec127d7_11 20240229 20240229 ∧ check_949dfec127d7_11 20240229 20240301 := by
  unfold check_949dfec127d7_11 reached
  decide

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第二十五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0985764f5aa9_25 (published day : Nat) := reached published day
theorem rule_0985764f5aa9_25 (published d later : Nat) (h : check_0985764f5aa9_25 published d) (le : d ≤ later) :
    check_0985764f5aa9_25 published later := reached_later h le
example : ¬ check_0985764f5aa9_25 20240229 20240228 := by
  unfold check_0985764f5aa9_25 reached
  decide
example : check_0985764f5aa9_25 20240229 20240229 ∧ check_0985764f5aa9_25 20240229 20240301 := by
  unfold check_0985764f5aa9_25 reached
  decide

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第五十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9fdba8a2601_52 (published day : Nat) := reached published day
theorem rule_f9fdba8a2601_52 (published d later : Nat) (h : check_f9fdba8a2601_52 published d) (le : d ≤ later) :
    check_f9fdba8a2601_52 published later := reached_later h le
example : ¬ check_f9fdba8a2601_52 20240229 20240228 := by
  unfold check_f9fdba8a2601_52 reached
  decide
example : check_f9fdba8a2601_52 20240229 20240229 ∧ check_f9fdba8a2601_52 20240229 20240301 := by
  unfold check_f9fdba8a2601_52 reached
  decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第六十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8fbae7d799a_62 (published day : Nat) := reached published day
theorem rule_f8fbae7d799a_62 (published d later : Nat) (h : check_f8fbae7d799a_62 published d) (le : d ≤ later) :
    check_f8fbae7d799a_62 published later := reached_later h le
example : ¬ check_f8fbae7d799a_62 20240229 20240228 := by
  unfold check_f8fbae7d799a_62 reached
  decide
example : check_f8fbae7d799a_62 20240229 20240229 ∧ check_f8fbae7d799a_62 20240229 20240301 := by
  unfold check_f8fbae7d799a_62 reached
  decide

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四十七条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d83558788e6_47 := reached 20221201
theorem rule_9d83558788e6_47 (d : Nat) (h : check_9d83558788e6_47 d) (later : Nat) (le : d ≤ later) :
    check_9d83558788e6_47 later := reached_later h le
example : ¬ check_9d83558788e6_47 20221130 ∧ check_9d83558788e6_47 20221201 := by
  unfold check_9d83558788e6_47 reached
  decide

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第六十五条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a23cba3fdac8_65 := reached 20251001
theorem rule_a23cba3fdac8_65 (d : Nat) (h : check_a23cba3fdac8_65 d) (later : Nat) (le : d ≤ later) :
    check_a23cba3fdac8_65 later := reached_later h le
example : ¬ check_a23cba3fdac8_65 20250930 ∧ check_a23cba3fdac8_65 20251001 := by
  unfold check_a23cba3fdac8_65 reached
  decide

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第四十四条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd907d978046_44 := reached 20051201
theorem rule_bd907d978046_44 (d : Nat) (h : check_bd907d978046_44 d) (later : Nat) (le : d ≤ later) :
    check_bd907d978046_44 later := reached_later h le
example : ¬ check_bd907d978046_44 20051130 ∧ check_bd907d978046_44 20051201 := by
  unfold check_bd907d978046_44 reached
  decide

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十九条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd4ddf46377b_49 := reached 20211101
theorem rule_cd4ddf46377b_49 (d : Nat) (h : check_cd4ddf46377b_49 d) (later : Nat) (le : d ≤ later) :
    check_cd4ddf46377b_49 later := reached_later h le
example : ¬ check_cd4ddf46377b_49 20211031 ∧ check_cd4ddf46377b_49 20211101 := by
  unfold check_cd4ddf46377b_49 reached
  decide

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第二十条（节选）　本条例自2008年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81bfcdd69b4b_20 := reached 20080401
theorem rule_81bfcdd69b4b_20 (d : Nat) (h : check_81bfcdd69b4b_20 d) (later : Nat) (le : d ≤ later) :
    check_81bfcdd69b4b_20 later := reached_later h le
example : ¬ check_81bfcdd69b4b_20 20080331 ∧ check_81bfcdd69b4b_20 20080401 := by
  unfold check_81bfcdd69b4b_20 reached
  decide

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第四十八条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ac8ba9c4060_48 := reached 20091201
theorem rule_1ac8ba9c4060_48 (d : Nat) (h : check_1ac8ba9c4060_48 d) (later : Nat) (le : d ≤ later) :
    check_1ac8ba9c4060_48 later := reached_later h le
example : ¬ check_1ac8ba9c4060_48 20091130 ∧ check_1ac8ba9c4060_48 20091201 := by
  unfold check_1ac8ba9c4060_48 reached
  decide

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e0f9d24a332_19 (published day : Nat) := reached published day
theorem rule_8e0f9d24a332_19 (published d later : Nat) (h : check_8e0f9d24a332_19 published d) (le : d ≤ later) :
    check_8e0f9d24a332_19 published later := reached_later h le
example : ¬ check_8e0f9d24a332_19 20240229 20240228 := by
  unfold check_8e0f9d24a332_19 reached
  decide
example : check_8e0f9d24a332_19 20240229 20240229 ∧ check_8e0f9d24a332_19 20240229 20240301 := by
  unfold check_8e0f9d24a332_19 reached
  decide

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第三十五条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31c23086a215_35 := reached 20230701
theorem rule_31c23086a215_35 (d : Nat) (h : check_31c23086a215_35 d) (later : Nat) (le : d ≤ later) :
    check_31c23086a215_35 later := reached_later h le
example : ¬ check_31c23086a215_35 20230630 ∧ check_31c23086a215_35 20230701 := by
  unfold check_31c23086a215_35 reached
  decide

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第四十九条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_296239ff5565_49 := reached 20190701
theorem rule_296239ff5565_49 (d : Nat) (h : check_296239ff5565_49 d) (later : Nat) (le : d ≤ later) :
    check_296239ff5565_49 later := reached_later h le
example : ¬ check_296239ff5565_49 20190630 ∧ check_296239ff5565_49 20190701 := by
  unfold check_296239ff5565_49 reached
  decide

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第四十四条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1feeab2ab626_44 := reached 20171201
theorem rule_1feeab2ab626_44 (d : Nat) (h : check_1feeab2ab626_44 d) (later : Nat) (le : d ≤ later) :
    check_1feeab2ab626_44 later := reached_later h le
example : ¬ check_1feeab2ab626_44 20171130 ∧ check_1feeab2ab626_44 20171201 := by
  unfold check_1feeab2ab626_44 reached
  decide

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第三十二条（节选）　本条例自1999年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1ab13f06661_32 := reached 19990301
theorem rule_b1ab13f06661_32 (d : Nat) (h : check_b1ab13f06661_32 d) (later : Nat) (le : d ≤ later) :
    check_b1ab13f06661_32 later := reached_later h le
example : ¬ check_b1ab13f06661_32 19990228 ∧ check_b1ab13f06661_32 19990301 := by
  unfold check_b1ab13f06661_32 reached
  decide

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第五十条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2cee74f49287_50 := reached 20240701
theorem rule_2cee74f49287_50 (d : Nat) (h : check_2cee74f49287_50 d) (later : Nat) (le : d ≤ later) :
    check_2cee74f49287_50 later := reached_later h le
example : ¬ check_2cee74f49287_50 20240630 ∧ check_2cee74f49287_50 20240701 := by
  unfold check_2cee74f49287_50 reached
  decide

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_381786643e01_27 (published day : Nat) := reached published day
theorem rule_381786643e01_27 (published d later : Nat) (h : check_381786643e01_27 published d) (le : d ≤ later) :
    check_381786643e01_27 published later := reached_later h le
example : ¬ check_381786643e01_27 20240229 20240228 := by
  unfold check_381786643e01_27 reached
  decide
example : check_381786643e01_27 20240229 20240229 ∧ check_381786643e01_27 20240229 20240301 := by
  unfold check_381786643e01_27 reached
  decide

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第二十五条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc94de050e7d_25 := reached 20240501
theorem rule_dc94de050e7d_25 (d : Nat) (h : check_dc94de050e7d_25 d) (later : Nat) (le : d ≤ later) :
    check_dc94de050e7d_25 later := reached_later h le
example : ¬ check_dc94de050e7d_25 20240430 ∧ check_dc94de050e7d_25 20240501 := by
  unfold check_dc94de050e7d_25 reached
  decide

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十九条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c89897a85b7_29 := reached 20250501
theorem rule_9c89897a85b7_29 (d : Nat) (h : check_9c89897a85b7_29 d) (later : Nat) (le : d ≤ later) :
    check_9c89897a85b7_29 later := reached_later h le
example : ¬ check_9c89897a85b7_29 20250430 ∧ check_9c89897a85b7_29 20250501 := by
  unfold check_9c89897a85b7_29 reached
  decide

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第三十二条（节选）　本条例自2016年11月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0c8c12349de_32 := reached 20161101
theorem rule_b0c8c12349de_32 (d : Nat) (h : check_b0c8c12349de_32 d) (later : Nat) (le : d ≤ later) :
    check_b0c8c12349de_32 later := reached_later h le
example : ¬ check_b0c8c12349de_32 20161031 ∧ check_b0c8c12349de_32 20161101 := by
  unfold check_b0c8c12349de_32 reached
  decide

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第十八条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fcf4b47e77f3_18 := reached 20081001
theorem rule_fcf4b47e77f3_18 (d : Nat) (h : check_fcf4b47e77f3_18 d) (later : Nat) (le : d ≤ later) :
    check_fcf4b47e77f3_18 later := reached_later h le
example : ¬ check_fcf4b47e77f3_18 20080930 ∧ check_fcf4b47e77f3_18 20081001 := by
  unfold check_fcf4b47e77f3_18 reached
  decide

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第三十四条（节选）　本条例自2002年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db524b3a98be_34 := reached 20020801
theorem rule_db524b3a98be_34 (d : Nat) (h : check_db524b3a98be_34 d) (later : Nat) (le : d ≤ later) :
    check_db524b3a98be_34 later := reached_later h le
example : ¬ check_db524b3a98be_34 20020731 ∧ check_db524b3a98be_34 20020801 := by
  unfold check_db524b3a98be_34 reached
  decide

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第五十二条（节选）　本条例自2017年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d58f533b518_52 := reached 20170401
theorem rule_5d58f533b518_52 (d : Nat) (h : check_5d58f533b518_52 d) (later : Nat) (le : d ≤ later) :
    check_5d58f533b518_52 later := reached_later h le
example : ¬ check_5d58f533b518_52 20170331 ∧ check_5d58f533b518_52 20170401 := by
  unfold check_5d58f533b518_52 reached
  decide

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第四十五条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d7268523e8a_45 := reached 20120301
theorem rule_5d7268523e8a_45 (d : Nat) (h : check_5d7268523e8a_45 d) (later : Nat) (le : d ≤ later) :
    check_5d7268523e8a_45 later := reached_later h le
example : ¬ check_5d7268523e8a_45 20120229 ∧ check_5d7268523e8a_45 20120301 := by
  unfold check_5d7268523e8a_45 reached
  decide

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第四十三条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a60e4d438bfa_43 := reached 20250701
theorem rule_a60e4d438bfa_43 (d : Nat) (h : check_a60e4d438bfa_43 d) (later : Nat) (le : d ≤ later) :
    check_a60e4d438bfa_43 later := reached_later h le
example : ¬ check_a60e4d438bfa_43 20250630 ∧ check_a60e4d438bfa_43 20250701 := by
  unfold check_a60e4d438bfa_43 reached
  decide

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十八条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a59f2d6ac94_68 := reached 20250901
theorem rule_4a59f2d6ac94_68 (d : Nat) (h : check_4a59f2d6ac94_68 d) (later : Nat) (le : d ≤ later) :
    check_4a59f2d6ac94_68 later := reached_later h le
example : ¬ check_4a59f2d6ac94_68 20250831 ∧ check_4a59f2d6ac94_68 20250901 := by
  unfold check_4a59f2d6ac94_68 reached
  decide

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十八条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b10fe4d451d5_58 := reached 20250101
theorem rule_b10fe4d451d5_58 (d : Nat) (h : check_b10fe4d451d5_58 d) (later : Nat) (le : d ≤ later) :
    check_b10fe4d451d5_58 later := reached_later h le
example : ¬ check_b10fe4d451d5_58 20241231 ∧ check_b10fe4d451d5_58 20250101 := by
  unfold check_b10fe4d451d5_58 reached
  decide

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第二十条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06d78f834f30_20 := reached 20050101
theorem rule_06d78f834f30_20 (d : Nat) (h : check_06d78f834f30_20 d) (later : Nat) (le : d ≤ later) :
    check_06d78f834f30_20 later := reached_later h le
example : ¬ check_06d78f834f30_20 20041231 ∧ check_06d78f834f30_20 20050101 := by
  unfold check_06d78f834f30_20 reached
  decide

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十九条（节选）　本条例自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1a373923578_49 := reached 20020901
theorem rule_d1a373923578_49 (d : Nat) (h : check_d1a373923578_49 d) (later : Nat) (le : d ≤ later) :
    check_d1a373923578_49 later := reached_later h le
example : ¬ check_d1a373923578_49 20020831 ∧ check_d1a373923578_49 20020901 := by
  unfold check_d1a373923578_49 reached
  decide

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第三十条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57cd084872b5_30 := reached 20240501
theorem rule_57cd084872b5_30 (d : Nat) (h : check_57cd084872b5_30 d) (later : Nat) (le : d ≤ later) :
    check_57cd084872b5_30 later := reached_later h le
example : ¬ check_57cd084872b5_30 20240430 ∧ check_57cd084872b5_30 20240501 := by
  unfold check_57cd084872b5_30 reached
  decide

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第二十一条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d7b8990ed61_21 := reached 20040301
theorem rule_4d7b8990ed61_21 (d : Nat) (h : check_4d7b8990ed61_21 d) (later : Nat) (le : d ≤ later) :
    check_4d7b8990ed61_21 later := reached_later h le
example : ¬ check_4d7b8990ed61_21 20040229 ∧ check_4d7b8990ed61_21 20040301 := by
  unfold check_4d7b8990ed61_21 reached
  decide

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第三十五条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3eeed51b503f_35 := reached 20170701
theorem rule_3eeed51b503f_35 (d : Nat) (h : check_3eeed51b503f_35 d) (later : Nat) (le : d ≤ later) :
    check_3eeed51b503f_35 later := reached_later h le
example : ¬ check_3eeed51b503f_35 20170630 ∧ check_3eeed51b503f_35 20170701 := by
  unfold check_3eeed51b503f_35 reached
  decide

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第三十六条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f91cdb3f4e2_36 := reached 20200301
theorem rule_0f91cdb3f4e2_36 (d : Nat) (h : check_0f91cdb3f4e2_36 d) (later : Nat) (le : d ≤ later) :
    check_0f91cdb3f4e2_36 later := reached_later h le
example : ¬ check_0f91cdb3f4e2_36 20200229 ∧ check_0f91cdb3f4e2_36 20200301 := by
  unfold check_0f91cdb3f4e2_36 reached
  decide

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第三十一条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5338eb723ebe_31 := reached 20210101
theorem rule_5338eb723ebe_31 (d : Nat) (h : check_5338eb723ebe_31 d) (later : Nat) (le : d ≤ later) :
    check_5338eb723ebe_31 later := reached_later h le
example : ¬ check_5338eb723ebe_31 20201231 ∧ check_5338eb723ebe_31 20210101 := by
  unfold check_5338eb723ebe_31 reached
  decide

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第三十五条（节选）　本条例自2026年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4af8d981ad3_35 := reached 20261201
theorem rule_b4af8d981ad3_35 (d : Nat) (h : check_b4af8d981ad3_35 d) (later : Nat) (le : d ≤ later) :
    check_b4af8d981ad3_35 later := reached_later h le
example : ¬ check_b4af8d981ad3_35 20261130 ∧ check_b4af8d981ad3_35 20261201 := by
  unfold check_b4af8d981ad3_35 reached
  decide

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十八条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9305dbd0e8f0_68 := reached 20060701
theorem rule_9305dbd0e8f0_68 (d : Nat) (h : check_9305dbd0e8f0_68 d) (later : Nat) (le : d ≤ later) :
    check_9305dbd0e8f0_68 later := reached_later h le
example : ¬ check_9305dbd0e8f0_68 20060630 ∧ check_9305dbd0e8f0_68 20060701 := by
  unfold check_9305dbd0e8f0_68 reached
  decide

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四十八条（节选）　本条例自2026年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce80f8961a30_48 := reached 20261001
theorem rule_ce80f8961a30_48 (d : Nat) (h : check_ce80f8961a30_48 d) (later : Nat) (le : d ≤ later) :
    check_ce80f8961a30_48 later := reached_later h le
example : ¬ check_ce80f8961a30_48 20260930 ∧ check_ce80f8961a30_48 20261001 := by
  unfold check_ce80f8961a30_48 reached
  decide

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第四十七条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75d4392dc205_47 := reached 20241201
theorem rule_75d4392dc205_47 (d : Nat) (h : check_75d4392dc205_47 d) (later : Nat) (le : d ≤ later) :
    check_75d4392dc205_47 later := reached_later h le
example : ¬ check_75d4392dc205_47 20241130 ∧ check_75d4392dc205_47 20241201 := by
  unfold check_75d4392dc205_47 reached
  decide

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第四十七条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8786994bacf9_47 := reached 20141101
theorem rule_8786994bacf9_47 (d : Nat) (h : check_8786994bacf9_47 d) (later : Nat) (le : d ≤ later) :
    check_8786994bacf9_47 later := reached_later h le
example : ¬ check_8786994bacf9_47 20141031 ∧ check_8786994bacf9_47 20141101 := by
  unfold check_8786994bacf9_47 reached
  decide

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十九条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_651d17aa03ad_69 := reached 20190101
theorem rule_651d17aa03ad_69 (d : Nat) (h : check_651d17aa03ad_69 d) (later : Nat) (le : d ≤ later) :
    check_651d17aa03ad_69 later := reached_later h le
example : ¬ check_651d17aa03ad_69 20181231 ∧ check_651d17aa03ad_69 20190101 := by
  unfold check_651d17aa03ad_69 reached
  decide

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ad033b7f82c_34 (published day : Nat) := reached published day
theorem rule_9ad033b7f82c_34 (published d later : Nat) (h : check_9ad033b7f82c_34 published d) (le : d ≤ later) :
    check_9ad033b7f82c_34 published later := reached_later h le
example : ¬ check_9ad033b7f82c_34 20240229 20240228 := by
  unfold check_9ad033b7f82c_34 reached
  decide
example : check_9ad033b7f82c_34 20240229 20240229 ∧ check_9ad033b7f82c_34 20240229 20240301 := by
  unfold check_9ad033b7f82c_34 reached
  decide

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第四十五条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_501be4bbe817_45 := reached 20111201
theorem rule_501be4bbe817_45 (d : Nat) (h : check_501be4bbe817_45 d) (later : Nat) (le : d ≤ later) :
    check_501be4bbe817_45 later := reached_later h le
example : ¬ check_501be4bbe817_45 20111130 ∧ check_501be4bbe817_45 20111201 := by
  unfold check_501be4bbe817_45 reached
  decide

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四十七条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f852ae56985f_47 := reached 20231201
theorem rule_f852ae56985f_47 (d : Nat) (h : check_f852ae56985f_47 d) (later : Nat) (le : d ≤ later) :
    check_f852ae56985f_47 later := reached_later h le
example : ¬ check_f852ae56985f_47 20231130 ∧ check_f852ae56985f_47 20231201 := by
  unfold check_f852ae56985f_47 reached
  decide

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十八条（节选）　本条例自2024年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bffa01816302_78 := reached 20240201
theorem rule_bffa01816302_78 (d : Nat) (h : check_bffa01816302_78 d) (later : Nat) (le : d ≤ later) :
    check_bffa01816302_78 later := reached_later h le
example : ¬ check_bffa01816302_78 20240131 ∧ check_bffa01816302_78 20240201 := by
  unfold check_bffa01816302_78 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五十七条（节选）　本办法自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_161f631e2ab9_57 := reached 20221101
theorem rule_161f631e2ab9_57 (d : Nat) (h : check_161f631e2ab9_57 d) (later : Nat) (le : d ≤ later) :
    check_161f631e2ab9_57 later := reached_later h le
example : ¬ check_161f631e2ab9_57 20221031 ∧ check_161f631e2ab9_57 20221101 := by
  unfold check_161f631e2ab9_57 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第三十六条（节选）　本办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5696afbbb09f_36 := reached 20080101
theorem rule_5696afbbb09f_36 (d : Nat) (h : check_5696afbbb09f_36 d) (later : Nat) (le : d ≤ later) :
    check_5696afbbb09f_36 later := reached_later h le
example : ¬ check_5696afbbb09f_36 20071231 ∧ check_5696afbbb09f_36 20080101 := by
  unfold check_5696afbbb09f_36 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_949a73e321a1_38 (published day : Nat) := reached published day
theorem rule_949a73e321a1_38 (published d later : Nat) (h : check_949a73e321a1_38 published d) (le : d ≤ later) :
    check_949a73e321a1_38 published later := reached_later h le
example : ¬ check_949a73e321a1_38 20240229 20240228 := by
  unfold check_949a73e321a1_38 reached
  decide
example : check_949a73e321a1_38 20240229 20240229 ∧ check_949a73e321a1_38 20240229 20240301 := by
  unfold check_949a73e321a1_38 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第三十四条（节选）　本办法自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abedd4760fa5_34 := reached 20131001
theorem rule_abedd4760fa5_34 (d : Nat) (h : check_abedd4760fa5_34 d) (later : Nat) (le : d ≤ later) :
    check_abedd4760fa5_34 later := reached_later h le
example : ¬ check_abedd4760fa5_34 20130930 ∧ check_abedd4760fa5_34 20131001 := by
  unfold check_abedd4760fa5_34 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66632dc0095a_16 (published day : Nat) := reached published day
theorem rule_66632dc0095a_16 (published d later : Nat) (h : check_66632dc0095a_16 published d) (le : d ≤ later) :
    check_66632dc0095a_16 published later := reached_later h le
example : ¬ check_66632dc0095a_16 20240229 20240228 := by
  unfold check_66632dc0095a_16 reached
  decide
example : check_66632dc0095a_16 20240229 20240229 ∧ check_66632dc0095a_16 20240229 20240301 := by
  unfold check_66632dc0095a_16 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第三十六条（节选）　本办法自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45f2a7fda67e_36 := reached 20111001
theorem rule_45f2a7fda67e_36 (d : Nat) (h : check_45f2a7fda67e_36 d) (later : Nat) (le : d ≤ later) :
    check_45f2a7fda67e_36 later := reached_later h le
example : ¬ check_45f2a7fda67e_36 20110930 ∧ check_45f2a7fda67e_36 20111001 := by
  unfold check_45f2a7fda67e_36 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十九条（节选）　本办法自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a0bd231b1a7_39 := reached 20211001
theorem rule_1a0bd231b1a7_39 (d : Nat) (h : check_1a0bd231b1a7_39 d) (later : Nat) (le : d ≤ later) :
    check_1a0bd231b1a7_39 later := reached_later h le
example : ¬ check_1a0bd231b1a7_39 20210930 ∧ check_1a0bd231b1a7_39 20211001 := by
  unfold check_1a0bd231b1a7_39 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十九条（节选）　本办法自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bb28c7ffae0_39 := reached 20200101
theorem rule_1bb28c7ffae0_39 (d : Nat) (h : check_1bb28c7ffae0_39 d) (later : Nat) (le : d ≤ later) :
    check_1bb28c7ffae0_39 later := reached_later h le
example : ¬ check_1bb28c7ffae0_39 20191231 ∧ check_1bb28c7ffae0_39 20200101 := by
  unfold check_1bb28c7ffae0_39 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十八条（节选）　本办法自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3eae60db6476_38 := reached 20220701
theorem rule_3eae60db6476_38 (d : Nat) (h : check_3eae60db6476_38 d) (later : Nat) (le : d ≤ later) :
    check_3eae60db6476_38 later := reached_later h le
example : ¬ check_3eae60db6476_38 20220630 ∧ check_3eae60db6476_38 20220701 := by
  unfold check_3eae60db6476_38 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十九条（节选）　本办法自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07312b78c923_59 := reached 20221101
theorem rule_07312b78c923_59 (d : Nat) (h : check_07312b78c923_59 d) (later : Nat) (le : d ≤ later) :
    check_07312b78c923_59 later := reached_later h le
example : ¬ check_07312b78c923_59 20221031 ∧ check_07312b78c923_59 20221101 := by
  unfold check_07312b78c923_59 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第六十六条（节选）　本办法自2009年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_751548831eca_66 := reached 20090201
theorem rule_751548831eca_66 (d : Nat) (h : check_751548831eca_66 d) (later : Nat) (le : d ≤ later) :
    check_751548831eca_66 later := reached_later h le
example : ¬ check_751548831eca_66 20090131 ∧ check_751548831eca_66 20090201 := by
  unfold check_751548831eca_66 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7cb6bfaa6d1_29 (published day : Nat) := reached published day
theorem rule_e7cb6bfaa6d1_29 (published d later : Nat) (h : check_e7cb6bfaa6d1_29 published d) (le : d ≤ later) :
    check_e7cb6bfaa6d1_29 published later := reached_later h le
example : ¬ check_e7cb6bfaa6d1_29 20240229 20240228 := by
  unfold check_e7cb6bfaa6d1_29 reached
  decide
example : check_e7cb6bfaa6d1_29 20240229 20240229 ∧ check_e7cb6bfaa6d1_29 20240229 20240301 := by
  unfold check_e7cb6bfaa6d1_29 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十九条（节选）　本办法自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b55d1ba6d076_59 := reached 20241001
theorem rule_b55d1ba6d076_59 (d : Nat) (h : check_b55d1ba6d076_59 d) (later : Nat) (le : d ≤ later) :
    check_b55d1ba6d076_59 later := reached_later h le
example : ¬ check_b55d1ba6d076_59 20240930 ∧ check_b55d1ba6d076_59 20241001 := by
  unfold check_b55d1ba6d076_59 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd8a871ed4fa_26 (published day : Nat) := reached published day
theorem rule_cd8a871ed4fa_26 (published d later : Nat) (h : check_cd8a871ed4fa_26 published d) (le : d ≤ later) :
    check_cd8a871ed4fa_26 published later := reached_later h le
example : ¬ check_cd8a871ed4fa_26 20240229 20240228 := by
  unfold check_cd8a871ed4fa_26 reached
  decide
example : check_cd8a871ed4fa_26 20240229 20240229 ∧ check_cd8a871ed4fa_26 20240229 20240301 := by
  unfold check_cd8a871ed4fa_26 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第三十条（节选）　本规定自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ed8dc006024_30 := reached 20030201
theorem rule_9ed8dc006024_30 (d : Nat) (h : check_9ed8dc006024_30 d) (later : Nat) (le : d ≤ later) :
    check_9ed8dc006024_30 later := reached_later h le
example : ¬ check_9ed8dc006024_30 20030131 ∧ check_9ed8dc006024_30 20030201 := by
  unfold check_9ed8dc006024_30 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第三十八条（节选）　本办法自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65f87b0c8753_38 := reached 20070501
theorem rule_65f87b0c8753_38 (d : Nat) (h : check_65f87b0c8753_38 d) (later : Nat) (le : d ≤ later) :
    check_65f87b0c8753_38 later := reached_later h le
example : ¬ check_65f87b0c8753_38 20070430 ∧ check_65f87b0c8753_38 20070501 := by
  unfold check_65f87b0c8753_38 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十九条（节选）　本办法自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e86281f5d44d_29 := reached 20150301
theorem rule_e86281f5d44d_29 (d : Nat) (h : check_e86281f5d44d_29 d) (later : Nat) (le : d ≤ later) :
    check_e86281f5d44d_29 later := reached_later h le
example : ¬ check_e86281f5d44d_29 20150228 ∧ check_e86281f5d44d_29 20150301 := by
  unfold check_e86281f5d44d_29 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第四十六条（节选）　本办法自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a95932082e7_46 := reached 20250301
theorem rule_0a95932082e7_46 (d : Nat) (h : check_0a95932082e7_46 d) (later : Nat) (le : d ≤ later) :
    check_0a95932082e7_46 later := reached_later h le
example : ¬ check_0a95932082e7_46 20250228 ∧ check_0a95932082e7_46 20250301 := by
  unfold check_0a95932082e7_46 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第三十八条（节选）　本办法自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4b4ccb13a8e_38 := reached 20040301
theorem rule_c4b4ccb13a8e_38 (d : Nat) (h : check_c4b4ccb13a8e_38 d) (later : Nat) (le : d ≤ later) :
    check_c4b4ccb13a8e_38 later := reached_later h le
example : ¬ check_c4b4ccb13a8e_38 20040229 ∧ check_c4b4ccb13a8e_38 20040301 := by
  unfold check_c4b4ccb13a8e_38 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第四十六条（节选）　本办法自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b95d4548d2d_46 := reached 20211001
theorem rule_4b95d4548d2d_46 (d : Nat) (h : check_4b95d4548d2d_46 d) (later : Nat) (le : d ≤ later) :
    check_4b95d4548d2d_46 later := reached_later h le
example : ¬ check_4b95d4548d2d_46 20210930 ∧ check_4b95d4548d2d_46 20211001 := by
  unfold check_4b95d4548d2d_46 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第二十六条（节选）　本办法自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_671a464ead47_26 := reached 20040901
theorem rule_671a464ead47_26 (d : Nat) (h : check_671a464ead47_26 d) (later : Nat) (le : d ≤ later) :
    check_671a464ead47_26 later := reached_later h le
example : ¬ check_671a464ead47_26 20040831 ∧ check_671a464ead47_26 20040901 := by
  unfold check_671a464ead47_26 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二十八条（节选）　本办法自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c204dc3959b8_28 := reached 20160501
theorem rule_c204dc3959b8_28 (d : Nat) (h : check_c204dc3959b8_28 d) (later : Nat) (le : d ≤ later) :
    check_c204dc3959b8_28 later := reached_later h le
example : ¬ check_c204dc3959b8_28 20160430 ∧ check_c204dc3959b8_28 20160501 := by
  unfold check_c204dc3959b8_28 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第四十七条（节选）　本办法自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d2536d2ddb1_47 := reached 20260501
theorem rule_4d2536d2ddb1_47 (d : Nat) (h : check_4d2536d2ddb1_47 d) (later : Nat) (le : d ≤ later) :
    check_4d2536d2ddb1_47 later := reached_later h le
example : ¬ check_4d2536d2ddb1_47 20260430 ∧ check_4d2536d2ddb1_47 20260501 := by
  unfold check_4d2536d2ddb1_47 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第四十四条（节选）　本办法自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c5d8ecfc70d_44 := reached 20140301
theorem rule_9c5d8ecfc70d_44 (d : Nat) (h : check_9c5d8ecfc70d_44 d) (later : Nat) (le : d ≤ later) :
    check_9c5d8ecfc70d_44 later := reached_later h le
example : ¬ check_9c5d8ecfc70d_44 20140228 ∧ check_9c5d8ecfc70d_44 20140301 := by
  unfold check_9c5d8ecfc70d_44 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第九十二条（节选）　本办法自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bed1f4886268_92 := reached 20071001
theorem rule_bed1f4886268_92 (d : Nat) (h : check_bed1f4886268_92 d) (later : Nat) (le : d ≤ later) :
    check_bed1f4886268_92 later := reached_later h le
example : ¬ check_bed1f4886268_92 20070930 ∧ check_bed1f4886268_92 20071001 := by
  unfold check_bed1f4886268_92 reached
  decide

/- 《新疆维吾尔自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41
原文节选
第九条（节选）　本办法自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24cebdb68362_9 := reached 20181001
theorem rule_24cebdb68362_9 (d : Nat) (h : check_24cebdb68362_9 d) (later : Nat) (le : d ≤ later) :
    check_24cebdb68362_9 later := reached_later h le
example : ¬ check_24cebdb68362_9 20180930 ∧ check_24cebdb68362_9 20181001 := by
  unfold check_24cebdb68362_9 reached
  decide

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第三十二条（节选）　本条例自2026年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc88c3d63b66_32 := reached 20261201
theorem rule_fc88c3d63b66_32 (d : Nat) (h : check_fc88c3d63b66_32 d) (later : Nat) (le : d ≤ later) :
    check_fc88c3d63b66_32 later := reached_later h le
example : ¬ check_fc88c3d63b66_32 20261130 ∧ check_fc88c3d63b66_32 20261201 := by
  unfold check_fc88c3d63b66_32 reached
  decide

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第四十四条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ed6fe051900_44 := reached 19990101
theorem rule_3ed6fe051900_44 (d : Nat) (h : check_3ed6fe051900_44 d) (later : Nat) (le : d ≤ later) :
    check_3ed6fe051900_44 later := reached_later h le
example : ¬ check_3ed6fe051900_44 19981231 ∧ check_3ed6fe051900_44 19990101 := by
  unfold check_3ed6fe051900_44 reached
  decide

/- 《新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6ce997516185
原文节选
第五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2fe2bf4773a2_5 (published day : Nat) := reached published day
theorem rule_2fe2bf4773a2_5 (published d later : Nat) (h : check_2fe2bf4773a2_5 published d) (le : d ≤ later) :
    check_2fe2bf4773a2_5 published later := reached_later h le
example : ¬ check_2fe2bf4773a2_5 20240229 20240228 := by
  unfold check_2fe2bf4773a2_5 reached
  decide
example : check_2fe2bf4773a2_5 20240229 20240229 ∧ check_2fe2bf4773a2_5 20240229 20240301 := by
  unfold check_2fe2bf4773a2_5 reached
  decide

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第六十四条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f1dadf24251_64 := reached 20250501
theorem rule_2f1dadf24251_64 (d : Nat) (h : check_2f1dadf24251_64 d) (later : Nat) (le : d ≤ later) :
    check_2f1dadf24251_64 later := reached_later h le
example : ¬ check_2f1dadf24251_64 20250430 ∧ check_2f1dadf24251_64 20250501 := by
  unfold check_2f1dadf24251_64 reached
  decide

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第六十四条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75d03c0d81c4_64 := reached 20210701
theorem rule_75d03c0d81c4_64 (d : Nat) (h : check_75d03c0d81c4_64 d) (later : Nat) (le : d ≤ later) :
    check_75d03c0d81c4_64 later := reached_later h le
example : ¬ check_75d03c0d81c4_64 20210630 ∧ check_75d03c0d81c4_64 20210701 := by
  unfold check_75d03c0d81c4_64 reached
  decide

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第五十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5206f77c34a1_54 (published day : Nat) := reached published day
theorem rule_5206f77c34a1_54 (published d later : Nat) (h : check_5206f77c34a1_54 published d) (le : d ≤ later) :
    check_5206f77c34a1_54 published later := reached_later h le
example : ¬ check_5206f77c34a1_54 20240229 20240228 := by
  unfold check_5206f77c34a1_54 reached
  decide
example : check_5206f77c34a1_54 20240229 20240229 ∧ check_5206f77c34a1_54 20240229 20240301 := by
  unfold check_5206f77c34a1_54 reached
  decide

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第五十条（节选）　本办法自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbf913d3f972_50 := reached 20141001
theorem rule_dbf913d3f972_50 (d : Nat) (h : check_dbf913d3f972_50 d) (later : Nat) (le : d ≤ later) :
    check_dbf913d3f972_50 later := reached_later h le
example : ¬ check_dbf913d3f972_50 20140930 ∧ check_dbf913d3f972_50 20141001 := by
  unfold check_dbf913d3f972_50 reached
  decide

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第五十四条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6faa9a96f8e2_54 := reached 20230901
theorem rule_6faa9a96f8e2_54 (d : Nat) (h : check_6faa9a96f8e2_54 d) (later : Nat) (le : d ≤ later) :
    check_6faa9a96f8e2_54 later := reached_later h le
example : ¬ check_6faa9a96f8e2_54 20230831 ∧ check_6faa9a96f8e2_54 20230901 := by
  unfold check_6faa9a96f8e2_54 reached
  decide

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第三十七条（节选）　本条例自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f236b964ad48_37 := reached 20260701
theorem rule_f236b964ad48_37 (d : Nat) (h : check_f236b964ad48_37 d) (later : Nat) (le : d ≤ later) :
    check_f236b964ad48_37 later := reached_later h le
example : ¬ check_f236b964ad48_37 20260630 ∧ check_f236b964ad48_37 20260701 := by
  unfold check_f236b964ad48_37 reached
  decide

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第六十条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a20a2d4bd7c_60 := reached 20160101
theorem rule_8a20a2d4bd7c_60 (d : Nat) (h : check_8a20a2d4bd7c_60 d) (later : Nat) (le : d ≤ later) :
    check_8a20a2d4bd7c_60 later := reached_later h le
example : ¬ check_8a20a2d4bd7c_60 20151231 ∧ check_8a20a2d4bd7c_60 20160101 := by
  unfold check_8a20a2d4bd7c_60 reached
  decide

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第四十四条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23e9330b4222_44 := reached 20210101
theorem rule_23e9330b4222_44 (d : Nat) (h : check_23e9330b4222_44 d) (later : Nat) (le : d ≤ later) :
    check_23e9330b4222_44 later := reached_later h le
example : ¬ check_23e9330b4222_44 20201231 ∧ check_23e9330b4222_44 20210101 := by
  unfold check_23e9330b4222_44 reached
  decide

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第四十条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be94c747ad50_40 := reached 20240101
theorem rule_be94c747ad50_40 (d : Nat) (h : check_be94c747ad50_40 d) (later : Nat) (le : d ≤ later) :
    check_be94c747ad50_40 later := reached_later h le
example : ¬ check_be94c747ad50_40 20231231 ∧ check_be94c747ad50_40 20240101 := by
  unfold check_be94c747ad50_40 reached
  decide

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4345d7e6c99b_37 (published day : Nat) := reached published day
theorem rule_4345d7e6c99b_37 (published d later : Nat) (h : check_4345d7e6c99b_37 published d) (le : d ≤ later) :
    check_4345d7e6c99b_37 published later := reached_later h le
example : ¬ check_4345d7e6c99b_37 20240229 20240228 := by
  unfold check_4345d7e6c99b_37 reached
  decide
example : check_4345d7e6c99b_37 20240229 20240229 ∧ check_4345d7e6c99b_37 20240229 20240301 := by
  unfold check_4345d7e6c99b_37 reached
  decide

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三十八条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac328a986f09_38 := reached 20210701
theorem rule_ac328a986f09_38 (d : Nat) (h : check_ac328a986f09_38 d) (later : Nat) (le : d ≤ later) :
    check_ac328a986f09_38 later := reached_later h le
example : ¬ check_ac328a986f09_38 20210630 ∧ check_ac328a986f09_38 20210701 := by
  unfold check_ac328a986f09_38 reached
  decide

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三十八条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4995dd07292_38 := reached 20231001
theorem rule_d4995dd07292_38 (d : Nat) (h : check_d4995dd07292_38 d) (later : Nat) (le : d ≤ later) :
    check_d4995dd07292_38 later := reached_later h le
example : ¬ check_d4995dd07292_38 20230930 ∧ check_d4995dd07292_38 20231001 := by
  unfold check_d4995dd07292_38 reached
  decide

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第二十八条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_597bb242d9a8_28 := reached 20260101
theorem rule_597bb242d9a8_28 (d : Nat) (h : check_597bb242d9a8_28 d) (later : Nat) (le : d ≤ later) :
    check_597bb242d9a8_28 later := reached_later h le
example : ¬ check_597bb242d9a8_28 20251231 ∧ check_597bb242d9a8_28 20260101 := by
  unfold check_597bb242d9a8_28 reached
  decide

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第二十四条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_570a15be391c_24 := reached 20050101
theorem rule_570a15be391c_24 (d : Nat) (h : check_570a15be391c_24 d) (later : Nat) (le : d ≤ later) :
    check_570a15be391c_24 later := reached_later h le
example : ¬ check_570a15be391c_24 20041231 ∧ check_570a15be391c_24 20050101 := by
  unfold check_570a15be391c_24 reached
  decide

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第三十五条（节选）　本条例自2026年8月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8a0ffc29d56_35 := reached 20260815
theorem rule_a8a0ffc29d56_35 (d : Nat) (h : check_a8a0ffc29d56_35 d) (later : Nat) (le : d ≤ later) :
    check_a8a0ffc29d56_35 later := reached_later h le
example : ¬ check_a8a0ffc29d56_35 20260814 ∧ check_a8a0ffc29d56_35 20260815 := by
  unfold check_a8a0ffc29d56_35 reached
  decide

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第四十四条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a50b22545b23_44 := reached 20260501
theorem rule_a50b22545b23_44 (d : Nat) (h : check_a50b22545b23_44 d) (later : Nat) (le : d ≤ later) :
    check_a50b22545b23_44 later := reached_later h le
example : ¬ check_a50b22545b23_44 20260430 ∧ check_a50b22545b23_44 20260501 := by
  unfold check_a50b22545b23_44 reached
  decide

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第九十二条（节选）　本条例自2026年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ff48313a194_92 := reached 20260801
theorem rule_4ff48313a194_92 (d : Nat) (h : check_4ff48313a194_92 d) (later : Nat) (le : d ≤ later) :
    check_4ff48313a194_92 later := reached_later h le
example : ¬ check_4ff48313a194_92 20260731 ∧ check_4ff48313a194_92 20260801 := by
  unfold check_4ff48313a194_92 reached
  decide

end LocalLaw.Supplement
