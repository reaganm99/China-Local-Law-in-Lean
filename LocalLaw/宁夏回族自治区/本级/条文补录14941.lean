import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第九条（节选）　人才工作主管部门指导、协调和服务人才的培养和培训工作。
明示公共机构与工作事项核对
-/
def check_6375452b8989_9 : Rule :=
  ⟨"人才工作主管部门", "指导、协调和服务人才的培养和培训工作", .responsible⟩
theorem rule_6375452b8989_9 (e : Evidence) :
    review check_6375452b8989_9 e = finding check_6375452b8989_9.role true ↔ e.sameCase = true ∧
    e.identity check_6375452b8989_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6375452b8989_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6375452b8989_9.office check_6375452b8989_9.remit = .yes :=
  seen_iff check_6375452b8989_9 e
example : tests check_6375452b8989_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第四条（节选）　县级以上人民政府及其人力资源和社会保障等部门依法对企业民主管理进行指导、监督和检查。
明示公共机构与工作事项核对
-/
def check_aa984d44aca1_4 : Rule :=
  ⟨"县级以上人民政府及其人力资源和社会保障等部门", "依法对企业民主管理进行指导、监督和检查", .responsible⟩
theorem rule_aa984d44aca1_4 (e : Evidence) :
    review check_aa984d44aca1_4 e = finding check_aa984d44aca1_4.role true ↔ e.sameCase = true ∧
    e.identity check_aa984d44aca1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa984d44aca1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa984d44aca1_4.office check_aa984d44aca1_4.remit = .yes :=
  seen_iff check_aa984d44aca1_4 e
example : tests check_aa984d44aca1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第十八条（节选）　县级以上公安机关对辅警实行分级分类管理，根据辅警工作年限、现实表现和考核结果等情况，建立辅警层级晋升和薪酬待遇衔接机制。
明示公共机构与工作事项核对
-/
def check_d35b3c504bec_18 : Rule :=
  ⟨"县级以上公安机关", "对辅警实行分级分类管理，根据辅警工作年限、现实表现和考核结果等情况，建立辅警层级晋升和薪酬待遇衔接机制", .responsible⟩
theorem rule_d35b3c504bec_18 (e : Evidence) :
    review check_d35b3c504bec_18 e = finding check_d35b3c504bec_18.role true ↔ e.sameCase = true ∧
    e.identity check_d35b3c504bec_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d35b3c504bec_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d35b3c504bec_18.office check_d35b3c504bec_18.remit = .yes :=
  seen_iff check_d35b3c504bec_18 e
example : tests check_d35b3c504bec_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第五条（节选）　县级以上人民政府司法行政部门依法对公证机构、公证员和公证协会进行监督、指导。
明示公共机构与工作事项核对
-/
def check_84a55c1379d8_5 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "依法对公证机构、公证员和公证协会进行监督、指导", .responsible⟩
theorem rule_84a55c1379d8_5 (e : Evidence) :
    review check_84a55c1379d8_5 e = finding check_84a55c1379d8_5.role true ↔ e.sameCase = true ∧
    e.identity check_84a55c1379d8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84a55c1379d8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84a55c1379d8_5.office check_84a55c1379d8_5.remit = .yes :=
  seen_iff check_84a55c1379d8_5 e
example : tests check_84a55c1379d8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二十三条（节选）　县级以上人民政府农业机械化主管部门负责本辖区内农业机械事故责任的认定和调解处理。
明示公共机构与工作事项核对
-/
def check_d56eaefacec4_23 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "负责本辖区内农业机械事故责任的认定和调解处理", .responsible⟩
theorem rule_d56eaefacec4_23 (e : Evidence) :
    review check_d56eaefacec4_23 e = finding check_d56eaefacec4_23.role true ↔ e.sameCase = true ∧
    e.identity check_d56eaefacec4_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d56eaefacec4_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d56eaefacec4_23.office check_d56eaefacec4_23.remit = .yes :=
  seen_iff check_d56eaefacec4_23 e
example : tests check_d56eaefacec4_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十九条（节选）　县级以上的各级人民代表大会常务委员会或者乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单，颁发代表证书。
明示公共机构与工作事项核对
-/
def check_da67b11b6fa3_49 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单，颁发代表证书", .responsible⟩
theorem rule_da67b11b6fa3_49 (e : Evidence) :
    review check_da67b11b6fa3_49 e = finding check_da67b11b6fa3_49.role true ↔ e.sameCase = true ∧
    e.identity check_da67b11b6fa3_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da67b11b6fa3_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da67b11b6fa3_49.office check_da67b11b6fa3_49.remit = .yes :=
  seen_iff check_da67b11b6fa3_49 e
example : tests check_da67b11b6fa3_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三条（节选）　各级人民政府对本行政区域内的消防工作负责。
明示公共机构与工作事项核对
-/
def check_c603a37ff111_3 : Rule :=
  ⟨"各级人民政府", "对本行政区域内的消防工作负责", .responsible⟩
