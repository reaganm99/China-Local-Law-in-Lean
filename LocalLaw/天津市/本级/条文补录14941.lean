import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十三条（节选）　市知识产权部门会同教育、科技、卫生健康等有关部门推动高等学校、科研机构、医疗卫生机构等建立健全以产业化前景分析为核心的专利申请前评估制度，提升专利创造质量及实施率。
明示公共机构与工作事项核对
-/
def check_2e1a026705c4_13 : Rule :=
  ⟨"市知识产权部门", "会同教育、科技、卫生健康等有关部门推动高等学校、科研机构、医疗卫生机构等建立健全以产业化前景分析为核心的专利申请前评估制度，提升专利创造质量及实施率", .responsible⟩
theorem rule_2e1a026705c4_13 (e : Evidence) :
    review check_2e1a026705c4_13 e = finding check_2e1a026705c4_13.role true ↔ e.sameCase = true ∧
    e.identity check_2e1a026705c4_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e1a026705c4_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e1a026705c4_13.office check_2e1a026705c4_13.remit = .yes :=
  seen_iff check_2e1a026705c4_13 e
example : tests check_2e1a026705c4_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第十条（节选）　代表资格审查委员会行使职权至本届人民代表大会任期届满为止。
明示公共机构与工作事项核对
-/
def check_97138df545c7_10 : Rule :=
  ⟨"代表资格审查委员会", "行使职权至本届人民代表大会任期届满为止", .responsible⟩
theorem rule_97138df545c7_10 (e : Evidence) :
    review check_97138df545c7_10 e = finding check_97138df545c7_10.role true ↔ e.sameCase = true ∧
    e.identity check_97138df545c7_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97138df545c7_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97138df545c7_10.office check_97138df545c7_10.remit = .yes :=
  seen_iff check_97138df545c7_10 e
example : tests check_97138df545c7_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十五条（节选）　大会主席团决定不列入本次会议议程的代表议案，交由有关专门委员会在大会闭会期间审议，并向市人民代表大会常务委员会提出报告。
明示公共机构与工作事项核对
-/
def check_8b7fb74b7800_15 : Rule :=
  ⟨"大会主席团", "决定不列入本次会议议程的代表议案，交由有关专门委员会在大会闭会期间审议，并向市人民代表大会常务委员会提出报告", .responsible⟩
theorem rule_8b7fb74b7800_15 (e : Evidence) :
    review check_8b7fb74b7800_15 e = finding check_8b7fb74b7800_15.role true ↔ e.sameCase = true ∧
    e.identity check_8b7fb74b7800_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b7fb74b7800_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b7fb74b7800_15.office check_8b7fb74b7800_15.remit = .yes :=
  seen_iff check_8b7fb74b7800_15 e
example : tests check_8b7fb74b7800_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第五十三条（节选）　市和区人民政府对在公共文化服务中作出突出贡献的自然人、法人和非法人组织，依法给予表彰和奖励。
明示公共机构与工作事项核对
-/
def check_41fc1e2ce7db_53 : Rule :=
  ⟨"市和区人民政府", "对在公共文化服务中作出突出贡献的自然人、法人和非法人组织，依法给予表彰和奖励", .responsible⟩
theorem rule_41fc1e2ce7db_53 (e : Evidence) :
    review check_41fc1e2ce7db_53 e = finding check_41fc1e2ce7db_53.role true ↔ e.sameCase = true ∧
    e.identity check_41fc1e2ce7db_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41fc1e2ce7db_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41fc1e2ce7db_53.office check_41fc1e2ce7db_53.remit = .yes :=
  seen_iff check_41fc1e2ce7db_53 e
example : tests check_41fc1e2ce7db_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第四十五条（节选）　农业机械化主管部门与公安、交通运输、卫生健康、应急管理等部门建立农业机械事故处理协作机制，依照国家有关规定做好农业机械事故的认定和处理工作。
明示公共机构与工作事项核对
-/
def check_140d55b85f46_45 : Rule :=
  ⟨"农业机械化主管部门与公安、交通运输、卫生健康、应急管理等部门", "建立农业机械事故处理协作机制，依照国家有关规定做好农业机械事故的认定和处理工作", .responsible⟩
