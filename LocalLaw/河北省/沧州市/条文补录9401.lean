import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第二条（节选）　市人民政府规章的制定、修改和废止，依照《立法法》、有关行政法规和本条例的有关规定执行。
按明文援引核对办理
-/
def check_97292c2c5e99_2 : Rule :=
  ⟨"市人民政府规章的制定、修改和废止，", "依照", "《立法法》、有关行政法规和本条例的有关规定", "执行", .direct⟩
theorem rule_97292c2c5e99_2 (e : Evidence) :
    review check_97292c2c5e99_2 e = success check_97292c2c5e99_2.mode ↔
    e.scope check_97292c2c5e99_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_97292c2c5e99_2.authority = .yes ∧ e.version check_97292c2c5e99_2.authority = .yes ∧
    route check_97292c2c5e99_2 e = .yes ∧ e.performed check_97292c2c5e99_2.act = .yes ∧
    e.conformity check_97292c2c5e99_2.authority check_97292c2c5e99_2.act = .yes :=
  success_iff check_97292c2c5e99_2 e
example : tests check_97292c2c5e99_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
