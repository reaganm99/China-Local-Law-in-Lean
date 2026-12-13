import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四条（节选）　听证会应当公开举行，允许旁听和新闻媒体报道，但涉及国家秘密和商业秘密的除外。
义务分支的明文例外
-/
def check_38db80434386_4 : Rule :=
  ⟨"听证会应当公开举行，允许旁听和新闻媒体报道，但涉及国家秘密和商业秘密的除外。", "听证会应当公开举行，允许旁听和新闻媒体报道", "涉及国家秘密和商业秘密的", .duty⟩
theorem rule_38db80434386_4 (e : Evidence) :
    (review check_38db80434386_4 e = .setAside ↔ e.generalCase check_38db80434386_4.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_38db80434386_4.exception = .yes) ∧
    (e.generalCase check_38db80434386_4.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_38db80434386_4.exception = .no → review check_38db80434386_4 e = active check_38db80434386_4 e) :=
  ⟨exception_iff check_38db80434386_4 e, ordinary check_38db80434386_4 e⟩
example : tests check_38db80434386_4 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第三十条（节选）　证据应当在听证会上出示，并经质证，但涉及国家秘密、商业秘密和个人隐私的除外。
义务分支的明文例外
-/
def check_38db80434386_30 : Rule :=
  ⟨"证据应当在听证会上出示，并经质证，但涉及国家秘密、商业秘密和个人隐私的除外。", "证据应当在听证会上出示，并经质证", "涉及国家秘密、商业秘密和个人隐私的", .duty⟩
theorem rule_38db80434386_30 (e : Evidence) :
    (review check_38db80434386_30 e = .setAside ↔ e.generalCase check_38db80434386_30.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_38db80434386_30.exception = .yes) ∧
    (e.generalCase check_38db80434386_30.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_38db80434386_30.exception = .no → review check_38db80434386_30 e = active check_38db80434386_30 e) :=
  ⟨exception_iff check_38db80434386_30 e, ordinary check_38db80434386_30 e⟩
example : tests check_38db80434386_30 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
