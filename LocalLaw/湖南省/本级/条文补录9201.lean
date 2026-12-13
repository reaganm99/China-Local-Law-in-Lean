import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四十八条（节选）　拆除工程，是指对城市规划区内三层以上建筑物或者高大构筑物实施拆除的工程。
术语与末尾属类同一对象核对
-/
def check_c7d028f60503_48 : Rule :=
  ⟨"拆除工程", "对城市规划区内三层以上建筑物或者高大构筑物实施拆除", "工程", none⟩
theorem rule_c7d028f60503_48 (e : Evidence) :
    positive (review check_c7d028f60503_48 e) ↔ confirmed check_c7d028f60503_48 e :=
  positive_iff check_c7d028f60503_48 e
example : tests check_c7d028f60503_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第二条（节选）　本条例所称散居少数民族，是指本省行政区域内居住在民族自治地方以外的少数民族。
术语与末尾属类同一对象核对
-/
def check_1f3a8252a692_2 : Rule :=
  ⟨"散居少数民族", "本省行政区域内居住在民族自治地方以外", "少数民族", none⟩
theorem rule_1f3a8252a692_2 (e : Evidence) :
    positive (review check_1f3a8252a692_2 e) ↔ confirmed check_1f3a8252a692_2 e :=
  positive_iff check_1f3a8252a692_2 e
example : tests check_1f3a8252a692_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第三十六条（节选）　（二）燃气企业是指从事燃气生产、储运、输配、供应的企业。
分项释义同一对象核对
-/
def check_f34796336f02_36 : Rule :=
  ⟨"燃气企业", "从事燃气生产、储运、输配、供应", "企业", none⟩
theorem rule_f34796336f02_36 (e : Evidence) :
    positive (review check_f34796336f02_36 e) ↔ confirmed check_f34796336f02_36 e :=
  positive_iff check_f34796336f02_36 e
example : tests check_f34796336f02_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第四十三条（节选）　（二）绿色建造，是指采用绿色化、工业化、信息化、集约化和产业化的新型建造方式，提供优质生态的建筑产品，满足人民美好生活需要的工程建造活动。
分项释义同一对象核对
-/
def check_373c4c22b665_43 : Rule :=
  ⟨"绿色建造", "采用绿色化、工业化、信息化、集约化和产业化的新型建造方式，提供优质生态的建筑产品，满足人民美好生活需要", "工程建造活动", none⟩
theorem rule_373c4c22b665_43 (e : Evidence) :
    positive (review check_373c4c22b665_43 e) ↔ confirmed check_373c4c22b665_43 e :=
  positive_iff check_373c4c22b665_43 e
example : tests check_373c4c22b665_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第二十五条（节选）　本条例所称行政执法监督，是指县级以上人民政府对本行政区域内行政执法工作的监督，上级人民政府工作部门对下级人民政府有关工作部门行政执法工作的监督，以及同级人民政府有关工作部门依法对其他行政执法机关行政执法工作的监督。
术语与末尾属类同一对象核对
-/
def check_012111d661a3_25 : Rule :=
  ⟨"行政执法监督", "县级以上人民政府对本行政区域内行政执法工作的监督，上级人民政府工作部门对下级人民政府有关工作部门行政执法工作的监督，以及同级人民政府有关工作部门依法对其他行政执法机关行政执法工作", "监督", none⟩
theorem rule_012111d661a3_25 (e : Evidence) :
    positive (review check_012111d661a3_25 e) ↔ confirmed check_012111d661a3_25 e :=
  positive_iff check_012111d661a3_25 e
example : tests check_012111d661a3_25 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第六十三条（节选）　（二）高速公路连接线是指高速公路收费站广场末端与国省道、县乡道或者专用公路、城市（区）主干道等之间的连接公路。
分项释义同一对象核对
-/
def check_d85874de50f2_63 : Rule :=
  ⟨"高速公路连接线", "高速公路收费站广场末端与国省道、县乡道或者专用公路、城市（区）主干道等之间", "连接公路", none⟩
theorem rule_d85874de50f2_63 (e : Evidence) :
    positive (review check_d85874de50f2_63 e) ↔ confirmed check_d85874de50f2_63 e :=
  positive_iff check_d85874de50f2_63 e
example : tests check_d85874de50f2_63 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
