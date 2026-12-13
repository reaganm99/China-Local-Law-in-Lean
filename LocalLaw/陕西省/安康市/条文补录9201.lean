import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第四十七条（节选）　（一）居家养老服务机构，是指由政府、社会组织、企业和个人为居家老年人提供助餐、助浴、助洁、助急、助医等养老服务的机构。
分项释义同一对象核对
-/
def check_7b9186209e1a_47 : Rule :=
  ⟨"居家养老服务机构", "由政府、社会组织、企业和个人为居家老年人提供助餐、助浴、助洁、助急、助医等养老服务", "机构", none⟩
theorem rule_7b9186209e1a_47 (e : Evidence) :
    positive (review check_7b9186209e1a_47 e) ↔ confirmed check_7b9186209e1a_47 e :=
  positive_iff check_7b9186209e1a_47 e
example : tests check_7b9186209e1a_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第五十四条（节选）　本条例所称汉江支流是指本市行政区域内子午河、池河、任河、岚河、月河、黄洋河、坝河、旬河、白石河、南江河等一级支流以及其他直接或者间接流入汉江的河流。
术语与末尾属类同一对象核对
-/
def check_cd8b0bce80e4_54 : Rule :=
  ⟨"汉江支流", "本市行政区域内子午河、池河、任河、岚河、月河、黄洋河、坝河、旬河、白石河、南江河等一级支流以及其他直接或者间接流入汉江", "河流", none⟩
theorem rule_cd8b0bce80e4_54 (e : Evidence) :
    positive (review check_cd8b0bce80e4_54 e) ↔ confirmed check_cd8b0bce80e4_54 e :=
  positive_iff check_cd8b0bce80e4_54 e
example : tests check_cd8b0bce80e4_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
