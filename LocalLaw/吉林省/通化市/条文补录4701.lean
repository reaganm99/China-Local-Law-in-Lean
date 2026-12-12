import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第十条（节选）　市、县两级人民政府应当对宜参用地开展普查。
层级履行核对
-/
def check_85df2b7f3237_10 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "对宜参用地开展普查"⟩
theorem rule_85df2b7f3237_10 (e : Evidence) :
    review check_85df2b7f3237_10 e = .differentLevel ↔
    (e check_85df2b7f3237_10).area = .yes ∧ ∃ k, (e check_85df2b7f3237_10).category = some k ∧
      k ∉ check_85df2b7f3237_10.named := other_level_iff check_85df2b7f3237_10 e
example : tests check_85df2b7f3237_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第二十四条（节选）　市、县两级人民政府应当根据法律法规和政策规定，在土地、资金、人才等方面制定具体措施，支持人参种质资源保护、技术改造、科技创新、节能减排、品牌创建。
层级履行核对
-/
def check_85df2b7f3237_24 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "根据法律法规和政策规定，在土地、资金、人才等方面制定具体措施，支持人参种质资源保护、技术改造、科技创新、节能减排、品牌创建"⟩
theorem rule_85df2b7f3237_24 (e : Evidence) :
    review check_85df2b7f3237_24 e = .differentLevel ↔
    (e check_85df2b7f3237_24).area = .yes ∧ ∃ k, (e check_85df2b7f3237_24).category = some k ∧
      k ∉ check_85df2b7f3237_24.named := other_level_iff check_85df2b7f3237_24 e
example : tests check_85df2b7f3237_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三十一条（节选）　市、县两级人民政府应当对人参科研项目给予重点扶持。
层级履行核对
-/
def check_85df2b7f3237_31 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "对人参科研项目给予重点扶持"⟩
theorem rule_85df2b7f3237_31 (e : Evidence) :
    review check_85df2b7f3237_31 e = .differentLevel ↔
    (e check_85df2b7f3237_31).area = .yes ∧ ∃ k, (e check_85df2b7f3237_31).category = some k ∧
      k ∉ check_85df2b7f3237_31.named := other_level_iff check_85df2b7f3237_31 e
example : tests check_85df2b7f3237_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三十三条（节选）　市、县两级人民政府应当注重人参产业园区建设，完善产业配套，鼓励和扶持中小企业向人参产业园区集聚，提高人参产业竞争力。
层级履行核对
-/
def check_85df2b7f3237_33 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "注重人参产业园区建设，完善产业配套，鼓励和扶持中小企业向人参产业园区集聚，提高人参产业竞争力"⟩
theorem rule_85df2b7f3237_33 (e : Evidence) :
    review check_85df2b7f3237_33 e = .differentLevel ↔
    (e check_85df2b7f3237_33).area = .yes ∧ ∃ k, (e check_85df2b7f3237_33).category = some k ∧
      k ∉ check_85df2b7f3237_33.named := other_level_iff check_85df2b7f3237_33 e
example : tests check_85df2b7f3237_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第七条（节选）　市、县（市、区）人民政府应当面向域内外宣传人才发展政策、重点人才项目和人才创新创业事迹。
层级履行核对
-/
def check_34d62b761880_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "面向域内外宣传人才发展政策、重点人才项目和人才创新创业事迹"⟩
theorem rule_34d62b761880_7 (e : Evidence) :
    review check_34d62b761880_7 e = .differentLevel ↔
    (e check_34d62b761880_7).area = .yes ∧ ∃ k, (e check_34d62b761880_7).category = some k ∧
      k ∉ check_34d62b761880_7.named := other_level_iff check_34d62b761880_7 e
