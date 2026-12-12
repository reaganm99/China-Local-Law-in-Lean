import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第八条（节选）　市、县（区）人民政府应当依托智慧城市运行管理平台，按照网格化、智能化、精细化等要求，建立和完善城乡容貌和环境卫生管理系统，实现市、县（区）、街道（镇）和社区（村委会）四级联动响应，不断提高城乡容貌和环境卫生管理工作的综合协调、监督管理和服务水平。
层级履行核对
-/
def check_7431e7d7edf4_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托智慧城市运行管理平台，按照网格化、智能化、精细化等要求，建立和完善城乡容貌和环境卫生管理系统，实现市、县（区）、街道（镇）和社区（村委会）四级联动响应，不断提高城乡容貌和环境卫生管理工作的综合协调、监督管理和服务水平"⟩
theorem rule_7431e7d7edf4_8 (e : Evidence) :
    review check_7431e7d7edf4_8 e = .differentLevel ↔
    (e check_7431e7d7edf4_8).area = .yes ∧ ∃ k, (e check_7431e7d7edf4_8).category = some k ∧
      k ∉ check_7431e7d7edf4_8.named := other_level_iff check_7431e7d7edf4_8 e
example : tests check_7431e7d7edf4_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第四十四条（节选）　市、县（区）人民政府应当制定奖励或者补贴政策，鼓励建设粪污处理、卫生厕所、生活垃圾处置、农用薄膜回收等乡村环境卫生设施。
层级履行核对
-/
def check_7431e7d7edf4_44 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "制定奖励或者补贴政策，鼓励建设粪污处理、卫生厕所、生活垃圾处置、农用薄膜回收等乡村环境卫生设施"⟩
theorem rule_7431e7d7edf4_44 (e : Evidence) :
    review check_7431e7d7edf4_44 e = .differentLevel ↔
    (e check_7431e7d7edf4_44).area = .yes ∧ ∃ k, (e check_7431e7d7edf4_44).category = some k ∧
      k ∉ check_7431e7d7edf4_44.named := other_level_iff check_7431e7d7edf4_44 e
example : tests check_7431e7d7edf4_44 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第四条（节选）　市、县（区）人民政府应当制定实施大气污染防治规划，将大气污染防治工作纳入国民经济和社会发展规划，采取措施控制或者减少大气污染物的排放量，改善大气环境质量。
层级履行核对
-/
def check_cd7a6bbd4b11_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "制定实施大气污染防治规划，将大气污染防治工作纳入国民经济和社会发展规划，采取措施控制或者减少大气污染物的排放量，改善大气环境质量"⟩
theorem rule_cd7a6bbd4b11_4 (e : Evidence) :
    review check_cd7a6bbd4b11_4 e = .differentLevel ↔
    (e check_cd7a6bbd4b11_4).area = .yes ∧ ∃ k, (e check_cd7a6bbd4b11_4).category = some k ∧
      k ∉ check_cd7a6bbd4b11_4.named := other_level_iff check_cd7a6bbd4b11_4 e
example : tests check_cd7a6bbd4b11_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十九条（节选）　市人民政府应当根据大气污染防治的需要划定禁止露天烧烤食品的时段和区域。
层级履行核对
-/
def check_cd7a6bbd4b11_39 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据大气污染防治的需要划定禁止露天烧烤食品的时段和区域"⟩
theorem rule_cd7a6bbd4b11_39 (e : Evidence) :
    review check_cd7a6bbd4b11_39 e = .differentLevel ↔
    (e check_cd7a6bbd4b11_39).area = .yes ∧ ∃ k, (e check_cd7a6bbd4b11_39).category = some k ∧
      k ∉ check_cd7a6bbd4b11_39.named := other_level_iff check_cd7a6bbd4b11_39 e
example : tests check_cd7a6bbd4b11_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第七条（节选）　市、县（区）人民政府应当组织气象主管机构和有关部门，对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展气象灾害普查，建立气象灾害数据库，按照气象灾害的种类进行气象灾害风险评估，根据气象灾害分布情况和气象灾害风险评估结果，划定气象灾害风险区域，并向社会公布。
层级履行核对
-/
def check_5f91d40d7d95_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "组织气象主管机构和有关部门，对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展气象灾害普查，建立气象灾害数据库，按照气象灾害的种类进行气象灾害风险评估，根据气象灾害分布情况和气象灾害风险评估结果，划定气象灾害风险区域，并向社会公布"⟩
theorem rule_5f91d40d7d95_7 (e : Evidence) :
    review check_5f91d40d7d95_7 e = .differentLevel ↔
    (e check_5f91d40d7d95_7).area = .yes ∧ ∃ k, (e check_5f91d40d7d95_7).category = some k ∧
      k ∉ check_5f91d40d7d95_7.named := other_level_iff check_5f91d40d7d95_7 e
example : tests check_5f91d40d7d95_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十五条（节选）　市、县（区）人民政府应当根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，按照有关规定适时调整气象灾害应急响应级别或者作出解除气象灾害应急措施的决定，并向社会公布。
层级履行核对
-/
def check_5f91d40d7d95_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，按照有关规定适时调整气象灾害应急响应级别或者作出解除气象灾害应急措施的决定，并向社会公布"⟩
theorem rule_5f91d40d7d95_25 (e : Evidence) :
    review check_5f91d40d7d95_25 e = .differentLevel ↔
    (e check_5f91d40d7d95_25).area = .yes ∧ ∃ k, (e check_5f91d40d7d95_25).category = some k ∧
      k ∉ check_5f91d40d7d95_25.named := other_level_iff check_5f91d40d7d95_25 e
example : tests check_5f91d40d7d95_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第十五条（节选）　市、县（区）人民政府应当对湿地保护规划的实施情况进行监督检查，督促指导相关部门依照规划做好湿地保护工作。
层级履行核对
-/
def check_5cacc39e9402_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对湿地保护规划的实施情况进行监督检查，督促指导相关部门依照规划做好湿地保护工作"⟩
theorem rule_5cacc39e9402_15 (e : Evidence) :
    review check_5cacc39e9402_15 e = .differentLevel ↔
    (e check_5cacc39e9402_15).area = .yes ∧ ∃ k, (e check_5cacc39e9402_15).category = some k ∧
      k ∉ check_5cacc39e9402_15.named := other_level_iff check_5cacc39e9402_15 e
example : tests check_5cacc39e9402_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第十九条（节选）　市人民政府应当划定湿地生态红线，确保湿地生态功能不弱化、面积不减少、性质不改变。
层级履行核对
-/
def check_5cacc39e9402_19 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "划定湿地生态红线，确保湿地生态功能不弱化、面积不减少、性质不改变"⟩
theorem rule_5cacc39e9402_19 (e : Evidence) :
    review check_5cacc39e9402_19 e = .differentLevel ↔
    (e check_5cacc39e9402_19).area = .yes ∧ ∃ k, (e check_5cacc39e9402_19).category = some k ∧
      k ∉ check_5cacc39e9402_19.named := other_level_iff check_5cacc39e9402_19 e
example : tests check_5cacc39e9402_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
