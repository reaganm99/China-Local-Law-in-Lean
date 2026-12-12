import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第二十二条（节选）　市、县（市、区）人民政府及有关部门应当按照主动服务、提前服务、精准服务的原则，采取信息化政务服务平台、社交平台、电话、短信或者其他方式，为市场主体提供办事节点、证照临期、风险预警等方面的提醒服务。
层级履行核对
-/
def check_a219ed69cdee_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "按照主动服务、提前服务、精准服务的原则，采取信息化政务服务平台、社交平台、电话、短信或者其他方式，为市场主体提供办事节点、证照临期、风险预警等方面的提醒服务"⟩
theorem rule_a219ed69cdee_22 (e : Evidence) :
    review check_a219ed69cdee_22 e = .differentLevel ↔
    (e check_a219ed69cdee_22).area = .yes ∧ ∃ k, (e check_a219ed69cdee_22).category = some k ∧
      k ∉ check_a219ed69cdee_22.named := other_level_iff check_a219ed69cdee_22 e
example : tests check_a219ed69cdee_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第四条（节选）　市人民政府城市管理部门负责全市供热及相关活动的监督管理，县级人民政府住房和城乡建设部门或者县级人民政府确定的供热管理部门（以下统称供热主管部门）负责本行政区域内供热以及相关活动的监督管理。
层级职责核对
-/
def check_b895a1a5951d_4 : Rule :=
  ⟨"市人民政府", [.city], (some "城市管理部门"), false, .assignment, "全市供热及相关活动的监督管理，县级人民政府住房和城乡建设部门或者县级人民政府确定的供热管理部门（以下统称供热主管部门）负责本行政区域内供热以及相关活动的监督管理"⟩
theorem rule_b895a1a5951d_4 (e : Evidence) :
    review check_b895a1a5951d_4 e = .differentLevel ↔
    (e check_b895a1a5951d_4).area = .yes ∧ ∃ k, (e check_b895a1a5951d_4).category = some k ∧
      k ∉ check_b895a1a5951d_4.named := other_level_iff check_b895a1a5951d_4 e
example : tests check_b895a1a5951d_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第六条（节选）　市、县（市、区）人民政府应当综合运用环保、土地、财政等政策，引导供热企业通过参股、控股、兼并等形式整合供热资源，推动供热规模化、集约化经营。
层级履行核对
-/
def check_b895a1a5951d_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "综合运用环保、土地、财政等政策，引导供热企业通过参股、控股、兼并等形式整合供热资源，推动供热规模化、集约化经营"⟩
theorem rule_b895a1a5951d_6 (e : Evidence) :
    review check_b895a1a5951d_6 e = .differentLevel ↔
    (e check_b895a1a5951d_6).area = .yes ∧ ∃ k, (e check_b895a1a5951d_6).category = some k ∧
      k ∉ check_b895a1a5951d_6.named := other_level_iff check_b895a1a5951d_6 e
example : tests check_b895a1a5951d_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当分层次、分类别串联各类历史文化遗产，构建融入生产生活的历史文化展示线路、廊道和网络，系统完整展示潍坊历史文化。
层级履行核对
-/
def check_25ca18dd5896_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "分层次、分类别串联各类历史文化遗产，构建融入生产生活的历史文化展示线路、廊道和网络，系统完整展示潍坊历史文化"⟩
theorem rule_25ca18dd5896_35 (e : Evidence) :
    review check_25ca18dd5896_35 e = .differentLevel ↔
    (e check_25ca18dd5896_35).area = .yes ∧ ∃ k, (e check_25ca18dd5896_35).category = some k ∧
      k ∉ check_25ca18dd5896_35.named := other_level_iff check_25ca18dd5896_35 e
example : tests check_25ca18dd5896_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第三条（节选）　市、县（市、区）人民政府应当对本行政区域的大气环境质量负责，加强对大气污染防治工作的组织协调，统筹解决大气污染防治中遇到的重大问题。
层级履行核对
-/
def check_141d49870ee7_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对本行政区域的大气环境质量负责，加强对大气污染防治工作的组织协调，统筹解决大气污染防治中遇到的重大问题"⟩
theorem rule_141d49870ee7_3 (e : Evidence) :
    review check_141d49870ee7_3 e = .differentLevel ↔
    (e check_141d49870ee7_3).area = .yes ∧ ∃ k, (e check_141d49870ee7_3).category = some k ∧
      k ∉ check_141d49870ee7_3.named := other_level_iff check_141d49870ee7_3 e
