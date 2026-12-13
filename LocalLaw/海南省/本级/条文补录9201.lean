import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第二条（节选）　本规定所称的质询案，是指代表团或者代表在省人民代表大会会议期间、省人大常委会组成人员在省人大常委会会议期间，依法对省人民政府及其所属工作部门、省高级人民法院、海南中级人民法院、洋浦经济开发区的人民法院、省人民检察院及其海南分院、洋浦经济开发区的检察院就有关事项提出书面质问并要求答复的提案。
术语与末尾属类同一对象核对
-/
def check_f3291d371061_2 : Rule :=
  ⟨"质询案", "代表团或者代表在省人民代表大会会议期间、省人大常委会组成人员在省人大常委会会议期间，依法对省人民政府及其所属工作部门、省高级人民法院、海南中级人民法院、洋浦经济开发区的人民法院、省人民检察院及其海南分院、洋浦经济开发区的检察院就有关事项提出书面质问并要求答复", "提案", none⟩
theorem rule_f3291d371061_2 (e : Evidence) :
    positive (review check_f3291d371061_2 e) ↔ confirmed check_f3291d371061_2 e :=
  positive_iff check_f3291d371061_2 e
example : tests check_f3291d371061_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第二条（节选）　地方志书，是指全面系统、客观地记述本行政区域自然、政治、经济、文化和社会的历史与现状的资料性文献。
术语与末尾属类同一对象核对
-/
def check_2cb58eb95cb1_2 : Rule :=
  ⟨"地方志书", "全面系统、客观地记述本行政区域自然、政治、经济、文化和社会的历史与现状", "资料性文献", none⟩
theorem rule_2cb58eb95cb1_2 (e : Evidence) :
    positive (review check_2cb58eb95cb1_2 e) ↔ confirmed check_2cb58eb95cb1_2 e :=
  positive_iff check_2cb58eb95cb1_2 e
example : tests check_2cb58eb95cb1_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二条（节选）　本条例所称多元化解纠纷，是指通过和解、调解、行政裁决、行政复议、仲裁、诉讼等多种途径，构建有机衔接、协调联动的化解纠纷机制，便捷、高效地化解当事人之间的纠纷。
术语与末尾属类同一对象核对
-/
def check_efdd6ec6e3bf_2 : Rule :=
  ⟨"多元化解纠纷", "通过和解、调解、行政裁决、行政复议、仲裁、诉讼等多种途径，构建有机衔接、协调联动的化解纠纷机制，便捷、高效地化解当事人之间", "纠纷", none⟩
theorem rule_efdd6ec6e3bf_2 (e : Evidence) :
    positive (review check_efdd6ec6e3bf_2 e) ↔ confirmed check_efdd6ec6e3bf_2 e :=
  positive_iff check_efdd6ec6e3bf_2 e
example : tests check_efdd6ec6e3bf_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三条（节选）　本办法所称的农村集体经济组织，是指建立在土地等主要生产资料劳动群众集体所有基础上的农村合作经济组织，包括经济合作社和经济合作联社。
释义及其明列示例核对
-/
def check_12f4262db827_3 : Rule :=
  ⟨"农村集体经济组织", "建立在土地等主要生产资料劳动群众集体所有基础上", "农村合作经济组织", some "经济合作社和经济合作联社"⟩
theorem rule_12f4262db827_3 (e : Evidence) :
    positive (review check_12f4262db827_3 e) ↔ confirmed check_12f4262db827_3 e :=
  positive_iff check_12f4262db827_3 e
example : tests check_12f4262db827_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二条（节选）　本条例所称国际船舶，是指在海南自由贸易港登记的航行国际航线的船舶。
术语与末尾属类同一对象核对
-/
def check_b4a055744cc3_2 : Rule :=
  ⟨"国际船舶", "在海南自由贸易港登记的航行国际航线", "船舶", none⟩
theorem rule_b4a055744cc3_2 (e : Evidence) :
    positive (review check_b4a055744cc3_2 e) ↔ confirmed check_b4a055744cc3_2 e :=
  positive_iff check_b4a055744cc3_2 e
example : tests check_b4a055744cc3_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
