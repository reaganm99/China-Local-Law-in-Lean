import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十条（节选）　常务委员会应当结合本行政区域的实际，围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，遵循必要和可行的原则，根据监督法第十二条所列途径反映的问题确定年度监督工作计划的各项议题。
机构身份与应办事项记录
-/
def check_6b08f83b555a_10 : Rule :=
  ⟨"常务委员会", "结合本行政区域的实际，围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，遵循必要和可行的原则，根据监督法第十二条所列途径反映的问题确定年度监督工作计划的各项议题", .duty⟩
theorem rule_6b08f83b555a_10 (e : Evidence) :
    review check_6b08f83b555a_10 e = finding check_6b08f83b555a_10.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_10.office check_6b08f83b555a_10.remit = .yes :=
  seen_iff check_6b08f83b555a_10 e
example : tests check_6b08f83b555a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十二条（节选）　主任会议可以根据实际需要对年度监督工作计划作出适当调整。
机构身份与可选事项记录
-/
def check_6b08f83b555a_12 : Rule :=
  ⟨"主任会议", "根据实际需要对年度监督工作计划作出适当调整", .permission⟩
theorem rule_6b08f83b555a_12 (e : Evidence) :
    review check_6b08f83b555a_12 e = finding check_6b08f83b555a_12.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_12.office check_6b08f83b555a_12.remit = .yes :=
  seen_iff check_6b08f83b555a_12 e
example : tests check_6b08f83b555a_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十六条（节选）　有关专门委员会或者常务委员会有关工作机构应当在五个工作日内提出意见并反馈。
机构身份与应办事项记录
-/
def check_6b08f83b555a_16 : Rule :=
  ⟨"有关专门委员会或者常务委员会有关工作机构", "在五个工作日内提出意见并反馈", .duty⟩
theorem rule_6b08f83b555a_16 (e : Evidence) :
    review check_6b08f83b555a_16 e = finding check_6b08f83b555a_16.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_16.office check_6b08f83b555a_16.remit = .yes :=
  seen_iff check_6b08f83b555a_16 e
example : tests check_6b08f83b555a_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十二条（节选）　县级以上各级人民政府应当将下一级人民政府报送备案的决算汇总后，报本级人民代表大会常务委员会备案。
机构身份与应办事项记录
-/
def check_6b08f83b555a_22 : Rule :=
  ⟨"县级以上各级人民政府", "将下一级人民政府报送备案的决算汇总后，报本级人民代表大会常务委员会备案", .duty⟩
theorem rule_6b08f83b555a_22 (e : Evidence) :
    review check_6b08f83b555a_22 e = finding check_6b08f83b555a_22.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_22.office check_6b08f83b555a_22.remit = .yes :=
  seen_iff check_6b08f83b555a_22 e
example : tests check_6b08f83b555a_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十八条（节选）　人民政府相关部门应当及时提供经济运行、财政预算、税务、政府债务、金融、统计、审计、国有资产、社会保障等方面数据和材料。
机构身份与应办事项记录
-/
def check_6b08f83b555a_38 : Rule :=
  ⟨"人民政府相关部门", "及时提供经济运行、财政预算、税务、政府债务、金融、统计、审计、国有资产、社会保障等方面数据和材料", .duty⟩
theorem rule_6b08f83b555a_38 (e : Evidence) :
    review check_6b08f83b555a_38 e = finding check_6b08f83b555a_38.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_38.office check_6b08f83b555a_38.remit = .yes :=
  seen_iff check_6b08f83b555a_38 e
example : tests check_6b08f83b555a_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五十一条（节选）　本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院的负责人应当到会，听取意见，回答询问。
机构身份与应办事项记录
-/
def check_6b08f83b555a_51 : Rule :=
  ⟨"本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院的负责人", "到会，听取意见，回答询问", .duty⟩
theorem rule_6b08f83b555a_51 (e : Evidence) :
    review check_6b08f83b555a_51 e = finding check_6b08f83b555a_51.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_51.office check_6b08f83b555a_51.remit = .yes :=
  seen_iff check_6b08f83b555a_51 e
example : tests check_6b08f83b555a_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十条（节选）　主任会议可以提议组织关于特定问题的调查委员会，提请常务委员会审议。
机构身份与可选事项记录
-/
def check_6b08f83b555a_60 : Rule :=
  ⟨"主任会议", "提议组织关于特定问题的调查委员会，提请常务委员会审议", .permission⟩
theorem rule_6b08f83b555a_60 (e : Evidence) :
    review check_6b08f83b555a_60 e = finding check_6b08f83b555a_60.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_60.office check_6b08f83b555a_60.remit = .yes :=
  seen_iff check_6b08f83b555a_60 e
example : tests check_6b08f83b555a_60 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十三条（节选）　特定问题的调查委员会应当在调查结束后向产生它的常务委员会提出调查报告。
机构身份与应办事项记录
-/
def check_6b08f83b555a_63 : Rule :=
  ⟨"特定问题的调查委员会", "在调查结束后向产生它的常务委员会提出调查报告", .duty⟩
theorem rule_6b08f83b555a_63 (e : Evidence) :
    review check_6b08f83b555a_63 e = finding check_6b08f83b555a_63.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_63.office check_6b08f83b555a_63.remit = .yes :=
  seen_iff check_6b08f83b555a_63 e
example : tests check_6b08f83b555a_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第七十一条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
机构身份与应办事项记录
-/
def check_6b08f83b555a_71 : Rule :=
  ⟨"人民政府、监察委员会、人民法院或者人民检察院", "在决议规定的期限内，将执行决议的情况向常务委员会报告", .duty⟩
theorem rule_6b08f83b555a_71 (e : Evidence) :
    review check_6b08f83b555a_71 e = finding check_6b08f83b555a_71.role true ↔ e.sameCase = true ∧
    e.identity check_6b08f83b555a_71.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b08f83b555a_71.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b08f83b555a_71.office check_6b08f83b555a_71.remit = .yes :=
  seen_iff check_6b08f83b555a_71 e
example : tests check_6b08f83b555a_71 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十六条（节选）　各级人民政府应当加大生态文明建设和环境保护力度，坚持山水林田湖草沙冰一体化保护和系统治理，坚守生态保护红线，妥善处置突发环境事件，促进人与自然和谐发展。
机构身份与应办事项记录
-/
def check_3eae60db6476_26 : Rule :=
  ⟨"各级人民政府", "加大生态文明建设和环境保护力度，坚持山水林田湖草沙冰一体化保护和系统治理，坚守生态保护红线，妥善处置突发环境事件，促进人与自然和谐发展", .duty⟩
theorem rule_3eae60db6476_26 (e : Evidence) :
    review check_3eae60db6476_26 e = finding check_3eae60db6476_26.role true ↔ e.sameCase = true ∧
    e.identity check_3eae60db6476_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eae60db6476_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eae60db6476_26.office check_3eae60db6476_26.remit = .yes :=
  seen_iff check_3eae60db6476_26 e
example : tests check_3eae60db6476_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四条（节选）　各级人民政府应当加强对土地管理工作的领导，采取措施，全面规划，严格管理，依法保护、开发土地资源，制止非法占用土地的行为。
机构身份与应办事项记录
-/
def check_07312b78c923_4 : Rule :=
  ⟨"各级人民政府", "加强对土地管理工作的领导，采取措施，全面规划，严格管理，依法保护、开发土地资源，制止非法占用土地的行为", .duty⟩
theorem rule_07312b78c923_4 (e : Evidence) :
    review check_07312b78c923_4 e = finding check_07312b78c923_4.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_4.office check_07312b78c923_4.remit = .yes :=
  seen_iff check_07312b78c923_4 e
example : tests check_07312b78c923_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十四条（节选）　县级以上人民政府应当每年对下一级人民政府耕地保护责任目标落实情况进行考核，考核结果作为各级人民政府主要负责人综合考核评价的重要内容。
机构身份与应办事项记录
-/
def check_07312b78c923_14 : Rule :=
  ⟨"县级以上人民政府", "每年对下一级人民政府耕地保护责任目标落实情况进行考核，考核结果作为各级人民政府主要负责人综合考核评价的重要内容", .duty⟩
theorem rule_07312b78c923_14 (e : Evidence) :
    review check_07312b78c923_14 e = finding check_07312b78c923_14.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_14.office check_07312b78c923_14.remit = .yes :=
  seen_iff check_07312b78c923_14 e
example : tests check_07312b78c923_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十八条（节选）　县级以上人民政府应当加强国土空间生态保护和修复，统筹推进山水林田湖草沙系统修复和综合治理，优化城乡生产、生活、生态空间，保护和改善生态环境。
机构身份与应办事项记录
-/
def check_07312b78c923_18 : Rule :=
  ⟨"县级以上人民政府", "加强国土空间生态保护和修复，统筹推进山水林田湖草沙系统修复和综合治理，优化城乡生产、生活、生态空间，保护和改善生态环境", .duty⟩
theorem rule_07312b78c923_18 (e : Evidence) :
    review check_07312b78c923_18 e = finding check_07312b78c923_18.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_18.office check_07312b78c923_18.remit = .yes :=
  seen_iff check_07312b78c923_18 e
