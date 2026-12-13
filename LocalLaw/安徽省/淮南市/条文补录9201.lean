import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第三十七条（节选）　（一）专名是指地名中表示指称的地理实体专有属性的名称部分；
分项释义同一对象核对
-/
def check_d817c29c4d9b_37 : Rule :=
  ⟨"专名", "地名中表示指称的地理实体专有属性", "名称部分", none⟩
theorem rule_d817c29c4d9b_37 (e : Evidence) :
    positive (review check_d817c29c4d9b_37 e) ↔ confirmed check_d817c29c4d9b_37 e :=
  positive_iff check_d817c29c4d9b_37 e
example : tests check_d817c29c4d9b_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
