import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第四十九条（节选）　常务委员会法制工作委员会可以对有关地方性法规具体问题的询问进行研究、予以答复，
对字限定与同案行为核对
-/
def check_5754e60f6ea6_49 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究、予以答复"⟩
theorem rule_5754e60f6ea6_49 (e : Evidence) :
    review check_5754e60f6ea6_49 e = .matched ↔ confirmed check_5754e60f6ea6_49 e :=
  matched_iff check_5754e60f6ea6_49 e
example : tests check_5754e60f6ea6_49 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第十八条（节选）　产生大气污染物的排污单位委托他人处置大气污染物的，应当对受托方的主体资格和技术能力进行核实，
对字限定与同案行为核对
-/
def check_cb3c27fdc79d_18 : Rule :=
  ⟨"产生大气污染物的排污单位委托他人处置大气污染物的，", false, .regarding, "受托方的主体资格和技术能力", "进行", "核实"⟩
theorem rule_cb3c27fdc79d_18 (e : Evidence) :
    review check_cb3c27fdc79d_18 e = .matched ↔ confirmed check_cb3c27fdc79d_18 e :=
  matched_iff check_cb3c27fdc79d_18 e
example : tests check_cb3c27fdc79d_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
