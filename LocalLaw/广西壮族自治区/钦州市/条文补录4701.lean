import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第五条（节选）　市、县（区）人民政府应当对本行政区域内的饮用水水源保护负责，结合河长制加强饮用水水源保护的组织协调和监督，构建责任明确、协调有序、监管严格、保护有力的饮用水水源保护和管理机制。
层级履行核对
-/
def check_6f5d7de4f754_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对本行政区域内的饮用水水源保护负责，结合河长制加强饮用水水源保护的组织协调和监督，构建责任明确、协调有序、监管严格、保护有力的饮用水水源保护和管理机制"⟩
theorem rule_6f5d7de4f754_5 (e : Evidence) :
    review check_6f5d7de4f754_5 e = .differentLevel ↔
    (e check_6f5d7de4f754_5).area = .yes ∧ ∃ k, (e check_6f5d7de4f754_5).category = some k ∧
      k ∉ check_6f5d7de4f754_5.named := other_level_iff check_6f5d7de4f754_5 e
example : tests check_6f5d7de4f754_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第二十条（节选）　市、县（区）人民政府应当在饮用水水源二级保护区和准保护区内，建设完善生活污水处理设施，防止生活污水直接排入饮用水水体。
层级履行核对
-/
def check_6f5d7de4f754_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在饮用水水源二级保护区和准保护区内，建设完善生活污水处理设施，防止生活污水直接排入饮用水水体"⟩
theorem rule_6f5d7de4f754_20 (e : Evidence) :
    review check_6f5d7de4f754_20 e = .differentLevel ↔
    (e check_6f5d7de4f754_20).area = .yes ∧ ∃ k, (e check_6f5d7de4f754_20).category = some k ∧
      k ∉ check_6f5d7de4f754_20.named := other_level_iff check_6f5d7de4f754_20 e
example : tests check_6f5d7de4f754_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第二十八条（节选）　市、县（区）人民政府应当整合饮用水水源水质监测资源，科学划分和确定监测范围、点位和项目，加强水源自动监测监控和预警能力建设，建立完善水环境监测体系。
层级履行核对
-/
def check_6f5d7de4f754_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "整合饮用水水源水质监测资源，科学划分和确定监测范围、点位和项目，加强水源自动监测监控和预警能力建设，建立完善水环境监测体系"⟩
theorem rule_6f5d7de4f754_28 (e : Evidence) :
    review check_6f5d7de4f754_28 e = .differentLevel ↔
    (e check_6f5d7de4f754_28).area = .yes ∧ ∃ k, (e check_6f5d7de4f754_28).category = some k ∧
      k ∉ check_6f5d7de4f754_28.named := other_level_iff check_6f5d7de4f754_28 e
example : tests check_6f5d7de4f754_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