example : tests check_07312b78c923_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十条（节选）　设区的市、县（市）人民政府应当自发布征收土地公告之日起三个月内足额支付土地补偿费、安置补助费以及地上附着物和青苗等的补偿费用（以下统称征收土地补偿费用）。
机构身份与应办事项记录
-/
def check_07312b78c923_30 : Rule :=
  ⟨"设区的市、县（市）人民政府", "自发布征收土地公告之日起三个月内足额支付土地补偿费、安置补助费以及地上附着物和青苗等的补偿费用（以下统称征收土地补偿费用）", .duty⟩
theorem rule_07312b78c923_30 (e : Evidence) :
    review check_07312b78c923_30 e = finding check_07312b78c923_30.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_30.office check_07312b78c923_30.remit = .yes :=
  seen_iff check_07312b78c923_30 e
example : tests check_07312b78c923_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十五条（节选）　被征地的农村集体经济组织应当向本集体经济组织成员公布征收土地补偿费用的收支状况，接受监督。
机构身份与应办事项记录
-/
def check_07312b78c923_35 : Rule :=
  ⟨"被征地的农村集体经济组织", "向本集体经济组织成员公布征收土地补偿费用的收支状况，接受监督", .duty⟩
theorem rule_07312b78c923_35 (e : Evidence) :
    review check_07312b78c923_35 e = finding check_07312b78c923_35.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_35.office check_07312b78c923_35.remit = .yes :=
  seen_iff check_07312b78c923_35 e
example : tests check_07312b78c923_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十九条（节选）　县级以上人民政府农业农村主管部门负责农村宅基地改革和管理有关工作。
机构身份与职责记录
-/
def check_07312b78c923_39 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "农村宅基地改革和管理有关工作", .responsible⟩
theorem rule_07312b78c923_39 (e : Evidence) :
    review check_07312b78c923_39 e = finding check_07312b78c923_39.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_39.office check_07312b78c923_39.remit = .yes :=
  seen_iff check_07312b78c923_39 e
example : tests check_07312b78c923_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十一条（节选）　各级人民政府应当依法提高节约集约用地水平，引导建设项目优先开发利用空闲、废弃、闲置和低效利用的土地，推进布局散乱、利用粗放、用途不合理的城乡用地改造，提高建设用地利用效率。
机构身份与应办事项记录
-/
def check_07312b78c923_41 : Rule :=
  ⟨"各级人民政府", "依法提高节约集约用地水平，引导建设项目优先开发利用空闲、废弃、闲置和低效利用的土地，推进布局散乱、利用粗放、用途不合理的城乡用地改造，提高建设用地利用效率", .duty⟩
theorem rule_07312b78c923_41 (e : Evidence) :
    review check_07312b78c923_41 e = finding check_07312b78c923_41.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_41.office check_07312b78c923_41.remit = .yes :=
  seen_iff check_07312b78c923_41 e
example : tests check_07312b78c923_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十六条（节选）　设区的市、县（市）人民政府应当根据国土空间规划以及国民经济和社会发展需要，合理确定未来一定时期内土地储备规模，统筹安排土地资源的收储，优先储备空闲、低效利用的存量建设用地。
机构身份与应办事项记录
-/
def check_07312b78c923_46 : Rule :=
  ⟨"设区的市、县（市）人民政府", "根据国土空间规划以及国民经济和社会发展需要，合理确定未来一定时期内土地储备规模，统筹安排土地资源的收储，优先储备空闲、低效利用的存量建设用地", .duty⟩
theorem rule_07312b78c923_46 (e : Evidence) :
    review check_07312b78c923_46 e = finding check_07312b78c923_46.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_46.office check_07312b78c923_46.remit = .yes :=
  seen_iff check_07312b78c923_46 e
example : tests check_07312b78c923_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十七条（节选）　设区的市、县（市）人民政府应当建立以基准地价、标定地价为主体的城乡公示地价体系和地价更新制度。
机构身份与应办事项记录
-/
def check_07312b78c923_47 : Rule :=
  ⟨"设区的市、县（市）人民政府", "建立以基准地价、标定地价为主体的城乡公示地价体系和地价更新制度", .duty⟩
theorem rule_07312b78c923_47 (e : Evidence) :
    review check_07312b78c923_47 e = finding check_07312b78c923_47.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_47.office check_07312b78c923_47.remit = .yes :=
  seen_iff check_07312b78c923_47 e
example : tests check_07312b78c923_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第六条（节选）　城乡规划组织编制机关应当及时公布经依法批准的城乡规划，并采取多种形式进行宣传。
机构身份与应办事项记录
-/
def check_751548831eca_6 : Rule :=
  ⟨"城乡规划组织编制机关", "及时公布经依法批准的城乡规划，并采取多种形式进行宣传", .duty⟩
theorem rule_751548831eca_6 (e : Evidence) :
    review check_751548831eca_6 e = finding check_751548831eca_6.role true ↔ e.sameCase = true ∧
    e.identity check_751548831eca_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_751548831eca_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_751548831eca_6.office check_751548831eca_6.remit = .yes :=
  seen_iff check_751548831eca_6 e
example : tests check_751548831eca_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十六条（节选）　城市、县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，报总体规划的审查、审批机关备案。
机构身份与应办事项记录
-/
def check_751548831eca_26 : Rule :=
  ⟨"城市、县、镇人民政府", "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，报总体规划的审查、审批机关备案", .duty⟩
theorem rule_751548831eca_26 (e : Evidence) :
    review check_751548831eca_26 e = finding check_751548831eca_26.role true ↔ e.sameCase = true ∧
    e.identity check_751548831eca_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_751548831eca_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_751548831eca_26.office check_751548831eca_26.remit = .yes :=
  seen_iff check_751548831eca_26 e
example : tests check_751548831eca_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十一条（节选）　城乡规划行政主管部门不得违反控制性详细规划、修建性详细规划和建设用地规划许可确定的条件，变更建设工程规划许可。
机构身份与禁止事项记录
-/
def check_751548831eca_41 : Rule :=
  ⟨"城乡规划行政主管部门", "违反控制性详细规划、修建性详细规划和建设用地规划许可确定的条件，变更建设工程规划许可", .prohibition⟩
theorem rule_751548831eca_41 (e : Evidence) :
    review check_751548831eca_41 e = finding check_751548831eca_41.role true ↔ e.sameCase = true ∧
    e.identity check_751548831eca_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_751548831eca_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_751548831eca_41.office check_751548831eca_41.remit = .yes :=
  seen_iff check_751548831eca_41 e
example : tests check_751548831eca_41 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十六条（节选）　城乡规划行政主管部门应当在受理申请后二十个工作日内依法作出是否准予延续的决定。
机构身份与应办事项记录
-/
def check_751548831eca_46 : Rule :=
  ⟨"城乡规划行政主管部门", "在受理申请后二十个工作日内依法作出是否准予延续的决定", .duty⟩
theorem rule_751548831eca_46 (e : Evidence) :
    review check_751548831eca_46 e = finding check_751548831eca_46.role true ↔ e.sameCase = true ∧
    e.identity check_751548831eca_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_751548831eca_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_751548831eca_46.office check_751548831eca_46.remit = .yes :=
  seen_iff check_751548831eca_46 e
example : tests check_751548831eca_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十一条（节选）　测量单位应当按照国家、自治区有关测量技术规范和规划许可证的规定，开展建设工程放线和竣工测绘，并对其成果的真实性、准确性负责。
机构身份与应办事项记录
-/
def check_751548831eca_51 : Rule :=
  ⟨"测量单位", "按照国家、自治区有关测量技术规范和规划许可证的规定，开展建设工程放线和竣工测绘，并对其成果的真实性、准确性负责", .duty⟩
theorem rule_751548831eca_51 (e : Evidence) :
    review check_751548831eca_51 e = finding check_751548831eca_51.role true ↔ e.sameCase = true ∧
    e.identity check_751548831eca_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_751548831eca_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_751548831eca_51.office check_751548831eca_51.remit = .yes :=
  seen_iff check_751548831eca_51 e
example : tests check_751548831eca_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十四条（节选）　县级以上人民政府及其城乡规划行政主管部门应当依法加强对城乡规划编制、审查、审批、修改、实施的监督检查。
机构身份与应办事项记录
-/
def check_751548831eca_54 : Rule :=
  ⟨"县级以上人民政府及其城乡规划行政主管部门", "依法加强对城乡规划编制、审查、审批、修改、实施的监督检查", .duty⟩
theorem rule_751548831eca_54 (e : Evidence) :
    review check_751548831eca_54 e = finding check_751548831eca_54.role true ↔ e.sameCase = true ∧
    e.identity check_751548831eca_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_751548831eca_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_751548831eca_54.office check_751548831eca_54.remit = .yes :=
  seen_iff check_751548831eca_54 e
example : tests check_751548831eca_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十五条（节选）　县级以上人民政府应当向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督。
机构身份与应办事项记录
-/
def check_751548831eca_55 : Rule :=
  ⟨"县级以上人民政府", "向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督", .duty⟩
theorem rule_751548831eca_55 (e : Evidence) :
    review check_751548831eca_55 e = finding check_751548831eca_55.role true ↔ e.sameCase = true ∧
    e.identity check_751548831eca_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_751548831eca_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_751548831eca_55.office check_751548831eca_55.remit = .yes :=
  seen_iff check_751548831eca_55 e