example : tests check_141d49870ee7_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十二条（节选）　市、县（市）人民政府民政部门应当会同发展改革、自然资源和规划、住房城乡建设、卫生健康等部门，根据本行政区域国土空间规划、老年人分布以及变动等情况，编制养老服务设施布局规划，明确养老服务设施的总体布局、用地和建设规模，征求社会公众意见后，报本级人民政府批准实施。
层级履行核对
-/
def check_00a3dc253861_12 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], (some "民政部门"), false, .duty, "会同发展改革、自然资源和规划、住房城乡建设、卫生健康等部门，根据本行政区域国土空间规划、老年人分布以及变动等情况，编制养老服务设施布局规划，明确养老服务设施的总体布局、用地和建设规模，征求社会公众意见后，报本级人民政府批准实施"⟩
theorem rule_00a3dc253861_12 (e : Evidence) :
    review check_00a3dc253861_12 e = .differentLevel ↔
    (e check_00a3dc253861_12).area = .yes ∧ ∃ k, (e check_00a3dc253861_12).category = some k ∧
      k ∉ check_00a3dc253861_12.named := other_level_iff check_00a3dc253861_12 e
example : tests check_00a3dc253861_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十六条（节选）　县（市、区）人民政府应当根据本地区老年人口数量和分布、养老服务需求等情况，依托镇和街道敬老院、优质民办养老机构等，合理配置区域养老服务中心。
层级履行核对
-/
def check_00a3dc253861_16 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "根据本地区老年人口数量和分布、养老服务需求等情况，依托镇和街道敬老院、优质民办养老机构等，合理配置区域养老服务中心"⟩
theorem rule_00a3dc253861_16 (e : Evidence) :
    review check_00a3dc253861_16 e = .differentLevel ↔
    (e check_00a3dc253861_16).area = .yes ∧ ∃ k, (e check_00a3dc253861_16).category = some k ∧
      k ∉ check_00a3dc253861_16.named := other_level_iff check_00a3dc253861_16 e
example : tests check_00a3dc253861_16 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当按照国家和省有关规定，根据人口老龄化程度、经济社会发展水平，开展养老服务需求评估，制定并实施本地区基本养老服务清单。
层级履行核对
-/
def check_00a3dc253861_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照国家和省有关规定，根据人口老龄化程度、经济社会发展水平，开展养老服务需求评估，制定并实施本地区基本养老服务清单"⟩
theorem rule_00a3dc253861_22 (e : Evidence) :
    review check_00a3dc253861_22 e = .differentLevel ↔
    (e check_00a3dc253861_22).area = .yes ∧ ∃ k, (e check_00a3dc253861_22).category = some k ∧
      k ∉ check_00a3dc253861_22.named := other_level_iff check_00a3dc253861_22 e
example : tests check_00a3dc253861_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文物事业纳入国民经济和社会发展规划。
层级履行核对
-/
def check_5ff8c5397f83_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将文物事业纳入国民经济和社会发展规划"⟩
theorem rule_5ff8c5397f83_6 (e : Evidence) :
    review check_5ff8c5397f83_6 e = .differentLevel ↔
    (e check_5ff8c5397f83_6).area = .yes ∧ ∃ k, (e check_5ff8c5397f83_6).category = some k ∧
      k ∉ check_5ff8c5397f83_6.named := other_level_iff check_5ff8c5397f83_6 e
example : tests check_5ff8c5397f83_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第十一条（节选）　市、县（市、区）人民政府应当依法合理划定、公布文物保护单位的保护范围和建设控制地带，设立保护标志，埋设保护界桩，建立记录档案，确定保护管理责任人。
层级履行核对
-/
def check_5ff8c5397f83_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依法合理划定、公布文物保护单位的保护范围和建设控制地带，设立保护标志，埋设保护界桩，建立记录档案，确定保护管理责任人"⟩
theorem rule_5ff8c5397f83_11 (e : Evidence) :
    review check_5ff8c5397f83_11 e = .differentLevel ↔
    (e check_5ff8c5397f83_11).area = .yes ∧ ∃ k, (e check_5ff8c5397f83_11).category = some k ∧
      k ∉ check_5ff8c5397f83_11.named := other_level_iff check_5ff8c5397f83_11 e
example : tests check_5ff8c5397f83_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第十四条（节选）　市、县（市、区）人民政府应当保护具有较高历史文化价值或者鲜明地域特色的农业遗产、工业遗产、商业老字号、传统村落、革命遗址、历史文化街区等，确定保护名录和保护范围，编制相应的保护发展规划，促进保护和利用。
层级履行核对
-/
def check_5ff8c5397f83_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保护具有较高历史文化价值或者鲜明地域特色的农业遗产、工业遗产、商业老字号、传统村落、革命遗址、历史文化街区等，确定保护名录和保护范围，编制相应的保护发展规划，促进保护和利用"⟩
theorem rule_5ff8c5397f83_14 (e : Evidence) :
    review check_5ff8c5397f83_14 e = .differentLevel ↔
    (e check_5ff8c5397f83_14).area = .yes ∧ ∃ k, (e check_5ff8c5397f83_14).category = some k ∧
      k ∉ check_5ff8c5397f83_14.named := other_level_iff check_5ff8c5397f83_14 e
