import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第七十六条（节选）　养老机构，是指依法登记并在民政部门备案的为老年人提供集中居住和照料服务的机构。
术语与末尾属类同一对象核对
-/
def check_b2f8fe3a0bd9_76 : Rule :=
  ⟨"养老机构", "依法登记并在民政部门备案的为老年人提供集中居住和照料服务", "机构", none⟩
theorem rule_b2f8fe3a0bd9_76 (e : Evidence) :
    positive (review check_b2f8fe3a0bd9_76 e) ↔ confirmed check_b2f8fe3a0bd9_76 e :=
  positive_iff check_b2f8fe3a0bd9_76 e
example : tests check_b2f8fe3a0bd9_76 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第三条（节选）　本条例所称秸秆，是指水稻、大（小）麦、玉米、油菜、大豆、棉花以及其他农作物收获籽实后的剩余部分。
术语与末尾属类同一对象核对
-/
def check_d2944538e56a_3 : Rule :=
  ⟨"秸秆", "水稻、大（小）麦、玉米、油菜、大豆、棉花以及其他农作物收获籽实后", "剩余部分", none⟩
theorem rule_d2944538e56a_3 (e : Evidence) :
    positive (review check_d2944538e56a_3 e) ↔ confirmed check_d2944538e56a_3 e :=
  positive_iff check_d2944538e56a_3 e
example : tests check_d2944538e56a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、装饰装修、建（构）筑物拆除、绿化施工和养护、物料运输和堆放、道路养护和保洁等活动中产生的粉尘颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_7cea6337b33b_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、装饰装修、建（构）筑物拆除、绿化施工和养护、物料运输和堆放、道路养护和保洁等活动中产生的粉尘颗粒物对大气环境造成", "污染", none⟩
theorem rule_7cea6337b33b_3 (e : Evidence) :
    positive (review check_7cea6337b33b_3 e) ↔ confirmed check_7cea6337b33b_3 e :=
  positive_iff check_7cea6337b33b_3 e
example : tests check_7cea6337b33b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第四十七条（节选）　本条例所称商业综合体，是指集购物、住宿、餐饮、娱乐、展览、交通枢纽等两种或者两种以上功能于一体的单体建筑和通过地下连片车库、地下连片商业空间、下沉式广场、连廊等方式连接的多栋商业建筑组合体。
术语与末尾属类同一对象核对
-/
def check_95551916b0be_47 : Rule :=
  ⟨"商业综合体", "集购物、住宿、餐饮、娱乐、展览、交通枢纽等两种或者两种以上功能于一体的单体建筑和通过地下连片车库、地下连片商业空间、下沉式广场、连廊等方式连接", "多栋商业建筑组合体", none⟩
theorem rule_95551916b0be_47 (e : Evidence) :
    positive (review check_95551916b0be_47 e) ↔ confirmed check_95551916b0be_47 e :=
  positive_iff check_95551916b0be_47 e
example : tests check_95551916b0be_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三条（节选）　本条例所称饮用水，是指从水源地集中取水，经供水单位处理后，通过供水管网及其附属设施向单位和居民提供的符合生活饮用水标准的自来水。
术语与末尾属类同一对象核对
-/
def check_10e8fa9cbdc0_3 : Rule :=
  ⟨"饮用水", "从水源地集中取水，经供水单位处理后，通过供水管网及其附属设施向单位和居民提供的符合生活饮用水标准", "自来水", none⟩
theorem rule_10e8fa9cbdc0_3 (e : Evidence) :
    positive (review check_10e8fa9cbdc0_3 e) ↔ confirmed check_10e8fa9cbdc0_3 e :=
  positive_iff check_10e8fa9cbdc0_3 e
example : tests check_10e8fa9cbdc0_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