theorem rule_140d55b85f46_45 (e : Evidence) :
    review check_140d55b85f46_45 e = finding check_140d55b85f46_45.role true ↔ e.sameCase = true ∧
    e.identity check_140d55b85f46_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_140d55b85f46_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_140d55b85f46_45.office check_140d55b85f46_45.remit = .yes :=
  seen_iff check_140d55b85f46_45 e
example : tests check_140d55b85f46_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第七条（节选）　市人民代表大会常务委员会指导区级以下人民代表大会代表的选举工作，设立市直接选举工作办公室，承办有关选举事宜。
明示公共机构与工作事项核对
-/
def check_6c08b68ed8d9_7 : Rule :=
  ⟨"市人民代表大会常务委员会", "指导区级以下人民代表大会代表的选举工作，设立市直接选举工作办公室，承办有关选举事宜", .responsible⟩
theorem rule_6c08b68ed8d9_7 (e : Evidence) :
    review check_6c08b68ed8d9_7 e = finding check_6c08b68ed8d9_7.role true ↔ e.sameCase = true ∧
    e.identity check_6c08b68ed8d9_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c08b68ed8d9_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c08b68ed8d9_7.office check_6c08b68ed8d9_7.remit = .yes :=
  seen_iff check_6c08b68ed8d9_7 e
example : tests check_6c08b68ed8d9_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六十四条（节选）　规划资源部门对违反土地管理法律、法规、规章的行为进行监督检查，依法查处违法用地行为。
明示公共机构与工作事项核对
-/
def check_a4b35057b5bb_64 : Rule :=
  ⟨"规划资源部门", "对违反土地管理法律、法规、规章的行为进行监督检查，依法查处违法用地行为", .responsible⟩
theorem rule_a4b35057b5bb_64 (e : Evidence) :
    review check_a4b35057b5bb_64 e = finding check_a4b35057b5bb_64.role true ↔ e.sameCase = true ∧
    e.identity check_a4b35057b5bb_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4b35057b5bb_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4b35057b5bb_64.office check_a4b35057b5bb_64.remit = .yes :=
  seen_iff check_a4b35057b5bb_64 e
example : tests check_a4b35057b5bb_64 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五条（节选）　市规划委员会依据其职能对重要的规划事项进行审议，为市人民政府提供规划决策依据。
明示公共机构与工作事项核对
-/
def check_c2f1437f4504_5 : Rule :=
  ⟨"市规划委员会", "依据其职能对重要的规划事项进行审议，为市人民政府提供规划决策依据", .responsible⟩
theorem rule_c2f1437f4504_5 (e : Evidence) :
    review check_c2f1437f4504_5 e = finding check_c2f1437f4504_5.role true ↔ e.sameCase = true ∧
    e.identity check_c2f1437f4504_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c2f1437f4504_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c2f1437f4504_5.office check_c2f1437f4504_5.remit = .yes :=
  seen_iff check_c2f1437f4504_5 e
example : tests check_c2f1437f4504_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第十四条（节选）　市卫生健康、科技等有关部门按照管理职责指导行业、企业、科研机构、高等学校、医疗机构等相关单位制定细胞采集和储存的制度、标准和规范。
明示公共机构与工作事项核对
-/
def check_1b004e01d568_14 : Rule :=
  ⟨"市卫生健康、科技等有关部门", "按照管理职责指导行业、企业、科研机构、高等学校、医疗机构等相关单位制定细胞采集和储存的制度、标准和规范", .responsible⟩
theorem rule_1b004e01d568_14 (e : Evidence) :
    review check_1b004e01d568_14 e = finding check_1b004e01d568_14.role true ↔ e.sameCase = true ∧
    e.identity check_1b004e01d568_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b004e01d568_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b004e01d568_14.office check_1b004e01d568_14.remit = .yes :=
  seen_iff check_1b004e01d568_14 e
example : tests check_1b004e01d568_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第二十五条（节选）　辖有村的区人民政府街道办事处履行本办法规定的乡、民族乡、镇人民政府相应的职责。
明示公共机构与工作事项核对
-/
def check_0cb8576f97a7_25 : Rule :=
  ⟨"辖有村的区人民政府街道办事处", "履行本办法规定的乡、民族乡、镇人民政府相应的职责", .responsible⟩
