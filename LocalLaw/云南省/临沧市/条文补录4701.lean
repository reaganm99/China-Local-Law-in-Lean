import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第二十四条（节选）　市、县（区）人民政府应当科学规划、合理布局，建设完善与文明行为促进工作有关的设施设备，加强日常管护。
层级履行核对
-/
def check_3a5fdf284e94_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "科学规划、合理布局，建设完善与文明行为促进工作有关的设施设备，加强日常管护"⟩
theorem rule_3a5fdf284e94_24 (e : Evidence) :
    review check_3a5fdf284e94_24 e = .differentLevel ↔
    (e check_3a5fdf284e94_24).area = .yes ∧ ∃ k, (e check_3a5fdf284e94_24).category = some k ∧
      k ∉ check_3a5fdf284e94_24.named := other_level_iff check_3a5fdf284e94_24 e
example : tests check_3a5fdf284e94_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第十三条（节选）　市、县（区）人民政府应当完善公共卫生设施，改善城乡人居环境，推进城乡环境卫生综合整治，加快垃圾污水治理，全面推进厕所革命，切实保障饮用水安全。
层级履行核对
-/
def check_4811a425e0f0_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "完善公共卫生设施，改善城乡人居环境，推进城乡环境卫生综合整治，加快垃圾污水治理，全面推进厕所革命，切实保障饮用水安全"⟩
theorem rule_4811a425e0f0_13 (e : Evidence) :
    review check_4811a425e0f0_13 e = .differentLevel ↔
    (e check_4811a425e0f0_13).area = .yes ∧ ∃ k, (e check_4811a425e0f0_13).category = some k ∧
      k ∉ check_4811a425e0f0_13.named := other_level_iff check_4811a425e0f0_13 e
example : tests check_4811a425e0f0_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第九条（节选）　市、县（区）人民政府应当组织水行政、自然资源规划、生态环境、农业农村、卫生健康、林业和草原等部门将水质良好、水量稳定，能够满足集中式饮用水供水要求的地表水体或者地下水体确定为集中式饮用水水源地，并根据经济社会发展需要，对水资源开发利用现状、规划进行评估和调整。
层级履行核对
-/
def check_4911e91e39dc_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "组织水行政、自然资源规划、生态环境、农业农村、卫生健康、林业和草原等部门将水质良好、水量稳定，能够满足集中式饮用水供水要求的地表水体或者地下水体确定为集中式饮用水水源地，并根据经济社会发展需要，对水资源开发利用现状、规划进行评估和调整"⟩
theorem rule_4911e91e39dc_9 (e : Evidence) :
    review check_4911e91e39dc_9 e = .differentLevel ↔
    (e check_4911e91e39dc_9).area = .yes ∧ ∃ k, (e check_4911e91e39dc_9).category = some k ∧
      k ∉ check_4911e91e39dc_9.named := other_level_iff check_4911e91e39dc_9 e
example : tests check_4911e91e39dc_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第十四条（节选）　市、县（区）人民政府应当规划、建设备用或者应急饮用水水源，保障应急状态下的饮用水供应。
层级履行核对
-/
def check_4911e91e39dc_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "规划、建设备用或者应急饮用水水源，保障应急状态下的饮用水供应"⟩
theorem rule_4911e91e39dc_14 (e : Evidence) :
    review check_4911e91e39dc_14 e = .differentLevel ↔
    (e check_4911e91e39dc_14).area = .yes ∧ ∃ k, (e check_4911e91e39dc_14).category = some k ∧
      k ∉ check_4911e91e39dc_14.named := other_level_iff check_4911e91e39dc_14 e
example : tests check_4911e91e39dc_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第二十二条（节选）　市、县（区）人民政府应当多渠道筹集资金，用于饮用水水源地保护。
层级履行核对
-/
def check_4911e91e39dc_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "多渠道筹集资金，用于饮用水水源地保护"⟩
theorem rule_4911e91e39dc_22 (e : Evidence) :
    review check_4911e91e39dc_22 e = .differentLevel ↔
    (e check_4911e91e39dc_22).area = .yes ∧ ∃ k, (e check_4911e91e39dc_22).category = some k ∧
      k ∉ check_4911e91e39dc_22.named := other_level_iff check_4911e91e39dc_22 e
example : tests check_4911e91e39dc_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