example : tests check_751548831eca_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第五条（节选）　居民委员会可以根据本居住地区的实际状况，将居民划分为若干居民小组。
机构身份与可选事项记录
-/
def check_e7cb6bfaa6d1_5 : Rule :=
  ⟨"居民委员会", "根据本居住地区的实际状况，将居民划分为若干居民小组", .permission⟩
theorem rule_e7cb6bfaa6d1_5 (e : Evidence) :
    review check_e7cb6bfaa6d1_5 e = finding check_e7cb6bfaa6d1_5.role true ↔ e.sameCase = true ∧
    e.identity check_e7cb6bfaa6d1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7cb6bfaa6d1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7cb6bfaa6d1_5.office check_e7cb6bfaa6d1_5.remit = .yes :=
  seen_iff check_e7cb6bfaa6d1_5 e
example : tests check_e7cb6bfaa6d1_5 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十条（节选）　居民委员会可以接受居民委员会个别成员的辞职。
机构身份与可选事项记录
-/
def check_e7cb6bfaa6d1_10 : Rule :=
  ⟨"居民委员会", "接受居民委员会个别成员的辞职", .permission⟩
theorem rule_e7cb6bfaa6d1_10 (e : Evidence) :
    review check_e7cb6bfaa6d1_10 e = finding check_e7cb6bfaa6d1_10.role true ↔ e.sameCase = true ∧
    e.identity check_e7cb6bfaa6d1_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7cb6bfaa6d1_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7cb6bfaa6d1_10.office check_e7cb6bfaa6d1_10.remit = .yes :=
  seen_iff check_e7cb6bfaa6d1_10 e
example : tests check_e7cb6bfaa6d1_10 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十五条（节选）　居民委员会应当将本居住地区内的暂住人口编入居民小组进行管理。
机构身份与应办事项记录
-/
def check_e7cb6bfaa6d1_15 : Rule :=
  ⟨"居民委员会", "将本居住地区内的暂住人口编入居民小组进行管理", .duty⟩
theorem rule_e7cb6bfaa6d1_15 (e : Evidence) :
    review check_e7cb6bfaa6d1_15 e = finding check_e7cb6bfaa6d1_15.role true ↔ e.sameCase = true ∧
    e.identity check_e7cb6bfaa6d1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7cb6bfaa6d1_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7cb6bfaa6d1_15.office check_e7cb6bfaa6d1_15.remit = .yes :=
  seen_iff check_e7cb6bfaa6d1_15 e
example : tests check_e7cb6bfaa6d1_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十七条（节选）　各级人民政府应当积极支持和帮助居民委员会兴办企业和公益服务事业。
机构身份与应办事项记录
-/
def check_e7cb6bfaa6d1_17 : Rule :=
  ⟨"各级人民政府", "积极支持和帮助居民委员会兴办企业和公益服务事业", .duty⟩
theorem rule_e7cb6bfaa6d1_17 (e : Evidence) :
    review check_e7cb6bfaa6d1_17 e = finding check_e7cb6bfaa6d1_17.role true ↔ e.sameCase = true ∧
    e.identity check_e7cb6bfaa6d1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7cb6bfaa6d1_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7cb6bfaa6d1_17.office check_e7cb6bfaa6d1_17.remit = .yes :=
  seen_iff check_e7cb6bfaa6d1_17 e
example : tests check_e7cb6bfaa6d1_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四条（节选）　用人单位应当依照法律、法规的规定，保障劳动者的合法权益。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_4 : Rule :=
  ⟨"用人单位", "依照法律、法规的规定，保障劳动者的合法权益", .duty⟩
theorem rule_b55d1ba6d076_4 (e : Evidence) :
    review check_b55d1ba6d076_4 e = finding check_b55d1ba6d076_4.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_4.office check_b55d1ba6d076_4.remit = .yes :=
  seen_iff check_b55d1ba6d076_4 e
example : tests check_b55d1ba6d076_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五条（节选）　县级以上人民政府应当承担本行政区域促进就业工作的第一责任，建立促进就业工作目标责任制，将促进就业工作纳入国民经济和社会发展规划，制定促进就业规划，加强资金保障，拓展就业渠道，优化就业服务，加强就业管理，改善就业环境。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_5 : Rule :=
  ⟨"县级以上人民政府", "承担本行政区域促进就业工作的第一责任，建立促进就业工作目标责任制，将促进就业工作纳入国民经济和社会发展规划，制定促进就业规划，加强资金保障，拓展就业渠道，优化就业服务，加强就业管理，改善就业环境", .duty⟩
theorem rule_b55d1ba6d076_5 (e : Evidence) :
    review check_b55d1ba6d076_5 e = finding check_b55d1ba6d076_5.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_5.office check_b55d1ba6d076_5.remit = .yes :=
  seen_iff check_b55d1ba6d076_5 e
example : tests check_b55d1ba6d076_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第六条（节选）　县级以上人民政府人力资源和社会保障部门负责组织、指导、协调本行政区域的促进就业工作，组织制定促进就业政策举措，落实促进就业工作目标任务，完善就业公共服务体系，实施职业培训和就业援助制度，推动实现高质量充分就业。
机构身份与职责记录
-/
def check_b55d1ba6d076_6 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", "组织、指导、协调本行政区域的促进就业工作，组织制定促进就业政策举措，落实促进就业工作目标任务，完善就业公共服务体系，实施职业培训和就业援助制度，推动实现高质量充分就业", .responsible⟩
theorem rule_b55d1ba6d076_6 (e : Evidence) :
    review check_b55d1ba6d076_6 e = finding check_b55d1ba6d076_6.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_6.office check_b55d1ba6d076_6.remit = .yes :=
  seen_iff check_b55d1ba6d076_6 e
example : tests check_b55d1ba6d076_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第九条（节选）　县级以上人民政府应当建立健全促进就业考核监督机制，对促进就业政策、就业服务、就业援助等各项工作的落实情况进行考核评价，并对所属有关部门和下一级人民政府进行考核监督。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_9 : Rule :=
  ⟨"县级以上人民政府", "建立健全促进就业考核监督机制，对促进就业政策、就业服务、就业援助等各项工作的落实情况进行考核评价，并对所属有关部门和下一级人民政府进行考核监督", .duty⟩
theorem rule_b55d1ba6d076_9 (e : Evidence) :
    review check_b55d1ba6d076_9 e = finding check_b55d1ba6d076_9.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_9.office check_b55d1ba6d076_9.remit = .yes :=
  seen_iff check_b55d1ba6d076_9 e
example : tests check_b55d1ba6d076_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十一条（节选）　县级以上人民政府应当加强投资、产业、区域、财税、金融、教育、人才等政策对就业的支持，强化与就业政策的协调联动，拓宽市场化社会化就业渠道，增加就业岗位，优化企业用工保障服务，提升就业质量。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_11 : Rule :=
  ⟨"县级以上人民政府", "加强投资、产业、区域、财税、金融、教育、人才等政策对就业的支持，强化与就业政策的协调联动，拓宽市场化社会化就业渠道，增加就业岗位，优化企业用工保障服务，提升就业质量", .duty⟩
theorem rule_b55d1ba6d076_11 (e : Evidence) :
    review check_b55d1ba6d076_11 e = finding check_b55d1ba6d076_11.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_11.office check_b55d1ba6d076_11.remit = .yes :=
  seen_iff check_b55d1ba6d076_11 e
example : tests check_b55d1ba6d076_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十二条（节选）　县级以上人民政府应当充分发挥公共投资和政府重大建设项目带动就业的作用，在同等条件下优先支持就业质量高和就业带动能力强的项目。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_12 : Rule :=
  ⟨"县级以上人民政府", "充分发挥公共投资和政府重大建设项目带动就业的作用，在同等条件下优先支持就业质量高和就业带动能力强的项目", .duty⟩
theorem rule_b55d1ba6d076_12 (e : Evidence) :
    review check_b55d1ba6d076_12 e = finding check_b55d1ba6d076_12.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_12.office check_b55d1ba6d076_12.remit = .yes :=
  seen_iff check_b55d1ba6d076_12 e
example : tests check_b55d1ba6d076_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十四条（节选）　各级人民政府和有关部门应当改善就业创业环境，依法规范市场准入，简化审批程序，压缩审批时限，提高办事效率，为劳动者就业创业提供服务和政策支持。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_14 : Rule :=
  ⟨"各级人民政府和有关部门", "改善就业创业环境，依法规范市场准入，简化审批程序，压缩审批时限，提高办事效率，为劳动者就业创业提供服务和政策支持", .duty⟩
theorem rule_b55d1ba6d076_14 (e : Evidence) :
    review check_b55d1ba6d076_14 e = finding check_b55d1ba6d076_14.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_14.office check_b55d1ba6d076_14.remit = .yes :=
  seen_iff check_b55d1ba6d076_14 e
example : tests check_b55d1ba6d076_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十七条（节选）　县级以上人民政府应当完善创业担保贷款服务体系，在财政预算中增加创业担保贷款担保基金规模，按规定给予创业担保贷款和贴息等政策扶持。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_17 : Rule :=
  ⟨"县级以上人民政府", "完善创业担保贷款服务体系，在财政预算中增加创业担保贷款担保基金规模，按规定给予创业担保贷款和贴息等政策扶持", .duty⟩
