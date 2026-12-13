import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第八十六条（节选）　本条例所称公共收入，是指利用业主共有部分产生的收入。
术语与末尾属类同一对象核对
-/
def check_b8e68550ffb2_86 : Rule :=
  ⟨"公共收入", "利用业主共有部分产生", "收入", none⟩
theorem rule_b8e68550ffb2_86 (e : Evidence) :
    positive (review check_b8e68550ffb2_86 e) ↔ confirmed check_b8e68550ffb2_86 e :=
  positive_iff check_b8e68550ffb2_86 e
example : tests check_b8e68550ffb2_86 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第五十九条（节选）　（一）养老服务机构，是指依法设立的养老机构、居家养老服务机构，以及经营范围和组织章程中包含养老服务内容的主体。
分项释义同一对象核对
-/
def check_6849e1409f67_59 : Rule :=
  ⟨"养老服务机构", "依法设立的养老机构、居家养老服务机构，以及经营范围和组织章程中包含养老服务内容", "主体", none⟩
theorem rule_6849e1409f67_59 (e : Evidence) :
    positive (review check_6849e1409f67_59 e) ↔ confirmed check_6849e1409f67_59 e :=
  positive_iff check_6849e1409f67_59 e
example : tests check_6849e1409f67_59 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
