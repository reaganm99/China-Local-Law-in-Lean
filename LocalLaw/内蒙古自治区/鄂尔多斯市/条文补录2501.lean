import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第九条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_9a8ce6c14dde_9 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_9a8ce6c14dde_9 (e : Evidence) :
    review check_9a8ce6c14dde_9 e = .met ↔ fulfilled check_9a8ce6c14dde_9 e :=
  met_iff check_9a8ce6c14dde_9 e
example : tests check_9a8ce6c14dde_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第六条（节选）　工会、共青团、妇女联合会、残疾人联合会等人民团体和养老服务行业协会、公益慈善、志愿服务等社会组织，应当积极参与社会养老服务工作。
办理程度核对
-/
def check_9f28d338bd12_6 : Rule := ⟨"工会、共青团、妇女联合会、残疾人联合会等人民团体和养老服务行业协会、公益慈善、志愿服务等社会组织，", .quality, "积极", "参与社会养老服务工作"⟩
theorem rule_9f28d338bd12_6 (e : Evidence) :
    review check_9f28d338bd12_6 e = .met ↔ fulfilled check_9f28d338bd12_6 e :=
  met_iff check_9f28d338bd12_6 e
example : tests check_9f28d338bd12_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四十五条（节选）　市、旗区人民政府及其有关部门应当依据国家和自治区相关规定给予养老机构、养老服务组织税收优惠和行政事业性收费减免。
行动与明示依据核对
-/
def check_9f28d338bd12_45 : Rule := ⟨"市、旗区人民政府及其有关部门", .reference, "依据国家和自治区相关规定", "给予养老机构、养老服务组织税收优惠和行政事业性收费减免"⟩
theorem rule_9f28d338bd12_45 (e : Evidence) :
    review check_9f28d338bd12_45 e = .met ↔ fulfilled check_9f28d338bd12_45 e :=
  met_iff check_9f28d338bd12_45 e
example : tests check_9f28d338bd12_45 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十六条（节选）　市、旗区人民政府有关部门应当按照各自职责开展养老服务质量投诉处理，
行动与明示依据核对
-/
def check_9f28d338bd12_56 : Rule := ⟨"市、旗区人民政府有关部门", .reference, "按照各自职责", "开展养老服务质量投诉处理"⟩
theorem rule_9f28d338bd12_56 (e : Evidence) :
    review check_9f28d338bd12_56 e = .met ↔ fulfilled check_9f28d338bd12_56 e :=
  met_iff check_9f28d338bd12_56 e
example : tests check_9f28d338bd12_56 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第十八条（节选）　旗区人民政府有关部门应当科学确定农村牧区生活垃圾收集、分类、转运、处置及监督管理模式，
办理程度核对
-/
def check_1a31f5ffe9b1_18 : Rule := ⟨"旗区人民政府有关部门", .quality, "科学", "确定农村牧区生活垃圾收集、分类、转运、处置及监督管理模式"⟩
theorem rule_1a31f5ffe9b1_18 (e : Evidence) :
    review check_1a31f5ffe9b1_18 e = .met ↔ fulfilled check_1a31f5ffe9b1_18 e :=
  met_iff check_1a31f5ffe9b1_18 e
example : tests check_1a31f5ffe9b1_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十九条（节选）　市、旗区人民政府应当按照循环经济和清洁生产的要求推动工业园区建设，
行动与明示依据核对
-/
def check_b092dfed780c_29 : Rule := ⟨"市、旗区人民政府", .reference, "按照循环经济和清洁生产的要求", "推动工业园区建设"⟩
theorem rule_b092dfed780c_29 (e : Evidence) :
    review check_b092dfed780c_29 e = .met ↔ fulfilled check_b092dfed780c_29 e :=
  met_iff check_b092dfed780c_29 e
