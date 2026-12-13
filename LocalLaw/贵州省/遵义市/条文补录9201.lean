import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第三条（节选）　湘江干流，是指自湘江发源地汇川区毛石镇乐遥村白云台三皮枧流经中心城区至河口播州区铁厂镇三星村汇入乌江干流的河段；
术语与末尾属类同一对象核对
-/
def check_1c72648fcff6_3 : Rule :=
  ⟨"湘江干流", "自湘江发源地汇川区毛石镇乐遥村白云台三皮枧流经中心城区至河口播州区铁厂镇三星村汇入乌江干流", "河段", none⟩
theorem rule_1c72648fcff6_3 (e : Evidence) :
    positive (review check_1c72648fcff6_3 e) ↔ confirmed check_1c72648fcff6_3 e :=
  positive_iff check_1c72648fcff6_3 e
example : tests check_1c72648fcff6_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
