import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第八条（节选）　中国传统村落、山东省传统村落的申报、认定、警示和退出等，依照国家和省有关规定执行。
按明文援引核对办理
-/
def check_820066c043cf_8 : Rule :=
  ⟨"中国传统村落、山东省传统村落的申报、认定、警示和退出等，", "依照", "国家和省有关规定", "执行", .direct⟩
theorem rule_820066c043cf_8 (e : Evidence) :
    review check_820066c043cf_8 e = success check_820066c043cf_8.mode ↔
    e.scope check_820066c043cf_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_820066c043cf_8.authority = .yes ∧ e.version check_820066c043cf_8.authority = .yes ∧
    route check_820066c043cf_8 e = .yes ∧ e.performed check_820066c043cf_8.act = .yes ∧
    e.conformity check_820066c043cf_8.authority check_820066c043cf_8.act = .yes :=
  success_iff check_820066c043cf_8 e
example : tests check_820066c043cf_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