example : tests check_b092dfed780c_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十二条（节选）　市、旗区人民政府应当严格控制新建、改建、扩建排放恶臭污染物的工业类建设项目。
办理程度核对
-/
def check_b092dfed780c_32 : Rule := ⟨"市、旗区人民政府", .quality, "严格", "控制新建、改建、扩建排放恶臭污染物的工业类建设项目"⟩
theorem rule_b092dfed780c_32 (e : Evidence) :
    review check_b092dfed780c_32 e = .met ↔ fulfilled check_b092dfed780c_32 e :=
  met_iff check_b092dfed780c_32 e
example : tests check_b092dfed780c_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十四条（节选）　市、旗区人民政府应当优先发展公共交通，
行动优先性核对
-/
def check_b092dfed780c_34 : Rule := ⟨"市、旗区人民政府", .priority, "优先", "发展公共交通"⟩
theorem rule_b092dfed780c_34 (e : Evidence) :
    review check_b092dfed780c_34 e = .met ↔ fulfilled check_b092dfed780c_34 e :=
  met_iff check_b092dfed780c_34 e
example : tests check_b092dfed780c_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第九条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当积极开展平安建设宣传教育。
办理程度核对
-/
def check_3d709e33ad1e_9 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", .quality, "积极", "开展平安建设宣传教育"⟩
theorem rule_3d709e33ad1e_9 (e : Evidence) :
    review check_3d709e33ad1e_9 e = .met ↔ fulfilled check_3d709e33ad1e_9 e :=
  met_iff check_3d709e33ad1e_9 e
example : tests check_3d709e33ad1e_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十五条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当严格落实守信激励和失信惩戒措施，
办理程度核对
-/
def check_3d709e33ad1e_35 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", .quality, "严格", "落实守信激励和失信惩戒措施"⟩
theorem rule_3d709e33ad1e_35 (e : Evidence) :
    review check_3d709e33ad1e_35 e = .met ↔ fulfilled check_3d709e33ad1e_35 e :=
  met_iff check_3d709e33ad1e_35 e
example : tests check_3d709e33ad1e_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第四十条（节选）　市、旗区人民政府及其有关部门、人民法院、人民检察院应当严格规范公正文明执法和司法，
办理程度核对
-/
def check_3d709e33ad1e_40 : Rule := ⟨"市、旗区人民政府及其有关部门、人民法院、人民检察院", .quality, "严格", "规范公正文明执法和司法"⟩
theorem rule_3d709e33ad1e_40 (e : Evidence) :
    review check_3d709e33ad1e_40 e = .met ↔ fulfilled check_3d709e33ad1e_40 e :=
  met_iff check_3d709e33ad1e_40 e
example : tests check_3d709e33ad1e_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第十二条（节选）　政务服务大厅应当合理设置咨询服务、窗口服务、集中审批、政务公开、自助服务、休息等候、代办帮办、纠纷调解等功能分区和便民服务设施。
办理程度核对
-/
def check_6e673c210492_12 : Rule := ⟨"政务服务大厅", .quality, "合理", "设置咨询服务、窗口服务、集中审批、政务公开、自助服务、休息等候、代办帮办、纠纷调解等功能分区和便民服务设施"⟩
theorem rule_6e673c210492_12 (e : Evidence) :
    review check_6e673c210492_12 e = .met ↔ fulfilled check_6e673c210492_12 e :=
  met_iff check_6e673c210492_12 e
example : tests check_6e673c210492_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第七条（节选）　企业事业单位、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_23258f84f155_7 : Rule := ⟨"企业事业单位、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_23258f84f155_7 (e : Evidence) :
    review check_23258f84f155_7 e = .met ↔ fulfilled check_23258f84f155_7 e :=
  met_iff check_23258f84f155_7 e
example : tests check_23258f84f155_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第四十三条（节选）　园林绿化应当优先选用耐旱型花草树木，
行动优先性核对
-/
def check_50b22565abb8_43 : Rule := ⟨"园林绿化", .priority, "优先", "选用耐旱型花草树木"⟩
theorem rule_50b22565abb8_43 (e : Evidence) :
    review check_50b22565abb8_43 e = .met ↔ fulfilled check_50b22565abb8_43 e :=
  met_iff check_50b22565abb8_43 e