example : tests check_34d62b761880_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第十六条（节选）　市、县、区人民政府应当根据保护水源的实际需要，在准保护区内采用工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入水源。
层级履行核对
-/
def check_b376b9c9558a_16 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "根据保护水源的实际需要，在准保护区内采用工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入水源"⟩
theorem rule_b376b9c9558a_16 (e : Evidence) :
    review check_b376b9c9558a_16 e = .differentLevel ↔
    (e check_b376b9c9558a_16).area = .yes ∧ ∃ k, (e check_b376b9c9558a_16).category = some k ∧
      k ∉ check_b376b9c9558a_16.named := other_level_iff check_b376b9c9558a_16 e
example : tests check_b376b9c9558a_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第二十六条（节选）　市、县、区人民政府应当组织生态环境、水行政以及其他有关部门，整合水源水环境质量监测资源，科学确定监测的范围、项目、位置和频次，统一开展水环境质量监测、预报、预警，及时掌握水源水环境质量状况。
层级履行核对
-/
def check_b376b9c9558a_26 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "组织生态环境、水行政以及其他有关部门，整合水源水环境质量监测资源，科学确定监测的范围、项目、位置和频次，统一开展水环境质量监测、预报、预警，及时掌握水源水环境质量状况"⟩
theorem rule_b376b9c9558a_26 (e : Evidence) :
    review check_b376b9c9558a_26 e = .differentLevel ↔
    (e check_b376b9c9558a_26).area = .yes ∧ ∃ k, (e check_b376b9c9558a_26).category = some k ∧
      k ∉ check_b376b9c9558a_26.named := other_level_iff check_b376b9c9558a_26 e
example : tests check_b376b9c9558a_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第三十五条（节选）　市、县两级人民政府应当实施生活垃圾分类投放、分类收集、分类运输和分类处置。
层级履行核对
-/
def check_9af5cc345bba_35 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "实施生活垃圾分类投放、分类收集、分类运输和分类处置"⟩
theorem rule_9af5cc345bba_35 (e : Evidence) :
    review check_9af5cc345bba_35 e = .differentLevel ↔
    (e check_9af5cc345bba_35).area = .yes ∧ ∃ k, (e check_9af5cc345bba_35).category = some k ∧
      k ∉ check_9af5cc345bba_35.named := other_level_iff check_9af5cc345bba_35 e
example : tests check_9af5cc345bba_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第四十二条（节选）　市、县两级人民政府城市市容和环境卫生主管部门应当参与配套环境卫生设施的规划、设计和竣工验收。
层级履行核对
-/
def check_9af5cc345bba_42 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], (some "城市市容和环境卫生主管部门"), false, .duty, "参与配套环境卫生设施的规划、设计和竣工验收"⟩
theorem rule_9af5cc345bba_42 (e : Evidence) :
    review check_9af5cc345bba_42 e = .differentLevel ↔
    (e check_9af5cc345bba_42).area = .yes ∧ ∃ k, (e check_9af5cc345bba_42).category = some k ∧
      k ∉ check_9af5cc345bba_42.named := other_level_iff check_9af5cc345bba_42 e
example : tests check_9af5cc345bba_42 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第十四条（节选）　市、县两级人民政府应当将浑江流域水环境保护情况纳入环境状况和环境保护目标完成情况年度报告，每年向本级人民代表大会或者人民代表大会常务委员会报告，依法接受监督。
层级履行核对
-/
def check_8f5c0d76b74b_14 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "将浑江流域水环境保护情况纳入环境状况和环境保护目标完成情况年度报告，每年向本级人民代表大会或者人民代表大会常务委员会报告，依法接受监督"⟩
theorem rule_8f5c0d76b74b_14 (e : Evidence) :
    review check_8f5c0d76b74b_14 e = .differentLevel ↔
    (e check_8f5c0d76b74b_14).area = .yes ∧ ∃ k, (e check_8f5c0d76b74b_14).category = some k ∧
      k ∉ check_8f5c0d76b74b_14.named := other_level_iff check_8f5c0d76b74b_14 e
