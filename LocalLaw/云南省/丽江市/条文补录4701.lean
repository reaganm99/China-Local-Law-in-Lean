import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第六条（节选）　市、县（区）人民政府应当建设综合性城市管理数据库，将市政设施运行、交通安全、市容环境、应急处置等城市管理服务事项纳入数字化平台建设，整合功能，推进智慧城市建设。
层级履行核对
-/
def check_66e083786c55_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建设综合性城市管理数据库，将市政设施运行、交通安全、市容环境、应急处置等城市管理服务事项纳入数字化平台建设，整合功能，推进智慧城市建设"⟩
theorem rule_66e083786c55_6 (e : Evidence) :
    review check_66e083786c55_6 e = .differentLevel ↔
    (e check_66e083786c55_6).area = .yes ∧ ∃ k, (e check_66e083786c55_6).category = some k ∧
      k ∉ check_66e083786c55_6.named := other_level_iff check_66e083786c55_6 e
example : tests check_66e083786c55_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第三十九条（节选）　市、县（区）人民政府可以根据道路和交通流量等具体情况，对划定重点管理区域和重点管理路段的车辆，采取限制通行或禁止通行等措施。
层级权限核对
-/
def check_66e083786c55_39 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "根据道路和交通流量等具体情况，对划定重点管理区域和重点管理路段的车辆，采取限制通行或禁止通行等措施"⟩
theorem rule_66e083786c55_39 (e : Evidence) :
    review check_66e083786c55_39 e = .differentLevel ↔
    (e check_66e083786c55_39).area = .yes ∧ ∃ k, (e check_66e083786c55_39).category = some k ∧
      k ∉ check_66e083786c55_39.named := other_level_iff check_66e083786c55_39 e
example : tests check_66e083786c55_39 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第十二条（节选）　市人民政府负责组织实施排污口、雨污管网破损、清污混流的排查溯源工作，组织开展磷污染物溯源解析工作。
层级职责核对
-/
def check_05e1837b6982_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "组织实施排污口、雨污管网破损、清污混流的排查溯源工作，组织开展磷污染物溯源解析工作"⟩
theorem rule_05e1837b6982_12 (e : Evidence) :
    review check_05e1837b6982_12 e = .differentLevel ↔
    (e check_05e1837b6982_12).area = .yes ∧ ∃ k, (e check_05e1837b6982_12).category = some k ∧
      k ∉ check_05e1837b6982_12.named := other_level_iff check_05e1837b6982_12 e
example : tests check_05e1837b6982_12 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第二十六条（节选）　市、县（区）人民政府应当组织生态环境、卫生健康、水行政等有关部门，按照各自职责定期对饮用水水源水质进行监测，加强水质监测监控和预警能力建设，建立监测信息系统和共享机制。
层级履行核对
-/
def check_c3ea6ddcb00c_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "组织生态环境、卫生健康、水行政等有关部门，按照各自职责定期对饮用水水源水质进行监测，加强水质监测监控和预警能力建设，建立监测信息系统和共享机制"⟩
theorem rule_c3ea6ddcb00c_26 (e : Evidence) :
    review check_c3ea6ddcb00c_26 e = .differentLevel ↔
    (e check_c3ea6ddcb00c_26).area = .yes ∧ ∃ k, (e check_c3ea6ddcb00c_26).category = some k ∧
      k ∉ check_c3ea6ddcb00c_26.named := other_level_iff check_c3ea6ddcb00c_26 e
example : tests check_c3ea6ddcb00c_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第三十一条（节选）　市、县（区）人民政府应当加强对保护区建设项目和设施的监督管理，对一级保护区内已建成的与供水设施和保护水源无关的建设项目、二级保护区内已建成的排放污染物的建设项目，责令拆除或者关闭。
层级履行核对
-/
def check_c3ea6ddcb00c_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强对保护区建设项目和设施的监督管理，对一级保护区内已建成的与供水设施和保护水源无关的建设项目、二级保护区内已建成的排放污染物的建设项目，责令拆除或者关闭"⟩
theorem rule_c3ea6ddcb00c_31 (e : Evidence) :
    review check_c3ea6ddcb00c_31 e = .differentLevel ↔
    (e check_c3ea6ddcb00c_31).area = .yes ∧ ∃ k, (e check_c3ea6ddcb00c_31).category = some k ∧
      k ∉ check_c3ea6ddcb00c_31.named := other_level_iff check_c3ea6ddcb00c_31 e
example : tests check_c3ea6ddcb00c_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
