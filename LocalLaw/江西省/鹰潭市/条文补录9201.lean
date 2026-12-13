import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第三条（节选）　本办法所称建设工地扬尘污染，是指在房屋建筑、市政基础设施、水利工程、道路交通工程、建（构）筑物拆除、园林绿化等工程施工及其物料运输、堆放过程中产生的粉尘颗粒物对大气造成的污染。
术语与末尾属类同一对象核对
-/
def check_344396f4155e_3 : Rule :=
  ⟨"建设工地扬尘污染", "在房屋建筑、市政基础设施、水利工程、道路交通工程、建（构）筑物拆除、园林绿化等工程施工及其物料运输、堆放过程中产生的粉尘颗粒物对大气造成", "污染", none⟩
theorem rule_344396f4155e_3 (e : Evidence) :
    positive (review check_344396f4155e_3 e) ↔ confirmed check_344396f4155e_3 e :=
  positive_iff check_344396f4155e_3 e
example : tests check_344396f4155e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第三条（节选）　本条例所称智慧城市，是指运用云计算、大数据、物联网、人工智能等现代信息技术，促进产业发展数字化、社会治理智能化、公共服务便捷化的新型城市模式。
术语与末尾属类同一对象核对
-/
def check_bc6261e59dc5_3 : Rule :=
  ⟨"智慧城市", "运用云计算、大数据、物联网、人工智能等现代信息技术，促进产业发展数字化、社会治理智能化、公共服务便捷化", "新型城市模式", none⟩
theorem rule_bc6261e59dc5_3 (e : Evidence) :
    positive (review check_bc6261e59dc5_3 e) ↔ confirmed check_bc6261e59dc5_3 e :=
  positive_iff check_bc6261e59dc5_3 e
example : tests check_bc6261e59dc5_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