theorem rule_0cb8576f97a7_25 (e : Evidence) :
    review check_0cb8576f97a7_25 e = finding check_0cb8576f97a7_25.role true ↔ e.sameCase = true ∧
    e.identity check_0cb8576f97a7_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cb8576f97a7_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cb8576f97a7_25.office check_0cb8576f97a7_25.remit = .yes :=
  seen_iff check_0cb8576f97a7_25 e
example : tests check_0cb8576f97a7_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三条（节选）　市和有农业的区人民政府农业、林业主管部门分别主管本行政区域内农作物种子、林木种子工作。
明示公共机构与工作事项核对
-/
def check_cde4d7109e23_3 : Rule :=
  ⟨"市和有农业的区人民政府农业、林业主管部门", "分别主管本行政区域内农作物种子、林木种子工作", .responsible⟩
theorem rule_cde4d7109e23_3 (e : Evidence) :
    review check_cde4d7109e23_3 e = finding check_cde4d7109e23_3.role true ↔ e.sameCase = true ∧
    e.identity check_cde4d7109e23_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cde4d7109e23_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cde4d7109e23_3.office check_cde4d7109e23_3.remit = .yes :=
  seen_iff check_cde4d7109e23_3 e
example : tests check_cde4d7109e23_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第四十八条（节选）　农业、林业主管部门依法对单位和个人种子违法行为进行查处，并将相关信息纳入公共信用信息平台。
明示公共机构与工作事项核对
-/
def check_cde4d7109e23_48 : Rule :=
  ⟨"农业、林业主管部门", "依法对单位和个人种子违法行为进行查处，并将相关信息纳入公共信用信息平台", .responsible⟩
theorem rule_cde4d7109e23_48 (e : Evidence) :
    review check_cde4d7109e23_48 e = finding check_cde4d7109e23_48.role true ↔ e.sameCase = true ∧
    e.identity check_cde4d7109e23_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cde4d7109e23_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cde4d7109e23_48.office check_cde4d7109e23_48.remit = .yes :=
  seen_iff check_cde4d7109e23_48 e
example : tests check_cde4d7109e23_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第十六条（节选）　交通运输行政管理部门会同公安交通行政管理部门根据道路条件、交通流量等因素，组织设置客运公共交通车辆优先通行车道，配置相应的智能交通管理系统，提高运行效率。
明示公共机构与工作事项核对
-/
def check_1c2db3962bd1_16 : Rule :=
  ⟨"交通运输行政管理部门", "会同公安交通行政管理部门根据道路条件、交通流量等因素，组织设置客运公共交通车辆优先通行车道，配置相应的智能交通管理系统，提高运行效率", .responsible⟩
theorem rule_1c2db3962bd1_16 (e : Evidence) :
    review check_1c2db3962bd1_16 e = finding check_1c2db3962bd1_16.role true ↔ e.sameCase = true ∧
    e.identity check_1c2db3962bd1_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c2db3962bd1_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c2db3962bd1_16.office check_1c2db3962bd1_16.remit = .yes :=
  seen_iff check_1c2db3962bd1_16 e
example : tests check_1c2db3962bd1_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十九条（节选）　公安机关依法开展对大型群众性活动的安全管理工作。
明示公共机构与工作事项核对
-/
def check_28bde0b0a6f8_39 : Rule :=
  ⟨"公安机关", "依法开展对大型群众性活动的安全管理工作", .responsible⟩
theorem rule_28bde0b0a6f8_39 (e : Evidence) :
    review check_28bde0b0a6f8_39 e = finding check_28bde0b0a6f8_39.role true ↔ e.sameCase = true ∧
    e.identity check_28bde0b0a6f8_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_28bde0b0a6f8_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_28bde0b0a6f8_39.office check_28bde0b0a6f8_39.remit = .yes :=
  seen_iff check_28bde0b0a6f8_39 e
example : tests check_28bde0b0a6f8_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第三十七条（节选）　项目审批或者核准、备案部门对规避招标和违反批准或者核准、备案内容的招标违法行为实施监督，并受理相关投诉。
明示公共机构与工作事项核对
-/
def check_ace1addfd1ec_37 : Rule :=
  ⟨"项目审批或者核准、备案部门", "对规避招标和违反批准或者核准、备案内容的招标违法行为实施监督，并受理相关投诉", .responsible⟩
