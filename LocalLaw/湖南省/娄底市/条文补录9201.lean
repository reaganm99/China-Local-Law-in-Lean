import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文节选
第三条（节选）　（二）大型户外广告，是指任一边边长大于等于四米或者单面面积大于等于十平方米的户外广告。
分项释义同一对象核对
-/
def check_e8a57e1c866d_3 : Rule :=
  ⟨"大型户外广告", "任一边边长大于等于四米或者单面面积大于等于十平方米", "户外广告", none⟩
theorem rule_e8a57e1c866d_3 (e : Evidence) :
    positive (review check_e8a57e1c866d_3 e) ↔ confirmed check_e8a57e1c866d_3 e :=
  positive_iff check_e8a57e1c866d_3 e
example : tests check_e8a57e1c866d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
