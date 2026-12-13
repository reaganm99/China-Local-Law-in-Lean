import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第五十二条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_75fba41cc3e6_52 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_75fba41cc3e6_52 (e : Evidence) :
    review check_75fba41cc3e6_52 e = .matched ↔ confirmed check_75fba41cc3e6_52 e :=
  matched_iff check_75fba41cc3e6_52 e
example : tests check_75fba41cc3e6_52 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第二十五条（节选）　邵水流域县级以上人民政府水行政主管部门应当对流域内泄洪闸、冲沙闸等进行定期维护，
对字限定与同案行为核对
-/
def check_324d4842daa0_25 : Rule :=
  ⟨"邵水流域县级以上人民政府水行政主管部门", false, .regarding, "流域内泄洪闸、冲沙闸等", "进行", "定期维护"⟩
theorem rule_324d4842daa0_25 (e : Evidence) :
    review check_324d4842daa0_25 e = .matched ↔ confirmed check_324d4842daa0_25 e :=
  matched_iff check_324d4842daa0_25 e
example : tests check_324d4842daa0_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