theorem rule_ace1addfd1ec_37 (e : Evidence) :
    review check_ace1addfd1ec_37 e = finding check_ace1addfd1ec_37.role true ↔ e.sameCase = true ∧
    e.identity check_ace1addfd1ec_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ace1addfd1ec_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ace1addfd1ec_37.office check_ace1addfd1ec_37.remit = .yes :=
  seen_iff check_ace1addfd1ec_37 e
example : tests check_ace1addfd1ec_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第二十五条（节选）　市和区人民政府保障享受国家定期抚恤补助的抚恤优待对象，按照国家和本市有关规定参加医疗保险，享受医疗补助、医疗救助等方面的优待。
明示公共机构与工作事项核对
-/
def check_aa359b6e4a3e_25 : Rule :=
  ⟨"市和区人民政府", "保障享受国家定期抚恤补助的抚恤优待对象，按照国家和本市有关规定参加医疗保险，享受医疗补助、医疗救助等方面的优待", .responsible⟩
theorem rule_aa359b6e4a3e_25 (e : Evidence) :
    review check_aa359b6e4a3e_25 e = finding check_aa359b6e4a3e_25.role true ↔ e.sameCase = true ∧
    e.identity check_aa359b6e4a3e_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa359b6e4a3e_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa359b6e4a3e_25.office check_aa359b6e4a3e_25.remit = .yes :=
  seen_iff check_aa359b6e4a3e_25 e
example : tests check_aa359b6e4a3e_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第八条（节选）　市无线电管理部门会同科技、教育、公安等部门组织开展无线电科普活动，普及无线电知识，宣传无线电管理的法律法规和相关规定，增强社会公众维护空中电波秩序的意识。
明示公共机构与工作事项核对
-/
def check_a9f4e770646b_8 : Rule :=
  ⟨"市无线电管理部门", "会同科技、教育、公安等部门组织开展无线电科普活动，普及无线电知识，宣传无线电管理的法律法规和相关规定，增强社会公众维护空中电波秩序的意识", .responsible⟩
theorem rule_a9f4e770646b_8 (e : Evidence) :
    review check_a9f4e770646b_8 e = finding check_a9f4e770646b_8.role true ↔ e.sameCase = true ∧
    e.identity check_a9f4e770646b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a9f4e770646b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a9f4e770646b_8.office check_a9f4e770646b_8.remit = .yes :=
  seen_iff check_a9f4e770646b_8 e
example : tests check_a9f4e770646b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第八条（节选）　财政、物价、劳动与社会保障、教育、文化、公安、民政等部门根据职责做好献血的有关工作。
明示公共机构与工作事项核对
-/
def check_56e5d664e1ad_8 : Rule :=
  ⟨"财政、物价、劳动与社会保障、教育、文化、公安、民政等部门", "根据职责做好献血的有关工作", .responsible⟩
theorem rule_56e5d664e1ad_8 (e : Evidence) :
    review check_56e5d664e1ad_8 e = finding check_56e5d664e1ad_8.role true ↔ e.sameCase = true ∧
    e.identity check_56e5d664e1ad_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56e5d664e1ad_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56e5d664e1ad_8.office check_56e5d664e1ad_8.remit = .yes :=
  seen_iff check_56e5d664e1ad_8 e
example : tests check_56e5d664e1ad_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第十条（节选）　知识产权主管部门依法受理专利、商标、地理标志产品保护的申请，依申请调解、裁决相关纠纷。
明示公共机构与工作事项核对
-/
def check_9845eba9a994_10 : Rule :=
  ⟨"知识产权主管部门", "依法受理专利、商标、地理标志产品保护的申请，依申请调解、裁决相关纠纷", .responsible⟩
theorem rule_9845eba9a994_10 (e : Evidence) :
    review check_9845eba9a994_10 e = finding check_9845eba9a994_10.role true ↔ e.sameCase = true ∧
    e.identity check_9845eba9a994_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9845eba9a994_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9845eba9a994_10.office check_9845eba9a994_10.remit = .yes :=
  seen_iff check_9845eba9a994_10 e
example : tests check_9845eba9a994_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第二十条（节选）　本市将市人民政府有关部门和区人民政府执行碳达峰、碳中和相关法律、法规和目标责任落实情况等纳入生态环境保护督察。
明示公共机构与工作事项核对
-/
def check_c4127df071bb_20 : Rule :=
  ⟨"本市将市人民政府有关部门和区人民政府", "执行碳达峰、碳中和相关法律、法规和目标责任落实情况等纳入生态环境保护督察", .responsible⟩
