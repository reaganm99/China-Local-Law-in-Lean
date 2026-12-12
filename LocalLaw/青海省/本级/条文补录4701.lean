import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十八条（节选）　省人民政府应当在决议规定期限内，将执行决议情况向省人大常委会报告。
层级履行核对
-/
def check_cf03917619ca_18 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "在决议规定期限内，将执行决议情况向省人大常委会报告"⟩
theorem rule_cf03917619ca_18 (e : Evidence) :
    review check_cf03917619ca_18 e = .differentLevel ↔
    (e check_cf03917619ca_18).area = .yes ∧ ∃ k, (e check_cf03917619ca_18).category = some k ∧
      k ∉ check_cf03917619ca_18.named := other_level_iff check_cf03917619ca_18 e
example : tests check_cf03917619ca_18 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第六条（节选）　县级以上人民政府发展改革部门负责本行政区域内公共信用信息工作的综合协调和监督管理，会同信息提供主体建立信息共享机制。
层级职责核对
-/
def check_5798ff94b3e4_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "发展改革部门"), false, .assignment, "本行政区域内公共信用信息工作的综合协调和监督管理，会同信息提供主体建立信息共享机制"⟩
theorem rule_5798ff94b3e4_6 (e : Evidence) :
    review check_5798ff94b3e4_6 e = .differentLevel ↔
    (e check_5798ff94b3e4_6).area = .yes ∧ ∃ k, (e check_5798ff94b3e4_6).category = some k ∧
      k ∉ check_5798ff94b3e4_6.named := other_level_iff check_5798ff94b3e4_6 e
example : tests check_5798ff94b3e4_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第十三条（节选）　省人民政府农业农村主管部门应当结合本省实际，制定动物疫病强制免疫计划；
层级履行核对
-/
def check_00325e101a4f_13 : Rule :=
  ⟨"省人民政府", [.province], (some "农业农村主管部门"), false, .duty, "结合本省实际，制定动物疫病强制免疫计划"⟩
theorem rule_00325e101a4f_13 (e : Evidence) :
    review check_00325e101a4f_13 e = .differentLevel ↔
    (e check_00325e101a4f_13).area = .yes ∧ ∃ k, (e check_00325e101a4f_13).category = some k ∧
      k ∉ check_00325e101a4f_13.named := other_level_iff check_00325e101a4f_13 e
example : tests check_00325e101a4f_13 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第十八条（节选）　省人民政府农业农村主管部门应当根据国家规定落实禁止或者限制特定动物、动物产品跨区域调运等措施，并开展特定动物、动物产品调入或者调出本省的风险评估。
层级履行核对
-/
def check_00325e101a4f_18 : Rule :=
  ⟨"省人民政府", [.province], (some "农业农村主管部门"), false, .duty, "根据国家规定落实禁止或者限制特定动物、动物产品跨区域调运等措施，并开展特定动物、动物产品调入或者调出本省的风险评估"⟩
theorem rule_00325e101a4f_18 (e : Evidence) :
    review check_00325e101a4f_18 e = .differentLevel ↔
    (e check_00325e101a4f_18).area = .yes ∧ ∃ k, (e check_00325e101a4f_18).category = some k ∧
      k ∉ check_00325e101a4f_18.named := other_level_iff check_00325e101a4f_18 e
example : tests check_00325e101a4f_18 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第四十条（节选）　县级以上人民政府应当优化生态旅游发展布局，实施生态旅游空间管控与环境容量调控，丰富生态旅游产业体系，打造重点生态旅游景区、生态旅游线路和生态旅游风景道，完善旅游基础和配套服务设施，提升旅游服务标准，加强宣传推广，构建生态旅游品牌体系，推动旅游服务国际化、标准化、数字化，建设国际生态旅游目的地。
层级履行核对
-/
def check_725980c6b219_40 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "优化生态旅游发展布局，实施生态旅游空间管控与环境容量调控，丰富生态旅游产业体系，打造重点生态旅游景区、生态旅游线路和生态旅游风景道，完善旅游基础和配套服务设施，提升旅游服务标准，加强宣传推广，构建生态旅游品牌体系，推动旅游服务国际化、标准化、数字化，建设国际生态旅游目的地"⟩
theorem rule_725980c6b219_40 (e : Evidence) :
    review check_725980c6b219_40 e = .differentLevel ↔
    (e check_725980c6b219_40).area = .yes ∧ ∃ k, (e check_725980c6b219_40).category = some k ∧
      k ∉ check_725980c6b219_40.named := other_level_iff check_725980c6b219_40 e
