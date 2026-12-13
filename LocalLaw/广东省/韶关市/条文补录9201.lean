import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三条（节选）　本条例所称的文明行为，是指遵守宪法和法律法规，践行社会主义核心价值观，符合社会主义道德要求，遵循公序良俗，引领社会风尚和文明进步的言行举止。
术语与末尾属类同一对象核对
-/
def check_f2c5ccbe066d_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律法规，践行社会主义核心价值观，符合社会主义道德要求，遵循公序良俗，引领社会风尚和文明进步", "言行举止", none⟩
theorem rule_f2c5ccbe066d_3 (e : Evidence) :
    positive (review check_f2c5ccbe066d_3 e) ↔ confirmed check_f2c5ccbe066d_3 e :=
  positive_iff check_f2c5ccbe066d_3 e
example : tests check_f2c5ccbe066d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第三条（节选）　本条例所称珠玑古巷是指南雄市行政区域内，由珠玑古巷本体和珠玑古巷人生产生活形成的古驿道、古建筑、历史建筑、文物、非物质文化遗产等历史文化资源的集合体。
术语与末尾属类同一对象核对
-/
def check_53ddcadd0308_3 : Rule :=
  ⟨"珠玑古巷", "南雄市行政区域内，由珠玑古巷本体和珠玑古巷人生产生活形成的古驿道、古建筑、历史建筑、文物、非物质文化遗产等历史文化资源", "集合体", none⟩
theorem rule_53ddcadd0308_3 (e : Evidence) :
    positive (review check_53ddcadd0308_3 e) ↔ confirmed check_53ddcadd0308_3 e :=
  positive_iff check_53ddcadd0308_3 e
example : tests check_53ddcadd0308_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第二十一条（节选）　本条例所称秸秆，是指水稻、玉米、油菜、花生、甘蔗以及其他具有地上茎秆的植物茎叶。
术语与末尾属类同一对象核对
-/
def check_3abda6679910_21 : Rule :=
  ⟨"秸秆", "水稻、玉米、油菜、花生、甘蔗以及其他具有地上茎秆", "植物茎叶", none⟩
theorem rule_3abda6679910_21 (e : Evidence) :
    positive (review check_3abda6679910_21 e) ↔ confirmed check_3abda6679910_21 e :=
  positive_iff check_3abda6679910_21 e
example : tests check_3abda6679910_21 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
