import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第四十八条（节选）　法制工作委员会或者有关委员会可以对有关地方性法规具体问题的询问进行研究答复，
对字限定与同案行为核对
-/
def check_fa6f03e0910b_48 : Rule :=
  ⟨"法制工作委员会或者有关委员会", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究答复"⟩
theorem rule_fa6f03e0910b_48 (e : Evidence) :
    review check_fa6f03e0910b_48 e = .matched ↔ confirmed check_fa6f03e0910b_48 e :=
  matched_iff check_fa6f03e0910b_48 e
example : tests check_fa6f03e0910b_48 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第十七条（节选）　县（区）、乡（镇）人民政府、街道办事处应当对流动摊点进行综合整治，
对字限定与同案行为核对
-/
def check_4811a425e0f0_17 : Rule :=
  ⟨"县（区）、乡（镇）人民政府、街道办事处", false, .regarding, "流动摊点", "进行", "综合整治"⟩
theorem rule_4811a425e0f0_17 (e : Evidence) :
    review check_4811a425e0f0_17 e = .matched ↔ confirmed check_4811a425e0f0_17 e :=
  matched_iff check_4811a425e0f0_17 e
example : tests check_4811a425e0f0_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