theorem rule_b55d1ba6d076_17 (e : Evidence) :
    review check_b55d1ba6d076_17 e = finding check_b55d1ba6d076_17.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_17.office check_b55d1ba6d076_17.remit = .yes :=
  seen_iff check_b55d1ba6d076_17 e
example : tests check_b55d1ba6d076_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十九条（节选）　县级以上人民政府应当完善和实施就业见习制度，并按照自治区有关规定给予补贴。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_19 : Rule :=
  ⟨"县级以上人民政府", "完善和实施就业见习制度，并按照自治区有关规定给予补贴", .duty⟩
theorem rule_b55d1ba6d076_19 (e : Evidence) :
    review check_b55d1ba6d076_19 e = finding check_b55d1ba6d076_19.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_19.office check_b55d1ba6d076_19.remit = .yes :=
  seen_iff check_b55d1ba6d076_19 e
example : tests check_b55d1ba6d076_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十条（节选）　县级以上人民政府应当完善和实施高校毕业生就业政策，鼓励、支持和引导高校毕业生面向城乡基层、企业就业，自主创业，自谋职业和灵活就业，按照自治区有关规定享受就业创业扶持政策。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_20 : Rule :=
  ⟨"县级以上人民政府", "完善和实施高校毕业生就业政策，鼓励、支持和引导高校毕业生面向城乡基层、企业就业，自主创业，自谋职业和灵活就业，按照自治区有关规定享受就业创业扶持政策", .duty⟩
theorem rule_b55d1ba6d076_20 (e : Evidence) :
    review check_b55d1ba6d076_20 e = finding check_b55d1ba6d076_20.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_20.office check_b55d1ba6d076_20.remit = .yes :=
  seen_iff check_b55d1ba6d076_20 e
example : tests check_b55d1ba6d076_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十二条（节选）　财政、税务等部门应当依法依规落实就业创业税费优惠政策，对符合条件的企业和劳动者按照规定减免相关税费。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_22 : Rule :=
  ⟨"财政、税务等部门", "依法依规落实就业创业税费优惠政策，对符合条件的企业和劳动者按照规定减免相关税费", .duty⟩
theorem rule_b55d1ba6d076_22 (e : Evidence) :
    review check_b55d1ba6d076_22 e = finding check_b55d1ba6d076_22.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_22.office check_b55d1ba6d076_22.remit = .yes :=
  seen_iff check_b55d1ba6d076_22 e
example : tests check_b55d1ba6d076_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十三条（节选）　县级以上人民政府应当完善和实施与非全日制用工等灵活就业相适应的劳动关系调整、工资支付和社会保险等政策，为灵活就业人员提供帮助和服务。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_23 : Rule :=
  ⟨"县级以上人民政府", "完善和实施与非全日制用工等灵活就业相适应的劳动关系调整、工资支付和社会保险等政策，为灵活就业人员提供帮助和服务", .duty⟩
theorem rule_b55d1ba6d076_23 (e : Evidence) :
    review check_b55d1ba6d076_23 e = finding check_b55d1ba6d076_23.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_23.office check_b55d1ba6d076_23.remit = .yes :=
  seen_iff check_b55d1ba6d076_23 e
example : tests check_b55d1ba6d076_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十四条（节选）　新就业形态企业应当依法合规用工，根据具体用工情形，与劳动者依法订立劳动合同或者通过书面协议明确双方权利义务。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_24 : Rule :=
  ⟨"新就业形态企业", "依法合规用工，根据具体用工情形，与劳动者依法订立劳动合同或者通过书面协议明确双方权利义务", .duty⟩
theorem rule_b55d1ba6d076_24 (e : Evidence) :
    review check_b55d1ba6d076_24 e = finding check_b55d1ba6d076_24.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_24.office check_b55d1ba6d076_24.remit = .yes :=
  seen_iff check_b55d1ba6d076_24 e
example : tests check_b55d1ba6d076_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十六条（节选）　各级人民政府应当发挥对口支援新疆优势，通过援疆政策、援疆项目，开拓就业岗位，优化职业教育（技工教育）和职业技能培训工作，为各民族劳动者高质量充分就业创造条件。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_26 : Rule :=
  ⟨"各级人民政府", "发挥对口支援新疆优势，通过援疆政策、援疆项目，开拓就业岗位，优化职业教育（技工教育）和职业技能培训工作，为各民族劳动者高质量充分就业创造条件", .duty⟩
theorem rule_b55d1ba6d076_26 (e : Evidence) :
    review check_b55d1ba6d076_26 e = finding check_b55d1ba6d076_26.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_26.office check_b55d1ba6d076_26.remit = .yes :=
  seen_iff check_b55d1ba6d076_26 e
example : tests check_b55d1ba6d076_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十七条（节选）　各级人民政府应当创造公平就业的环境，依法保障劳动者享有平等的就业权利和公平的就业机会，消除影响平等就业的不合理限制和就业歧视。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_27 : Rule :=
  ⟨"各级人民政府", "创造公平就业的环境，依法保障劳动者享有平等的就业权利和公平的就业机会，消除影响平等就业的不合理限制和就业歧视", .duty⟩
theorem rule_b55d1ba6d076_27 (e : Evidence) :
    review check_b55d1ba6d076_27 e = finding check_b55d1ba6d076_27.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_27.office check_b55d1ba6d076_27.remit = .yes :=
  seen_iff check_b55d1ba6d076_27 e
example : tests check_b55d1ba6d076_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十条（节选）　各级人民政府应当鼓励和支持少数民族劳动者多渠道就业。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_30 : Rule :=
  ⟨"各级人民政府", "鼓励和支持少数民族劳动者多渠道就业", .duty⟩
theorem rule_b55d1ba6d076_30 (e : Evidence) :
    review check_b55d1ba6d076_30 e = finding check_b55d1ba6d076_30.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_30.office check_b55d1ba6d076_30.remit = .yes :=
  seen_iff check_b55d1ba6d076_30 e
example : tests check_b55d1ba6d076_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十一条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当根据国家和自治区有关规定，履行扶持和促进残疾人就业的义务。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_31 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他社会组织", "根据国家和自治区有关规定，履行扶持和促进残疾人就业的义务", .duty⟩
theorem rule_b55d1ba6d076_31 (e : Evidence) :
    review check_b55d1ba6d076_31 e = finding check_b55d1ba6d076_31.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_31.office check_b55d1ba6d076_31.remit = .yes :=
  seen_iff check_b55d1ba6d076_31 e
example : tests check_b55d1ba6d076_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十三条（节选）　县级以上人民政府应当培育和完善统一开放、竞争有序的人力资源市场，将人力资源市场建设纳入国民经济和社会发展规划，综合运用区域、产业、土地等政策，推进人力资源市场建设，加强人力资源市场监督管理，规范公共就业服务、职业中介、用人单位招用人员等活动。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_33 : Rule :=
  ⟨"县级以上人民政府", "培育和完善统一开放、竞争有序的人力资源市场，将人力资源市场建设纳入国民经济和社会发展规划，综合运用区域、产业、土地等政策，推进人力资源市场建设，加强人力资源市场监督管理，规范公共就业服务、职业中介、用人单位招用人员等活动", .duty⟩
theorem rule_b55d1ba6d076_33 (e : Evidence) :
    review check_b55d1ba6d076_33 e = finding check_b55d1ba6d076_33.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_33.office check_b55d1ba6d076_33.remit = .yes :=
  seen_iff check_b55d1ba6d076_33 e
example : tests check_b55d1ba6d076_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十四条（节选）　县级人民政府应当加强基层就业服务工作力量，在乡镇（街道）、村（社区）按照服务对象数量规模配备专（兼）职工作人员，从事就业失业登记、岗位推荐、信息发布、劳动关系协调和劳动权益保护等工作。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_34 : Rule :=
  ⟨"县级人民政府", "加强基层就业服务工作力量，在乡镇（街道）、村（社区）按照服务对象数量规模配备专（兼）职工作人员，从事就业失业登记、岗位推荐、信息发布、劳动关系协调和劳动权益保护等工作", .duty⟩
theorem rule_b55d1ba6d076_34 (e : Evidence) :
    review check_b55d1ba6d076_34 e = finding check_b55d1ba6d076_34.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_34.office check_b55d1ba6d076_34.remit = .yes :=
  seen_iff check_b55d1ba6d076_34 e
example : tests check_b55d1ba6d076_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十五条（节选）　公共就业服务机构应当设置创业服务专项业务，向社会公开征集、推介发布创业项目，建立创业项目资源库，并为创业人员提供方案指导、风险评估、资源对接、创业培训、开业指导、融资服务、跟踪扶持等创业服务。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_35 : Rule :=
  ⟨"公共就业服务机构", "设置创业服务专项业务，向社会公开征集、推介发布创业项目，建立创业项目资源库，并为创业人员提供方案指导、风险评估、资源对接、创业培训、开业指导、融资服务、跟踪扶持等创业服务", .duty⟩
theorem rule_b55d1ba6d076_35 (e : Evidence) :
    review check_b55d1ba6d076_35 e = finding check_b55d1ba6d076_35.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_35.office check_b55d1ba6d076_35.remit = .yes :=
  seen_iff check_b55d1ba6d076_35 e
