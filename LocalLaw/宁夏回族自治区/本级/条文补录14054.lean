import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十二条（节选）　县级以上人民政府粮食和储备行政管理部门应当加强对承储主体的信用监管，将承储主体的信用记录、行政处罚等信息纳入信用信息共享平台，依法实施守信激励和失信惩戒。
层级履行核对
-/
def check_1fdda9137c3d_42 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "粮食和储备行政管理部门"), false, .duty, "加强对承储主体的信用监管，将承储主体的信用记录、行政处罚等信息纳入信用信息共享平台，依法实施守信激励和失信惩戒"⟩
theorem rule_1fdda9137c3d_42 (e : Evidence) :
    review check_1fdda9137c3d_42 e = .differentLevel ↔
    (e check_1fdda9137c3d_42).area = .yes ∧ ∃ k, (e check_1fdda9137c3d_42).category = some k ∧
      k ∉ check_1fdda9137c3d_42.named := other_level_iff check_1fdda9137c3d_42 e
example : tests check_1fdda9137c3d_42 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十六条（节选）　县级以上人民政府农业农村主管部门应当将国家规定禁止、淘汰、限制使用的农业投入品目录等信息向社会公布。
层级履行核对
-/
def check_06422e514f3a_16 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .duty, "将国家规定禁止、淘汰、限制使用的农业投入品目录等信息向社会公布"⟩
theorem rule_06422e514f3a_16 (e : Evidence) :
    review check_06422e514f3a_16 e = .differentLevel ↔
    (e check_06422e514f3a_16).area = .yes ∧ ∃ k, (e check_06422e514f3a_16).category = some k ∧
      k ∉ check_06422e514f3a_16.named := other_level_iff check_06422e514f3a_16 e
example : tests check_06422e514f3a_16 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第六条（节选）　县级以上人民政府商务部门负责制定家庭服务业行业规划，建设和管理公益性信息服务平台，协同有关部门组织对家庭服务人员的职业培训。
层级职责核对
-/
def check_0a83b2fe9373_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "商务部门"), false, .assignment, "制定家庭服务业行业规划，建设和管理公益性信息服务平台，协同有关部门组织对家庭服务人员的职业培训"⟩
theorem rule_0a83b2fe9373_6 (e : Evidence) :
    review check_0a83b2fe9373_6 e = .differentLevel ↔
    (e check_0a83b2fe9373_6).area = .yes ∧ ∃ k, (e check_0a83b2fe9373_6).category = some k ∧
      k ∉ check_0a83b2fe9373_6.named := other_level_iff check_0a83b2fe9373_6 e
example : tests check_0a83b2fe9373_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第九条（节选）　县级以上人民政府科学技术行政部门负责制定支持科普工作发展的政策措施，加强对科普工作的统筹协调和督促检查，推动科普事业发展。
层级职责核对
-/
def check_01dabb1abfae_9 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "科学技术行政部门"), false, .assignment, "制定支持科普工作发展的政策措施，加强对科普工作的统筹协调和督促检查，推动科普事业发展"⟩
theorem rule_01dabb1abfae_9 (e : Evidence) :
    review check_01dabb1abfae_9 e = .differentLevel ↔
    (e check_01dabb1abfae_9).area = .yes ∧ ∃ k, (e check_01dabb1abfae_9).category = some k ∧
      k ∉ check_01dabb1abfae_9.named := other_level_iff check_01dabb1abfae_9 e
example : tests check_01dabb1abfae_9 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十四条（节选）　乡镇人民政府负责组织实施，指导和引导农民进行民居抗震加固。
层级职责核对
-/
def check_32d46db29ecb_24 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .assignment, "组织实施，指导和引导农民进行民居抗震加固"⟩
theorem rule_32d46db29ecb_24 (e : Evidence) :
    review check_32d46db29ecb_24 e = .differentLevel ↔
    (e check_32d46db29ecb_24).area = .yes ∧ ∃ k, (e check_32d46db29ecb_24).category = some k ∧
      k ∉ check_32d46db29ecb_24.named := other_level_iff check_32d46db29ecb_24 e
example : tests check_32d46db29ecb_24 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十四条（节选）　县级以上人民政府应当加强对预防接种工作的领导，建立和完善督导考核和责任追究制度，及时协调、解决预防接种管理工作中的重大问题。
层级履行核对
-/
def check_e7c441122edf_34 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "加强对预防接种工作的领导，建立和完善督导考核和责任追究制度，及时协调、解决预防接种管理工作中的重大问题"⟩
theorem rule_e7c441122edf_34 (e : Evidence) :
    review check_e7c441122edf_34 e = .differentLevel ↔
    (e check_e7c441122edf_34).area = .yes ∧ ∃ k, (e check_e7c441122edf_34).category = some k ∧
      k ∉ check_e7c441122edf_34.named := other_level_iff check_e7c441122edf_34 e
example : tests check_e7c441122edf_34 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
