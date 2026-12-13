import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十三条（节选）　省人民代表大会常务委员会行使计划审查监督职权的情况，应当向本级人民代表大会代表通报，通过常务委员会公报、省级主要新闻媒体、门户网站等途径向社会公布，涉及国家秘密的除外。
义务分支的明文例外
-/
def check_d0deee9a156b_13 : Rule :=
  ⟨"省人民代表大会常务委员会行使计划审查监督职权的情况，应当向本级人民代表大会代表通报，通过常务委员会公报、省级主要新闻媒体、门户网站等途径向社会公布，涉及国家秘密的除外。", "省人民代表大会常务委员会行使计划审查监督职权的情况，应当向本级人民代表大会代表通报，通过常务委员会公报、省级主要新闻媒体、门户网站等途径向社会公布", "涉及国家秘密的", .duty⟩
theorem rule_d0deee9a156b_13 (e : Evidence) :
    (review check_d0deee9a156b_13 e = .setAside ↔ e.generalCase check_d0deee9a156b_13.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d0deee9a156b_13.exception = .yes) ∧
    (e.generalCase check_d0deee9a156b_13.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d0deee9a156b_13.exception = .no → review check_d0deee9a156b_13 e = active check_d0deee9a156b_13 e) :=
  ⟨exception_iff check_d0deee9a156b_13 e, ordinary check_d0deee9a156b_13 e⟩
example : tests check_d0deee9a156b_13 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
