import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第三十八条（节选）　（三）大型户外广告，是指实物载体任一边长大于等于四米或者单面面积大于等于十平方米的户外广告。
分项释义同一对象核对
-/
def check_25818a237a10_38 : Rule :=
  ⟨"大型户外广告", "实物载体任一边长大于等于四米或者单面面积大于等于十平方米", "户外广告", none⟩
theorem rule_25818a237a10_38 (e : Evidence) :
    positive (review check_25818a237a10_38 e) ↔ confirmed check_25818a237a10_38 e :=
  positive_iff check_25818a237a10_38 e
example : tests check_25818a237a10_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