example : tests check_5ff8c5397f83_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第十九条（节选）　市、县（市、区）人民政府应当制定扶持政策，鼓励支持公民、法人和其他组织参与文物的保护和合理利用，建立博物馆、纪念馆、展览馆或者用作旅游观光、休闲场所等。
层级履行核对
-/
def check_5ff8c5397f83_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定扶持政策，鼓励支持公民、法人和其他组织参与文物的保护和合理利用，建立博物馆、纪念馆、展览馆或者用作旅游观光、休闲场所等"⟩
theorem rule_5ff8c5397f83_19 (e : Evidence) :
    review check_5ff8c5397f83_19 e = .differentLevel ↔
    (e check_5ff8c5397f83_19).area = .yes ∧ ∃ k, (e check_5ff8c5397f83_19).category = some k ∧
      k ∉ check_5ff8c5397f83_19.named := other_level_iff check_5ff8c5397f83_19 e
example : tests check_5ff8c5397f83_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第十六条（节选）　市、县（市、区）人民政府有关行业主管部门应当根据行业（系统）业务特点，在行业安全生产政策、规划计划、应急预案中纳入消防安全内容，指导、督促本行业（系统）相关单位落实消防安全责任制。
层级履行核对
-/
def check_7e65bc0b89c6_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关行业主管部门"), false, .duty, "根据行业（系统）业务特点，在行业安全生产政策、规划计划、应急预案中纳入消防安全内容，指导、督促本行业（系统）相关单位落实消防安全责任制"⟩
theorem rule_7e65bc0b89c6_16 (e : Evidence) :
    review check_7e65bc0b89c6_16 e = .differentLevel ↔
    (e check_7e65bc0b89c6_16).area = .yes ∧ ∃ k, (e check_7e65bc0b89c6_16).category = some k ∧
      k ∉ check_7e65bc0b89c6_16.named := other_level_iff check_7e65bc0b89c6_16 e
example : tests check_7e65bc0b89c6_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第三十条（节选）　市、县（市、区）人民政府应当立足红色文化资源，打造红色文化品牌，开展对外交流与合作。
层级履行核对
-/
def check_0aed0c475d80_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "立足红色文化资源，打造红色文化品牌，开展对外交流与合作"⟩
theorem rule_0aed0c475d80_30 (e : Evidence) :
    review check_0aed0c475d80_30 e = .differentLevel ↔
    (e check_0aed0c475d80_30).area = .yes ∧ ∃ k, (e check_0aed0c475d80_30).category = some k ∧
      k ∉ check_0aed0c475d80_30.named := other_level_iff check_0aed0c475d80_30 e
example : tests check_0aed0c475d80_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第九条（节选）　市、县（市、区）人民政府及其相关部门应当对风筝文化产业在新增建设用地规划空间和计划指标上依法给予支持，保障风筝文化产业发展合理用地需求。
层级履行核对
-/
def check_167b85096c28_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "相关部门"), true, .duty, "对风筝文化产业在新增建设用地规划空间和计划指标上依法给予支持，保障风筝文化产业发展合理用地需求"⟩
theorem rule_167b85096c28_9 (e : Evidence) :
    review check_167b85096c28_9 e = .differentLevel ↔
    (e check_167b85096c28_9).area = .yes ∧ ∃ k, (e check_167b85096c28_9).category = some k ∧
      k ∉ check_167b85096c28_9.named := other_level_iff check_167b85096c28_9 e
example : tests check_167b85096c28_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十三条（节选）　市、县（市、区）人民政府应当健全风筝文化产业人才培养体系，统筹利用各类教育培训资源，推动校企合作，支持高等院校、中等职业学校（含技工学校）和培训机构增设风筝文化产业相关课程或者专业，完善教学实习实训场地设施，提高风筝文化产业人才教育培训质量。
层级履行核对
-/
def check_167b85096c28_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "健全风筝文化产业人才培养体系，统筹利用各类教育培训资源，推动校企合作，支持高等院校、中等职业学校（含技工学校）和培训机构增设风筝文化产业相关课程或者专业，完善教学实习实训场地设施，提高风筝文化产业人才教育培训质量"⟩
theorem rule_167b85096c28_13 (e : Evidence) :
    review check_167b85096c28_13 e = .differentLevel ↔
    (e check_167b85096c28_13).area = .yes ∧ ∃ k, (e check_167b85096c28_13).category = some k ∧
      k ∉ check_167b85096c28_13.named := other_level_iff check_167b85096c28_13 e
example : tests check_167b85096c28_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