example : tests check_8f5c0d76b74b_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十九条（节选）　市、县两级人民政府应当遵守浑江流域生态保护红线和生态空间的主体功能定位，严格管控生态空间，维护良好生态环境。
层级履行核对
-/
def check_8f5c0d76b74b_29 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "遵守浑江流域生态保护红线和生态空间的主体功能定位，严格管控生态空间，维护良好生态环境"⟩
theorem rule_8f5c0d76b74b_29 (e : Evidence) :
    review check_8f5c0d76b74b_29 e = .differentLevel ↔
    (e check_8f5c0d76b74b_29).area = .yes ∧ ∃ k, (e check_8f5c0d76b74b_29).category = some k ∧
      k ∉ check_8f5c0d76b74b_29.named := other_level_iff check_8f5c0d76b74b_29 e
example : tests check_8f5c0d76b74b_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第三十二条（节选）　市、县两级人民政府应当系统推进浑江流域内矿山生态环境修复工程，采取回填复垦、植树造林、基岩裸露地覆土及修筑排水沟、引流渠、防渗漏处理等措施，实施采露矿山废弃地、闭坑矿山、采煤塌陷区等生态环境修复。
层级履行核对
-/
def check_8f5c0d76b74b_32 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "系统推进浑江流域内矿山生态环境修复工程，采取回填复垦、植树造林、基岩裸露地覆土及修筑排水沟、引流渠、防渗漏处理等措施，实施采露矿山废弃地、闭坑矿山、采煤塌陷区等生态环境修复"⟩
theorem rule_8f5c0d76b74b_32 (e : Evidence) :
    review check_8f5c0d76b74b_32 e = .differentLevel ↔
    (e check_8f5c0d76b74b_32).area = .yes ∧ ∃ k, (e check_8f5c0d76b74b_32).category = some k ∧
      k ∉ check_8f5c0d76b74b_32.named := other_level_iff check_8f5c0d76b74b_32 e
example : tests check_8f5c0d76b74b_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第七条（节选）　县（市、区）人民政府应当根据公共资源配置、人口数量、治理能力等情况划定社区。
层级履行核对
-/
def check_4c18786bd49a_7 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "根据公共资源配置、人口数量、治理能力等情况划定社区"⟩
theorem rule_4c18786bd49a_7 (e : Evidence) :
    review check_4c18786bd49a_7 e = .differentLevel ↔
    (e check_4c18786bd49a_7).area = .yes ∧ ∃ k, (e check_4c18786bd49a_7).category = some k ∧
      k ∉ check_4c18786bd49a_7.named := other_level_iff check_4c18786bd49a_7 e
example : tests check_4c18786bd49a_7 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十一条（节选）　市、县两级人民政府可以通过政府购买服务或者合作开发等方式，探索智慧社区建设市场化运营模式，创新智慧社区建设投融资机制，支持各类市场主体承接智慧社区建设项目运营。
层级权限核对
-/
def check_4c18786bd49a_11 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .power, "通过政府购买服务或者合作开发等方式，探索智慧社区建设市场化运营模式，创新智慧社区建设投融资机制，支持各类市场主体承接智慧社区建设项目运营"⟩
theorem rule_4c18786bd49a_11 (e : Evidence) :
    review check_4c18786bd49a_11 e = .differentLevel ↔
    (e check_4c18786bd49a_11).area = .yes ∧ ∃ k, (e check_4c18786bd49a_11).category = some k ∧
      k ∉ check_4c18786bd49a_11.named := other_level_iff check_4c18786bd49a_11 e
example : tests check_4c18786bd49a_11 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十三条（节选）　县（市、区）人民政府应当建立并实行社区网格化服务管理。
层级履行核对
-/
def check_4c18786bd49a_13 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "建立并实行社区网格化服务管理"⟩
theorem rule_4c18786bd49a_13 (e : Evidence) :
    review check_4c18786bd49a_13 e = .differentLevel ↔
    (e check_4c18786bd49a_13).area = .yes ∧ ∃ k, (e check_4c18786bd49a_13).category = some k ∧
      k ∉ check_4c18786bd49a_13.named := other_level_iff check_4c18786bd49a_13 e
