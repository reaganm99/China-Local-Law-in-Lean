import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第九条（节选）　市、县（市、区）人民政府应当按照相应级别实施具体保护措施。
层级履行核对
-/
def check_c530c4d65959_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照相应级别实施具体保护措施"⟩
theorem rule_c530c4d65959_9 (e : Evidence) :
    review check_c530c4d65959_9 e = .differentLevel ↔
    (e check_c530c4d65959_9).area = .yes ∧ ∃ k, (e check_c530c4d65959_9).category = some k ∧
      k ∉ check_c530c4d65959_9.named := other_level_iff check_c530c4d65959_9 e
example : tests check_c530c4d65959_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第十五条（节选）　市、县（市、区）人民政府水行政主管部门应当依据流域综合规划、区域综合规划，会同有关部门编制府澴河流域防洪规划，并根据防洪规划要求，编制府澴河干流与重要支流超标洪水应急抢险预案，加强河道重要断面洪水预报预警和河道管理监控信息化建设。
层级履行核对
-/
def check_df40b98d88bb_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "依据流域综合规划、区域综合规划，会同有关部门编制府澴河流域防洪规划，并根据防洪规划要求，编制府澴河干流与重要支流超标洪水应急抢险预案，加强河道重要断面洪水预报预警和河道管理监控信息化建设"⟩
theorem rule_df40b98d88bb_15 (e : Evidence) :
    review check_df40b98d88bb_15 e = .differentLevel ↔
    (e check_df40b98d88bb_15).area = .yes ∧ ∃ k, (e check_df40b98d88bb_15).category = some k ∧
      k ∉ check_df40b98d88bb_15.named := other_level_iff check_df40b98d88bb_15 e
example : tests check_df40b98d88bb_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当制定措施推动府澴河流域工业项目进入开发区、工业园区等工业集聚区，从源头上加强对工业废水的控制。
层级履行核对
-/
def check_df40b98d88bb_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定措施推动府澴河流域工业项目进入开发区、工业园区等工业集聚区，从源头上加强对工业废水的控制"⟩
theorem rule_df40b98d88bb_26 (e : Evidence) :
    review check_df40b98d88bb_26 e = .differentLevel ↔
    (e check_df40b98d88bb_26).area = .yes ∧ ∃ k, (e check_df40b98d88bb_26).category = some k ∧
      k ∉ check_df40b98d88bb_26.named := other_level_iff check_df40b98d88bb_26 e
example : tests check_df40b98d88bb_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十六条（节选）　市、县（市、区）人民政府自然资源和城乡建设部门应当会同同级有关部门，定期开展矿山生态修复调查评价，加强对采矿权人、非法开采行为人、历史遗留矿山生态修复项目实施单位履行生态修复责任情况的监督检查，督促其及时履行矿山生态修复责任，确保矿山生态修复工程的进度和质量。
层级履行核对
-/
def check_36ecfb962fd3_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "自然资源和城乡建设部门"), false, .duty, "会同同级有关部门，定期开展矿山生态修复调查评价，加强对采矿权人、非法开采行为人、历史遗留矿山生态修复项目实施单位履行生态修复责任情况的监督检查，督促其及时履行矿山生态修复责任，确保矿山生态修复工程的进度和质量"⟩
theorem rule_36ecfb962fd3_16 (e : Evidence) :
    review check_36ecfb962fd3_16 e = .differentLevel ↔
    (e check_36ecfb962fd3_16).area = .yes ∧ ∃ k, (e check_36ecfb962fd3_16).category = some k ∧
      k ∉ check_36ecfb962fd3_16.named := other_level_iff check_36ecfb962fd3_16 e
example : tests check_36ecfb962fd3_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
