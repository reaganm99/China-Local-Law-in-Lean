import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第五十条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_a4f0c10d137c_50 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_a4f0c10d137c_50 (e : Evidence) :
    review check_a4f0c10d137c_50 e = .matched ↔ confirmed check_a4f0c10d137c_50 e :=
  matched_iff check_a4f0c10d137c_50 e
example : tests check_a4f0c10d137c_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第十四条（节选）　农贸市场开办者应当与场内经营者签订书面合同，
与字限定与同案行为核对
-/
def check_c4557adc36ee_14 : Rule :=
  ⟨"农贸市场开办者", false, .withParty, "场内经营者", "签订", "书面合同"⟩
theorem rule_c4557adc36ee_14 (e : Evidence) :
    review check_c4557adc36ee_14 e = .matched ↔ confirmed check_c4557adc36ee_14 e :=
  matched_iff check_c4557adc36ee_14 e
example : tests check_c4557adc36ee_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关单位应当在人员密集的公共场所设立展示和纪念设施，
在字限定与同案行为核对
-/
def check_d2315485ce1c_23 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关单位", false, .setting, "人员密集的公共场所", "设立", "展示和纪念设施"⟩
theorem rule_d2315485ce1c_23 (e : Evidence) :
    review check_d2315485ce1c_23 e = .matched ↔ confirmed check_d2315485ce1c_23 e :=
  matched_iff check_d2315485ce1c_23 e
example : tests check_d2315485ce1c_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第十四条（节选）　苏仙岭―万华岩风景名胜区管理机构应当对苏仙岭―万华岩风景名胜区内的古树名木建立档案，
对字限定与同案行为核对
-/
def check_2e11101802d3_14 : Rule :=
  ⟨"苏仙岭―万华岩风景名胜区管理机构", false, .regarding, "苏仙岭―万华岩风景名胜区内的古树名木", "建立", "档案"⟩
theorem rule_2e11101802d3_14 (e : Evidence) :
    review check_2e11101802d3_14 e = .matched ↔ confirmed check_2e11101802d3_14 e :=
  matched_iff check_2e11101802d3_14 e
example : tests check_2e11101802d3_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第二十三条（节选）　苏仙岭―万华岩风景名胜区管理机构应当对苏仙岭―万华岩风景名胜区内的项目建设进行监督。
对字限定与同案行为核对
-/
def check_2e11101802d3_23 : Rule :=
  ⟨"苏仙岭―万华岩风景名胜区管理机构", false, .regarding, "苏仙岭―万华岩风景名胜区内的项目建设", "进行", "监督"⟩
theorem rule_2e11101802d3_23 (e : Evidence) :
    review check_2e11101802d3_23 e = .matched ↔ confirmed check_2e11101802d3_23 e :=
  matched_iff check_2e11101802d3_23 e
example : tests check_2e11101802d3_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
