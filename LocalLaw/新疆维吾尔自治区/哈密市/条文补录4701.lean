import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十六条（节选）　区（县）人民政府应当对城市供热专项规划区域内的既有住宅进行改造，逐步达到供热分户计量或者直供直管到户。
层级履行核对
-/
def check_6b3f4aedbbce_16 : Rule :=
  ⟨"区（县）人民政府", [.county, .district], none, false, .duty, "对城市供热专项规划区域内的既有住宅进行改造，逐步达到供热分户计量或者直供直管到户"⟩
theorem rule_6b3f4aedbbce_16 (e : Evidence) :
    review check_6b3f4aedbbce_16 e = .differentLevel ↔
    (e check_6b3f4aedbbce_16).area = .yes ∧ ∃ k, (e check_6b3f4aedbbce_16).category = some k ∧
      k ∉ check_6b3f4aedbbce_16.named := other_level_iff check_6b3f4aedbbce_16 e
example : tests check_6b3f4aedbbce_16 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第九条（节选）　市、区（县）人民政府应当利用信息化、数字化、智能化的新技术开展城市更新工作，依托城市信息化建设共性基础平台建立统一的城市更新信息系统，完善数据共享机制，保障城市更新项目实施，维护城市公共安全。
层级履行核对
-/
def check_cf8fad24ff9a_9 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "利用信息化、数字化、智能化的新技术开展城市更新工作，依托城市信息化建设共性基础平台建立统一的城市更新信息系统，完善数据共享机制，保障城市更新项目实施，维护城市公共安全"⟩
theorem rule_cf8fad24ff9a_9 (e : Evidence) :
    review check_cf8fad24ff9a_9 e = .differentLevel ↔
    (e check_cf8fad24ff9a_9).area = .yes ∧ ∃ k, (e check_cf8fad24ff9a_9).category = some k ∧
      k ∉ check_cf8fad24ff9a_9.named := other_level_iff check_cf8fad24ff9a_9 e
example : tests check_cf8fad24ff9a_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十七条（节选）　市、区（县）人民政府应当通过积极申请国家和自治区财政资金、吸引社会资本参与、引导物业权利人自筹资金、探索市场化融资模式等方式统筹各类资金支持城市更新项目建设。
层级履行核对
-/
def check_cf8fad24ff9a_27 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "通过积极申请国家和自治区财政资金、吸引社会资本参与、引导物业权利人自筹资金、探索市场化融资模式等方式统筹各类资金支持城市更新项目建设"⟩
theorem rule_cf8fad24ff9a_27 (e : Evidence) :
    review check_cf8fad24ff9a_27 e = .differentLevel ↔
    (e check_cf8fad24ff9a_27).area = .yes ∧ ∃ k, (e check_cf8fad24ff9a_27).category = some k ∧
      k ∉ check_cf8fad24ff9a_27.named := other_level_iff check_cf8fad24ff9a_27 e
example : tests check_cf8fad24ff9a_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十条（节选）　市、区（县）人民政府应当向具有本市户籍并居住在本市的老年人提供基本养老公共服务，根据老年人口自然增长和经济社会发展水平，逐步增加居家养老基本公共服务内容，扩大服务对象范围，提高政府补贴标准，建立基本养老公共服务目录并向社会公布。
层级履行核对
-/
def check_794d13e6434f_20 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "向具有本市户籍并居住在本市的老年人提供基本养老公共服务，根据老年人口自然增长和经济社会发展水平，逐步增加居家养老基本公共服务内容，扩大服务对象范围，提高政府补贴标准，建立基本养老公共服务目录并向社会公布"⟩
theorem rule_794d13e6434f_20 (e : Evidence) :
    review check_794d13e6434f_20 e = .differentLevel ↔
    (e check_794d13e6434f_20).area = .yes ∧ ∃ k, (e check_794d13e6434f_20).category = some k ∧
      k ∉ check_794d13e6434f_20.named := other_level_iff check_794d13e6434f_20 e
example : tests check_794d13e6434f_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第十三条（节选）　市、区（县）人民政府应当组织有关部门在戈壁边界设立地理界标、警示标志和戈壁保护宣传牌等。
层级履行核对
-/
def check_5fe796f193c5_13 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "组织有关部门在戈壁边界设立地理界标、警示标志和戈壁保护宣传牌等"⟩
theorem rule_5fe796f193c5_13 (e : Evidence) :
    review check_5fe796f193c5_13 e = .differentLevel ↔
    (e check_5fe796f193c5_13).area = .yes ∧ ∃ k, (e check_5fe796f193c5_13).category = some k ∧
      k ∉ check_5fe796f193c5_13.named := other_level_iff check_5fe796f193c5_13 e
example : tests check_5fe796f193c5_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第二十二条（节选）　市、区（县）人民政府应当将用水总量、地下水开采量、重要水功能区水质等主要指标和管理措施纳入经济社会发展综合评价体系和生态建设考核体系，并将水资源保护情况作为领导干部自然资源资产离任审计或者任期经济责任审计内容。
层级履行核对
-/
def check_e74a124d20f1_22 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "将用水总量、地下水开采量、重要水功能区水质等主要指标和管理措施纳入经济社会发展综合评价体系和生态建设考核体系，并将水资源保护情况作为领导干部自然资源资产离任审计或者任期经济责任审计内容"⟩
theorem rule_e74a124d20f1_22 (e : Evidence) :
    review check_e74a124d20f1_22 e = .differentLevel ↔
    (e check_e74a124d20f1_22).area = .yes ∧ ∃ k, (e check_e74a124d20f1_22).category = some k ∧
      k ∉ check_e74a124d20f1_22.named := other_level_iff check_e74a124d20f1_22 e
example : tests check_e74a124d20f1_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十四条（节选）　市、区（县）人民政府应当依托市12345政务服务便民热线，为经营主体提供全天候服务，接受咨询、求助、建议和投诉举报，畅通政企沟通渠道。
层级履行核对
-/
def check_b0f68332bc60_24 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "依托市12345政务服务便民热线，为经营主体提供全天候服务，接受咨询、求助、建议和投诉举报，畅通政企沟通渠道"⟩
theorem rule_b0f68332bc60_24 (e : Evidence) :
    review check_b0f68332bc60_24 e = .differentLevel ↔
    (e check_b0f68332bc60_24).area = .yes ∧ ∃ k, (e check_b0f68332bc60_24).category = some k ∧
      k ∉ check_b0f68332bc60_24.named := other_level_iff check_b0f68332bc60_24 e
example : tests check_b0f68332bc60_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
