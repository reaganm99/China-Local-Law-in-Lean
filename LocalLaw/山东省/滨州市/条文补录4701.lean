import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第十七条（节选）　市、县（市、区）人民政府应当规范与市场主体密切相关的重点领域和办件量较大的事项，逐步推出跨部门、跨行业、跨层级的一件事项目，编制项目清单和办事指南，落实线上线下场景式主题服务，实行部门首受理负责制，实现一套材料、一张表单。
层级履行核对
-/
def check_fa8180bf238a_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规范与市场主体密切相关的重点领域和办件量较大的事项，逐步推出跨部门、跨行业、跨层级的一件事项目，编制项目清单和办事指南，落实线上线下场景式主题服务，实行部门首受理负责制，实现一套材料、一张表单"⟩
theorem rule_fa8180bf238a_17 (e : Evidence) :
    review check_fa8180bf238a_17 e = .differentLevel ↔
    (e check_fa8180bf238a_17).area = .yes ∧ ∃ k, (e check_fa8180bf238a_17).category = some k ∧
      k ∉ check_fa8180bf238a_17.named := other_level_iff check_fa8180bf238a_17 e
example : tests check_fa8180bf238a_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当持续推进工程建设项目审批制度改革，推行工程建设项目并联审批，实施用地清单制、多测合一、联合验收，细化配套政策和工作措施，提高审批效率。
层级履行核对
-/
def check_fa8180bf238a_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "持续推进工程建设项目审批制度改革，推行工程建设项目并联审批，实施用地清单制、多测合一、联合验收，细化配套政策和工作措施，提高审批效率"⟩
theorem rule_fa8180bf238a_24 (e : Evidence) :
    review check_fa8180bf238a_24 e = .differentLevel ↔
    (e check_fa8180bf238a_24).area = .yes ∧ ∃ k, (e check_fa8180bf238a_24).category = some k ∧
      k ∉ check_fa8180bf238a_24.named := other_level_iff check_fa8180bf238a_24 e
example : tests check_fa8180bf238a_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当实施标准地出让，对拟出让的工业项目国有建设用地，明确固定资产投资强度、建筑容积率、单位能耗标准、单位排放标准、亩均税收等控制性指标，推动土地高效利用。
层级履行核对
-/
def check_fa8180bf238a_32 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "实施标准地出让，对拟出让的工业项目国有建设用地，明确固定资产投资强度、建筑容积率、单位能耗标准、单位排放标准、亩均税收等控制性指标，推动土地高效利用"⟩
theorem rule_fa8180bf238a_32 (e : Evidence) :
    review check_fa8180bf238a_32 e = .differentLevel ↔
    (e check_fa8180bf238a_32).area = .yes ∧ ∃ k, (e check_fa8180bf238a_32).category = some k ∧
      k ∉ check_fa8180bf238a_32.named := other_level_iff check_fa8180bf238a_32 e
example : tests check_fa8180bf238a_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第十五条（节选）　市、县（市、区）人民政府应当依据供热专项规划，采取招标投标方式，确定符合条件的供热企业，并与其签订供热特许经营协议，准予其在一定范围和期限内的供热特许经营权。
层级履行核对
-/
def check_5d7cb166ef77_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依据供热专项规划，采取招标投标方式，确定符合条件的供热企业，并与其签订供热特许经营协议，准予其在一定范围和期限内的供热特许经营权"⟩
theorem rule_5d7cb166ef77_15 (e : Evidence) :
    review check_5d7cb166ef77_15 e = .differentLevel ↔
    (e check_5d7cb166ef77_15).area = .yes ∧ ∃ k, (e check_5d7cb166ef77_15).category = some k ∧
      k ∉ check_5d7cb166ef77_15.named := other_level_iff check_5d7cb166ef77_15 e
example : tests check_5d7cb166ef77_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第七条（节选）　市、县（区）人民政府应当经常进行城区道路管理法律法规的宣传教育，增强公民的遵法守法意识。
层级履行核对
-/
def check_ab4a4b09ee0a_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "经常进行城区道路管理法律法规的宣传教育，增强公民的遵法守法意识"⟩
theorem rule_ab4a4b09ee0a_7 (e : Evidence) :
    review check_ab4a4b09ee0a_7 e = .differentLevel ↔
    (e check_ab4a4b09ee0a_7).area = .yes ∧ ∃ k, (e check_ab4a4b09ee0a_7).category = some k ∧
      k ∉ check_ab4a4b09ee0a_7.named := other_level_iff check_ab4a4b09ee0a_7 e
example : tests check_ab4a4b09ee0a_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十五条（节选）　市、县（市）人民政府自然资源规划部门应当会同住房城乡建设等部门，按照城市景观风貌控制和引导要求，合理确定重要观景点与主要山体之间的景观视线通廊，严格控制山体周边和景观视线通廊内建筑的高度、体量、风格、色彩，确保与山体景观风貌和生态环境相协调。
层级履行核对
-/
def check_6b1adc7dcc75_25 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], (some "自然资源规划部门"), false, .duty, "会同住房城乡建设等部门，按照城市景观风貌控制和引导要求，合理确定重要观景点与主要山体之间的景观视线通廊，严格控制山体周边和景观视线通廊内建筑的高度、体量、风格、色彩，确保与山体景观风貌和生态环境相协调"⟩
theorem rule_6b1adc7dcc75_25 (e : Evidence) :
    review check_6b1adc7dcc75_25 e = .differentLevel ↔
    (e check_6b1adc7dcc75_25).area = .yes ∧ ∃ k, (e check_6b1adc7dcc75_25).category = some k ∧
      k ∉ check_6b1adc7dcc75_25.named := other_level_iff check_6b1adc7dcc75_25 e
example : tests check_6b1adc7dcc75_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第二十五条（节选）　市、县（市）人民政府应当在永久性绿地内设置显著标识，注明永久性绿地名称、界址、确定时间、管理责任单位和保护管理规定等内容。
层级履行核对
-/
def check_2047fc9d98bc_25 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "在永久性绿地内设置显著标识，注明永久性绿地名称、界址、确定时间、管理责任单位和保护管理规定等内容"⟩
theorem rule_2047fc9d98bc_25 (e : Evidence) :
    review check_2047fc9d98bc_25 e = .differentLevel ↔
    (e check_2047fc9d98bc_25).area = .yes ∧ ∃ k, (e check_2047fc9d98bc_25).category = some k ∧
      k ∉ check_2047fc9d98bc_25.named := other_level_iff check_2047fc9d98bc_25 e
example : tests check_2047fc9d98bc_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
