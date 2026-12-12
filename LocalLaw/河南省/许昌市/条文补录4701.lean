import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第八条（节选）　市、区人民政府应当保障水系公共基础设施建设所需资金和管理维护工作经费。
层级履行核对
-/
def check_27ec65d568d8_8 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "保障水系公共基础设施建设所需资金和管理维护工作经费"⟩
theorem rule_27ec65d568d8_8 (e : Evidence) :
    review check_27ec65d568d8_8 e = .differentLevel ↔
    (e check_27ec65d568d8_8).area = .yes ∧ ∃ k, (e check_27ec65d568d8_8).category = some k ∧
      k ∉ check_27ec65d568d8_8.named := other_level_iff check_27ec65d568d8_8 e
example : tests check_27ec65d568d8_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第二十六条（节选）　市、区人民政府应当科学规划产业布局，禁止新建高耗水、高污染的建设项目，及时淘汰污染水环境的落后工艺、技术和设备，推进企业清洁生产。
层级履行核对
-/
def check_27ec65d568d8_26 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "科学规划产业布局，禁止新建高耗水、高污染的建设项目，及时淘汰污染水环境的落后工艺、技术和设备，推进企业清洁生产"⟩
theorem rule_27ec65d568d8_26 (e : Evidence) :
    review check_27ec65d568d8_26 e = .differentLevel ↔
    (e check_27ec65d568d8_26).area = .yes ∧ ∃ k, (e check_27ec65d568d8_26).category = some k ∧
      k ∉ check_27ec65d568d8_26.named := other_level_iff check_27ec65d568d8_26 e
example : tests check_27ec65d568d8_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当在公共财政支出中统筹安排资金，保障文明行为促进工作正常开展。
层级履行核对
-/
def check_f5baf8e9b95c_27 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在公共财政支出中统筹安排资金，保障文明行为促进工作正常开展"⟩
theorem rule_f5baf8e9b95c_27 (e : Evidence) :
    review check_f5baf8e9b95c_27 e = .differentLevel ↔
    (e check_f5baf8e9b95c_27).area = .yes ∧ ∃ k, (e check_f5baf8e9b95c_27).category = some k ∧
      k ∉ check_f5baf8e9b95c_27.named := other_level_iff check_f5baf8e9b95c_27 e
example : tests check_f5baf8e9b95c_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十三条（节选）　市、县（市、区）人民政府科学技术主管部门应当实行市场导向的技术创新项目立项和组织管理方式，确立以质量、绩效、贡献为核心的科技项目评价机制，给予科研单位、科技创新团队及人才更多的科技研发自主权。
层级履行核对
-/
def check_feeca2d03bf8_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "科学技术主管部门"), false, .duty, "实行市场导向的技术创新项目立项和组织管理方式，确立以质量、绩效、贡献为核心的科技项目评价机制，给予科研单位、科技创新团队及人才更多的科技研发自主权"⟩
theorem rule_feeca2d03bf8_13 (e : Evidence) :
    review check_feeca2d03bf8_13 e = .differentLevel ↔
    (e check_feeca2d03bf8_13).area = .yes ∧ ∃ k, (e check_feeca2d03bf8_13).category = some k ∧
      k ∉ check_feeca2d03bf8_13.named := other_level_iff check_feeca2d03bf8_13 e
example : tests check_feeca2d03bf8_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第十二条（节选）　市人民政府应当加强与淮河流域管理机构、省人民政府有关部门的沟通，与郑州市、开封市、周口市人民政府协同推进贾鲁河流域堤防工程、防洪排涝、水质保护、港航设施、应急救援等基础设施建设，共同构建贾鲁河流域防洪减灾体系，联动实施河道清淤疏浚和上下游、左右岸、干支流防洪减灾监管，提升贾鲁河流域防御洪涝灾害的能力。
层级履行核对
-/
def check_603d82e533de_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "加强与淮河流域管理机构、省人民政府有关部门的沟通，与郑州市、开封市、周口市人民政府协同推进贾鲁河流域堤防工程、防洪排涝、水质保护、港航设施、应急救援等基础设施建设，共同构建贾鲁河流域防洪减灾体系，联动实施河道清淤疏浚和上下游、左右岸、干支流防洪减灾监管，提升贾鲁河流域防御洪涝灾害的能力"⟩
theorem rule_603d82e533de_12 (e : Evidence) :
    review check_603d82e533de_12 e = .differentLevel ↔
    (e check_603d82e533de_12).area = .yes ∧ ∃ k, (e check_603d82e533de_12).category = some k ∧
      k ∉ check_603d82e533de_12.named := other_level_iff check_603d82e533de_12 e
example : tests check_603d82e533de_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
