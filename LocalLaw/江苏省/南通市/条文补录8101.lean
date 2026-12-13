import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第三十四条（节选）　供水、供电、供气、供热、通信等公用企事业单位应当为市场主体提供安全、便捷、稳定、价格合理的标准化服务。
为字限定与同案行为核对
-/
def check_2def7840c361_34 : Rule :=
  ⟨"供水、供电、供气、供热、通信等公用企事业单位", false, .forParty, "市场主体", "提供", "安全、便捷、稳定、价格合理的标准化服务"⟩
theorem rule_2def7840c361_34 (e : Evidence) :
    review check_2def7840c361_34 e = .matched ↔ confirmed check_2def7840c361_34 e :=
  matched_iff check_2def7840c361_34 e
example : tests check_2def7840c361_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第二十条（节选）　主席团可以向市人民代表大会提出地方性法规案，
向字限定与同案行为核对
-/
def check_87603b381bc0_20 : Rule :=
  ⟨"主席团", true, .toward, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_87603b381bc0_20 (e : Evidence) :
    review check_87603b381bc0_20 e = .matched ↔ confirmed check_87603b381bc0_20 e :=
  matched_iff check_87603b381bc0_20 e
example : tests check_87603b381bc0_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十六条（节选）　法制工作委员会可以对有关地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_87603b381bc0_66 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_87603b381bc0_66 (e : Evidence) :
    review check_87603b381bc0_66 e = .matched ↔ confirmed check_87603b381bc0_66 e :=
  matched_iff check_87603b381bc0_66 e
example : tests check_87603b381bc0_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