example : tests check_b55d1ba6d076_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十六条（节选）　公共就业服务机构应当为劳动者提供档案管理、人事代理、社会保险办理、权益保障以及与职称评定有关的服务，采取网络招聘、现场招聘、用工求职洽谈会等方式，开展就业服务活动。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_36 : Rule :=
  ⟨"公共就业服务机构", "为劳动者提供档案管理、人事代理、社会保险办理、权益保障以及与职称评定有关的服务，采取网络招聘、现场招聘、用工求职洽谈会等方式，开展就业服务活动", .duty⟩
theorem rule_b55d1ba6d076_36 (e : Evidence) :
    review check_b55d1ba6d076_36 e = finding check_b55d1ba6d076_36.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_36.office check_b55d1ba6d076_36.remit = .yes :=
  seen_iff check_b55d1ba6d076_36 e
example : tests check_b55d1ba6d076_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十七条（节选）　公共就业服务机构应当开展进校园服务，在高等学校、职业学校（技工院校）建立就业创业服务工作机制，为毕业生提供政策宣传、职业指导、求职招聘、创业指导、困难帮扶、职业培训等就业创业服务。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_37 : Rule :=
  ⟨"公共就业服务机构", "开展进校园服务，在高等学校、职业学校（技工院校）建立就业创业服务工作机制，为毕业生提供政策宣传、职业指导、求职招聘、创业指导、困难帮扶、职业培训等就业创业服务", .duty⟩
theorem rule_b55d1ba6d076_37 (e : Evidence) :
    review check_b55d1ba6d076_37 e = finding check_b55d1ba6d076_37.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_37.office check_b55d1ba6d076_37.remit = .yes :=
  seen_iff check_b55d1ba6d076_37 e
example : tests check_b55d1ba6d076_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十八条（节选）　公共就业服务机构应当向失业、求职登记者提供就业政策法规咨询、职业供求信息、职业培训信息、职业指导、就业援助等免费公共服务。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_38 : Rule :=
  ⟨"公共就业服务机构", "向失业、求职登记者提供就业政策法规咨询、职业供求信息、职业培训信息、职业指导、就业援助等免费公共服务", .duty⟩
theorem rule_b55d1ba6d076_38 (e : Evidence) :
    review check_b55d1ba6d076_38 e = finding check_b55d1ba6d076_38.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_38.office check_b55d1ba6d076_38.remit = .yes :=
  seen_iff check_b55d1ba6d076_38 e
example : tests check_b55d1ba6d076_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十九条（节选）　用人单位应当自劳动合同签订之日起三十日内，到所在地乡镇（街道）、村（社区）为劳动者办理就业登记。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_39 : Rule :=
  ⟨"用人单位", "自劳动合同签订之日起三十日内，到所在地乡镇（街道）、村（社区）为劳动者办理就业登记", .duty⟩
theorem rule_b55d1ba6d076_39 (e : Evidence) :
    review check_b55d1ba6d076_39 e = finding check_b55d1ba6d076_39.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_39.office check_b55d1ba6d076_39.remit = .yes :=
  seen_iff check_b55d1ba6d076_39 e
example : tests check_b55d1ba6d076_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十一条（节选）　人力资源和社会保障部门应当自受理申请之日起二十日内依法审查，作出是否许可的决定。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_41 : Rule :=
  ⟨"人力资源和社会保障部门", "自受理申请之日起二十日内依法审查，作出是否许可的决定", .duty⟩
theorem rule_b55d1ba6d076_41 (e : Evidence) :
    review check_b55d1ba6d076_41 e = finding check_b55d1ba6d076_41.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_41.office check_b55d1ba6d076_41.remit = .yes :=
  seen_iff check_b55d1ba6d076_41 e
example : tests check_b55d1ba6d076_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十三条（节选）　各级人民政府可以按照有关规定，通过政府购买服务等方式，支持经营性人力资源服务机构和相关社会组织承接公共就业服务，发挥其服务市场主体、促进就业的作用。
机构身份与可选事项记录
-/
def check_b55d1ba6d076_43 : Rule :=
  ⟨"各级人民政府", "按照有关规定，通过政府购买服务等方式，支持经营性人力资源服务机构和相关社会组织承接公共就业服务，发挥其服务市场主体、促进就业的作用", .permission⟩
theorem rule_b55d1ba6d076_43 (e : Evidence) :
    review check_b55d1ba6d076_43 e = finding check_b55d1ba6d076_43.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_43.office check_b55d1ba6d076_43.remit = .yes :=
  seen_iff check_b55d1ba6d076_43 e
example : tests check_b55d1ba6d076_43 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十四条（节选）　县级以上人民政府应当大力发展技工教育，将技工教育纳入当地教育发展规划，合理确定办学规模，保障办学经费、师资、待遇，统筹职业教育专项资金支持技工教育发展。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_44 : Rule :=
  ⟨"县级以上人民政府", "大力发展技工教育，将技工教育纳入当地教育发展规划，合理确定办学规模，保障办学经费、师资、待遇，统筹职业教育专项资金支持技工教育发展", .duty⟩
theorem rule_b55d1ba6d076_44 (e : Evidence) :
    review check_b55d1ba6d076_44 e = finding check_b55d1ba6d076_44.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_44.office check_b55d1ba6d076_44.remit = .yes :=
  seen_iff check_b55d1ba6d076_44 e
example : tests check_b55d1ba6d076_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当支持劳动者参加职业技能培训、技能人才评价、职业技能竞赛等活动，对符合条件的人员，按照规定给予补贴。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_45 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "支持劳动者参加职业技能培训、技能人才评价、职业技能竞赛等活动，对符合条件的人员，按照规定给予补贴", .duty⟩
theorem rule_b55d1ba6d076_45 (e : Evidence) :
    review check_b55d1ba6d076_45 e = finding check_b55d1ba6d076_45.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_45.office check_b55d1ba6d076_45.remit = .yes :=
  seen_iff check_b55d1ba6d076_45 e
example : tests check_b55d1ba6d076_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门应当推动公共实训基地共建共享，为劳动者提供职业技能实训服务，增强劳动者就业创业能力。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_46 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推动公共实训基地共建共享，为劳动者提供职业技能实训服务，增强劳动者就业创业能力", .duty⟩
theorem rule_b55d1ba6d076_46 (e : Evidence) :
    review check_b55d1ba6d076_46 e = finding check_b55d1ba6d076_46.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_46.office check_b55d1ba6d076_46.remit = .yes :=
  seen_iff check_b55d1ba6d076_46 e
example : tests check_b55d1ba6d076_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第四十九条（节选）　各级人民政府应当建立健全就业援助制度，采取税费减免、贷款贴息、职业培训和职业技能等级认定补贴、就业补贴等措施，促进就业困难人员多形式就业。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_49 : Rule :=
  ⟨"各级人民政府", "建立健全就业援助制度，采取税费减免、贷款贴息、职业培训和职业技能等级认定补贴、就业补贴等措施，促进就业困难人员多形式就业", .duty⟩
theorem rule_b55d1ba6d076_49 (e : Evidence) :
    review check_b55d1ba6d076_49 e = finding check_b55d1ba6d076_49.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_49.office check_b55d1ba6d076_49.remit = .yes :=
  seen_iff check_b55d1ba6d076_49 e
example : tests check_b55d1ba6d076_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十一条（节选）　各级人民政府应当根据就业困难人员需求、社会公共利益需要和资金承受能力，适量开发公益性岗位，合理确定公益性岗位数量和类别，安排符合岗位要求的就业困难人员，并按照规定给予相应补贴。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_51 : Rule :=
  ⟨"各级人民政府", "根据就业困难人员需求、社会公共利益需要和资金承受能力，适量开发公益性岗位，合理确定公益性岗位数量和类别，安排符合岗位要求的就业困难人员，并按照规定给予相应补贴", .duty⟩
theorem rule_b55d1ba6d076_51 (e : Evidence) :
    review check_b55d1ba6d076_51 e = finding check_b55d1ba6d076_51.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_51.office check_b55d1ba6d076_51.remit = .yes :=
  seen_iff check_b55d1ba6d076_51 e
example : tests check_b55d1ba6d076_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十三条（节选）　各级人民政府和有关部门应当按照国家和自治区有关规定，做好刑满释放人员和社区矫正对象的就业指导、职业技能培训、权益保障等相关工作，鼓励其自主就业、自谋职业。
机构身份与应办事项记录
-/
def check_b55d1ba6d076_53 : Rule :=
  ⟨"各级人民政府和有关部门", "按照国家和自治区有关规定，做好刑满释放人员和社区矫正对象的就业指导、职业技能培训、权益保障等相关工作，鼓励其自主就业、自谋职业", .duty⟩
theorem rule_b55d1ba6d076_53 (e : Evidence) :
    review check_b55d1ba6d076_53 e = finding check_b55d1ba6d076_53.role true ↔ e.sameCase = true ∧
    e.identity check_b55d1ba6d076_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b55d1ba6d076_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b55d1ba6d076_53.office check_b55d1ba6d076_53.remit = .yes :=
  seen_iff check_b55d1ba6d076_53 e