example : tests check_725980c6b219_40 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第八条（节选）　县级以上人民政府的安全生产委员会负责研究部署、统筹协调本地区安全生产工作，提出安全生产工作的政策措施，定期分析研判安全生产形势，及时协调、解决安全生产监督管理中的重大问题。
层级职责核对
-/
def check_4a0c77326696_8 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "的安全生产委员会"), false, .assignment, "研究部署、统筹协调本地区安全生产工作，提出安全生产工作的政策措施，定期分析研判安全生产形势，及时协调、解决安全生产监督管理中的重大问题"⟩
theorem rule_4a0c77326696_8 (e : Evidence) :
    review check_4a0c77326696_8 e = .differentLevel ↔
    (e check_4a0c77326696_8).area = .yes ∧ ∃ k, (e check_4a0c77326696_8).category = some k ∧
      k ∉ check_4a0c77326696_8.named := other_level_iff check_4a0c77326696_8 e
example : tests check_4a0c77326696_8 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第八条（节选）　省人民政府文物行政部门负责组织文物鉴定委员会，在本省行政区域内开展文物鉴定工作，提供文物咨询、鉴定等服务。
层级职责核对
-/
def check_b050fcd417b2_8 : Rule :=
  ⟨"省人民政府", [.province], (some "文物行政部门"), false, .assignment, "组织文物鉴定委员会，在本省行政区域内开展文物鉴定工作，提供文物咨询、鉴定等服务"⟩
theorem rule_b050fcd417b2_8 (e : Evidence) :
    review check_b050fcd417b2_8 e = .differentLevel ↔
    (e check_b050fcd417b2_8).area = .yes ∧ ∃ k, (e check_b050fcd417b2_8).category = some k ∧
      k ∉ check_b050fcd417b2_8.named := other_level_iff check_b050fcd417b2_8 e
example : tests check_b050fcd417b2_8 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第二十九条（节选）　县级以上人民政府民政主管部门负责组织、指导村民委员会成员的培训工作，制定培训工作计划，建立健全教育培训工作机制，并督促实施对村民委员会成员的培训工作。
层级职责核对
-/
def check_655de84c6799_29 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "民政主管部门"), false, .assignment, "组织、指导村民委员会成员的培训工作，制定培训工作计划，建立健全教育培训工作机制，并督促实施对村民委员会成员的培训工作"⟩
theorem rule_655de84c6799_29 (e : Evidence) :
    review check_655de84c6799_29 e = .differentLevel ↔
    (e check_655de84c6799_29).area = .yes ∧ ∃ k, (e check_655de84c6799_29).category = some k ∧
      k ∉ check_655de84c6799_29.named := other_level_iff check_655de84c6799_29 e
example : tests check_655de84c6799_29 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内节能工作的组织领导，将节能工作纳入本行政区域国民经济和社会发展规划、年度计划。
层级职责核对
-/
def check_c7cf16e358ea_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内节能工作的组织领导，将节能工作纳入本行政区域国民经济和社会发展规划、年度计划"⟩
theorem rule_c7cf16e358ea_4 (e : Evidence) :
    review check_c7cf16e358ea_4 e = .differentLevel ↔
    (e check_c7cf16e358ea_4).area = .yes ∧ ∃ k, (e check_c7cf16e358ea_4).category = some k ∧
      k ∉ check_c7cf16e358ea_4.named := other_level_iff check_c7cf16e358ea_4 e
