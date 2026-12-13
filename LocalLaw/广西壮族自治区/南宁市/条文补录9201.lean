import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第三十二条（节选）　（一）会展业，是指通过举办会展活动，促进贸易、科技、旅游、文化、体育、教育等领域发展的综合性产业。
分项释义同一对象核对
-/
def check_b283db976a91_32 : Rule :=
  ⟨"会展业", "通过举办会展活动，促进贸易、科技、旅游、文化、体育、教育等领域发展", "综合性产业", none⟩
theorem rule_b283db976a91_32 (e : Evidence) :
    positive (review check_b283db976a91_32 e) ↔ confirmed check_b283db976a91_32 e :=
  positive_iff check_b283db976a91_32 e
example : tests check_b283db976a91_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第三条（节选）　道路停车位，是指依法在城市道路上设置的供车辆临时停放的车位，包括车行道停车位和人行道停车位。
释义及其明列示例核对
-/
def check_22daafd5699d_3 : Rule :=
  ⟨"道路停车位", "依法在城市道路上设置的供车辆临时停放", "车位", some "车行道停车位和人行道停车位"⟩
theorem rule_22daafd5699d_3 (e : Evidence) :
    positive (review check_22daafd5699d_3 e) ↔ confirmed check_22daafd5699d_3 e :=
  positive_iff check_22daafd5699d_3 e
example : tests check_22daafd5699d_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第三十九条（节选）　二次供水，是指将来自城市公共供水或者自建设施供水管道的水贮存、加压，通过管道再供用户或者自用的形式提供用水。
术语与末尾属类同一对象核对
-/
def check_517714ca337b_39 : Rule :=
  ⟨"二次供水", "将来自城市公共供水或者自建设施供水管道的水贮存、加压，通过管道再供用户或者自用", "形式提供用水", none⟩
theorem rule_517714ca337b_39 (e : Evidence) :
    positive (review check_517714ca337b_39 e) ↔ confirmed check_517714ca337b_39 e :=
  positive_iff check_517714ca337b_39 e
example : tests check_517714ca337b_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第三条（节选）　本条例所称城市轨道交通，是指地铁、轻轨、有轨电车等采用专用轨道导向运行的城市公共客运交通系统。
术语与末尾属类同一对象核对
-/
def check_809b243de5be_3 : Rule :=
  ⟨"城市轨道交通", "地铁、轻轨、有轨电车等采用专用轨道导向运行", "城市公共客运交通系统", none⟩
theorem rule_809b243de5be_3 (e : Evidence) :
    positive (review check_809b243de5be_3 e) ↔ confirmed check_809b243de5be_3 e :=
  positive_iff check_809b243de5be_3 e
example : tests check_809b243de5be_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三条（节选）　本条例所称电动自行车，是指以车载电池为能源，实现电助动、电驱动功能的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_35a80e532b79_3 : Rule :=
  ⟨"电动自行车", "以车载电池为能源，实现电助动、电驱动功能", "两轮自行车", none⟩
theorem rule_35a80e532b79_3 (e : Evidence) :
    positive (review check_35a80e532b79_3 e) ↔ confirmed check_35a80e532b79_3 e :=
  positive_iff check_35a80e532b79_3 e
example : tests check_35a80e532b79_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第六十四条（节选）　（二）城市快速路，是指中央分隔、全部控制出入、控制出入口间距及形式，单向具有双车道或者多车道，并设有配套的交通安全与管理设施的城市道路。
分项释义同一对象核对
-/
def check_c0ea741b3101_64 : Rule :=
  ⟨"城市快速路", "中央分隔、全部控制出入、控制出入口间距及形式，单向具有双车道或者多车道，并设有配套的交通安全与管理设施", "城市道路", none⟩
theorem rule_c0ea741b3101_64 (e : Evidence) :
    positive (review check_c0ea741b3101_64 e) ↔ confirmed check_c0ea741b3101_64 e :=
  positive_iff check_c0ea741b3101_64 e
example : tests check_c0ea741b3101_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