example : tests check_b55d1ba6d076_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二条（节选）　地方各级国家机关及其所属部门和企业、事业单位应当支持工会依法开展工作。
机构身份与应办事项记录
-/
def check_f78c1d920c4d_2 : Rule :=
  ⟨"地方各级国家机关及其所属部门和企业、事业单位", "支持工会依法开展工作", .duty⟩
theorem rule_f78c1d920c4d_2 (e : Evidence) :
    review check_f78c1d920c4d_2 e = finding check_f78c1d920c4d_2.role true ↔ e.sameCase = true ∧
    e.identity check_f78c1d920c4d_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c1d920c4d_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c1d920c4d_2.office check_f78c1d920c4d_2.remit = .yes :=
  seen_iff check_f78c1d920c4d_2 e
example : tests check_f78c1d920c4d_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十一条（节选）　县级以上地方工会、产业工会可以建立法律工作机构或者配备专职人员，为职工和所属工会提供法律服务。
机构身份与可选事项记录
-/
def check_f78c1d920c4d_11 : Rule :=
  ⟨"县级以上地方工会、产业工会", "建立法律工作机构或者配备专职人员，为职工和所属工会提供法律服务", .permission⟩
theorem rule_f78c1d920c4d_11 (e : Evidence) :
    review check_f78c1d920c4d_11 e = finding check_f78c1d920c4d_11.role true ↔ e.sameCase = true ∧
    e.identity check_f78c1d920c4d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c1d920c4d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c1d920c4d_11.office check_f78c1d920c4d_11.remit = .yes :=
  seen_iff check_f78c1d920c4d_11 e
example : tests check_f78c1d920c4d_11 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十四条（节选）　企业、事业单位和机关应当根据国家有关规定配备专、兼职工会工作人员，保障工会开展工作。
机构身份与应办事项记录
-/
def check_f78c1d920c4d_14 : Rule :=
  ⟨"企业、事业单位和机关", "根据国家有关规定配备专、兼职工会工作人员，保障工会开展工作", .duty⟩
theorem rule_f78c1d920c4d_14 (e : Evidence) :
    review check_f78c1d920c4d_14 e = finding check_f78c1d920c4d_14.role true ↔ e.sameCase = true ∧
    e.identity check_f78c1d920c4d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c1d920c4d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c1d920c4d_14.office check_f78c1d920c4d_14.remit = .yes :=
  seen_iff check_f78c1d920c4d_14 e
example : tests check_f78c1d920c4d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十九条（节选）　各级工会应当建立劳动法律监督组织，设立劳动法律监督员，对企业、事业单位遵守劳动法律、法规的情况进行监督。
机构身份与应办事项记录
-/
def check_f78c1d920c4d_19 : Rule :=
  ⟨"各级工会", "建立劳动法律监督组织，设立劳动法律监督员，对企业、事业单位遵守劳动法律、法规的情况进行监督", .duty⟩
theorem rule_f78c1d920c4d_19 (e : Evidence) :
    review check_f78c1d920c4d_19 e = finding check_f78c1d920c4d_19.role true ↔ e.sameCase = true ∧
    e.identity check_f78c1d920c4d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c1d920c4d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c1d920c4d_19.office check_f78c1d920c4d_19.remit = .yes :=
  seen_iff check_f78c1d920c4d_19 e
example : tests check_f78c1d920c4d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十四条（节选）　县级以上人民政府与同级工会、政府所属部门与相应同级产业工会应当建立联席会议制度。
机构身份与应办事项记录
-/
def check_f78c1d920c4d_24 : Rule :=
  ⟨"县级以上人民政府与同级工会、政府所属部门与相应同级产业工会", "建立联席会议制度", .duty⟩
theorem rule_f78c1d920c4d_24 (e : Evidence) :
    review check_f78c1d920c4d_24 e = finding check_f78c1d920c4d_24.role true ↔ e.sameCase = true ∧
    e.identity check_f78c1d920c4d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c1d920c4d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c1d920c4d_24.office check_f78c1d920c4d_24.remit = .yes :=
  seen_iff check_f78c1d920c4d_24 e
example : tests check_f78c1d920c4d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十五条（节选）　县级以上人民政府劳动行政部门应当会同同级工会和企业方面代表建立劳动关系的三方协商机制，定期召开协调会议，共同研究解决涉及劳动关系方面的重大问题。
机构身份与应办事项记录
-/
def check_f78c1d920c4d_25 : Rule :=
  ⟨"县级以上人民政府劳动行政部门", "会同同级工会和企业方面代表建立劳动关系的三方协商机制，定期召开协调会议，共同研究解决涉及劳动关系方面的重大问题", .duty⟩
theorem rule_f78c1d920c4d_25 (e : Evidence) :
    review check_f78c1d920c4d_25 e = finding check_f78c1d920c4d_25.role true ↔ e.sameCase = true ∧
    e.identity check_f78c1d920c4d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c1d920c4d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c1d920c4d_25.office check_f78c1d920c4d_25.remit = .yes :=
  seen_iff check_f78c1d920c4d_25 e
example : tests check_f78c1d920c4d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十六条（节选）　国有企业、国有控股企业、集体企业和事业单位应当依法建立健全职工（代表）大会制度。
机构身份与应办事项记录
-/
def check_f78c1d920c4d_26 : Rule :=
  ⟨"国有企业、国有控股企业、集体企业和事业单位", "依法建立健全职工（代表）大会制度", .duty⟩
theorem rule_f78c1d920c4d_26 (e : Evidence) :
    review check_f78c1d920c4d_26 e = finding check_f78c1d920c4d_26.role true ↔ e.sameCase = true ∧
    e.identity check_f78c1d920c4d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c1d920c4d_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c1d920c4d_26.office check_f78c1d920c4d_26.remit = .yes :=
  seen_iff check_f78c1d920c4d_26 e
example : tests check_f78c1d920c4d_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十七条（节选）　机关工会委员会负责职工（代表）大会的日常工作。
机构身份与职责记录
-/
def check_f78c1d920c4d_27 : Rule :=
  ⟨"机关工会委员会", "职工（代表）大会的日常工作", .responsible⟩
theorem rule_f78c1d920c4d_27 (e : Evidence) :
    review check_f78c1d920c4d_27 e = finding check_f78c1d920c4d_27.role true ↔ e.sameCase = true ∧
    e.identity check_f78c1d920c4d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c1d920c4d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c1d920c4d_27.office check_f78c1d920c4d_27.remit = .yes :=
  seen_iff check_f78c1d920c4d_27 e
example : tests check_f78c1d920c4d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第二条（节选）　各级人民政府应当加强对侨务工作的领导，保障归侨、侨眷的合法权益。
机构身份与应办事项记录
-/
def check_cd8a871ed4fa_2 : Rule :=
  ⟨"各级人民政府", "加强对侨务工作的领导，保障归侨、侨眷的合法权益", .duty⟩
theorem rule_cd8a871ed4fa_2 (e : Evidence) :
    review check_cd8a871ed4fa_2 e = finding check_cd8a871ed4fa_2.role true ↔ e.sameCase = true ∧
    e.identity check_cd8a871ed4fa_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd8a871ed4fa_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd8a871ed4fa_2.office check_cd8a871ed4fa_2.remit = .yes :=
  seen_iff check_cd8a871ed4fa_2 e
example : tests check_cd8a871ed4fa_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第九条（节选）　各级人民政府应当鼓励和支持归侨侨眷及其境外的亲友在自治区内依法投资兴办产业，其合法权益受法律保护。
机构身份与应办事项记录
-/
def check_cd8a871ed4fa_9 : Rule :=
  ⟨"各级人民政府", "鼓励和支持归侨侨眷及其境外的亲友在自治区内依法投资兴办产业，其合法权益受法律保护", .duty⟩
theorem rule_cd8a871ed4fa_9 (e : Evidence) :
    review check_cd8a871ed4fa_9 e = finding check_cd8a871ed4fa_9.role true ↔ e.sameCase = true ∧
    e.identity check_cd8a871ed4fa_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd8a871ed4fa_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd8a871ed4fa_9.office check_cd8a871ed4fa_9.remit = .yes :=
  seen_iff check_cd8a871ed4fa_9 e
example : tests check_cd8a871ed4fa_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第二十一条（节选）　各级人民政府应当把扶持贫困归侨、侨眷脱贫致富工作纳入当地扶贫总体规划，统筹安排，给予扶持。
机构身份与应办事项记录
-/
def check_cd8a871ed4fa_21 : Rule :=
  ⟨"各级人民政府", "把扶持贫困归侨、侨眷脱贫致富工作纳入当地扶贫总体规划，统筹安排，给予扶持", .duty⟩
theorem rule_cd8a871ed4fa_21 (e : Evidence) :
    review check_cd8a871ed4fa_21 e = finding check_cd8a871ed4fa_21.role true ↔ e.sameCase = true ∧
    e.identity check_cd8a871ed4fa_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd8a871ed4fa_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd8a871ed4fa_21.office check_cd8a871ed4fa_21.remit = .yes :=
  seen_iff check_cd8a871ed4fa_21 e
example : tests check_cd8a871ed4fa_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第五条（节选）　各级人民政府应当加强和改善学校的基础设施建设，为教师的教育教学工作创造良好的条件。
机构身份与应办事项记录
-/
def check_9ed8dc006024_5 : Rule :=
  ⟨"各级人民政府", "加强和改善学校的基础设施建设，为教师的教育教学工作创造良好的条件", .duty⟩