example : tests check_4c18786bd49a_13 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十三条（节选）　县（市、区）人民政府应当以社会主义核心价值观为引领，推进社会公德、职业道德、个人品德建设，弘扬优秀传统文化、培育社区邻里文化、倡导家教家风建设，营造文明社区氛围。
层级履行核对
-/
def check_4c18786bd49a_23 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "以社会主义核心价值观为引领，推进社会公德、职业道德、个人品德建设，弘扬优秀传统文化、培育社区邻里文化、倡导家教家风建设，营造文明社区氛围"⟩
theorem rule_4c18786bd49a_23 (e : Evidence) :
    review check_4c18786bd49a_23 e = .differentLevel ↔
    (e check_4c18786bd49a_23).area = .yes ∧ ∃ k, (e check_4c18786bd49a_23).category = some k ∧
      k ∉ check_4c18786bd49a_23.named := other_level_iff check_4c18786bd49a_23 e
example : tests check_4c18786bd49a_23 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十九条（节选）　县（市、区）人民政府及其有关部门应当对社区治理中做出突出贡献的单位和个人，按照国家或者省有关规定，给予表彰和奖励。
层级履行核对
-/
def check_4c18786bd49a_39 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "有关部门"), true, .duty, "对社区治理中做出突出贡献的单位和个人，按照国家或者省有关规定，给予表彰和奖励"⟩
theorem rule_4c18786bd49a_39 (e : Evidence) :
    review check_4c18786bd49a_39 e = .differentLevel ↔
    (e check_4c18786bd49a_39).area = .yes ∧ ∃ k, (e check_4c18786bd49a_39).category = some k ∧
      k ∉ check_4c18786bd49a_39.named := other_level_iff check_4c18786bd49a_39 e
example : tests check_4c18786bd49a_39 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第七条（节选）　市、县两级人民政府应当依托通化丰富的东北抗联、抗美援朝等红色历史文化、文物资源推进与其他城市的旅游合作，积极融入长白山大旅游圈、鸭绿江旅游带，加强宣传推广、资源共享，推动区域红色旅游协同发展。
层级履行核对
-/
def check_910aefe264df_7 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "依托通化丰富的东北抗联、抗美援朝等红色历史文化、文物资源推进与其他城市的旅游合作，积极融入长白山大旅游圈、鸭绿江旅游带，加强宣传推广、资源共享，推动区域红色旅游协同发展"⟩
theorem rule_910aefe264df_7 (e : Evidence) :
    review check_910aefe264df_7 e = .differentLevel ↔
    (e check_910aefe264df_7).area = .yes ∧ ∃ k, (e check_910aefe264df_7).category = some k ∧
      k ∉ check_910aefe264df_7.named := other_level_iff check_910aefe264df_7 e
example : tests check_910aefe264df_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第九条（节选）　市、县两级人民政府文化和旅游主管部门应当会同有关部门，依据国土空间规划，结合本行政区域内的国民经济和社会发展规划，组织编制红色旅游发展专项规划，并与其他相关专项规划相衔接。
层级履行核对
-/
def check_910aefe264df_9 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], (some "文化和旅游主管部门"), false, .duty, "会同有关部门，依据国土空间规划，结合本行政区域内的国民经济和社会发展规划，组织编制红色旅游发展专项规划，并与其他相关专项规划相衔接"⟩
theorem rule_910aefe264df_9 (e : Evidence) :
    review check_910aefe264df_9 e = .differentLevel ↔
    (e check_910aefe264df_9).area = .yes ∧ ∃ k, (e check_910aefe264df_9).category = some k ∧
      k ∉ check_910aefe264df_9.named := other_level_iff check_910aefe264df_9 e
