import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第八条（节选）　市、县（区）人民政府可以组织生态环境、水行政、农业农村、住房和城乡建设、城市管理、自然资源和规划等相关部门开展倭肯河流域水环境保护联合执法，依法查处涉及流域水环境保护的违法行为。
层级权限核对
-/
def check_4f04aee2ba23_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "组织生态环境、水行政、农业农村、住房和城乡建设、城市管理、自然资源和规划等相关部门开展倭肯河流域水环境保护联合执法，依法查处涉及流域水环境保护的违法行为"⟩
theorem rule_4f04aee2ba23_8 (e : Evidence) :
    review check_4f04aee2ba23_8 e = .differentLevel ↔
    (e check_4f04aee2ba23_8).area = .yes ∧ ∃ k, (e check_4f04aee2ba23_8).category = some k ∧
      k ∉ check_4f04aee2ba23_8.named := other_level_iff check_4f04aee2ba23_8 e
example : tests check_4f04aee2ba23_8 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第十三条（节选）　市、县（区）人民政府应当对流域生态修复进行统筹规划，健全完善政策制度，加强水生态工程建设，合理确定流域水源涵养工程布局，按照国家有关规定合理安排实施退耕还河、还林、还草、还湿，严格控制水土流失，拓展水生态空间，恢复水生态系统功能。
层级履行核对
-/
def check_4f04aee2ba23_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对流域生态修复进行统筹规划，健全完善政策制度，加强水生态工程建设，合理确定流域水源涵养工程布局，按照国家有关规定合理安排实施退耕还河、还林、还草、还湿，严格控制水土流失，拓展水生态空间，恢复水生态系统功能"⟩
theorem rule_4f04aee2ba23_13 (e : Evidence) :
    review check_4f04aee2ba23_13 e = .differentLevel ↔
    (e check_4f04aee2ba23_13).area = .yes ∧ ∃ k, (e check_4f04aee2ba23_13).category = some k ∧
      k ∉ check_4f04aee2ba23_13.named := other_level_iff check_4f04aee2ba23_13 e
example : tests check_4f04aee2ba23_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第三十条（节选）　市、县（区）人民政府应当对倭肯河河道开展综合整治，清理河道、河堤垃圾，保持河道畅通和河岸清洁。
层级履行核对
-/
def check_4f04aee2ba23_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对倭肯河河道开展综合整治，清理河道、河堤垃圾，保持河道畅通和河岸清洁"⟩
theorem rule_4f04aee2ba23_30 (e : Evidence) :
    review check_4f04aee2ba23_30 e = .differentLevel ↔
    (e check_4f04aee2ba23_30).area = .yes ∧ ∃ k, (e check_4f04aee2ba23_30).category = some k ∧
      k ∉ check_4f04aee2ba23_30.named := other_level_iff check_4f04aee2ba23_30 e
example : tests check_4f04aee2ba23_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第六条（节选）　市、县（区）人民政府应当在资金、土地、研发、融资等方面加大对冰雪产业的扶持力度。
层级履行核对
-/
def check_eddd041e01e6_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在资金、土地、研发、融资等方面加大对冰雪产业的扶持力度"⟩
theorem rule_eddd041e01e6_6 (e : Evidence) :
    review check_eddd041e01e6_6 e = .differentLevel ↔
    (e check_eddd041e01e6_6).area = .yes ∧ ∃ k, (e check_eddd041e01e6_6).category = some k ∧
      k ∉ check_eddd041e01e6_6.named := other_level_iff check_eddd041e01e6_6 e
example : tests check_eddd041e01e6_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十四条（节选）　市、县（区）人民政府应当广泛组织开展群众性冰雪运动，举办各类具有民俗传统性的冰雪赛事和趣味性冰雪体育活动，冬季浇筑公益室外冰场，在公园、广场、小区内规划设置与冰雪运动相关的活动场地，提高冰雪运动的普及率。
层级履行核对
-/
def check_eddd041e01e6_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "广泛组织开展群众性冰雪运动，举办各类具有民俗传统性的冰雪赛事和趣味性冰雪体育活动，冬季浇筑公益室外冰场，在公园、广场、小区内规划设置与冰雪运动相关的活动场地，提高冰雪运动的普及率"⟩
theorem rule_eddd041e01e6_14 (e : Evidence) :
    review check_eddd041e01e6_14 e = .differentLevel ↔
    (e check_eddd041e01e6_14).area = .yes ∧ ∃ k, (e check_eddd041e01e6_14).category = some k ∧
      k ∉ check_eddd041e01e6_14.named := other_level_iff check_eddd041e01e6_14 e
example : tests check_eddd041e01e6_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十五条（节选）　市、县（区）人民政府体育主管部门应当依托短道速滑优势，将影响力辐射冰壶、冰球、花样滑冰、速度滑冰等项目，承办国际级、国家级及地方自主品牌冰雪体育赛事活动。
层级履行核对
-/
def check_eddd041e01e6_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "体育主管部门"), false, .duty, "依托短道速滑优势，将影响力辐射冰壶、冰球、花样滑冰、速度滑冰等项目，承办国际级、国家级及地方自主品牌冰雪体育赛事活动"⟩
theorem rule_eddd041e01e6_15 (e : Evidence) :
    review check_eddd041e01e6_15 e = .differentLevel ↔
    (e check_eddd041e01e6_15).area = .yes ∧ ∃ k, (e check_eddd041e01e6_15).category = some k ∧
      k ∉ check_eddd041e01e6_15.named := other_level_iff check_eddd041e01e6_15 e
example : tests check_eddd041e01e6_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第四条（节选）　市、县（区）人民政府负责本行政区域内的机动车停车设施规划与建设、停车服务与管理工作，协调、解决机动车停车工作中的重大问题。
层级职责核对
-/
def check_db33760e3529_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内的机动车停车设施规划与建设、停车服务与管理工作，协调、解决机动车停车工作中的重大问题"⟩
theorem rule_db33760e3529_4 (e : Evidence) :
    review check_db33760e3529_4 e = .differentLevel ↔
    (e check_db33760e3529_4).area = .yes ∧ ∃ k, (e check_db33760e3529_4).category = some k ∧
      k ∉ check_db33760e3529_4.named := other_level_iff check_db33760e3529_4 e
example : tests check_db33760e3529_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第二十四条（节选）　市、县（区）人民政府应当根据农村的自然环境、人口规模及分布、污水产生量，合理确定农村生活污水收集和处置模式。
层级履行核对
-/
def check_e0e6eb9a73f8_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据农村的自然环境、人口规模及分布、污水产生量，合理确定农村生活污水收集和处置模式"⟩
theorem rule_e0e6eb9a73f8_24 (e : Evidence) :
    review check_e0e6eb9a73f8_24 e = .differentLevel ↔
    (e check_e0e6eb9a73f8_24).area = .yes ∧ ∃ k, (e check_e0e6eb9a73f8_24).category = some k ∧
      k ∉ check_e0e6eb9a73f8_24.named := other_level_iff check_e0e6eb9a73f8_24 e
example : tests check_e0e6eb9a73f8_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
