import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第三条（节选）　本条例所称青海湖流域，是指青海湖和注入青海湖的布哈河、乌哈阿兰河、沙柳河、哈尔盖河、黑马河及其他河流的集水区。
术语与末尾属类同一对象核对
-/
def check_4ca40e61779d_3 : Rule :=
  ⟨"青海湖流域", "青海湖和注入青海湖的布哈河、乌哈阿兰河、沙柳河、哈尔盖河、黑马河及其他河流", "集水区", none⟩
theorem rule_4ca40e61779d_3 (e : Evidence) :
    positive (review check_4ca40e61779d_3 e) ↔ confirmed check_4ca40e61779d_3 e :=
  positive_iff check_4ca40e61779d_3 e
example : tests check_4ca40e61779d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第三条（节选）　行政事业性国有资产，是指由行政事业单位占有、使用的，依法确认为国家所有，能以货币计量的各种经济资源。
术语与末尾属类同一对象核对
-/
def check_cf03917619ca_3 : Rule :=
  ⟨"行政事业性国有资产", "由行政事业单位占有、使用的，依法确认为国家所有，能以货币计量", "各种经济资源", none⟩
theorem rule_cf03917619ca_3 (e : Evidence) :
    positive (review check_cf03917619ca_3 e) ↔ confirmed check_cf03917619ca_3 e :=
  positive_iff check_cf03917619ca_3 e
example : tests check_cf03917619ca_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第二条（节选）　本规定所称代表议案，是指县级以上地方各级人民代表大会举行会议时，代表１０人以上联名在规定的时间内提出的属于本级人民代表大会职权范围内的议事原案。
术语与末尾属类同一对象核对
-/
def check_19b73bc83fbb_2 : Rule :=
  ⟨"代表议案", "县级以上地方各级人民代表大会举行会议时，代表１０人以上联名在规定的时间内提出的属于本级人民代表大会职权范围内", "议事原案", none⟩
theorem rule_19b73bc83fbb_2 (e : Evidence) :
    positive (review check_19b73bc83fbb_2 e) ↔ confirmed check_19b73bc83fbb_2 e :=
  positive_iff check_19b73bc83fbb_2 e
example : tests check_19b73bc83fbb_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第三条（节选）　本办法所称农村牧区土地，是指农牧民集体所有和国家所有依法由农牧民集体使用的耕地、林地、草地，以及其他依法用于农牧业的土地。
术语与末尾属类同一对象核对
-/
def check_3f743455ffc4_3 : Rule :=
  ⟨"农村牧区土地", "农牧民集体所有和国家所有依法由农牧民集体使用的耕地、林地、草地，以及其他依法用于农牧业", "土地", none⟩
theorem rule_3f743455ffc4_3 (e : Evidence) :
    positive (review check_3f743455ffc4_3 e) ↔ confirmed check_3f743455ffc4_3 e :=
  positive_iff check_3f743455ffc4_3 e
example : tests check_3f743455ffc4_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第三条（节选）　本条例所称河长制湖长制，是指在各级行政区域设立总河长湖长，在各河湖设立责任河长湖长，负责组织领导和统筹协调水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等工作的机制。
术语与末尾属类同一对象核对
-/
def check_64ca5f05315d_3 : Rule :=
  ⟨"河长制湖长制", "在各级行政区域设立总河长湖长，在各河湖设立责任河长湖长，负责组织领导和统筹协调水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等工作", "机制", none⟩
theorem rule_64ca5f05315d_3 (e : Evidence) :
    positive (review check_64ca5f05315d_3 e) ↔ confirmed check_64ca5f05315d_3 e :=
  positive_iff check_64ca5f05315d_3 e
example : tests check_64ca5f05315d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十六条（节选）　建设工程中介服务机构，是指为建设工程提供监理、造价咨询、施工图设计文件审查、质量检测、招标代理等有偿服务的单位。
术语与末尾属类同一对象核对
-/
def check_37664d9b87a1_16 : Rule :=
  ⟨"建设工程中介服务机构", "为建设工程提供监理、造价咨询、施工图设计文件审查、质量检测、招标代理等有偿服务", "单位", none⟩
theorem rule_37664d9b87a1_16 (e : Evidence) :
    positive (review check_37664d9b87a1_16 e) ↔ confirmed check_37664d9b87a1_16 e :=
  positive_iff check_37664d9b87a1_16 e
example : tests check_37664d9b87a1_16 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三条（节选）　本条例所称高速公路，是指符合国家公路工程技术标准，经验收合格并向社会公告，专供汽车分向分车道行驶并应全部控制出入的多车道公路。
术语与末尾属类同一对象核对
-/
def check_32250ed8d37c_3 : Rule :=
  ⟨"高速公路", "符合国家公路工程技术标准，经验收合格并向社会公告，专供汽车分向分车道行驶并应全部控制出入", "多车道公路", none⟩
theorem rule_32250ed8d37c_3 (e : Evidence) :
    positive (review check_32250ed8d37c_3 e) ↔ confirmed check_32250ed8d37c_3 e :=
  positive_iff check_32250ed8d37c_3 e
example : tests check_32250ed8d37c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
