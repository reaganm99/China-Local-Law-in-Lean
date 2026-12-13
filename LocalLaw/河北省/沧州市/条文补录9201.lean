import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第三条（节选）　道路停车泊位，是指在城市道路上依法设置的供社会公众停放机动车的停车空间，包含车行道、人行道和临街建筑退线区域的停车泊位。
术语与末尾属类同一对象核对
-/
def check_86ce3c6480e9_3 : Rule :=
  ⟨"道路停车泊位", "在城市道路上依法设置的供社会公众停放机动车的停车空间，包含车行道、人行道和临街建筑退线区域", "停车泊位", none⟩
theorem rule_86ce3c6480e9_3 (e : Evidence) :
    positive (review check_86ce3c6480e9_3 e) ↔ confirmed check_86ce3c6480e9_3 e :=
  positive_iff check_86ce3c6480e9_3 e
example : tests check_86ce3c6480e9_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法、法律法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、弘扬时代新风、推动社会进步的行为。
术语与末尾属类同一对象核对
-/
def check_70fe7d2fcdf7_3 : Rule :=
  ⟨"文明行为", "遵守宪法、法律法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、弘扬时代新风、推动社会进步", "行为", none⟩
theorem rule_70fe7d2fcdf7_3 (e : Evidence) :
    positive (review check_70fe7d2fcdf7_3 e) ↔ confirmed check_70fe7d2fcdf7_3 e :=
  positive_iff check_70fe7d2fcdf7_3 e
example : tests check_70fe7d2fcdf7_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