theorem rule_c603a37ff111_3 (e : Evidence) :
    review check_c603a37ff111_3 e = finding check_c603a37ff111_3.role true ↔ e.sameCase = true ∧
    e.identity check_c603a37ff111_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c603a37ff111_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c603a37ff111_3.office check_c603a37ff111_3.remit = .yes :=
  seen_iff check_c603a37ff111_3 e
example : tests check_c603a37ff111_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十七条（节选）　审计机关对本级预算执行情况、决算草案和其他财政收支情况进行审计监督，向本级人民政府和上一级审计机关提出审计结果报告。
明示公共机构与工作事项核对
-/
def check_4fb2fbdb2a09_17 : Rule :=
  ⟨"审计机关", "对本级预算执行情况、决算草案和其他财政收支情况进行审计监督，向本级人民政府和上一级审计机关提出审计结果报告", .responsible⟩
theorem rule_4fb2fbdb2a09_17 (e : Evidence) :
    review check_4fb2fbdb2a09_17 e = finding check_4fb2fbdb2a09_17.role true ↔ e.sameCase = true ∧
    e.identity check_4fb2fbdb2a09_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fb2fbdb2a09_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fb2fbdb2a09_17.office check_4fb2fbdb2a09_17.remit = .yes :=
  seen_iff check_4fb2fbdb2a09_17 e
example : tests check_4fb2fbdb2a09_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第二十二条（节选）　各级人民政府实行林长制，加强森林和草原的保护、修复、灾害防控以及资源监测管理，提升森林和草原生态系统功能。
明示公共机构与工作事项核对
-/
def check_14ccc0c73646_22 : Rule :=
  ⟨"各级人民政府", "实行林长制，加强森林和草原的保护、修复、灾害防控以及资源监测管理，提升森林和草原生态系统功能", .responsible⟩
theorem rule_14ccc0c73646_22 (e : Evidence) :
    review check_14ccc0c73646_22 e = finding check_14ccc0c73646_22.role true ↔ e.sameCase = true ∧
    e.identity check_14ccc0c73646_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14ccc0c73646_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14ccc0c73646_22.office check_14ccc0c73646_22.remit = .yes :=
  seen_iff check_14ccc0c73646_22 e
example : tests check_14ccc0c73646_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第七条（节选）　辖有村民委员会的街道办事处履行乡、镇人民政府村民委员会换届选举工作职责。
明示公共机构与工作事项核对
-/
def check_03e8974e4416_7 : Rule :=
  ⟨"辖有村民委员会的街道办事处", "履行乡、镇人民政府村民委员会换届选举工作职责", .responsible⟩
theorem rule_03e8974e4416_7 (e : Evidence) :
    review check_03e8974e4416_7 e = finding check_03e8974e4416_7.role true ↔ e.sameCase = true ∧
    e.identity check_03e8974e4416_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03e8974e4416_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03e8974e4416_7.office check_03e8974e4416_7.remit = .yes :=
  seen_iff check_03e8974e4416_7 e
example : tests check_03e8974e4416_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三条（节选）　县级以上人民政府水行政主管部门按照规定的权限负责本行政区域内水工程的统一管理与监督。
明示公共机构与工作事项核对
-/
def check_1c7120a31bcb_3 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "按照规定的权限负责本行政区域内水工程的统一管理与监督", .responsible⟩
theorem rule_1c7120a31bcb_3 (e : Evidence) :
    review check_1c7120a31bcb_3 e = finding check_1c7120a31bcb_3.role true ↔ e.sameCase = true ∧
    e.identity check_1c7120a31bcb_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c7120a31bcb_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c7120a31bcb_3.office check_1c7120a31bcb_3.remit = .yes :=
  seen_iff check_1c7120a31bcb_3 e
example : tests check_1c7120a31bcb_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第七条（节选）　国家机关、社会团体、小型企业事业单位和乡、镇、街道办事处根据实际需要，设立社会治安综合治理办公机构，或者配备专职、兼职人员负责此项日常工作。
明示公共机构与工作事项核对
-/
def check_1563c21dc89d_7 : Rule :=
  ⟨"国家机关、社会团体、小型企业事业单位和乡、镇、街道办事处", "根据实际需要，设立社会治安综合治理办公机构，或者配备专职、兼职人员负责此项日常工作", .responsible⟩
theorem rule_1563c21dc89d_7 (e : Evidence) :
    review check_1563c21dc89d_7 e = finding check_1563c21dc89d_7.role true ↔ e.sameCase = true ∧
    e.identity check_1563c21dc89d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1563c21dc89d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1563c21dc89d_7.office check_1563c21dc89d_7.remit = .yes :=
  seen_iff check_1563c21dc89d_7 e
example : tests check_1563c21dc89d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十八条（节选）　各单位应接受所在地乡、镇或街道办事处对社会治安综合治理工作的检查指导。
明示公共机构与工作事项核对
-/
def check_1563c21dc89d_18 : Rule :=
  ⟨"各单位应接受所在地乡、镇或街道办事处", "对社会治安综合治理工作的检查指导", .responsible⟩
