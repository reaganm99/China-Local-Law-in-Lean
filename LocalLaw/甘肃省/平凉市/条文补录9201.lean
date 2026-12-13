import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第三条（节选）　本条例所称古树，是指树龄在一百年以上的树木；
术语与末尾属类同一对象核对
-/
def check_a498fa4a2b5b_3 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", none⟩
theorem rule_a498fa4a2b5b_3 (e : Evidence) :
    positive (review check_a498fa4a2b5b_3 e) ↔ confirmed check_a498fa4a2b5b_3 e :=
  positive_iff check_a498fa4a2b5b_3 e
example : tests check_a498fa4a2b5b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第三条（节选）　本条例所称扬尘污染，是指建设工程施工、矿产资源开发、道路运输、物料堆放、城市绿化和城市道路清扫保洁等活动，以及裸露地面产生的一定粒径颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_73e2ce57868f_3 : Rule :=
  ⟨"扬尘污染", "建设工程施工、矿产资源开发、道路运输、物料堆放、城市绿化和城市道路清扫保洁等活动，以及裸露地面产生的一定粒径颗粒物对大气环境造成", "污染", none⟩
theorem rule_73e2ce57868f_3 (e : Evidence) :
    positive (review check_73e2ce57868f_3 e) ↔ confirmed check_73e2ce57868f_3 e :=
  positive_iff check_73e2ce57868f_3 e
example : tests check_73e2ce57868f_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
