import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五十八条（节选）　（一）专名，是指地名中表示地理实体个体属性的名称部分；
分项释义同一对象核对
-/
def check_38bfce2b8504_58 : Rule :=
  ⟨"专名", "地名中表示地理实体个体属性", "名称部分", none⟩
theorem rule_38bfce2b8504_58 (e : Evidence) :
    positive (review check_38bfce2b8504_58 e) ↔ confirmed check_38bfce2b8504_58 e :=
  positive_iff check_38bfce2b8504_58 e
example : tests check_38bfce2b8504_58 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第五十七条（节选）　（一）养老服务机构，是指依法设立的养老机构、居家养老服务机构以及其他为老年人提供养老服务的组织。
分项释义同一对象核对
-/
def check_61d4f2868fa2_57 : Rule :=
  ⟨"养老服务机构", "依法设立的养老机构、居家养老服务机构以及其他为老年人提供养老服务", "组织", none⟩
theorem rule_61d4f2868fa2_57 (e : Evidence) :
    positive (review check_61d4f2868fa2_57 e) ↔ confirmed check_61d4f2868fa2_57 e :=
  positive_iff check_61d4f2868fa2_57 e
example : tests check_61d4f2868fa2_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第三条（节选）　本条例所称工会劳动法律监督，是指工会依法对劳动法律、法规遵守情况进行的有组织的群众监督。
术语与末尾属类同一对象核对
-/
def check_1537a836cdbf_3 : Rule :=
  ⟨"工会劳动法律监督", "工会依法对劳动法律、法规遵守情况进行的有组织", "群众监督", none⟩
theorem rule_1537a836cdbf_3 (e : Evidence) :
    positive (review check_1537a836cdbf_3 e) ↔ confirmed check_1537a836cdbf_3 e :=
  positive_iff check_1537a836cdbf_3 e
example : tests check_1537a836cdbf_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第五十三条（节选）　（二）市容环卫责任区，是指有关单位和个人所有、管理或者使用的建（构）筑物或者其他设施、场所的土地使用权范围以及管理范围的区域。
分项释义同一对象核对
-/
def check_c19bf90261c5_53 : Rule :=
  ⟨"市容环卫责任区", "有关单位和个人所有、管理或者使用的建（构）筑物或者其他设施、场所的土地使用权范围以及管理范围", "区域", none⟩
theorem rule_c19bf90261c5_53 (e : Evidence) :
    positive (review check_c19bf90261c5_53 e) ↔ confirmed check_c19bf90261c5_53 e :=
  positive_iff check_c19bf90261c5_53 e
example : tests check_c19bf90261c5_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第五十二条（节选）　（一）设计使用年限，是指设计规定的结构或者结构构件不需进行大修即可按照预定目的使用的年限；
分项释义同一对象核对
-/
def check_f073d67d341c_52 : Rule :=
  ⟨"设计使用年限", "设计规定的结构或者结构构件不需进行大修即可按照预定目的使用", "年限", none⟩
theorem rule_f073d67d341c_52 (e : Evidence) :
    positive (review check_f073d67d341c_52 e) ↔ confirmed check_f073d67d341c_52 e :=
  positive_iff check_f073d67d341c_52 e
example : tests check_f073d67d341c_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第五十四条（节选）　车联网，是指以车内、车与车、车与路、车与人、车与服务平台的全方位网络连接为基础，按照约定的通信协议和数据交互标准进行无线通信和信息交换的信息物理系统。
术语与末尾属类同一对象核对
-/
def check_1449a441bb63_54 : Rule :=
  ⟨"车联网", "以车内、车与车、车与路、车与人、车与服务平台的全方位网络连接为基础，按照约定的通信协议和数据交互标准进行无线通信和信息交换", "信息物理系统", none⟩
theorem rule_1449a441bb63_54 (e : Evidence) :
    positive (review check_1449a441bb63_54 e) ↔ confirmed check_1449a441bb63_54 e :=
  positive_iff check_1449a441bb63_54 e
example : tests check_1449a441bb63_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