example : tests check_c7cf16e358ea_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第七条（节选）　县级以上人民政府负责妇女儿童工作的机构，组织、协调、指导、督促有关部门做好家庭教育工作。
层级职责核对
-/
def check_640598eb8fb8_7 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "妇女儿童工作的机构，组织、协调、指导、督促有关部门做好家庭教育工作"⟩
theorem rule_640598eb8fb8_7 (e : Evidence) :
    review check_640598eb8fb8_7 e = .differentLevel ↔
    (e check_640598eb8fb8_7).area = .yes ∧ ∃ k, (e check_640598eb8fb8_7).category = some k ∧
      k ∉ check_640598eb8fb8_7.named := other_level_iff check_640598eb8fb8_7 e
example : tests check_640598eb8fb8_7 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第二十四条（节选）　县级以上人民政府可以组织或者委托第三方，对本地区家长学校、家庭教育指导机构等进行督导、评估。
层级权限核对
-/
def check_640598eb8fb8_24 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "组织或者委托第三方，对本地区家长学校、家庭教育指导机构等进行督导、评估"⟩
theorem rule_640598eb8fb8_24 (e : Evidence) :
    review check_640598eb8fb8_24 e = .differentLevel ↔
    (e check_640598eb8fb8_24).area = .yes ∧ ∃ k, (e check_640598eb8fb8_24).category = some k ∧
      k ∉ check_640598eb8fb8_24.named := other_level_iff check_640598eb8fb8_24 e
example : tests check_640598eb8fb8_24 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第六条（节选）　县级以上人民政府负责妇女儿童工作的机构（妇女儿童工作委员会或者联席会议），负责未成年人保护工作的组织、协调、指导、督促，统筹有关部门共同做好相关工作。
层级职责核对
-/
def check_d6fcc620bbf9_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "妇女儿童工作的机构（妇女儿童工作委员会或者联席会议），负责未成年人保护工作的组织、协调、指导、督促，统筹有关部门共同做好相关工作"⟩
theorem rule_d6fcc620bbf9_6 (e : Evidence) :
    review check_d6fcc620bbf9_6 e = .differentLevel ↔
    (e check_d6fcc620bbf9_6).area = .yes ∧ ∃ k, (e check_d6fcc620bbf9_6).category = some k ∧
      k ∉ check_d6fcc620bbf9_6.named := other_level_iff check_d6fcc620bbf9_6 e
example : tests check_d6fcc620bbf9_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第四十六条（节选）　县级以上人民政府应当依托12345政务服务等热线，及时受理、转介侵犯未成年人权益保护的投诉、举报；
层级履行核对
-/
def check_d6fcc620bbf9_46 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "依托12345政务服务等热线，及时受理、转介侵犯未成年人权益保护的投诉、举报"⟩
theorem rule_d6fcc620bbf9_46 (e : Evidence) :
    review check_d6fcc620bbf9_46 e = .differentLevel ↔
    (e check_d6fcc620bbf9_46).area = .yes ∧ ∃ k, (e check_d6fcc620bbf9_46).category = some k ∧
      k ∉ check_d6fcc620bbf9_46.named := other_level_iff check_d6fcc620bbf9_46 e
example : tests check_d6fcc620bbf9_46 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水利工程的监督管理工作，其设置的水利工程管理单位具体负责管理范围内水利工程的管理、运行和维护。
层级职责核对
-/
def check_a5ccae2ed23d_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "本行政区域内水利工程的监督管理工作，其设置的水利工程管理单位具体负责管理范围内水利工程的管理、运行和维护"⟩
theorem rule_a5ccae2ed23d_5 (e : Evidence) :
    review check_a5ccae2ed23d_5 e = .differentLevel ↔
    (e check_a5ccae2ed23d_5).area = .yes ∧ ∃ k, (e check_a5ccae2ed23d_5).category = some k ∧
      k ∉ check_a5ccae2ed23d_5.named := other_level_iff check_a5ccae2ed23d_5 e
example : tests check_a5ccae2ed23d_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第九条（节选）　省人民政府能源主管部门负责组织和协调全省清洁能源资源的调查，自然资源、农业农村、水利、气象等部门在各自职责范围内负责清洁能源资源的调查，并将调查结果报省人民政府能源主管部门汇总。
层级职责核对
-/
def check_949359fca10f_9 : Rule :=
  ⟨"省人民政府", [.province], (some "能源主管部门"), false, .assignment, "组织和协调全省清洁能源资源的调查，自然资源、农业农村、水利、气象等部门在各自职责范围内负责清洁能源资源的调查，并将调查结果报省人民政府能源主管部门汇总"⟩
