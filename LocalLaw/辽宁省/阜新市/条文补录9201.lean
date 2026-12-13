import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第三十条（节选）　（二）农业生产废弃物，是指农业生产活动中产生的废弃物。
分项释义同一对象核对
-/
def check_d37c537ce573_30 : Rule :=
  ⟨"农业生产废弃物", "农业生产活动中产生", "废弃物", none⟩
theorem rule_d37c537ce573_30 (e : Evidence) :
    positive (review check_d37c537ce573_30 e) ↔ confirmed check_d37c537ce573_30 e :=
  positive_iff check_d37c537ce573_30 e
example : tests check_d37c537ce573_30 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第二十八条（节选）　本条例所称建筑物配建停车场，是指建筑物依据建筑物配建停车位标准所附设的面向本建筑物使用者和公众服务的供机动车停放的停车场。
术语与末尾属类同一对象核对
-/
def check_51a6279df315_28 : Rule :=
  ⟨"建筑物配建停车场", "建筑物依据建筑物配建停车位标准所附设的面向本建筑物使用者和公众服务的供机动车停放", "停车场", none⟩
theorem rule_51a6279df315_28 (e : Evidence) :
    positive (review check_51a6279df315_28 e) ↔ confirmed check_51a6279df315_28 e :=
  positive_iff check_51a6279df315_28 e
example : tests check_51a6279df315_28 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第三条（节选）　本条例所称工业遗产是指在阜新工业长期发展进程中形成的，反映工业时代特征和风貌特色，具有较高历史价值、科技价值、社会价值和艺术价值，经市级以上工业和信息化主管部门认定的工业遗存。
术语与末尾属类同一对象核对
-/
def check_4ce0517cf3b1_3 : Rule :=
  ⟨"工业遗产", "在阜新工业长期发展进程中形成的，反映工业时代特征和风貌特色，具有较高历史价值、科技价值、社会价值和艺术价值，经市级以上工业和信息化主管部门认定", "工业遗存", none⟩
theorem rule_4ce0517cf3b1_3 (e : Evidence) :
    positive (review check_4ce0517cf3b1_3 e) ↔ confirmed check_4ce0517cf3b1_3 e :=
  positive_iff check_4ce0517cf3b1_3 e
example : tests check_4ce0517cf3b1_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第二十四条（节选）　本条例所称气象灾害，是指干旱、暴雨、暴雪、大风（沙尘暴）、冰雹、雷电、龙卷、大雾、台风、低温、高温、霜冻、寒潮、霾等造成的灾害。
术语与末尾属类同一对象核对
-/
def check_8191661c3847_24 : Rule :=
  ⟨"气象灾害", "干旱、暴雨、暴雪、大风（沙尘暴）、冰雹、雷电、龙卷、大雾、台风、低温、高温、霜冻、寒潮、霾等造成", "灾害", none⟩
theorem rule_8191661c3847_24 (e : Evidence) :
    positive (review check_8191661c3847_24 e) ↔ confirmed check_8191661c3847_24 e :=
  positive_iff check_8191661c3847_24 e
example : tests check_8191661c3847_24 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