theorem rule_c4127df071bb_20 (e : Evidence) :
    review check_c4127df071bb_20 e = finding check_c4127df071bb_20.role true ↔ e.sameCase = true ∧
    e.identity check_c4127df071bb_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4127df071bb_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4127df071bb_20.office check_c4127df071bb_20.remit = .yes :=
  seen_iff check_c4127df071bb_20 e
example : tests check_c4127df071bb_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第八条（节选）　市卫生健康主管部门按照规定编制本市院前医疗急救服务发展规划，根据区域服务人口、服务半径、地理环境、交通状况、医疗急救需求等因素，合理布局院前医疗急救机构和急救站点。
明示公共机构与工作事项核对
-/
def check_846e66bfed8a_8 : Rule :=
  ⟨"市卫生健康主管部门", "按照规定编制本市院前医疗急救服务发展规划，根据区域服务人口、服务半径、地理环境、交通状况、医疗急救需求等因素，合理布局院前医疗急救机构和急救站点", .responsible⟩
theorem rule_846e66bfed8a_8 (e : Evidence) :
    review check_846e66bfed8a_8 e = finding check_846e66bfed8a_8.role true ↔ e.sameCase = true ∧
    e.identity check_846e66bfed8a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_846e66bfed8a_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_846e66bfed8a_8.office check_846e66bfed8a_8.remit = .yes :=
  seen_iff check_846e66bfed8a_8 e
example : tests check_846e66bfed8a_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十八条（节选）　各级人民代表大会审查预算草案及报告，并作出相应决议。
明示公共机构与工作事项核对
-/
def check_83d7a4b95db2_18 : Rule :=
  ⟨"各级人民代表大会", "审查预算草案及报告，并作出相应决议", .responsible⟩
theorem rule_83d7a4b95db2_18 (e : Evidence) :
    review check_83d7a4b95db2_18 e = finding check_83d7a4b95db2_18.role true ↔ e.sameCase = true ∧
    e.identity check_83d7a4b95db2_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83d7a4b95db2_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83d7a4b95db2_18.office check_83d7a4b95db2_18.remit = .yes :=
  seen_iff check_83d7a4b95db2_18 e
example : tests check_83d7a4b95db2_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第七条（节选）　社会治安综合治理部门负责学校周边综合治理，将预防和治理校园欺凌工作纳入社会治安综合治理领导责任制，并实施监督、检查和考核。
明示公共机构与工作事项核对
-/
def check_7c815777aa26_7 : Rule :=
  ⟨"社会治安综合治理部门", "负责学校周边综合治理，将预防和治理校园欺凌工作纳入社会治安综合治理领导责任制，并实施监督、检查和考核", .responsible⟩
theorem rule_7c815777aa26_7 (e : Evidence) :
    review check_7c815777aa26_7 e = finding check_7c815777aa26_7.role true ↔ e.sameCase = true ∧
    e.identity check_7c815777aa26_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c815777aa26_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c815777aa26_7.office check_7c815777aa26_7.remit = .yes :=
  seen_iff check_7c815777aa26_7 e
example : tests check_7c815777aa26_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第十三条（节选）　市卫生健康部门会同同级食品安全监督管理等部门，根据国家食品安全风险监测计划，结合本市具体情况，制定、调整本市食品安全风险监测方案，报国务院卫生健康部门备案并组织实施。
明示公共机构与工作事项核对
-/
def check_19272fb95564_13 : Rule :=
  ⟨"市卫生健康部门", "会同同级食品安全监督管理等部门，根据国家食品安全风险监测计划，结合本市具体情况，制定、调整本市食品安全风险监测方案，报国务院卫生健康部门备案并组织实施", .responsible⟩
theorem rule_19272fb95564_13 (e : Evidence) :
    review check_19272fb95564_13 e = finding check_19272fb95564_13.role true ↔ e.sameCase = true ∧
    e.identity check_19272fb95564_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_19272fb95564_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_19272fb95564_13.office check_19272fb95564_13.remit = .yes :=
  seen_iff check_19272fb95564_13 e
example : tests check_19272fb95564_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