theorem rule_9ed8dc006024_5 (e : Evidence) :
    review check_9ed8dc006024_5 e = finding check_9ed8dc006024_5.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_5.office check_9ed8dc006024_5.remit = .yes :=
  seen_iff check_9ed8dc006024_5 e
example : tests check_9ed8dc006024_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第八条（节选）　教育行政部门应当对教师的考核工作进行指导和监督。
机构身份与应办事项记录
-/
def check_9ed8dc006024_8 : Rule :=
  ⟨"教育行政部门", "对教师的考核工作进行指导和监督", .duty⟩
theorem rule_9ed8dc006024_8 (e : Evidence) :
    review check_9ed8dc006024_8 e = finding check_9ed8dc006024_8.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_8.office check_9ed8dc006024_8.remit = .yes :=
  seen_iff check_9ed8dc006024_8 e
example : tests check_9ed8dc006024_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十条（节选）　学校和其他教育机构应当按照继续教育计划和有关规定，安排教师参加多种形式的培训学习，增强教师实施素质教育的能力。
机构身份与应办事项记录
-/
def check_9ed8dc006024_10 : Rule :=
  ⟨"学校和其他教育机构", "按照继续教育计划和有关规定，安排教师参加多种形式的培训学习，增强教师实施素质教育的能力", .duty⟩
theorem rule_9ed8dc006024_10 (e : Evidence) :
    review check_9ed8dc006024_10 e = finding check_9ed8dc006024_10.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_10.office check_9ed8dc006024_10.remit = .yes :=
  seen_iff check_9ed8dc006024_10 e
example : tests check_9ed8dc006024_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十二条（节选）　各级人民政府应当保证教师工资按时足额发放。
机构身份与应办事项记录
-/
def check_9ed8dc006024_12 : Rule :=
  ⟨"各级人民政府", "保证教师工资按时足额发放", .duty⟩
theorem rule_9ed8dc006024_12 (e : Evidence) :
    review check_9ed8dc006024_12 e = finding check_9ed8dc006024_12.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_12.office check_9ed8dc006024_12.remit = .yes :=
  seen_iff check_9ed8dc006024_12 e
example : tests check_9ed8dc006024_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十四条（节选）　各级人民政府应当重视发展师范教育，优先保证对师范教育的投入，鼓励优秀学生进入各级师范学校学习。
机构身份与应办事项记录
-/
def check_9ed8dc006024_14 : Rule :=
  ⟨"各级人民政府", "重视发展师范教育，优先保证对师范教育的投入，鼓励优秀学生进入各级师范学校学习", .duty⟩
theorem rule_9ed8dc006024_14 (e : Evidence) :
    review check_9ed8dc006024_14 e = finding check_9ed8dc006024_14.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_14.office check_9ed8dc006024_14.remit = .yes :=
  seen_iff check_9ed8dc006024_14 e
example : tests check_9ed8dc006024_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十八条（节选）　奖励教师的基金组织应当在县级以上人民政府及其教育行政等有关部门的指导、监督下开展工作。
机构身份与应办事项记录
-/
def check_9ed8dc006024_18 : Rule :=
  ⟨"奖励教师的基金组织", "在县级以上人民政府及其教育行政等有关部门的指导、监督下开展工作", .duty⟩
theorem rule_9ed8dc006024_18 (e : Evidence) :
    review check_9ed8dc006024_18 e = finding check_9ed8dc006024_18.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_18.office check_9ed8dc006024_18.remit = .yes :=
  seen_iff check_9ed8dc006024_18 e
example : tests check_9ed8dc006024_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二十一条（节选）　各级人民政府应当把教师住房建设纳入城镇建设总体规划。
机构身份与应办事项记录
-/
def check_9ed8dc006024_21 : Rule :=
  ⟨"各级人民政府", "把教师住房建设纳入城镇建设总体规划", .duty⟩
theorem rule_9ed8dc006024_21 (e : Evidence) :
    review check_9ed8dc006024_21 e = finding check_9ed8dc006024_21.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_21.office check_9ed8dc006024_21.remit = .yes :=
  seen_iff check_9ed8dc006024_21 e
example : tests check_9ed8dc006024_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二十二条（节选）　学校和其他教育机构应当定期组织对教师进行身体健康检查。
机构身份与应办事项记录
-/
def check_9ed8dc006024_22 : Rule :=
  ⟨"学校和其他教育机构", "定期组织对教师进行身体健康检查", .duty⟩
theorem rule_9ed8dc006024_22 (e : Evidence) :
    review check_9ed8dc006024_22 e = finding check_9ed8dc006024_22.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_22.office check_9ed8dc006024_22.remit = .yes :=
  seen_iff check_9ed8dc006024_22 e
example : tests check_9ed8dc006024_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二十四条（节选）　各级人民政府可以根据当地实际情况，制定教师待遇方面的具体优惠政策。
机构身份与可选事项记录
-/
def check_9ed8dc006024_24 : Rule :=
  ⟨"各级人民政府", "根据当地实际情况，制定教师待遇方面的具体优惠政策", .permission⟩
theorem rule_9ed8dc006024_24 (e : Evidence) :
    review check_9ed8dc006024_24 e = finding check_9ed8dc006024_24.role true ↔ e.sameCase = true ∧
    e.identity check_9ed8dc006024_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ed8dc006024_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ed8dc006024_24.office check_9ed8dc006024_24.remit = .yes :=
  seen_iff check_9ed8dc006024_24 e
example : tests check_9ed8dc006024_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第三条（节选）　各级人民政府负责本行政区域内的文物保护工作，组织协调有关部门解决文物保护、管理和利用方面的重大问题，将文物保护纳入土地利用总体规划、城乡建设规划和旅游发展规划，正确处理文物保护与经济建设、社会发展的关系，确保文物安全。
机构身份与职责记录
-/
def check_65f87b0c8753_3 : Rule :=
  ⟨"各级人民政府", "本行政区域内的文物保护工作，组织协调有关部门解决文物保护、管理和利用方面的重大问题，将文物保护纳入土地利用总体规划、城乡建设规划和旅游发展规划，正确处理文物保护与经济建设、社会发展的关系，确保文物安全", .responsible⟩
theorem rule_65f87b0c8753_3 (e : Evidence) :
    review check_65f87b0c8753_3 e = finding check_65f87b0c8753_3.role true ↔ e.sameCase = true ∧
    e.identity check_65f87b0c8753_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65f87b0c8753_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65f87b0c8753_3.office check_65f87b0c8753_3.remit = .yes :=
  seen_iff check_65f87b0c8753_3 e
example : tests check_65f87b0c8753_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第四条（节选）　县级以上人民政府应当将文物保护事业所需经费列入本级财政预算，并随着财政收入的增长和文物保护工作的需要而增加。
机构身份与应办事项记录
-/
def check_65f87b0c8753_4 : Rule :=
  ⟨"县级以上人民政府", "将文物保护事业所需经费列入本级财政预算，并随着财政收入的增长和文物保护工作的需要而增加", .duty⟩
theorem rule_65f87b0c8753_4 (e : Evidence) :
    review check_65f87b0c8753_4 e = finding check_65f87b0c8753_4.role true ↔ e.sameCase = true ∧
    e.identity check_65f87b0c8753_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65f87b0c8753_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65f87b0c8753_4.office check_65f87b0c8753_4.remit = .yes :=
  seen_iff check_65f87b0c8753_4 e
example : tests check_65f87b0c8753_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第九条（节选）　县级以上人民政府文物行政部门应当设立并向社会公布文物保护举报电话，及时受理文物保护等方面的投诉。
机构身份与应办事项记录
-/
def check_65f87b0c8753_9 : Rule :=
  ⟨"县级以上人民政府文物行政部门", "设立并向社会公布文物保护举报电话，及时受理文物保护等方面的投诉", .duty⟩
theorem rule_65f87b0c8753_9 (e : Evidence) :
    review check_65f87b0c8753_9 e = finding check_65f87b0c8753_9.role true ↔ e.sameCase = true ∧
    e.identity check_65f87b0c8753_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65f87b0c8753_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65f87b0c8753_9.office check_65f87b0c8753_9.remit = .yes :=
  seen_iff check_65f87b0c8753_9 e
example : tests check_65f87b0c8753_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十五条（节选）　文物行政部门应当与使用、管理不可移动文物的单位或者个人签订文物安全责任书。
机构身份与应办事项记录
-/
def check_65f87b0c8753_15 : Rule :=
  ⟨"文物行政部门", "与使用、管理不可移动文物的单位或者个人签订文物安全责任书", .duty⟩
theorem rule_65f87b0c8753_15 (e : Evidence) :
    review check_65f87b0c8753_15 e = finding check_65f87b0c8753_15.role true ↔ e.sameCase = true ∧
    e.identity check_65f87b0c8753_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65f87b0c8753_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65f87b0c8753_15.office check_65f87b0c8753_15.remit = .yes :=
  seen_iff check_65f87b0c8753_15 e
example : tests check_65f87b0c8753_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十七条（节选）　所在地文物行政部门应当加强对文物保护和文物利用的监督管理。
机构身份与应办事项记录
-/
def check_65f87b0c8753_17 : Rule :=
  ⟨"所在地文物行政部门", "加强对文物保护和文物利用的监督管理", .duty⟩
