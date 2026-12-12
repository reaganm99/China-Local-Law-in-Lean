import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第十八条（节选）　市、县（区）人民政府应当优化工业布局，科学规划建设工业园区，完善现有工业园区功能，引导和组织相关企业入驻符合产业定位和规划的工业园区。
层级履行核对
-/
def check_f29a83a2fd30_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "优化工业布局，科学规划建设工业园区，完善现有工业园区功能，引导和组织相关企业入驻符合产业定位和规划的工业园区"⟩
theorem rule_f29a83a2fd30_18 (e : Evidence) :
    review check_f29a83a2fd30_18 e = .differentLevel ↔
    (e check_f29a83a2fd30_18).area = .yes ∧ ∃ k, (e check_f29a83a2fd30_18).category = some k ∧
      k ∉ check_f29a83a2fd30_18.named := other_level_iff check_f29a83a2fd30_18 e
example : tests check_f29a83a2fd30_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第十九条（节选）　市、县（区）人民政府应当加强与安肇新河流域石油、化工企业的协作，建立地企联动机制，定期与企业对接会商，明确协同治理事项，研究具体治理措施，落实治理主体责任，推进安肇新河流域治理工作。
层级履行核对
-/
def check_f29a83a2fd30_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强与安肇新河流域石油、化工企业的协作，建立地企联动机制，定期与企业对接会商，明确协同治理事项，研究具体治理措施，落实治理主体责任，推进安肇新河流域治理工作"⟩
theorem rule_f29a83a2fd30_19 (e : Evidence) :
    review check_f29a83a2fd30_19 e = .differentLevel ↔
    (e check_f29a83a2fd30_19).area = .yes ∧ ∃ k, (e check_f29a83a2fd30_19).category = some k ∧
      k ∉ check_f29a83a2fd30_19.named := other_level_iff check_f29a83a2fd30_19 e
example : tests check_f29a83a2fd30_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第十五条（节选）　市、县（区）人民政府应当根据经济社会发展水平，逐步扩大残疾人救助和补贴覆盖面，适时提高救助和补贴标准。
层级履行核对
-/
def check_4df25df5a7c3_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据经济社会发展水平，逐步扩大残疾人救助和补贴覆盖面，适时提高救助和补贴标准"⟩
theorem rule_4df25df5a7c3_15 (e : Evidence) :
    review check_4df25df5a7c3_15 e = .differentLevel ↔
    (e check_4df25df5a7c3_15).area = .yes ∧ ∃ k, (e check_4df25df5a7c3_15).category = some k ∧
      k ∉ check_4df25df5a7c3_15.named := other_level_iff check_4df25df5a7c3_15 e
example : tests check_4df25df5a7c3_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当通过报刊、广播、电视、网络等媒体，加强海绵城市建设管理的公益宣传、科普教育和舆论监督，引导公众积极参与海绵城市建设管理。
层级履行核对
-/
def check_bf5663d9e07e_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "通过报刊、广播、电视、网络等媒体，加强海绵城市建设管理的公益宣传、科普教育和舆论监督，引导公众积极参与海绵城市建设管理"⟩
theorem rule_bf5663d9e07e_10 (e : Evidence) :
    review check_bf5663d9e07e_10 e = .differentLevel ↔
    (e check_bf5663d9e07e_10).area = .yes ∧ ∃ k, (e check_bf5663d9e07e_10).category = some k ∧
      k ∉ check_bf5663d9e07e_10.named := other_level_iff check_bf5663d9e07e_10 e
example : tests check_bf5663d9e07e_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第五条（节选）　市人民政府负责制定全市露天市场专项规划，加强对露天市场设置、监督管理工作的领导。
层级职责核对
-/
def check_c74c73cc40bd_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "制定全市露天市场专项规划，加强对露天市场设置、监督管理工作的领导"⟩
theorem rule_c74c73cc40bd_5 (e : Evidence) :
    review check_c74c73cc40bd_5 e = .differentLevel ↔
    (e check_c74c73cc40bd_5).area = .yes ∧ ∃ k, (e check_c74c73cc40bd_5).category = some k ∧
      k ∉ check_c74c73cc40bd_5.named := other_level_iff check_c74c73cc40bd_5 e
example : tests check_c74c73cc40bd_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第二十条（节选）　市人民政府负责制定露天市场管理工作指导意见。
层级职责核对
-/
def check_c74c73cc40bd_20 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "制定露天市场管理工作指导意见"⟩
theorem rule_c74c73cc40bd_20 (e : Evidence) :
    review check_c74c73cc40bd_20 e = .differentLevel ↔
    (e check_c74c73cc40bd_20).area = .yes ∧ ∃ k, (e check_c74c73cc40bd_20).category = some k ∧
      k ∉ check_c74c73cc40bd_20.named := other_level_iff check_c74c73cc40bd_20 e
example : tests check_c74c73cc40bd_20 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
