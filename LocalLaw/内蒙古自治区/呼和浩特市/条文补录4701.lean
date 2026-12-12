import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第四十三条（节选）　市人民政府物业行政主管部门应当优化住宅专项维修资金使用流程，简化申请材料，缩短审核时限。
层级履行核对
-/
def check_09efb66b2d87_43 : Rule :=
  ⟨"市人民政府", [.city], (some "物业行政主管部门"), false, .duty, "优化住宅专项维修资金使用流程，简化申请材料，缩短审核时限"⟩
theorem rule_09efb66b2d87_43 (e : Evidence) :
    review check_09efb66b2d87_43 e = .differentLevel ↔
    (e check_09efb66b2d87_43).area = .yes ∧ ∃ k, (e check_09efb66b2d87_43).category = some k ∧
      k ∉ check_09efb66b2d87_43.named := other_level_iff check_09efb66b2d87_43 e
example : tests check_09efb66b2d87_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第二十四条（节选）　市人民政府绿化行政主管部门应当在保护绿地的显著位置设立告示牌，接受社会监督。
层级履行核对
-/
def check_e4c762e9c138_24 : Rule :=
  ⟨"市人民政府", [.city], (some "绿化行政主管部门"), false, .duty, "在保护绿地的显著位置设立告示牌，接受社会监督"⟩
theorem rule_e4c762e9c138_24 (e : Evidence) :
    review check_e4c762e9c138_24 e = .differentLevel ↔
    (e check_e4c762e9c138_24).area = .yes ∧ ∃ k, (e check_e4c762e9c138_24).category = some k ∧
      k ∉ check_e4c762e9c138_24.named := other_level_iff check_e4c762e9c138_24 e
example : tests check_e4c762e9c138_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三十九条（节选）　市人民政府绿化行政主管部门负责实施绿线的管理工作，同时建立有效的绿线保护体系；
层级职责核对
-/
def check_e4c762e9c138_39 : Rule :=
  ⟨"市人民政府", [.city], (some "绿化行政主管部门"), false, .assignment, "实施绿线的管理工作，同时建立有效的绿线保护体系"⟩
theorem rule_e4c762e9c138_39 (e : Evidence) :
    review check_e4c762e9c138_39 e = .differentLevel ↔
    (e check_e4c762e9c138_39).area = .yes ∧ ∃ k, (e check_e4c762e9c138_39).category = some k ∧
      k ∉ check_e4c762e9c138_39.named := other_level_iff check_e4c762e9c138_39 e
example : tests check_e4c762e9c138_39 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第六条（节选）　市、区人民政府应当把城市道路设施建设作为城市建设的重要组成部分，纳入国民经济和社会发展计划。
层级履行核对
-/
def check_096d2dc21377_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "把城市道路设施建设作为城市建设的重要组成部分，纳入国民经济和社会发展计划"⟩
theorem rule_096d2dc21377_6 (e : Evidence) :
    review check_096d2dc21377_6 e = .differentLevel ↔
    (e check_096d2dc21377_6).area = .yes ∧ ∃ k, (e check_096d2dc21377_6).category = some k ∧
      k ∉ check_096d2dc21377_6.named := other_level_iff check_096d2dc21377_6 e
example : tests check_096d2dc21377_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第十四条（节选）　市人民政府生态环境主管部门负责组织建设与管理本行政区域的大气环境质量和大气污染源监测网络，开展大气环境质量和大气污染源监测。
层级职责核对
-/
def check_27e40f54ab2c_14 : Rule :=
  ⟨"市人民政府", [.city], (some "生态环境主管部门"), false, .assignment, "组织建设与管理本行政区域的大气环境质量和大气污染源监测网络，开展大气环境质量和大气污染源监测"⟩
theorem rule_27e40f54ab2c_14 (e : Evidence) :
    review check_27e40f54ab2c_14 e = .differentLevel ↔
    (e check_27e40f54ab2c_14).area = .yes ∧ ∃ k, (e check_27e40f54ab2c_14).category = some k ∧
      k ∉ check_27e40f54ab2c_14.named := other_level_iff check_27e40f54ab2c_14 e
example : tests check_27e40f54ab2c_14 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第四条（节选）　市人民政府负责建立市、旗县区、乡镇（街道）、村（社区）四级贯通，部门响应，社会参与的条块协同联动接诉即办工作体系，推动形成共建共管共治共享的格局。
层级职责核对
-/
def check_31938b23826a_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "建立市、旗县区、乡镇（街道）、村（社区）四级贯通，部门响应，社会参与的条块协同联动接诉即办工作体系，推动形成共建共管共治共享的格局"⟩
theorem rule_31938b23826a_4 (e : Evidence) :
    review check_31938b23826a_4 e = .differentLevel ↔
    (e check_31938b23826a_4).area = .yes ∧ ∃ k, (e check_31938b23826a_4).category = some k ∧
      k ∉ check_31938b23826a_4.named := other_level_iff check_31938b23826a_4 e
example : tests check_31938b23826a_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第三条（节选）　市人民政府负责推进全市科学技术进步工作，确定本市科学技术发展的战略、目标和任务，制定科学技术发展规划和促进科学技术进步的政策；
层级职责核对
-/
def check_adc4bb2b4d44_3 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "推进全市科学技术进步工作，确定本市科学技术发展的战略、目标和任务，制定科学技术发展规划和促进科学技术进步的政策"⟩
theorem rule_adc4bb2b4d44_3 (e : Evidence) :
    review check_adc4bb2b4d44_3 e = .differentLevel ↔
    (e check_adc4bb2b4d44_3).area = .yes ∧ ∃ k, (e check_adc4bb2b4d44_3).category = some k ∧
      k ∉ check_adc4bb2b4d44_3.named := other_level_iff check_adc4bb2b4d44_3 e
example : tests check_adc4bb2b4d44_3 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四条（节选）　市、区人民政府应当将街道办事处工作作为经济社会发展的重要内容，纳入国民经济和社会发展规划。
层级履行核对
-/
def check_f0d140b1bfe4_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将街道办事处工作作为经济社会发展的重要内容，纳入国民经济和社会发展规划"⟩
theorem rule_f0d140b1bfe4_4 (e : Evidence) :
    review check_f0d140b1bfe4_4 e = .differentLevel ↔
    (e check_f0d140b1bfe4_4).area = .yes ∧ ∃ k, (e check_f0d140b1bfe4_4).category = some k ∧
      k ∉ check_f0d140b1bfe4_4.named := other_level_iff check_f0d140b1bfe4_4 e
example : tests check_f0d140b1bfe4_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三十七条（节选）　市、区人民政府应当综合考虑街道办事处功能定位、区域面积、人口规模等因素，优化资源配置，整合基层的审批、服务、执法等力量，推动治理重心下移，推动人员力量向街道办事处倾斜。
层级履行核对
-/
def check_f0d140b1bfe4_37 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "综合考虑街道办事处功能定位、区域面积、人口规模等因素，优化资源配置，整合基层的审批、服务、执法等力量，推动治理重心下移，推动人员力量向街道办事处倾斜"⟩
theorem rule_f0d140b1bfe4_37 (e : Evidence) :
    review check_f0d140b1bfe4_37 e = .differentLevel ↔
    (e check_f0d140b1bfe4_37).area = .yes ∧ ∃ k, (e check_f0d140b1bfe4_37).category = some k ∧
      k ∉ check_f0d140b1bfe4_37.named := other_level_iff check_f0d140b1bfe4_37 e
example : tests check_f0d140b1bfe4_37 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
