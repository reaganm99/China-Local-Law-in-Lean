import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二条（节选）　本条例所称革命老区，是指第二次国内革命战争和抗日战争时期在中国共产党领导下建立和发展起来的革命老根据地。
术语与末尾属类同一对象核对
-/
def check_c07c8100ec8d_2 : Rule :=
  ⟨"革命老区", "第二次国内革命战争和抗日战争时期在中国共产党领导下建立和发展起来", "革命老根据地", none⟩
theorem rule_c07c8100ec8d_2 (e : Evidence) :
    positive (review check_c07c8100ec8d_2 e) ↔ confirmed check_c07c8100ec8d_2 e :=
  positive_iff check_c07c8100ec8d_2 e
example : tests check_c07c8100ec8d_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第四十一条（节选）　本条例所称信息化，是指充分利用信息技术，开发利用信息资源，促进信息交流和知识共享，提高经济增长质量，推动经济社会发展转型的历史进程。
术语与末尾属类同一对象核对
-/
def check_fc111b2819ed_41 : Rule :=
  ⟨"信息化", "充分利用信息技术，开发利用信息资源，促进信息交流和知识共享，提高经济增长质量，推动经济社会发展转型", "历史进程", none⟩
theorem rule_fc111b2819ed_41 (e : Evidence) :
    positive (review check_fc111b2819ed_41 e) ↔ confirmed check_fc111b2819ed_41 e :=
  positive_iff check_fc111b2819ed_41 e
example : tests check_fc111b2819ed_41 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第三条（节选）　本条例所称农村集体经济组织是指本省乡（镇）经济联合总社、村经济联合社、组经济合作社以及其他名称的以生产资料集体所有的形式组成的独立核算的经济组织。
术语与末尾属类同一对象核对
-/
def check_bf2ee9bb75b2_3 : Rule :=
  ⟨"农村集体经济组织", "本省乡（镇）经济联合总社、村经济联合社、组经济合作社以及其他名称的以生产资料集体所有的形式组成的独立核算", "经济组织", none⟩
theorem rule_bf2ee9bb75b2_3 (e : Evidence) :
    positive (review check_bf2ee9bb75b2_3 e) ↔ confirmed check_bf2ee9bb75b2_3 e :=
  positive_iff check_bf2ee9bb75b2_3 e
example : tests check_bf2ee9bb75b2_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第八十四条（节选）　入网食品生产经营者，是指通过第三方平台或者自建的网站进行交易的食品生产经营者。
术语与末尾属类同一对象核对
-/
def check_73230c315ebb_84 : Rule :=
  ⟨"入网食品生产经营者", "通过第三方平台或者自建的网站进行交易", "食品生产经营者", none⟩
theorem rule_73230c315ebb_84 (e : Evidence) :
    positive (review check_73230c315ebb_84 e) ↔ confirmed check_73230c315ebb_84 e :=
  positive_iff check_73230c315ebb_84 e
example : tests check_73230c315ebb_84 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