theorem rule_949359fca10f_9 (e : Evidence) :
    review check_949359fca10f_9 e = .differentLevel ↔
    (e check_949359fca10f_9).area = .yes ∧ ∃ k, (e check_949359fca10f_9).category = some k ∧
      k ∉ check_949359fca10f_9.named := other_level_iff check_949359fca10f_9 e
example : tests check_949359fca10f_9 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第五条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内湿地资源的监督管理，负责湿地保护规划和相关地方标准拟定，湿地开发利用的监督管理，湿地生态保护修复工作。
层级职责核对
-/
def check_5b2da4494e73_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业草原主管部门"), false, .assignment, "本行政区域内湿地资源的监督管理，负责湿地保护规划和相关地方标准拟定，湿地开发利用的监督管理，湿地生态保护修复工作"⟩
theorem rule_5b2da4494e73_5 (e : Evidence) :
    review check_5b2da4494e73_5 e = .differentLevel ↔
    (e check_5b2da4494e73_5).area = .yes ∧ ∃ k, (e check_5b2da4494e73_5).category = some k ∧
      k ∉ check_5b2da4494e73_5.named := other_level_iff check_5b2da4494e73_5 e
example : tests check_5b2da4494e73_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第九条（节选）　县级人民政府应当在野生动物可能造成危害的区域，根据实际情况和需要，采取建设隔离防护设施、配置监测预警设备、设置安全警示标志、开展巡护和宣传、组织防护培训等措施，有效预防和控制野生动物可能造成的危害。
层级履行核对
-/
def check_3080f840915f_9 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .duty, "在野生动物可能造成危害的区域，根据实际情况和需要，采取建设隔离防护设施、配置监测预警设备、设置安全警示标志、开展巡护和宣传、组织防护培训等措施，有效预防和控制野生动物可能造成的危害"⟩
theorem rule_3080f840915f_9 (e : Evidence) :
    review check_3080f840915f_9 e = .differentLevel ↔
    (e check_3080f840915f_9).area = .yes ∧ ∃ k, (e check_3080f840915f_9).category = some k ∧
      k ∉ check_3080f840915f_9.named := other_level_iff check_3080f840915f_9 e
example : tests check_3080f840915f_9 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第四条（节选）　县级以上人民政府应当构建全方位预算绩效管理格局，对本级政府预算、部门预算、政策和项目预算实施绩效管理；
层级履行核对
-/
def check_90d2ae39de53_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "构建全方位预算绩效管理格局，对本级政府预算、部门预算、政策和项目预算实施绩效管理"⟩
theorem rule_90d2ae39de53_4 (e : Evidence) :
    review check_90d2ae39de53_4 e = .differentLevel ↔
    (e check_90d2ae39de53_4).area = .yes ∧ ∃ k, (e check_90d2ae39de53_4).category = some k ∧
      k ∉ check_90d2ae39de53_4.named := other_level_iff check_90d2ae39de53_4 e
example : tests check_90d2ae39de53_4 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第六条（节选）　县级以上人民政府财政部门负责本级预算绩效管理工作的组织协调，指导考核本级各部门和下级人民政府财政部门预算绩效管理工作。
层级职责核对
-/
def check_90d2ae39de53_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .assignment, "本级预算绩效管理工作的组织协调，指导考核本级各部门和下级人民政府财政部门预算绩效管理工作"⟩
theorem rule_90d2ae39de53_6 (e : Evidence) :
    review check_90d2ae39de53_6 e = .differentLevel ↔
    (e check_90d2ae39de53_6).area = .yes ∧ ∃ k, (e check_90d2ae39de53_6).category = some k ∧
      k ∉ check_90d2ae39de53_6.named := other_level_iff check_90d2ae39de53_6 e
example : tests check_90d2ae39de53_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
