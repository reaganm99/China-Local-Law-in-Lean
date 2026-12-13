import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第十五条（节选）　因特殊情况确需占用或者拆除的，依照有关法律法规规定执行。
按明文援引核对办理
-/
def check_c542d4b2f023_15 : Rule :=
  ⟨"因特殊情况确需占用或者拆除的，", "依照", "有关法律法规规定", "执行", .direct⟩
theorem rule_c542d4b2f023_15 (e : Evidence) :
    review check_c542d4b2f023_15 e = success check_c542d4b2f023_15.mode ↔
    e.scope check_c542d4b2f023_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c542d4b2f023_15.authority = .yes ∧ e.version check_c542d4b2f023_15.authority = .yes ∧
    route check_c542d4b2f023_15 e = .yes ∧ e.performed check_c542d4b2f023_15.act = .yes ∧
    e.conformity check_c542d4b2f023_15.authority check_c542d4b2f023_15.act = .yes :=
  success_iff check_c542d4b2f023_15 e
example : tests check_c542d4b2f023_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第五条（节选）　其他有关部门按照各自职责及本条例相关规定，做好本行政区域内海绵城市建设管理相关工作。
按明文援引核对办理
-/
def check_521d6bdf6a3e_5 : Rule :=
  ⟨"其他有关部门", "按照", "各自职责及本条例相关规定", "做好本行政区域内海绵城市建设管理相关工作", .direct⟩
theorem rule_521d6bdf6a3e_5 (e : Evidence) :
    review check_521d6bdf6a3e_5 e = success check_521d6bdf6a3e_5.mode ↔
    e.scope check_521d6bdf6a3e_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_521d6bdf6a3e_5.authority = .yes ∧ e.version check_521d6bdf6a3e_5.authority = .yes ∧
    route check_521d6bdf6a3e_5 e = .yes ∧ e.performed check_521d6bdf6a3e_5.act = .yes ∧
    e.conformity check_521d6bdf6a3e_5.authority check_521d6bdf6a3e_5.act = .yes :=
  success_iff check_521d6bdf6a3e_5 e
example : tests check_521d6bdf6a3e_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
