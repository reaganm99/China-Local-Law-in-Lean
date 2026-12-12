import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第四条（节选）　市人民政府负责制订、执行本行政区域内的国民经济和社会发展计划。
层级职责核对
-/
def check_aec289d514b4_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "制订、执行本行政区域内的国民经济和社会发展计划"⟩
theorem rule_aec289d514b4_4 (e : Evidence) :
    review check_aec289d514b4_4 e = .differentLevel ↔
    (e check_aec289d514b4_4).area = .yes ∧ ∃ k, (e check_aec289d514b4_4).category = some k ∧
      k ∉ check_aec289d514b4_4.named := other_level_iff check_aec289d514b4_4 e
example : tests check_aec289d514b4_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第九条（节选）　区、县（市）人民政府应当根据公共资源配置、人口数量、治理能力等情况划定城市社区。
层级履行核对
-/
def check_d4a0d6f40023_9 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], none, false, .duty, "根据公共资源配置、人口数量、治理能力等情况划定城市社区"⟩
theorem rule_d4a0d6f40023_9 (e : Evidence) :
    review check_d4a0d6f40023_9 e = .differentLevel ↔
    (e check_d4a0d6f40023_9).area = .yes ∧ ∃ k, (e check_d4a0d6f40023_9).category = some k ∧
      k ∉ check_d4a0d6f40023_9.named := other_level_iff check_d4a0d6f40023_9 e
example : tests check_d4a0d6f40023_9 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第四十一条（节选）　市人民政府应当根据大气污染防治的需要划定露天烧烤区域和时段并向社会公布；
层级履行核对
-/
def check_98dd6e7f29af_41 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据大气污染防治的需要划定露天烧烤区域和时段并向社会公布"⟩
theorem rule_98dd6e7f29af_41 (e : Evidence) :
    review check_98dd6e7f29af_41 e = .differentLevel ↔
    (e check_98dd6e7f29af_41).area = .yes ∧ ∃ k, (e check_98dd6e7f29af_41).category = some k ∧
      k ∉ check_98dd6e7f29af_41.named := other_level_iff check_98dd6e7f29af_41 e
example : tests check_98dd6e7f29af_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十一条（节选）　区、县（市）人民政府应当至少每两年组织最低生活保障对象妇女等特殊困难群体进行一次宫颈癌、乳腺癌免费检查。
层级履行核对
-/
def check_6c9e04c59817_11 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], none, false, .duty, "至少每两年组织最低生活保障对象妇女等特殊困难群体进行一次宫颈癌、乳腺癌免费检查"⟩
theorem rule_6c9e04c59817_11 (e : Evidence) :
    review check_6c9e04c59817_11 e = .differentLevel ↔
    (e check_6c9e04c59817_11).area = .yes ∧ ∃ k, (e check_6c9e04c59817_11).category = some k ∧
      k ∉ check_6c9e04c59817_11.named := other_level_iff check_6c9e04c59817_11 e
example : tests check_6c9e04c59817_11 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第二十六条（节选）　市人民政府可以根据实际情况，做出提前供热或者延长供热期的决定。
层级权限核对
-/
def check_8bc4ec1029c8_26 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据实际情况，做出提前供热或者延长供热期的决定"⟩
theorem rule_8bc4ec1029c8_26 (e : Evidence) :
    review check_8bc4ec1029c8_26 e = .differentLevel ↔
    (e check_8bc4ec1029c8_26).area = .yes ∧ ∃ k, (e check_8bc4ec1029c8_26).category = some k ∧
      k ∉ check_8bc4ec1029c8_26.named := other_level_iff check_8bc4ec1029c8_26 e
example : tests check_8bc4ec1029c8_26 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第三条（节选）　区、县（市）人民政府负责本行政区域内生活垃圾管理工作，组织落实市人民政府确定的生活垃圾管理目标，保障生活垃圾治理的资金投入。
层级职责核对
-/
def check_06c0477e609c_3 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], none, false, .assignment, "本行政区域内生活垃圾管理工作，组织落实市人民政府确定的生活垃圾管理目标，保障生活垃圾治理的资金投入"⟩
theorem rule_06c0477e609c_3 (e : Evidence) :
    review check_06c0477e609c_3 e = .differentLevel ↔
    (e check_06c0477e609c_3).area = .yes ∧ ∃ k, (e check_06c0477e609c_3).category = some k ∧
      k ∉ check_06c0477e609c_3.named := other_level_iff check_06c0477e609c_3 e
example : tests check_06c0477e609c_3 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第二十条（节选）　区、县（市）人民政府应当组织农业农村、自然资源主管部门，对受污染的耕地，采取相关措施进行耕地环境污染综合治理，减少或者消除污染，恢复其基本功能；
层级履行核对
-/
def check_cc8bf1ee6755_20 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], none, false, .duty, "组织农业农村、自然资源主管部门，对受污染的耕地，采取相关措施进行耕地环境污染综合治理，减少或者消除污染，恢复其基本功能"⟩
theorem rule_cc8bf1ee6755_20 (e : Evidence) :
    review check_cc8bf1ee6755_20 e = .differentLevel ↔
    (e check_cc8bf1ee6755_20).area = .yes ∧ ∃ k, (e check_cc8bf1ee6755_20).category = some k ∧
      k ∉ check_cc8bf1ee6755_20.named := other_level_iff check_cc8bf1ee6755_20 e
example : tests check_cc8bf1ee6755_20 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