theorem rule_65f87b0c8753_17 (e : Evidence) :
    review check_65f87b0c8753_17 e = finding check_65f87b0c8753_17.role true ↔ e.sameCase = true ∧
    e.identity check_65f87b0c8753_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65f87b0c8753_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65f87b0c8753_17.office check_65f87b0c8753_17.remit = .yes :=
  seen_iff check_65f87b0c8753_17 e
example : tests check_65f87b0c8753_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第七条（节选）　乡（镇）人民政府不得干预依法属于村民自治范围内的事项。
机构身份与禁止事项记录
-/
def check_e86281f5d44d_7 : Rule :=
  ⟨"乡（镇）人民政府", "干预依法属于村民自治范围内的事项", .prohibition⟩
theorem rule_e86281f5d44d_7 (e : Evidence) :
    review check_e86281f5d44d_7 e = finding check_e86281f5d44d_7.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_7.office check_e86281f5d44d_7.remit = .yes :=
  seen_iff check_e86281f5d44d_7 e
example : tests check_e86281f5d44d_7 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第九条（节选）　村民委员会可以设立若干村民小组。
机构身份与可选事项记录
-/
def check_e86281f5d44d_9 : Rule :=
  ⟨"村民委员会", "设立若干村民小组", .permission⟩
theorem rule_e86281f5d44d_9 (e : Evidence) :
    review check_e86281f5d44d_9 e = finding check_e86281f5d44d_9.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_9.office check_e86281f5d44d_9.remit = .yes :=
  seen_iff check_e86281f5d44d_9 e
example : tests check_e86281f5d44d_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十三条（节选）　召开村民会议应当提前十日发布通知，并向村民公示会议讨论事项。
机构身份与应办事项记录
-/
def check_e86281f5d44d_13 : Rule :=
  ⟨"召开村民会议", "提前十日发布通知，并向村民公示会议讨论事项", .duty⟩
theorem rule_e86281f5d44d_13 (e : Evidence) :
    review check_e86281f5d44d_13 e = finding check_e86281f5d44d_13.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_13.office check_e86281f5d44d_13.remit = .yes :=
  seen_iff check_e86281f5d44d_13 e
example : tests check_e86281f5d44d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十四条（节选）　村民会议可以授权村民代表会议行使本办法第十二条第一、二、五、七项规定的职权。
机构身份与可选事项记录
-/
def check_e86281f5d44d_14 : Rule :=
  ⟨"村民会议", "授权村民代表会议行使本办法第十二条第一、二、五、七项规定的职权", .permission⟩
theorem rule_e86281f5d44d_14 (e : Evidence) :
    review check_e86281f5d44d_14 e = finding check_e86281f5d44d_14.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_14.office check_e86281f5d44d_14.remit = .yes :=
  seen_iff check_e86281f5d44d_14 e
example : tests check_e86281f5d44d_14 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十七条（节选）　村民委员会不得擅自处理村民小组集体所有的土地、企业和其他财产。
机构身份与禁止事项记录
-/
def check_e86281f5d44d_17 : Rule :=
  ⟨"村民委员会", "擅自处理村民小组集体所有的土地、企业和其他财产", .prohibition⟩
theorem rule_e86281f5d44d_17 (e : Evidence) :
    review check_e86281f5d44d_17 e = finding check_e86281f5d44d_17.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_17.office check_e86281f5d44d_17.remit = .yes :=
  seen_iff check_e86281f5d44d_17 e
example : tests check_e86281f5d44d_17 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十条（节选）　村民委员会应当实行少数服从多数的民主决策机制和公开、公正的工作原则，建立健全各项工作制度，依法办理各项事务，接受村民和村务监督委员会的监督。
机构身份与应办事项记录
-/
def check_e86281f5d44d_20 : Rule :=
  ⟨"村民委员会", "实行少数服从多数的民主决策机制和公开、公正的工作原则，建立健全各项工作制度，依法办理各项事务，接受村民和村务监督委员会的监督", .duty⟩
theorem rule_e86281f5d44d_20 (e : Evidence) :
    review check_e86281f5d44d_20 e = finding check_e86281f5d44d_20.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_20.office check_e86281f5d44d_20.remit = .yes :=
  seen_iff check_e86281f5d44d_20 e
example : tests check_e86281f5d44d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十一条（节选）　村民委员会应当保证公布事项的真实性，并接受村民的查询和监督。
机构身份与应办事项记录
-/
def check_e86281f5d44d_21 : Rule :=
  ⟨"村民委员会", "保证公布事项的真实性，并接受村民的查询和监督", .duty⟩
theorem rule_e86281f5d44d_21 (e : Evidence) :
    review check_e86281f5d44d_21 e = finding check_e86281f5d44d_21.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_21.office check_e86281f5d44d_21.remit = .yes :=
  seen_iff check_e86281f5d44d_21 e
example : tests check_e86281f5d44d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十二条（节选）　村民会议或者村民代表会议应当对村民委员会成员、村民小组组长以及由村民或者村集体承担误工补贴的聘用人员履行职责情况，每年至少进行一次民主评议。
机构身份与应办事项记录
-/
def check_e86281f5d44d_22 : Rule :=
  ⟨"村民会议或者村民代表会议", "对村民委员会成员、村民小组组长以及由村民或者村集体承担误工补贴的聘用人员履行职责情况，每年至少进行一次民主评议", .duty⟩
theorem rule_e86281f5d44d_22 (e : Evidence) :
    review check_e86281f5d44d_22 e = finding check_e86281f5d44d_22.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_22.office check_e86281f5d44d_22.remit = .yes :=
  seen_iff check_e86281f5d44d_22 e
example : tests check_e86281f5d44d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十三条（节选）　村民委员会和村务监督委员会应当建立村务档案。
机构身份与应办事项记录
-/
def check_e86281f5d44d_23 : Rule :=
  ⟨"村民委员会和村务监督委员会", "建立村务档案", .duty⟩
theorem rule_e86281f5d44d_23 (e : Evidence) :
    review check_e86281f5d44d_23 e = finding check_e86281f5d44d_23.role true ↔ e.sameCase = true ∧
    e.identity check_e86281f5d44d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e86281f5d44d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e86281f5d44d_23.office check_e86281f5d44d_23.remit = .yes :=
  seen_iff check_e86281f5d44d_23 e
example : tests check_e86281f5d44d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第五条（节选）　机关、团体、企业事业单位和其他组织应当履行档案工作主体责任，保障档案工作依法开展，确保档案真实、完整、可用、安全。
机构身份与应办事项记录
-/
def check_0a95932082e7_5 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "履行档案工作主体责任，保障档案工作依法开展，确保档案真实、完整、可用、安全", .duty⟩
theorem rule_0a95932082e7_5 (e : Evidence) :
    review check_0a95932082e7_5 e = finding check_0a95932082e7_5.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_5.office check_0a95932082e7_5.remit = .yes :=
  seen_iff check_0a95932082e7_5 e
example : tests check_0a95932082e7_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第六条（节选）　县级以上人民政府以及档案、党史、教育、科学技术、文化和旅游、新闻出版、广播电视等有关部门应当加强档案宣传教育工作，采取多种形式普及档案法律、法规及相关知识，传播档案文化，提升全社会档案意识。
机构身份与应办事项记录
-/
def check_0a95932082e7_6 : Rule :=
  ⟨"县级以上人民政府以及档案、党史、教育、科学技术、文化和旅游、新闻出版、广播电视等有关部门", "加强档案宣传教育工作，采取多种形式普及档案法律、法规及相关知识，传播档案文化，提升全社会档案意识", .duty⟩
theorem rule_0a95932082e7_6 (e : Evidence) :
    review check_0a95932082e7_6 e = finding check_0a95932082e7_6.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_6.office check_0a95932082e7_6.remit = .yes :=
  seen_iff check_0a95932082e7_6 e
example : tests check_0a95932082e7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当指定人员，负责本机关档案的管理，并按照规定向有关档案馆移交档案，对所属单位、基层群众性自治组织等的档案工作实行监督和指导。
机构身份与应办事项记录
-/
def check_0a95932082e7_12 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "指定人员，负责本机关档案的管理，并按照规定向有关档案馆移交档案，对所属单位、基层群众性自治组织等的档案工作实行监督和指导", .duty⟩
theorem rule_0a95932082e7_12 (e : Evidence) :
    review check_0a95932082e7_12 e = finding check_0a95932082e7_12.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_12.office check_0a95932082e7_12.remit = .yes :=
  seen_iff check_0a95932082e7_12 e
example : tests check_0a95932082e7_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十三条（节选）　机关、团体、企业事业单位和其他组织应当明确承担档案管理工作的内设机构或者档案工作人员，依法履行档案管理职责。
机构身份与应办事项记录
-/
def check_0a95932082e7_13 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "明确承担档案管理工作的内设机构或者档案工作人员，依法履行档案管理职责", .duty⟩
theorem rule_0a95932082e7_13 (e : Evidence) :
    review check_0a95932082e7_13 e = finding check_0a95932082e7_13.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_13.office check_0a95932082e7_13.remit = .yes :=
  seen_iff check_0a95932082e7_13 e
example : tests check_0a95932082e7_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
