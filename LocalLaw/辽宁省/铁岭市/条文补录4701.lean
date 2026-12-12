import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十三条（节选）　市、县（市、区）人民政府应当依据新能源发展相关规划，因地制宜确定新能源发展重点方向，合理有序开发新能源资源。
层级履行核对
-/
def check_4799a4c8793f_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依据新能源发展相关规划，因地制宜确定新能源发展重点方向，合理有序开发新能源资源"⟩
theorem rule_4799a4c8793f_13 (e : Evidence) :
    review check_4799a4c8793f_13 e = .differentLevel ↔
    (e check_4799a4c8793f_13).area = .yes ∧ ∃ k, (e check_4799a4c8793f_13).category = some k ∧
      k ∉ check_4799a4c8793f_13.named := other_level_iff check_4799a4c8793f_13 e
example : tests check_4799a4c8793f_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当依托资源禀赋和电价优势，开展产业链招商，明确重点招商项目，吸引优质项目落地投产，以优质项目和产业规模促进能源结构优化和能源转型，培育经济增长新动能。
层级履行核对
-/
def check_4799a4c8793f_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依托资源禀赋和电价优势，开展产业链招商，明确重点招商项目，吸引优质项目落地投产，以优质项目和产业规模促进能源结构优化和能源转型，培育经济增长新动能"⟩
theorem rule_4799a4c8793f_15 (e : Evidence) :
    review check_4799a4c8793f_15 e = .differentLevel ↔
    (e check_4799a4c8793f_15).area = .yes ∧ ∃ k, (e check_4799a4c8793f_15).category = some k ∧
      k ∉ check_4799a4c8793f_15.named := other_level_iff check_4799a4c8793f_15 e
example : tests check_4799a4c8793f_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当建立新能源项目及配套电网工程审批绿色通道，依法依规规范审批事项，优化审批流程，压缩审批时限，推行全流程网上办理、一次性告知、并联审批等制度，提高审批效率。
层级履行核对
-/
def check_4799a4c8793f_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "建立新能源项目及配套电网工程审批绿色通道，依法依规规范审批事项，优化审批流程，压缩审批时限，推行全流程网上办理、一次性告知、并联审批等制度，提高审批效率"⟩
theorem rule_4799a4c8793f_24 (e : Evidence) :
    review check_4799a4c8793f_24 e = .differentLevel ↔
    (e check_4799a4c8793f_24).area = .yes ∧ ∃ k, (e check_4799a4c8793f_24).category = some k ∧
      k ∉ check_4799a4c8793f_24.named := other_level_iff check_4799a4c8793f_24 e
example : tests check_4799a4c8793f_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织气象主管机构会同有关部门，对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展气象灾害普查，建立气象灾害数据库，按照气象灾害的种类进行气象灾害风险评估，并根据气象灾害分布情况和气象灾害风险评估结果，划定气象灾害风险区域。
层级履行核对
-/
def check_fb081004fcea_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织气象主管机构会同有关部门，对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展气象灾害普查，建立气象灾害数据库，按照气象灾害的种类进行气象灾害风险评估，并根据气象灾害分布情况和气象灾害风险评估结果，划定气象灾害风险区域"⟩
theorem rule_fb081004fcea_9 (e : Evidence) :
    review check_fb081004fcea_9 e = .differentLevel ↔
    (e check_fb081004fcea_9).area = .yes ∧ ∃ k, (e check_fb081004fcea_9).category = some k ∧
      k ∉ check_fb081004fcea_9.named := other_level_iff check_fb081004fcea_9 e
example : tests check_fb081004fcea_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第七条（节选）　市、县（市、区）人民政府应当依法划定或者调整辖区内畜禽禁止养殖区域，并向社会公布。
层级履行核对
-/
def check_94e0c61a0ba0_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依法划定或者调整辖区内畜禽禁止养殖区域，并向社会公布"⟩
theorem rule_94e0c61a0ba0_7 (e : Evidence) :
    review check_94e0c61a0ba0_7 e = .differentLevel ↔
    (e check_94e0c61a0ba0_7).area = .yes ∧ ∃ k, (e check_94e0c61a0ba0_7).category = some k ∧
      k ∉ check_94e0c61a0ba0_7.named := other_level_iff check_94e0c61a0ba0_7 e
example : tests check_94e0c61a0ba0_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
