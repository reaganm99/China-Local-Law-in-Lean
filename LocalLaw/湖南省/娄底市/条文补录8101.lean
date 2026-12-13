import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第五十条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究、予以答复，
对字限定与同案行为核对
-/
def check_c7b1e84ae1de_50 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究、予以答复"⟩
theorem rule_c7b1e84ae1de_50 (e : Evidence) :
    review check_c7b1e84ae1de_50 e = .matched ↔ confirmed check_c7b1e84ae1de_50 e :=
  matched_iff check_c7b1e84ae1de_50 e
example : tests check_c7b1e84ae1de_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十三条（节选）　湄江风景名胜区内地质公园、湿地公园、旅游区、生态旅游示范区等专项规划的编制或者修改应当与湄江风景名胜区总体规划相协调。
与字限定与同案行为核对
-/
def check_b65071f4cc50_13 : Rule :=
  ⟨"湄江风景名胜区内地质公园、湿地公园、旅游区、生态旅游示范区等专项规划的编制或者修改", false, .withParty, "湄江风景名胜区总体规划", "相协调", ""⟩
theorem rule_b65071f4cc50_13 (e : Evidence) :
    review check_b65071f4cc50_13 e = .matched ↔ confirmed check_b65071f4cc50_13 e :=
  matched_iff check_b65071f4cc50_13 e
example : tests check_b65071f4cc50_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第三十四条（节选）　湄江风景名胜区管理机构应当与经营者签订合同，
与字限定与同案行为核对
-/
def check_b65071f4cc50_34 : Rule :=
  ⟨"湄江风景名胜区管理机构", false, .withParty, "经营者", "签订", "合同"⟩
theorem rule_b65071f4cc50_34 (e : Evidence) :
    review check_b65071f4cc50_34 e = .matched ↔ confirmed check_b65071f4cc50_34 e :=
  matched_iff check_b65071f4cc50_34 e
example : tests check_b65071f4cc50_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
