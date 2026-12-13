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

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第八十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d22049e413e_86 (published day : Nat) := reached published day
theorem rule_5d22049e413e_86 (published d later : Nat) (h : check_5d22049e413e_86 published d) (le : d ≤ later) :
    check_5d22049e413e_86 published later := reached_later h le
example : ¬ check_5d22049e413e_86 20240229 20240228 := by
  unfold check_5d22049e413e_86 reached
  decide
example : check_5d22049e413e_86 20240229 20240229 ∧ check_5d22049e413e_86 20240229 20240301 := by
  unfold check_5d22049e413e_86 reached
  decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四十九条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f36863c622a0_49 := reached 20210601
theorem rule_f36863c622a0_49 (d : Nat) (h : check_f36863c622a0_49 d) (later : Nat) (le : d ≤ later) :
    check_f36863c622a0_49 later := reached_later h le
example : ¬ check_f36863c622a0_49 20210531 ∧ check_f36863c622a0_49 20210601 := by
  unfold check_f36863c622a0_49 reached
  decide

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第四十六条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91534527b6ac_46 := reached 20180301
theorem rule_91534527b6ac_46 (d : Nat) (h : check_91534527b6ac_46 d) (later : Nat) (le : d ≤ later) :
    check_91534527b6ac_46 later := reached_later h le
example : ¬ check_91534527b6ac_46 20180228 ∧ check_91534527b6ac_46 20180301 := by
  unfold check_91534527b6ac_46 reached
  decide

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第四十四条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23b6aaa64ac6_44 := reached 20210101
theorem rule_23b6aaa64ac6_44 (d : Nat) (h : check_23b6aaa64ac6_44 d) (later : Nat) (le : d ≤ later) :
    check_23b6aaa64ac6_44 later := reached_later h le
example : ¬ check_23b6aaa64ac6_44 20201231 ∧ check_23b6aaa64ac6_44 20210101 := by
  unfold check_23b6aaa64ac6_44 reached
  decide

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第四十八条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9309fe406a6e_48 := reached 20220501
theorem rule_9309fe406a6e_48 (d : Nat) (h : check_9309fe406a6e_48 d) (later : Nat) (le : d ≤ later) :
    check_9309fe406a6e_48 later := reached_later h le
example : ¬ check_9309fe406a6e_48 20220430 ∧ check_9309fe406a6e_48 20220501 := by
  unfold check_9309fe406a6e_48 reached
  decide

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第三十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52fbd9d273eb_37 := reached 20200301
theorem rule_52fbd9d273eb_37 (d : Nat) (h : check_52fbd9d273eb_37 d) (later : Nat) (le : d ≤ later) :
    check_52fbd9d273eb_37 later := reached_later h le
example : ¬ check_52fbd9d273eb_37 20200229 ∧ check_52fbd9d273eb_37 20200301 := by
  unfold check_52fbd9d273eb_37 reached
  decide

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文节选
第十三条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b237cb2ebe48_13 := reached 20260101
theorem rule_b237cb2ebe48_13 (d : Nat) (h : check_b237cb2ebe48_13 d) (later : Nat) (le : d ≤ later) :
    check_b237cb2ebe48_13 later := reached_later h le
example : ¬ check_b237cb2ebe48_13 20251231 ∧ check_b237cb2ebe48_13 20260101 := by
  unfold check_b237cb2ebe48_13 reached
  decide

end LocalLaw.Supplement
