import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第二条（节选）　市政府规章的备案审查等活动，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_a4c7a87c16d3_2 : Rule :=
  ⟨"市政府规章的备案审查等活动，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_a4c7a87c16d3_2 (e : Evidence) :
    review check_a4c7a87c16d3_2 e = success check_a4c7a87c16d3_2.mode ↔
    e.scope check_a4c7a87c16d3_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4c7a87c16d3_2.authority = .yes ∧ e.version check_a4c7a87c16d3_2.authority = .yes ∧
    route check_a4c7a87c16d3_2 e = .yes ∧ e.performed check_a4c7a87c16d3_2.act = .yes ∧
    e.conformity check_a4c7a87c16d3_2.authority check_a4c7a87c16d3_2.act = .yes :=
  success_iff check_a4c7a87c16d3_2 e
example : tests check_a4c7a87c16d3_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第二十五条（节选）　相关管理工作严格依照国家及本省有关规定执行。
按明文援引核对办理
-/
def check_a432044acb04_25 : Rule :=
  ⟨"相关管理工作严格", "依照", "国家及本省有关规定", "执行", .direct⟩
theorem rule_a432044acb04_25 (e : Evidence) :
    review check_a432044acb04_25 e = success check_a432044acb04_25.mode ↔
    e.scope check_a432044acb04_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a432044acb04_25.authority = .yes ∧ e.version check_a432044acb04_25.authority = .yes ∧
    route check_a432044acb04_25 e = .yes ∧ e.performed check_a432044acb04_25.act = .yes ∧
    e.conformity check_a432044acb04_25.authority check_a432044acb04_25.act = .yes :=
  success_iff check_a432044acb04_25 e
example : tests check_a432044acb04_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
