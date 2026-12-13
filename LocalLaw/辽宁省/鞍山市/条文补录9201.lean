import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第三条（节选）　本条例所称住房公积金，是指在职职工个人及其所在单位按照职工工资收入一定比例逐月缴存的，具有保障性、互助性和义务性的职工个人长期住房储金。
术语与末尾属类同一对象核对
-/
def check_ed219cc9e0fa_3 : Rule :=
  ⟨"住房公积金", "在职职工个人及其所在单位按照职工工资收入一定比例逐月缴存的，具有保障性、互助性和义务性", "职工个人长期住房储金", none⟩
theorem rule_ed219cc9e0fa_3 (e : Evidence) :
    positive (review check_ed219cc9e0fa_3 e) ↔ confirmed check_ed219cc9e0fa_3 e :=
  positive_iff check_ed219cc9e0fa_3 e
example : tests check_ed219cc9e0fa_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第三条（节选）　本条例所称古树，是指树龄在一百年以上的树木；
术语与末尾属类同一对象核对
-/
def check_9f8125b16bc6_3 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", none⟩
theorem rule_9f8125b16bc6_3 (e : Evidence) :
    positive (review check_9f8125b16bc6_3 e) ↔ confirmed check_9f8125b16bc6_3 e :=
  positive_iff check_9f8125b16bc6_3 e
example : tests check_9f8125b16bc6_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第三条（节选）　本条例所称工业遗产，是指能够反映工业发展历程，具有鲜明时代特征和较高历史、科技、文化、社会等价值的工业遗存。
术语与末尾属类同一对象核对
-/
def check_217b2e9e0490_3 : Rule :=
  ⟨"工业遗产", "能够反映工业发展历程，具有鲜明时代特征和较高历史、科技、文化、社会等价值", "工业遗存", none⟩
theorem rule_217b2e9e0490_3 (e : Evidence) :
    positive (review check_217b2e9e0490_3 e) ↔ confirmed check_217b2e9e0490_3 e :=
  positive_iff check_217b2e9e0490_3 e
example : tests check_217b2e9e0490_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、建（构）筑物拆除、物料运输、装卸与堆放、公共场所和道路保洁、绿化建设和养护作业、采石取土、矿产资源开发利用等活动中以及因其他工业生产或者泥地裸露产生粉尘颗粒物对周边环境和大气造成的污染。
术语与末尾属类同一对象核对
-/
def check_d40a66d9fc36_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、建（构）筑物拆除、物料运输、装卸与堆放、公共场所和道路保洁、绿化建设和养护作业、采石取土、矿产资源开发利用等活动中以及因其他工业生产或者泥地裸露产生粉尘颗粒物对周边环境和大气造成", "污染", none⟩
theorem rule_d40a66d9fc36_3 (e : Evidence) :
    positive (review check_d40a66d9fc36_3 e) ↔ confirmed check_d40a66d9fc36_3 e :=
  positive_iff check_d40a66d9fc36_3 e
example : tests check_d40a66d9fc36_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
