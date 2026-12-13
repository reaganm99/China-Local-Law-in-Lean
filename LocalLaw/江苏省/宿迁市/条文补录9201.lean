import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、建（构）筑物拆除、物料堆放与运输、园林绿化施工、道路养护与保洁、装饰装修、预拌混凝土及砂浆生产等活动以及裸露地面产生的粉尘颗粒物造成的大气污染。
术语与末尾属类同一对象核对
-/
def check_b1c05b6a9296_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、建（构）筑物拆除、物料堆放与运输、园林绿化施工、道路养护与保洁、装饰装修、预拌混凝土及砂浆生产等活动以及裸露地面产生的粉尘颗粒物造成", "大气污染", none⟩
theorem rule_b1c05b6a9296_3 (e : Evidence) :
    positive (review check_b1c05b6a9296_3 e) ↔ confirmed check_b1c05b6a9296_3 e :=
  positive_iff check_b1c05b6a9296_3 e
example : tests check_b1c05b6a9296_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第三十四条（节选）　双沟酒产区地下水开采相对集中区，是指以新扬高速为东界，周冲路为南界，西环路—双五线—古淮河为西界，北环路为北界的合围区域。
术语与末尾属类同一对象核对
-/
def check_ec398fad8ef5_34 : Rule :=
  ⟨"双沟酒产区地下水开采相对集中区", "以新扬高速为东界，周冲路为南界，西环路—双五线—古淮河为西界，北环路为北界", "合围区域", none⟩
theorem rule_ec398fad8ef5_34 (e : Evidence) :
    positive (review check_ec398fad8ef5_34 e) ↔ confirmed check_ec398fad8ef5_34 e :=
  positive_iff check_ec398fad8ef5_34 e
example : tests check_ec398fad8ef5_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称社会信用主体），在社会和经济活动中遵守法定义务或者履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_5079ded6f420_2 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称社会信用主体），在社会和经济活动中遵守法定义务或者履行约定义务", "状态", none⟩
theorem rule_5079ded6f420_2 (e : Evidence) :
    positive (review check_5079ded6f420_2 e) ↔ confirmed check_5079ded6f420_2 e :=
  positive_iff check_5079ded6f420_2 e
example : tests check_5079ded6f420_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第九条（节选）　公共信用信息，是指国家机关、法律法规授权具有管理公共事务职能的组织、人民团体（以下统称公共信用信息提供单位），在依法履行职责、提供服务过程中产生或者获取的，反映社会信用主体信用状况的信息，包括基础信息、失信信息和其他信息。
释义及其明列示例核对
-/
def check_5079ded6f420_9 : Rule :=
  ⟨"公共信用信息", "国家机关、法律法规授权具有管理公共事务职能的组织、人民团体（以下统称公共信用信息提供单位），在依法履行职责、提供服务过程中产生或者获取的，反映社会信用主体信用状况", "信息", some "基础信息、失信信息和其他信息"⟩
theorem rule_5079ded6f420_9 (e : Evidence) :
    positive (review check_5079ded6f420_9 e) ↔ confirmed check_5079ded6f420_9 e :=
  positive_iff check_5079ded6f420_9 e
example : tests check_5079ded6f420_9 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
