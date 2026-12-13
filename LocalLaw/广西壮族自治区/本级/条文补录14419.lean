import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六十一条（节选）　对逾期不改正的，应当依法处理。
条件与行为同案核对
-/
def check_c72ecc48ed37_61 : Rule :=
  ⟨"对逾期不改正", .condition, .duty, "依法处理"⟩
theorem rule_c72ecc48ed37_61 (e : Evidence) :
    review check_c72ecc48ed37_61 e = present check_c72ecc48ed37_61.mode ↔ matched check_c72ecc48ed37_61 e :=
  present_iff check_c72ecc48ed37_61 e
example : tests check_c72ecc48ed37_61 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第七条（节选）　确实不能避开的，应当严格控制范围，
条件与行为同案核对
-/
def check_ad12079c27ff_7 : Rule :=
  ⟨"确实不能避开", .condition, .duty, "严格控制范围"⟩
theorem rule_ad12079c27ff_7 (e : Evidence) :
    review check_ad12079c27ff_7 e = present check_ad12079c27ff_7.mode ↔ matched check_ad12079c27ff_7 e :=
  present_iff check_ad12079c27ff_7 e
example : tests check_ad12079c27ff_7 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
