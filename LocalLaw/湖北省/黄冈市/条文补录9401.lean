import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第三十八条（节选）　养老服务从业人员和从事养老服务的社区工作者参加相关技能培训，按照规定享受培训补贴。
按明文援引核对办理
-/
def check_2fd93f15a258_38 : Rule :=
  ⟨"养老服务从业人员和从事养老服务的社区工作者参加相关技能培训，", "按照", "规定", "享受培训补贴", .direct⟩
theorem rule_2fd93f15a258_38 (e : Evidence) :
    review check_2fd93f15a258_38 e = success check_2fd93f15a258_38.mode ↔
    e.scope check_2fd93f15a258_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2fd93f15a258_38.authority = .yes ∧ e.version check_2fd93f15a258_38.authority = .yes ∧
    route check_2fd93f15a258_38 e = .yes ∧ e.performed check_2fd93f15a258_38.act = .yes ∧
    e.conformity check_2fd93f15a258_38.authority check_2fd93f15a258_38.act = .yes :=
  success_iff check_2fd93f15a258_38 e
example : tests check_2fd93f15a258_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第四条（节选）　古树实行分级保护，分级保护措施按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_0a9fe1ffa936_4 : Rule :=
  ⟨"古树实行分级保护，分级保护措施", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_0a9fe1ffa936_4 (e : Evidence) :
    review check_0a9fe1ffa936_4 e = success check_0a9fe1ffa936_4.mode ↔
    e.scope check_0a9fe1ffa936_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0a9fe1ffa936_4.authority = .yes ∧ e.version check_0a9fe1ffa936_4.authority = .yes ∧
    route check_0a9fe1ffa936_4 e = .yes ∧ e.performed check_0a9fe1ffa936_4.act = .yes ∧
    e.conformity check_0a9fe1ffa936_4.authority check_0a9fe1ffa936_4.act = .yes :=
  success_iff check_0a9fe1ffa936_4 e
example : tests check_0a9fe1ffa936_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第三十条（节选）　树龄在八十年以上不满一百年的树木，作为古树后续资源，可以参照本条例关于三级保护古树的规定实施。
按参照援引核对办理
-/
def check_0a9fe1ffa936_30 : Rule :=
  ⟨"树龄在八十年以上不满一百年的树木，作为古树后续资源，可以", "参照", "本条例关于三级保护古树的规定", "实施", .analogous⟩
theorem rule_0a9fe1ffa936_30 (e : Evidence) :
    review check_0a9fe1ffa936_30 e = success check_0a9fe1ffa936_30.mode ↔
    e.scope check_0a9fe1ffa936_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0a9fe1ffa936_30.authority = .yes ∧ e.version check_0a9fe1ffa936_30.authority = .yes ∧
    route check_0a9fe1ffa936_30 e = .yes ∧ e.performed check_0a9fe1ffa936_30.act = .yes ∧
    e.conformity check_0a9fe1ffa936_30.authority check_0a9fe1ffa936_30.act = .yes :=
  success_iff check_0a9fe1ffa936_30 e
example : tests check_0a9fe1ffa936_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