example : tests check_910aefe264df_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十二条（节选）　市、县两级人民政府应当优化红色旅游人才引进、培养、激励、保障措施，对促进红色旅游发展作出突出贡献的单位和个人按照国家、省有关规定给予表彰、奖励。
层级履行核对
-/
def check_910aefe264df_22 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "优化红色旅游人才引进、培养、激励、保障措施，对促进红色旅游发展作出突出贡献的单位和个人按照国家、省有关规定给予表彰、奖励"⟩
theorem rule_910aefe264df_22 (e : Evidence) :
    review check_910aefe264df_22 e = .differentLevel ↔
    (e check_910aefe264df_22).area = .yes ∧ ∃ k, (e check_910aefe264df_22).category = some k ∧
      k ∉ check_910aefe264df_22.named := other_level_iff check_910aefe264df_22 e
example : tests check_910aefe264df_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十三条（节选）　市、县两级人民政府应当根据实际情况统筹安排资金支持红色旅游发展。
层级履行核对
-/
def check_910aefe264df_23 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "根据实际情况统筹安排资金支持红色旅游发展"⟩
theorem rule_910aefe264df_23 (e : Evidence) :
    review check_910aefe264df_23 e = .differentLevel ↔
    (e check_910aefe264df_23).area = .yes ∧ ∃ k, (e check_910aefe264df_23).category = some k ∧
      k ∉ check_910aefe264df_23.named := other_level_iff check_910aefe264df_23 e
example : tests check_910aefe264df_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十四条（节选）　市、县两级人民政府应当在年度土地供应计划中统筹安排红色旅游项目发展用地，重点支持符合投资、产值、就业、产业规模等要求的重大红色旅游项目用地。
层级履行核对
-/
def check_910aefe264df_24 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "在年度土地供应计划中统筹安排红色旅游项目发展用地，重点支持符合投资、产值、就业、产业规模等要求的重大红色旅游项目用地"⟩
theorem rule_910aefe264df_24 (e : Evidence) :
    review check_910aefe264df_24 e = .differentLevel ↔
    (e check_910aefe264df_24).area = .yes ∧ ∃ k, (e check_910aefe264df_24).category = some k ∧
      k ∉ check_910aefe264df_24.named := other_level_iff check_910aefe264df_24 e
example : tests check_910aefe264df_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十五条（节选）　市、县两级人民政府文化和旅游主管部门应当会同有关部门、旅游行业组织加强红色旅游从业人员职业技能培训，提高红色旅游从业人员素质。
层级履行核对
-/
def check_910aefe264df_25 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], (some "文化和旅游主管部门"), false, .duty, "会同有关部门、旅游行业组织加强红色旅游从业人员职业技能培训，提高红色旅游从业人员素质"⟩
theorem rule_910aefe264df_25 (e : Evidence) :
    review check_910aefe264df_25 e = .differentLevel ↔
    (e check_910aefe264df_25).area = .yes ∧ ∃ k, (e check_910aefe264df_25).category = some k ∧
      k ∉ check_910aefe264df_25.named := other_level_iff check_910aefe264df_25 e
example : tests check_910aefe264df_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第二十条（节选）　市、县两级人民政府应当探索建立网络虚假信息治理领域行政执法与刑事司法衔接机制。
层级履行核对
-/
def check_c0d975ff62b2_20 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "探索建立网络虚假信息治理领域行政执法与刑事司法衔接机制"⟩
theorem rule_c0d975ff62b2_20 (e : Evidence) :
    review check_c0d975ff62b2_20 e = .differentLevel ↔
    (e check_c0d975ff62b2_20).area = .yes ∧ ∃ k, (e check_c0d975ff62b2_20).category = some k ∧
      k ∉ check_c0d975ff62b2_20.named := other_level_iff check_c0d975ff62b2_20 e
example : tests check_c0d975ff62b2_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