theorem rule_1563c21dc89d_18 (e : Evidence) :
    review check_1563c21dc89d_18 e = finding check_1563c21dc89d_18.role true ↔ e.sameCase = true ∧
    e.identity check_1563c21dc89d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1563c21dc89d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1563c21dc89d_18.office check_1563c21dc89d_18.remit = .yes :=
  seen_iff check_1563c21dc89d_18 e
example : tests check_1563c21dc89d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十三条（节选）　县级以上人民政府有关部门指导、督促有关单位做好应急预案备案工作。
明示公共机构与工作事项核对
-/
def check_92ca26063da8_13 : Rule :=
  ⟨"县级以上人民政府有关部门", "指导、督促有关单位做好应急预案备案工作", .responsible⟩
theorem rule_92ca26063da8_13 (e : Evidence) :
    review check_92ca26063da8_13 e = finding check_92ca26063da8_13.role true ↔ e.sameCase = true ∧
    e.identity check_92ca26063da8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92ca26063da8_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92ca26063da8_13.office check_92ca26063da8_13.remit = .yes :=
  seen_iff check_92ca26063da8_13 e
example : tests check_92ca26063da8_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十六条（节选）　县级以上人民政府根据本地城市人口密度、城市规模、气候条件、突发事件危害种类和特点等应急需要，统筹安排应对突发事件所必需的设备和基础设施建设，合理确定应急避难场所。
明示公共机构与工作事项核对
-/
def check_92ca26063da8_16 : Rule :=
  ⟨"县级以上人民政府", "根据本地城市人口密度、城市规模、气候条件、突发事件危害种类和特点等应急需要，统筹安排应对突发事件所必需的设备和基础设施建设，合理确定应急避难场所", .responsible⟩
theorem rule_92ca26063da8_16 (e : Evidence) :
    review check_92ca26063da8_16 e = finding check_92ca26063da8_16.role true ↔ e.sameCase = true ∧
    e.identity check_92ca26063da8_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92ca26063da8_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92ca26063da8_16.office check_92ca26063da8_16.remit = .yes :=
  seen_iff check_92ca26063da8_16 e
example : tests check_92ca26063da8_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三条（节选）　公安机关主管计算机信息系统的安全保护工作。
明示公共机构与工作事项核对
-/
def check_9eda0f7342eb_3 : Rule :=
  ⟨"公安机关", "主管计算机信息系统的安全保护工作", .responsible⟩
theorem rule_9eda0f7342eb_3 (e : Evidence) :
    review check_9eda0f7342eb_3 e = finding check_9eda0f7342eb_3.role true ↔ e.sameCase = true ∧
    e.identity check_9eda0f7342eb_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9eda0f7342eb_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9eda0f7342eb_3.office check_9eda0f7342eb_3.remit = .yes :=
  seen_iff check_9eda0f7342eb_3 e
example : tests check_9eda0f7342eb_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十六条（节选）　产区所在地县级以上人民政府及其有关部门加强葡萄酒产业国内外交流与合作，加大葡萄酒产业对外开放力度，支持企业、高等院校、科研院所等参与相关规则和标准的制定，提升贺兰山东麓葡萄酒的市场竞争力、影响力和辐射力。
明示公共机构与工作事项核对
-/
def check_c53e3c463fea_46 : Rule :=
  ⟨"产区所在地县级以上人民政府及其有关部门", "加强葡萄酒产业国内外交流与合作，加大葡萄酒产业对外开放力度，支持企业、高等院校、科研院所等参与相关规则和标准的制定，提升贺兰山东麓葡萄酒的市场竞争力、影响力和辐射力", .responsible⟩
theorem rule_c53e3c463fea_46 (e : Evidence) :
    review check_c53e3c463fea_46 e = finding check_c53e3c463fea_46.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_46.office check_c53e3c463fea_46.remit = .yes :=
  seen_iff check_c53e3c463fea_46 e
example : tests check_c53e3c463fea_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第六条（节选）　长城所在地县级以上人民政府文物主管部门对本行政区域内的长城保护、利用实施监督管理。
明示公共机构与工作事项核对
-/
def check_0653c7d0b8f3_6 : Rule :=
  ⟨"长城所在地县级以上人民政府文物主管部门", "对本行政区域内的长城保护、利用实施监督管理", .responsible⟩
theorem rule_0653c7d0b8f3_6 (e : Evidence) :
    review check_0653c7d0b8f3_6 e = finding check_0653c7d0b8f3_6.role true ↔ e.sameCase = true ∧
    e.identity check_0653c7d0b8f3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0653c7d0b8f3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0653c7d0b8f3_6.office check_0653c7d0b8f3_6.remit = .yes :=
  seen_iff check_0653c7d0b8f3_6 e
example : tests check_0653c7d0b8f3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