example : tests check_50b22565abb8_43 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第四十五条（节选）　各公共机构应当积极开展节水型单位建设。
办理程度核对
-/
def check_50b22565abb8_45 : Rule := ⟨"各公共机构", .quality, "积极", "开展节水型单位建设"⟩
theorem rule_50b22565abb8_45 (e : Evidence) :
    review check_50b22565abb8_45 e = .met ↔ fulfilled check_50b22565abb8_45 e :=
  met_iff check_50b22565abb8_45 e
example : tests check_50b22565abb8_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第四十七条（节选）　市、旗区人民政府应当合理制定、调整城镇供水价格，
办理程度核对
-/
def check_50b22565abb8_47 : Rule := ⟨"市、旗区人民政府", .quality, "合理", "制定、调整城镇供水价格"⟩
theorem rule_50b22565abb8_47 (e : Evidence) :
    review check_50b22565abb8_47 e = .met ↔ fulfilled check_50b22565abb8_47 e :=
  met_iff check_50b22565abb8_47 e
example : tests check_50b22565abb8_47 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第十一条（节选）　城市新建区域应当严格落实海绵城市建设要求，
办理程度核对
-/
def check_3c3d3079b2da_11 : Rule := ⟨"城市新建区域", .quality, "严格", "落实海绵城市建设要求"⟩
theorem rule_3c3d3079b2da_11 (e : Evidence) :
    review check_3c3d3079b2da_11 e = .met ↔ fulfilled check_3c3d3079b2da_11 e :=
  met_iff check_3c3d3079b2da_11 e
example : tests check_3c3d3079b2da_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第二十五条（节选）　广播、电视、报刊、网络等媒体应当积极开展海绵城市公益宣传，
办理程度核对
-/
def check_3c3d3079b2da_25 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "开展海绵城市公益宣传"⟩
theorem rule_3c3d3079b2da_25 (e : Evidence) :
    review check_3c3d3079b2da_25 e = .met ↔ fulfilled check_3c3d3079b2da_25 e :=
  met_iff check_3c3d3079b2da_25 e
example : tests check_3c3d3079b2da_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第二十二条（节选）　采矿权人应当按照经批准的矿区生态修复方案进行矿区生态修复。
行动与明示依据核对
-/
def check_acf0f3999ed2_22 : Rule := ⟨"采矿权人", .reference, "按照经批准的矿区生态修复方案", "进行矿区生态修复"⟩
theorem rule_acf0f3999ed2_22 (e : Evidence) :
    review check_acf0f3999ed2_22 e = .met ↔ fulfilled check_acf0f3999ed2_22 e :=
  met_iff check_acf0f3999ed2_22 e
example : tests check_acf0f3999ed2_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十八条（节选）　市、旗区人民政府市场监督管理部门应当依据政府信息公开的有关规定公开电梯安全数据。
行动与明示依据核对
-/
def check_7071c553e9c2_38 : Rule := ⟨"市、旗区人民政府市场监督管理部门", .reference, "依据政府信息公开的有关规定", "公开电梯安全数据"⟩
theorem rule_7071c553e9c2_38 (e : Evidence) :
    review check_7071c553e9c2_38 e = .met ↔ fulfilled check_7071c553e9c2_38 e :=
  met_iff check_7071c553e9c2_38 e
example : tests check_7071c553e9c2_38 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第三十三条（节选）　矿区应当按照规定设置标识、标牌。
行动与明示依据核对
-/
def check_4a2dd4f781f3_33 : Rule := ⟨"矿区", .reference, "按照规定", "设置标识、标牌"⟩
theorem rule_4a2dd4f781f3_33 (e : Evidence) :
    review check_4a2dd4f781f3_33 e = .met ↔ fulfilled check_4a2dd4f781f3_33 e :=
  met_iff check_4a2dd4f781f3_33 e
example : tests check_4a2dd4f781f3_33 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
